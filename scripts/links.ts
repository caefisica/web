// Checks the links of content/ and data/abroad.yaml with lychee. With a git ref, checks only the
// pages changed since it. A new lychee.toml is tried on data/abroad.yaml: with
// every page, any server down for the day would block the change.
import { $ } from "bun";

const ABROAD = "data/abroad.yaml";
const EVERY_PAGE = ["content/**/*.md", ABROAD];

async function changedPages(since: string): Promise<string[]> {
  const diff =
    await $`git diff -z --name-only --diff-filter=d ${since} -- content ${ABROAD} lychee.toml`.text();
  const files = diff.split("\0").filter(Boolean);
  const pages = files.filter((file) => file.endsWith(".md"));
  const abroad = files.includes(ABROAD) || files.includes("lychee.toml");
  return abroad ? [...pages, ABROAD] : pages;
}

const since = process.argv[2];
const pages = since ? await changedPages(since) : EVERY_PAGE;
if (pages.length) {
  const { exitCode } = await $`lychee ${pages}`.nothrow();
  process.exit(exitCode);
}
console.log(`No page changed since ${since}.`);
