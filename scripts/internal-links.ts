// Fails when a Markdown link in content/ points at a page of the site with a
// raw path instead of a relref shortcode. Hugo checks a relref against the
// content tree at build time and writes its public URL; a raw path is neither
// checked nor corrected, and the uppercase path of a course or exam in
// content/ is not its URL at all.
import { Glob } from "bun";

const LINK = /\]\((\/[^)\s]+)/g;

const broken: string[] = [];
for await (const file of new Glob("content/**/*.md").scan(".")) {
  const text = await Bun.file(file).text();
  for (const match of text.matchAll(LINK)) {
    const line = text.slice(0, match.index).split("\n").length;
    broken.push(`${file}:${line} ${match[1]}`);
  }
}

for (const link of broken)
  console.error(`${link}: link site pages with {{< relref >}}, not a raw path`);
if (broken.length) process.exit(1);
console.log("Every internal Markdown link is a relref shortcode.");
