// Fails when a built page of the notes or the exams shows the LaTeX of a
// formula as text. A template that renders Markdown outside the page loses its
// `math: true`, and Hugo then prints the dollar signs without an error.
import { Glob } from "bun";

const PUBLIC = "public";
const CODE = "code, pre, script, style, textarea, title";
// A line that starts with {} is an attribute block for Goldmark, which drops the
// rest of the formula and its closing dollar sign, so the second case needs only
// the first one. The last case is a pair of dollar signs with no space inside,
// as Markdown writes a formula.
const SOURCE = /\$\$|\$[^$]*\\[a-zA-Z]+|\$[^$\s](?:[^$\n]{0,40}[^$\s])?\$/;
// The formatter reads two stars in a line as emphasis and writes x^* as x^_.
const LOST_STAR = /\^_/;

const shown = new Map<string, string>();
const lostStars: string[] = [];
for await (const file of new Glob("{unmsm,apuntes}/**/*.html").scan(PUBLIC)) {
  let text = "";
  let code = 0;
  await new HTMLRewriter()
    .on(CODE, {
      element(el) {
        code++;
        el.onEndTag(() => {
          code--;
        });
      },
    })
    .on("[data-tex]", {
      element(el) {
        const tex = el.getAttribute("data-tex") ?? "";
        if (LOST_STAR.test(tex)) lostStars.push(`${file}: ${tex}`);
      },
    })
    .onDocument({
      text(chunk) {
        if (!code) text += chunk.text;
      },
    })
    .transform(new Response(Bun.file(`${PUBLIC}/${file}`)))
    .text();
  const source = text.match(SOURCE);
  if (source)
    shown.set(
      file,
      source.index === undefined
        ? ""
        : text.slice(source.index, source.index + 60),
    );
}

for (const [file, source] of shown) {
  console.error(`${file}: ${source.replace(/\s+/g, " ")}`);
}
if (shown.size) {
  console.error(`${shown.size} pages show a formula as LaTeX.`);
}
if (lostStars.length) {
  console.error(lostStars.join("\n"));
  console.error("Write \\ast in these formulas: Prettier changed their star.");
}
if (shown.size || lostStars.length) process.exit(1);
console.log("Every formula of the notes and the exams is drawn.");
