// Fails when Markdown broke the tag of an image in a built page. A template
// inside a shortcode goes through Markdown a second time, and a blank line in
// its HTML leaves the image without a source or prints the tag as text.
import { Glob } from "bun";

const PUBLIC = "public";
const CODE = "code, pre, script, style, textarea, title";
const TAG = /(&lt;|<)(img|figure)\b/;

const broken = new Set<string>();
for await (const file of new Glob("**/*.html").scan(PUBLIC)) {
  let text = "";
  let code = 0;
  await new HTMLRewriter()
    .on("img", {
      element(el) {
        if ([...el.attributes].some(([name]) => name.includes("<")))
          broken.add(file);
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
}

for (const file of broken) console.error(`${file}: broken image tag`);
if (broken.size) process.exit(1);
console.log("Every image tag of the built pages is whole.");
