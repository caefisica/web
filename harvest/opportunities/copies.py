"""Keep a readable copy of what each call that accepts physics asked for.

Employers take their bases down, so the site stores the part a candidate reads:
duties, requirements, conditions, benefits and the papers to send. The legal
basis, the schedule and the rules of the contest stay out.

save() writes data/calls/<id>.json for each record that has none yet: a bases
PDF never changes once published. A copy outlives the PDF and the listing.

    {"read": "2026-12-24", "sections": [{"title": "Perfil", "blocks": [
        {"label": "Formación académica", "lines": ["Bachiller en Física"]},
        {"lines": ["- a list item", "a paragraph"]}]}]}

Usage: uvx --with pypdf --with pdfplumber python -I copies.py [--again] [SOURCE...]
reads the archives next to this script and writes the missing copies. --again
writes them all again, after a change to this parser.
"""

import collections
import datetime
import glob
import html
import io
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import common  # noqa: E402

OUT = os.path.normpath(os.path.join(HERE, "..", "..", "data", "calls"))

# The sections a candidate reads, by how their heading starts once folded.
SECTIONS = [
    ("Funciones", r"(las )?(principales )?(funciones|actividades)\b|mision del puesto|caracteristicas? del? (puesto|cargo)"),
    ("Perfil", r"(caracteristicas del )?(perfil|requisitos)\b|formacion academica$|conocimientos$|experiencia$|"
               r"habilidades o competencias$"),
    ("Condiciones", r"condiciones\b"),
    ("Beneficios", r"beneficios\b"),
    ("Qué presentar", r"(documentos|documentacion)\b.*(presentar|postula|sustent|requerid)|documentos$"),
]
SECTION_RE = [(title, re.compile(rx)) for title, rx in SECTIONS]
# Headings that also name what follows them inside their section.
NAMED = re.compile(r"mision del puesto|formacion academica|conocimientos|experiencia|habilidades o competencias|"
                   r"requisitos (generales|adicionales)")
# Rows of the profile that some tables put right under the duties.
ASKS = re.compile(r"formacion|experiencia|conocimientos|habilidad|cursos|requisitos")
# Headings of what stays out, for bases that do not number them in Roman.
OTHER = re.compile(r"(generalidades|bases? legal|objet[oi]v?o? de|cronograma|(\w+ )?etapas?|evaluacion|factores|criterios|"
                   r"bonificacion|declaratoria|de la (declaratoria|cancelacion|postergacion|presentacion)|"
                   r"anexo|resultados|suscripcion|consideraciones|disposiciones|impedimentos|control posterior|"
                   r"mecanismos|proceso de|forma de|dependencia|entidad convocante|puntaje|desarrollo)\b")

ROMAN = re.compile(r"(?:[IVX]{1,5})\s*[.\-–)]+\s*(?=\S)|[IVX]{1,5}\s+(?=[A-ZÁÉÍÓÚÑ]{3})")
NUMBER = re.compile(r"(?:\d{1,2}(?:\.\d{1,2})*\s*[.)\-]*|[a-zA-Z][.)])\s+")
MARK = re.compile(r"(?:[•●▪■◦∙·✓✔➢➤❖\-–*]|[\uf000-\uf0ff]|o(?= [A-Z])|\d{1,2}[.)]|[a-z][.)]|[ivx]{1,4}[.)])\s+")
TABLE_HEAD = re.compile(r"(requisitos|condiciones|detalles?|especificos|minimos|descripcion|perfil| )+")
# The application forms that follow the bases repeat the headings of the profile.
FORMS = re.compile(r"anexo n|ficha (de|del) (postula|curricular|resumen)|(formato de )?(hoja de vida|curriculum|resumen curricular)")
LEVELS = ("basico", "intermedio", "avanzado")
OPTION = r"egresado\(a\)|egresado|bachiller|titulo ?/ ?licenciatura|maestria|doctorado|grado"
OPTIONS = re.compile(rf"(?:\s*(?:x|{OPTION})(?!\S))+")
# What a printed form says to whoever fills it.
PROMPT = re.compile(r"(\w[.)] )?(periodicidad de la aplicacion|indique el tiempo total|nivel de dominio|seccion:|"
                    r"((descripcion|informacion|nombre) (general )?del puesto|idiomas / dialecto|pagina|"
                    r"funciones del puesto:?)$)")
ASKED = re.compile(r"(?:[A-D][.)] ?)?Indique el tiempo de experiencia específica requerida ")
# A line that ends with one of these goes on in the next, capital or not.
OPEN_END = re.compile(r"\b(de|del|la|las|los|el|y|e|o|en|con|para|por|al|a|que|su|s/ ?\.?)$", re.I)
PAGE_NUMBER = re.compile(r"(pagina\s*:?\s*)?\d{1,3}(\s*(de|/)\s*\d{1,3})?")

