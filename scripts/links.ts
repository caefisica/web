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

interface Result {
  url: string;
  status: { text: string; details?: string };
  span?: { line: number };
}

interface Report {
  total: number;
  error_map: Record<string, Result[]>;
  timeout_map: Record<string, Result[]>;
}

// A server that cuts the connection says nothing about the page. An expired
// certificate and a dead domain have other messages and stay errors.
const dropped = /Connection reset by peer|TLS handshake failed/;

const since = process.argv[2];
const files = since ? await changedFiles(since) : EVERY_FILE;
if (files.length) {
  const run = await $`lychee --format json ${files}`
    .env({ ...process.env, SSL_CERT_FILE: await certificates() })
    .nothrow()
    .quiet();
  // 2 means a link failed. Any other code means lychee did not finish.
  if (run.exitCode !== 0 && run.exitCode !== 2) {
    console.error(run.stderr.toString());
    process.exit(run.exitCode);
  }
  const report: Report = run.json();
  const list = (results: Report["error_map"]) =>
    Object.entries(results).flatMap(([path, links]) =>
      links.map(({ url, status, span }) => ({
        url,
        line: `${path}:${span?.line ?? 1} ${url} ${status.details ?? status.text}`,
      })),
    );
  const failures = list(report.error_map);
  const silent = [
    ...list(report.timeout_map),
    ...failures.filter(({ line }) => dropped.test(line)),
  ];
  // lychee reports a repeated link that failed only as "Error (cached)".
  const unanswered = new Set(silent.map(({ url }) => url));
  const errors = failures.filter(({ url }) => !unanswered.has(url));
  for (const { line } of silent) console.log(`Sin respuesta: ${line}`);
  for (const { line } of errors) console.error(`::error::${line}`);
  console.log(
    `${report.total} enlaces, ${errors.length} rotos, ${silent.length} sin respuesta.`,
  );
  process.exit(errors.length ? 1 : 0);
}
console.log(`No file with links changed since ${since}.`);
