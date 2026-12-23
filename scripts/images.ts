// Fails when Markdown broke the tag of an image in a built page. A template
// inside a shortcode goes through Markdown a second time, and a blank line in
// its HTML leaves the image without a source or prints the tag as text. Fails
// too when a Typst figure lost the ids it draws its letters from.
import { Glob } from "bun";

const PUBLIC = "public";
const CODE = "code, pre, script, style, textarea, title";
const TAG = /(&lt;|<)(img|figure)\b/;
// The end of a figure after a blank line is indented, so it becomes a code block.
const ORPHAN = /^\s*(&lt;|<)\/(figure|div)\b/;

const broken = new Set<string>();
const hollow = new Set<string>();
for await (const file of new Glob("**/*.html").scan(PUBLIC)) {
  let text = "";
  let code = 0;
  let block = "";
  const ids = new Set<string>();
  const glyphs = new Set<string>();
  await new HTMLRewriter()
    .on(".typst-figure [id]", {
      element(el) {
        ids.add(`#${el.getAttribute("id")}`);
      },
    })
    .on(".typst-figure use", {
      element(el) {
        glyphs.add(
          el.getAttribute("href") ?? el.getAttribute("xlink:href") ?? "",
        );
      },
    })
    .on("img", {
      element(el) {
        if ([...el.attributes].some(([name]) => name.includes("<")))
          broken.add(file);
      },
    })
    .on("pre", {
      element() {
        block = "";
      },
      text(chunk) {
        block += chunk.text;
        if (chunk.lastInTextNode && ORPHAN.test(block)) broken.add(file);
      },
    })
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
  if (TAG.test(text)) broken.add(file);
  if ([...glyphs].some((glyph) => !ids.has(glyph))) hollow.add(file);
}

for (const file of broken) console.error(`${file}: broken image tag`);
for (const file of hollow) console.error(`${file}: figure without its letters`);
if (broken.size || hollow.size) process.exit(1);
console.log("Every image and figure of the built pages is whole.");