Element = collections.namedtuple("Element", "top bottom cells")


def tidy(text):
    """One line of source text without contacts, control characters or doubled spaces."""
    text = common.CONTACT.sub("", text or "").replace("\u200b", "").replace("\xad", "")
    return re.sub(r"\s+([,.;])", r"\1", " ".join(text.split()))


def unwrap(lines):
    """Paragraphs and "- " list items from lines a page or a cell wrapped.

    A None between lines is a gap the page leaves, so the next line starts a
    paragraph unless it plainly continues a sentence.
    """
    widest = max((len(line) for line in lines if line), default=0)
    out, before, gap = [], "", False
    for raw in lines:
        if raw is None:
            gap = True
            continue

        line = tidy(raw)
        if not line:
            continue

        mark = MARK.match(line)
        starts = line[0].isupper() or line[0].isdigit() or line[0] in "(*¿“\""
        starts = starts and not OPEN_END.search(before)
        ended = before.endswith((".", ";", ":"))
        short = len(before) < 0.7 * widest

        if mark:
            out.append("- " + line[mark.end():])
        elif not out or (starts and (ended or short or gap)):
            out.append(line)
        elif re.search(r"\w-$", before) and line[0].islower():
            out[-1] += line
        else:
            out[-1] += " " + line
        before, gap = line, False

    return answered(out)


def answered(lines):
    """Lines without empty ones, the boxes nobody ticked and the prompts answered "No aplica"."""
    out = []
    for line in lines:
        folded = common.fold(line)
        if folded.strip(" .-") in ("no aplica", "ninguno", "ninguna"):
            if out and (out[-1].endswith(":") or out[-1].startswith("*")):
                out.pop()
            continue
        if PROMPT.match(folded):
            continue
        if OPTIONS.fullmatch(folded):
            # The box stands before its option.
            line = ", ".join(m[1].capitalize() for m in re.finditer(rf"\bx ({OPTION})", folded))
        line = ASKED.sub("", re.sub(r"\s*\(\*+\)", "", line))
        line = re.sub(r"^\d{1,2}\.\d{1,2}\.? (?=[A-ZÁÉÍÓÚ])", "", line)
        line = re.sub(r"^\d{1,2} (?=[A-ZÁÉÍÓÚ])", "- ", line)
        line = re.sub(r"^(- )+", "- ", line.strip())
        if re.search(r"\w", line):
            out.append(line)
    return out


def join(lines, more):
    """Append more, continuing the last line when a table row cut its sentence."""
    if lines and more and (OPEN_END.search(lines[-1]) or
                           more[0][0].islower() and not lines[-1].endswith((".", ":", ";"))):
        return [*lines[:-1], f"{lines[-1]} {more[0]}", *more[1:]]
    said = common.fold(" ".join(more))
    return lines if any(said in common.fold(line) for line in lines) else lines + more


def heading(text):
    """The section a line opens: its title, "" for one that stays out, None when it is no heading."""
    line = tidy(text)
    if len(line) > 110 or not line:
        return None
    roman = ROMAN.match(line)
    mark = roman or NUMBER.match(line) or MARK.match(line)
    name = line[mark.end():] if mark else line
    folded = common.fold(name).strip(" .:;*()")
    capitals = name.isupper()
    # "Funciones del puesto:" opens a section; a sentence that begins alike does not.
    alone = len(folded) < 70 and (capitals or name.rstrip().endswith(":") or bool(mark) and not name.endswith("."))
    if roman or alone:
        for title, rx in SECTION_RE:
            if rx.match(folded):
                return title
        if roman or OTHER.match(folded) and (capitals or not name.endswith(":") or re.match(r"\d+\.\d", line)):
            return ""
    return None


def inside(box, other):
    return box != other and all((box[0] >= other[0] - 1, box[1] >= other[1] - 1,
                                 box[2] <= other[2] + 1, box[3] <= other[3] + 1))


def page_elements(page):
    """The lines and table rows of a page, top to bottom. A line has one cell."""
    # Digital signatures are stamped sideways over the margin.
    if page.rotation in (0, 180):
        page = page.filter(lambda o: o["object_type"] != "char" or abs(o["matrix"][0]) > abs(o["matrix"][1]))
    found = [t for t in page.find_tables() if len(t.cells) > 1]
    tables = [t for t in found if not any(inside(t.bbox, o.bbox) for o in found)]
    out = []
    for table in tables:
        for row, cells in zip(table.rows, table.extract()):
            out.append(Element(row.bbox[1], row.bbox[3], tuple(cells)))

    def free(item):
        x, y = (item["x0"] + item["x1"]) / 2, (item["top"] + item["bottom"]) / 2
        return not any(t.bbox[0] <= x <= t.bbox[2] and t.bbox[1] <= y <= t.bbox[3] for t in tables)

    for line in page.filter(lambda o: o["object_type"] != "char" or free(o)).extract_text_lines(return_chars=False):
        out.append(Element(line["top"], line["bottom"], line["text"]))
    return sorted(out, key=lambda e: e.top)


