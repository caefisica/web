# Writes the math fonts in static/fonts/math from NewCMMath-Regular.otf, which is
# in https://mirrors.ctan.org/fonts/newcomputermodern.zip. Each @font-face rule
# of "caefisica Math" in formula.css gives a file and its characters, so run this
# again after you change a unicode-range. Browsers keep a font for a month, so
# each file name carries a hash of its content, which this writes in formula.css:
#
#   uvx --from 'fonttools[woff]==4.69.1' python scripts/math-font.py NewCMMath-Regular.otf
import hashlib
import re
import sys
from pathlib import Path

from fontTools import subset
from fontTools.misc.roundTools import otRound
from fontTools.pens.basePen import NullPen
from fontTools.pens.boundsPen import BoundsPen
from fontTools.pens.t2CharStringPen import T2CharStringPen
from fontTools.pens.transformPen import TransformPen
from fontTools.ttLib import TTFont

CSS = Path("layouts/_partials/math/formula.css")
STATIC = Path("static")
FAMILY = "caefisica Math"
PRIMES = (0x2032, 0x2033, 0x2034)
LETTERS = range(0x1D400, 0x1D7CC)
# Dot, dots, bar, hat, tilde, ring and arrow, in the forms Typst writes.
ACCENTS = (0x00A8, 0x00AF, 0x02D9, 0x02DA, 0x02DC, 0x0302, 0x0303, 0x20D7)
# Font units of 1000. Formulas are 18px, so this is 1px.
RULE = 56


def use_script_primes(font):
    # The default prime is as tall as a letter and belongs on the line. MathML
    # sets it as a superscript, and Chrome does not apply the ssty feature that
    # would choose this smaller one.
    small = {prime: f"{font.getBestCmap()[prime]}.st" for prime in PRIMES}
    for table in font["cmap"].tables:
        if table.isUnicode():
            table.cmap.update(small)


def widen_slanted_letters(font):
    # The top of a letter such as P reaches past its width by its italic
    # correction. LaTeX adds that space before what follows, and browsers do not.
    info = font["MATH"].table.MathGlyphInfo.MathItalicsCorrectionInfo
    corrections = dict(zip(info.Coverage.glyphs, info.ItalicsCorrection))
    letters = {name for code, name in font.getBestCmap().items() if code in LETTERS}
    for name in letters & corrections.keys():
        width, bearing = font["hmtx"][name]
        font["hmtx"][name] = (width + corrections[name].Value, bearing)


def seat_accents(font):
    # The font draws an accent high above the baseline, and draws a combining one
    # left of its origin with no width. Safari stacks the glyph's box on the
    # letter and centres that width, so the accent floats or sits beside it.
    # Chrome and Firefox measure the ink and do not mind either way.
    attachments = font["MATH"].table.MathGlyphInfo.MathTopAccentAttachment
    positions = dict(
        zip(attachments.TopAccentCoverage.glyphs, attachments.TopAccentAttachment)
    )
    glyphs = font.getGlyphSet()
    charstrings = font["CFF "].cff.topDictIndex[0].CharStrings
    for name in {font.getBestCmap()[code] for code in ACCENTS}:
        bounds = BoundsPen(glyphs)
        glyphs[name].draw(bounds)
        left, bottom, right, _ = bounds.bounds
        width = otRound(max(glyphs[name].width, right - left + 40))
        shift = otRound((width - (right - left)) / 2 - left)
        pen = T2CharStringPen(None, glyphs)
        glyphs[name].draw(TransformPen(pen, (1, 0, 0, 1, shift, -bottom)))
        old = charstrings[name]
        charstrings[name] = pen.getCharString(old.private, old.globalSubrs)
        font["hmtx"][name] = (width, otRound(left + shift))
        if name in positions:
            positions[name].Value += shift


def match_outline_widths(font):
    # Windows takes a width from the outline, and other systems from hmtx. An
    # outline starts with its width less the nominal one, or has none when it is
    # the default. This expects outlines without subroutines.
    outlines = font["CFF "].cff.topDictIndex[0].CharStrings
    for name, (width, _) in font["hmtx"].metrics.items():
        outline = outlines[name]
        outline.draw(NullPen())
        if outline.width == width:
            continue
        operand = width - outline.private.nominalWidthX
        if outline.width == outline.private.defaultWidthX:
            outline.program.insert(0, operand)
        else:
            outline.program[0] = operand


def thicken_rules(font):
    # Safari draws no line for a fraction whose rule is under 1px on a screen
    # with one pixel per point.
    constants = font["MATH"].table.MathConstants
    for name in ("Fraction", "Radical", "Overbar", "Underbar"):
        getattr(constants, f"{name}RuleThickness").Value = RULE


def rename(font):
    # The GUST Font License asks a changed font to use another name.
    names = font["name"]
    names.names = [record for record in names.names if record.nameID in (0, 13, 14)]
    for name_id, value in (
        (1, FAMILY),
        (2, "Regular"),
        (4, FAMILY),
        (6, FAMILY.replace(" ", "")),
    ):
        names.setName(value, name_id, 3, 1, 0x409)
    cff = font["CFF "].cff
    cff.fontNames = [FAMILY.replace(" ", "")]
    cff.topDictIndex[0].FullName = FAMILY
    cff.topDictIndex[0].FamilyName = FAMILY


css = CSS.read_text()
for rule in re.findall(r"@font-face \{(.*?)\}", css, re.S):
    if FAMILY not in rule:
        continue
    url = re.search(r'url\("/(.+?)"\)', rule)[1]
    file = STATIC / url
    characters = re.search(r"unicode-range:(.+?);", rule, re.S)[1]
    font = TTFont(sys.argv[1])
    use_script_primes(font)
    widen_slanted_letters(font)
    seat_accents(font)
    thicken_rules(font)
    rename(font)
    options = subset.Options(layout_features=[], name_IDs=["*"], flavor="woff2")
    options.drop_tables += ["FFTM", "PfEd"]
    options.desubroutinize = True
    subsetter = subset.Subsetter(options)
    subsetter.populate(unicodes=subset.parse_unicodes("".join(characters.split())))
    subsetter.subset(font)
    match_outline_widths(font)
    file.parent.mkdir(parents=True, exist_ok=True)
    subset.save_font(font, file, options)
    digest = hashlib.sha256(file.read_bytes()).hexdigest()[:8]
    target = file.rename(file.with_name(f"{file.name.split('.')[0]}.{digest}.woff2"))
    css = css.replace(url, target.relative_to(STATIC).as_posix())
    print(target, target.stat().st_size)
CSS.write_text(css)
