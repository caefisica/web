# Formulas

Add `math: true` to the front matter and write LaTeX:

```markdown
La energía es $E = mc^2$. Al derivar,

$$
\vec F = m \vec a \tag{3}
$$

y con $\eqref{3}$ se obtiene la aceleración.
```

`$...$` and `\(...\)` go inside text; `$$...$$` and `\[...\]` make a block.
Equations have no automatic number: `\tag{3}` gives one and `$\eqref{3}$` links
to it. Do not escape `\\` or `_` between the delimiters.

A formula that Typst cannot read stops the build, which names the file and the
formula. Break a wide block into lines with `aligned`; otherwise it scrolls.

## What `bun run fix` can break

The formatter reads the text as Markdown. To keep a formula whole:

- write `\ast` for an asterisk;
- write `\vec r_1`, not `\vec{r}_1`, when another subscript follows in the
  paragraph;
- do not start a line with `+` or `-`.

The build fails on a line that starts so and on a subscript turned into an
asterisk.

## Worked numbers

A number calculated in the notes has its calculation in `scripts/numbers/`, one
file per subject. Each entry quotes the sentence, with the number in double
brackets. When you change the sentence or the number, change the entry; when you
add an example with numbers, add one. Then compare them:

```bash
bun run numbers
```

## How they are drawn

Hugo cannot run Typst, so [`scripts/math.ts`](../scripts/math.ts) runs first. It
translates each formula of `content/`, `transcripts/` and the publication titles
of `data/` with [MiTeX](https://typst.app/universe/package/mitex) and writes its
MathML to `assets/math.json`, which git ignores.
[`scripts/mathml.ts`](../scripts/mathml.ts) corrects what browsers draw
differently from Typst, and splits a long inline formula, because no browser
breaks a line inside `<math>`.

[`_markup/render-passthrough.html`](../layouts/_markup/render-passthrough.html)
then places each one. The pattern that finds a formula and the key made from its
text are in `scripts/math.ts` and in `layouts/_partials/math/`: change them
together.

In a transcription or a publication title, a formula Typst cannot read shows its
source and does not stop the build.

Typst's HTML output is experimental. After you raise Typst in `mise.toml` or
MiTeX in `scripts/math.ts`, look at a page with formulas.

## The math fonts

[`scripts/math-font.py`](../scripts/math-font.py) cuts New Computer Modern Math
into `static/fonts/math/`, one file for each `unicode-range` of
`layouts/_partials/math/formula.css`. A page loads only the files it uses. When
a character shows in another font, add it to a range and run the script.

The script also changes the font, so do not replace its files with the original:

- each accent mark sits on the baseline and has a width, or Safari and Chrome
  draw a `\vec` beside its letter;
- fraction and root bars are one pixel thick, or Safari drops them;
- the width in the `hmtx` table equals the width of the outline, which is the
  one Windows reads.
