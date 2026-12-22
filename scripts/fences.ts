// Puts the $$ of each block formula that spans several lines on lines of their
// own. oxfmt reads "$$x =" as a fence that never closes and appends a $$ to the
// end of the page, so "fix" runs this before it.
import { Glob } from "bun";

const FORMULA = /^([ \t]*)\$\$(?=[^\n$])(.+?)\$\$[ \t]*/gms;

const fence = (formula: string, indent: string, tex: string) =>
  tex.includes("\n")
    ? `${indent}$$\n${indent}${tex.trim()}\n${indent}$$`
    : formula;

for await (const file of new Glob("content/**/*.md").scan(".")) {
  const text = await Bun.file(file).text();
  const fenced = text.replace(FORMULA, fence);
  if (fenced !== text) await Bun.write(file, fenced);
}
