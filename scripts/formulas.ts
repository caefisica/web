// Fails when a built page of the notes or the exams shows the LaTeX of a
// formula as text. A template that renders Markdown outside the page loses its
// `math: true`, and Hugo then prints the dollar signs without an error.
import { Glob } from "bun";

const PUBLIC = "public";
const CODE = "code, pre, script, style, textarea, title";
const SOURCE = /\$\$|\$[^$]*\\[a-zA-Z]+[^$]*\$/;

const shown = new Map<string, string>();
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
  process.exit(1);
}
console.log("Every formula of the notes and the exams is drawn.");
