// Checks the links of content/, data/abroad.yaml and data/abroad-people/ with
// lychee. With a git ref, checks only the files changed since it. A new
// lychee.toml is tried on data/abroad.yaml: with every page, any server down
// for the day would block the change.
//
// Several universities never answer a CI runner. FETCH_PROXY, a proxy address
// with its credentials, is asked about the addresses that ignored us.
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
  status: { text: string; code?: number; details?: string };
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

async function lychee(inputs: string[], proxy?: string): Promise<Report> {
  const through = proxy ? { HTTP_PROXY: proxy, HTTPS_PROXY: proxy } : {};
  const run = await $`lychee --format json ${inputs}`
    .env({ ...process.env, ...through, SSL_CERT_FILE: await certificates() })
    .nothrow()
    .quiet();
  // 2 means a link failed. Any other code means lychee did not finish.
  if (run.exitCode !== 0 && run.exitCode !== 2) {
    console.error(run.stderr.toString());
    process.exit(run.exitCode);
  }
  return run.json();
}

// Which of the silent addresses the proxy could reach, and which of them it
// found missing. A failure of the proxy itself settles nothing.
async function askThroughProxy(urls: Set<string>, proxy: string) {
  const list = join(tmpdir(), "caefisica-links-silent.txt");
  await write(list, [...urls].join("\n"));

  const report = await lychee([list], proxy);
  const failures = Object.values(report.error_map).flat();
  const unreached = new Set(
    [...failures, ...Object.values(report.timeout_map).flat()].map(
      ({ url }) => url,
    ),
  );
  const gone = new Set(
    failures
      .filter(({ status }) => status.code === 404 || status.code === 410)
      .map(({ url }) => url),
  );
  const alive = new Set([...urls].filter((url) => !unreached.has(url)));
  return { alive, gone };
}

const since = process.argv[2];
const files = since ? await changedFiles(since) : EVERY_FILE;
if (files.length) {
  const report = await lychee(files);
  const list = (results: Report["error_map"]) =>
    Object.entries(results).flatMap(([path, links]) =>
      links.map(({ url, status, span }) => ({
        url,
        line: `${path}:${span?.line ?? 1} ${url} ${status.details ?? status.text}`,
      })),
    );
  const failures = list(report.error_map);
  let silent = [
    ...list(report.timeout_map),
    ...failures.filter(({ line }) => dropped.test(line)),
  ];
  // lychee reports a repeated link that failed only as "Error (cached)".
  const unanswered = new Set(silent.map(({ url }) => url));
  const errors = failures.filter(({ url }) => !unanswered.has(url));

  const proxy = process.env.FETCH_PROXY;
  if (proxy && unanswered.size) {
    const { alive, gone } = await askThroughProxy(unanswered, proxy);
    errors.push(...silent.filter(({ url }) => gone.has(url)));
    silent = silent.filter(({ url }) => !alive.has(url) && !gone.has(url));
    console.log(
      `Por el proxy: ${alive.size} de ${unanswered.size} respondieron.`,
    );
  }

  for (const { line } of silent) console.log(`Sin respuesta: ${line}`);
  for (const { line } of errors) console.error(`::error::${line}`);
  console.log(
    `${report.total} enlaces, ${errors.length} rotos, ${silent.length} sin respuesta.`,
  );
  process.exit(errors.length ? 1 : 0);
}
console.log(`No file with links changed since ${since}.`);
