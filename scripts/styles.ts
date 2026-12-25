// Fails when a built page writes a class of a component and does not link its
// stylesheet, and when a stylesheet has a class that nothing writes. The way
// a template asks for a stylesheet is in layouts/_partials/css.html.
import { Glob } from "bun";

const PUBLIC = "public";
// Tailwind's mark of the parent whose hover its children answer to.
const MARK = "group";

function classesOf(css: string): Set<string> {
  const selectors = css.replace(/\/\*[\s\S]*?\*\/|"[^"]*"|url\([^)]*\)/g, "");
  return new Set(
    [...selectors.matchAll(/\.([a-z][\w-]*)/gi)].map(([, name]) => name!),
  );
}

const owners = new Map<string, string[]>();
for await (const file of new Glob("**/*.css").scan("layouts")) {
  for (const name of classesOf(await Bun.file(`layouts/${file}`).text())) {
    owners.set(name, [...(owners.get(name) ?? []), file]);
  }
}

const linked = new Map<string, Set<string>>();
for await (const file of new Glob("css/*.css").scan(PUBLIC)) {
  linked.set(`/${file}`, classesOf(await Bun.file(`${PUBLIC}/${file}`).text()));
}

const written = new Set<string>();
const unstyled = new Map<string, string>();
for await (const file of new Glob("**/*.html").scan(PUBLIC)) {
  const used = new Set<string>();
  const styled = new Set<string>();

  await new HTMLRewriter()
    .on('link[rel="stylesheet"]', {
      element(link) {
        const href = link.getAttribute("href") ?? "";
        for (const name of linked.get(href) ?? []) styled.add(name);
      },
    })
    .on("[class]", {
      element(element) {
        const names = element.getAttribute("class")!.split(/\s+/);
        for (const name of names) used.add(name);
      },
    })
    .transform(new Response(Bun.file(`${PUBLIC}/${file}`)))
    .text();

  for (const name of used) {
    if (name === MARK || !owners.has(name)) continue;
    written.add(name);
    if (!styled.has(name)) unstyled.set(name, file);
  }
}

const scripts: string[] = [];
for await (const file of new Glob("**/*.ts").scan("assets/js")) {
  scripts.push(await Bun.file(`assets/js/${file}`).text());
}
const code = scripts.join("\n");
// highlight.js writes its own classes, and Typst those of a formula.
const HIGHLIGHT = /^hljs/;
const FORMULA = "_partials/math/formula.css";
const unused = [...owners].filter(
  ([name, files]) =>
    !written.has(name) &&
    !HIGHLIGHT.test(name) &&
    !files.includes(FORMULA) &&
    !code.includes(name),
);

for (const [name, file] of unstyled) {
  console.error(
    `${file} writes .${name} and links none of its stylesheets: ${owners.get(name)!.join(", ")}`,
  );
}
for (const [name, files] of unused) {
  console.error(`nothing writes .${name}: ${files.join(", ")}`);
}
if (unstyled.size || unused.length) process.exit(1);
console.log("Every page links the stylesheets of the components it shows.");