def key(element):
    cells = element.cells if isinstance(element.cells, tuple) else (element.cells,)
    return re.sub(r"\d+", "#", common.fold(" ".join(c or "" for c in cells)))


def without_furniture(pages):
    """Each page's elements without the letterhead and footer its margins repeat."""
    margins = []
    for height, elements in pages:
        margins.append({key(e) for e in elements if e.top < 0.22 * height or e.bottom > 0.85 * height})
    seen = collections.Counter(k for margin in margins for k in margin)
    limit = max(2, len(pages) / 3)
    for (height, elements), margin in zip(pages, margins):
        yield [e for e in elements
               if not (key(e) in margin and (seen[key(e)] >= limit or PAGE_NUMBER.fullmatch(key(e).replace("#", "1"))))]


class Copy:
    """Sections filled in reading order.

    A heading that returns continues its section, until a heading of what stays
    out seals the sections before it: the rules of the contest name them again.
    """

    def __init__(self):
        self.sections, self.sealed, self.current = {}, set(), None
        self.lines, self.label, self.levels = [], None, {}

    def open(self, title, name):
        self.flush()
        self.levels = {}
        if not title:
            self.sealed |= self.sections.keys()
        self.current = title if title and title not in self.sealed else None
        self.label = name if NAMED.match(common.fold(name)) else None

    def add(self, lines, label=None):
        blocks = self.sections.setdefault(self.current, [])
        if not lines:
            return
        if label:
            blocks.append({"label": label.capitalize() if label.isupper() else label, "lines": lines})
        elif blocks and "label" not in blocks[-1]:
            blocks[-1]["lines"] = join(blocks[-1]["lines"], lines)
        else:
            blocks.append({"lines": lines})

    def flush(self):
        if self.current and self.lines:
            self.add(unwrap(self.lines), self.label)
            self.label = None
        self.lines = []

    def graded(self, cells):
        """Read a grid with a column for each level; False when the row is not part of one."""
        folded = [common.fold(tidy(c)) if c else "" for c in cells]
        if sum(c in LEVELS for c in folded) >= 2:
            self.levels = {i: c for i, c in enumerate(folded) if c in (*LEVELS, "no aplica")}
            return True
        if not self.levels or "x" not in folded:
            return False
        name = ""
        for i, cell in enumerate(cells):
            if folded[i] == "x":
                level = self.levels.get(i, "no aplica")
                if level != "no aplica" and name:
                    self.add([f"- {name}: {level.replace('basico', 'básico')}"])
            elif folded[i]:
                name = tidy(cell)
        return True

    def row(self, cells):
        if not self.current:
            return
        self.flush()

        filled = self.written(cells)
        if filled and self.current == "Funciones" and ASKS.match(common.fold(filled[0])) and len(filled) > 1:
            self.open("Perfil", "")
        if not self.current:
            return

        blocks = self.sections.setdefault(self.current, [])
        if common.fold(tidy(cells[0] or "")) == "peru":
            return
        if not filled or TABLE_HEAD.fullmatch(common.fold(" ".join(filled))) or filled[0].startswith("A) Nivel"):
            return
        if self.graded(cells):
            return

        # A merged or broken label cell: the row continues the label above it.
        continues = not (cells[0] and tidy(cells[0])) and blocks and "label" in blocks[-1]
        if len(filled) == 1:
            label, text = self.label, unwrap(filled[0].split("\n"))
            self.label = None
        else:
            label, text = self.labelled(filled, continues)

        if continues:
            blocks[-1]["lines"] = join(blocks[-1]["lines"], text)
        else:
            self.add(text, label)

    @staticmethod
    def written(cells):
        """The cells with text, without the boxes of the form about degrees."""
        filled = [c for c in cells if c and tidy(c)]
        form = [c for c in filled if not re.match(r"Incom|D\) ¿Habil|S[ií] ", c)]
        if len(form) == len(filled):
            return filled
        return ["Formación académica", *form] if form else []

    @staticmethod
    def labelled(filled, continues):
        """The label in the first cell and the lines of the others."""
        label = re.sub(r"[\s:*()]+$", "", re.split(r"\s*\(\*+\)| (?=Debe |No (?:requiere|necesita))", tidy(filled[0].replace("\n", " ")))[0])
        values = filled if continues else [v for v in filled[1:] if common.fold(tidy(v)) != common.fold(label)]
        if len(set(values)) == 2 == len(values) and all("\n" not in v for v in values):
            return label, answered([f"{tidy(values[0]).rstrip(':')}: {tidy(values[1])}"])

        text = []
        for v in dict.fromkeys(values):
            text = join(text, unwrap(v.split("\n")))
        return label, text

    def result(self):
        self.flush()
        order = [title for title, _ in SECTIONS]
        found = [{"title": t, "blocks": self.sections[t]} for t in order if self.sections.get(t)]
        for section in found:
            for block in section["blocks"]:
                block["lines"] = [re.sub(r"^(- )?(\w)", lambda m: (m[1] or "") + m[2].upper(), line)
                                  for line in block["lines"]]
        # Without duties or profile nothing says what the call asked for.
        asked = sum(len(line) for s in found if s["title"] in order[:2] for b in s["blocks"] for line in b["lines"])
        return found if asked >= 150 else []


