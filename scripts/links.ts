// Checks the links of content/, data/abroad.yaml and data/abroad-people/ with
// lychee. With a git ref, checks only the files changed since it. A new
// lychee.toml is tried on data/abroad.yaml: with every page, any server down
// for the day would block the change.
import { tmpdir } from "node:os";
import { join } from "node:path";
import { rootCertificates } from "node:tls";
import { $, file, write } from "bun";

const ABROAD = "data/abroad.yaml";
const PEOPLE = "data/abroad-people";
const EVERY_FILE = ["content/**/*.{md,yaml}", ABROAD, `${PEOPLE}/*.yaml`];

async function changedFiles(since: string): Promise<string[]> {
  const diff =
    await $`git diff -z --name-only --diff-filter=d ${since} -- content ${ABROAD} ${PEOPLE} lychee.toml`.text();
  const changed = diff.split("\0").filter(Boolean);
  const files = changed.filter((path) => /\.(md|yaml)$/.test(path));
  const retry = changed.includes("lychee.toml") && !files.includes(ABROAD);
  return retry ? [...files, ABROAD] : files;
}

// Some servers leave out their intermediate certificate, which a browser finds
// on its own and lychee does not. SSL_CERT_FILE replaces the system's list, so
// the file holds the public roots too.
async function certificates(): Promise<string> {
  const path = join(tmpdir(), "caefisica-links.pem");
  const intermediates = await file("scripts/intermediates.pem").text();
  await write(path, [...rootCertificates, intermediates].join("\n"));
  return path;
}

const since = process.argv[2];
const files = since ? await changedFiles(since) : EVERY_FILE;
if (files.length) {
  const { exitCode } = await $`lychee ${files}`
    .env({ ...process.env, SSL_CERT_FILE: await certificates() })
    .nothrow();
  process.exit(exitCode);
}
console.log(`No file with links changed since ${since}.`);
