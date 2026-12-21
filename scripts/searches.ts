// Prints the site searches of the last N days (default 7) as Markdown: the most
// frequent ones and those that found nothing. worker/index.ts writes them to the
// `searches` Analytics Engine dataset.
//
//   bun run searches [days]

import { cell, days, query, since } from "./analytics";

const LIMIT = 25;

const [totals] = await query(
  `SELECT SUM(_sample_interval) AS searches, SUM(IF(double1 = 0, _sample_interval, 0)) AS empty FROM searches WHERE ${since}`,
);
const frequent = await query(
  `SELECT blob1 AS query, SUM(_sample_interval) AS times, MAX(double1) AS results FROM searches WHERE ${since} GROUP BY query ORDER BY times DESC LIMIT ${LIMIT}`,
);
const empty = await query(
  `SELECT blob1 AS query, blob2 AS shown, SUM(_sample_interval) AS times FROM searches WHERE ${since} AND double1 = 0 GROUP BY query, shown ORDER BY times DESC LIMIT ${LIMIT}`,
);

const searches = Number(totals?.searches ?? 0);
const lines = [
  `# Searches, last ${days} days`,
  "",
  `${searches} searches; ${Number(totals?.empty ?? 0)} found nothing.`,
  "",
  "## Most searched",
  "",
  "| Search | Times | Results |",
  "| --- | --: | --: |",
  ...frequent.map((r) => `| ${cell(r.query)} | ${r.times} | ${r.results} |`),
  "",
  "## No results",
  "",
  "The dialog then shows the shorter search in the last column, if any word matched.",
  "",
  "| Search | Times | Shown instead |",
  "| --- | --: | --- |",
  ...empty.map(
    (r) => `| ${cell(r.query)} | ${r.times} | ${cell(r.shown || "—")} |`,
  ),
];
console.log(lines.join("\n"));