def from_pdf(body):
    """The sections of one bases PDF; empty for a scan or a broken file."""
    import pdfplumber

    if not body.startswith(b"%PDF"):
        return []
    with pdfplumber.open(io.BytesIO(body)) as pdf:
        pages = [(float(p.height), page_elements(p)) for p in pdf.pages]

    copy = Copy()
    for elements in without_furniture(pages):
        bottom = None
        for e in elements:
            row = isinstance(e.cells, tuple)
            filled = [c for c in e.cells if c and c.strip()] if row else [e.cells]
            only = tidy(filled[0].replace("\n", " ")) if len(filled) == 1 else ""
            if only.isupper() and FORMS.match(common.fold(only)) and "Perfil" in copy.sections:
                return copy.result()

            opened = heading(only)
            if opened is not None:
                copy.open(opened, tidy(re.sub(r"^[^\wÁÉÍÓÚÑ]*|^\w{1,4}[.)] *", "", only)).strip(" :."))
            elif row:
                copy.row(e.cells)
            else:
                if bottom is not None and e.top - bottom > 0.8 * (e.bottom - e.top):
                    copy.lines.append(None)
                copy.lines.append(e.cells)
            bottom = e.bottom

    return copy.result()


BREAK = re.compile(r"<(?:br|/?p|/?div|/?ul|/?ol|/?h\d|/li)\b[^>]*>", re.I)


def from_html(markup):
    """The one section of a job ad written in HTML."""
    text = re.sub(r"<li\b[^>]*>", "\n• ", BREAK.sub("\n", markup or ""), flags=re.I)
    lines = [tidy(html.unescape(re.sub(r"<[^>]+>", "", line))) for line in text.split("\n")]
    out = []
    for line in lines:
        mark = MARK.match(line)
        line = "- " + line[mark.end():] if mark else line
        if re.search(r"\w", line):
            out.append(line)
    return [{"title": "Aviso", "blocks": [{"lines": out}]}] if sum(map(len, out)) >= 150 else []


def path(call_id):
    return os.path.join(OUT, call_id + ".json")


def write(call_id, sections):
    """Store a copy, keeping the old file and its date when nothing changed."""
    os.makedirs(OUT, exist_ok=True)
    if os.path.exists(path(call_id)):
        with open(path(call_id), encoding="utf-8") as f:
            if json.load(f)["sections"] == sections:
                return
    with open(path(call_id), "w", encoding="utf-8") as f:
        json.dump({"read": datetime.date.today().isoformat(), "sections": sections}, f, ensure_ascii=False, indent=1)
        f.write("\n")


def save(records, again=False):
    """Write the copies the physics records lack, read from their documents."""
    for r in records:
        if not r["physics"] or (os.path.exists(path(r["id"])) and not again):
            continue
        # The first document with the profile; a call may split it from its bases.
        merged = {}
        for url in r.get("documents") or [r["url"]]:
            try:
                sections = from_pdf(common.fetch(url))
            except Exception as error:  # the network and pdfplumber raise many kinds
                print(f"{r['id']}: no copy: {error!r}", file=sys.stderr)
                continue
            for s in sections:
                merged.setdefault(s["title"], s)
        if merged:
            write(r["id"], [merged[t] for t, _ in SECTIONS if t in merged])


def main():
    again, names = "--again" in sys.argv, [a for a in sys.argv[1:] if a != "--again"]
    for archive in sorted(glob.glob(os.path.join(HERE, "*.json"))):
        name = os.path.basename(archive).removesuffix(".json")
        # Bumeran's ads and the calls that share one PDF are saved by their own source.
        if name in ("bumeran", "pdfs") or (names and name not in names):
            continue
        with open(archive, encoding="utf-8") as f:
            records = [r for r in json.load(f) if r["physics"]]
        save(records, again)
        print(f"{name}: {sum(os.path.exists(path(r['id'])) for r in records)} of {len(records)} calls have a copy")


if __name__ == "__main__":
    main()
