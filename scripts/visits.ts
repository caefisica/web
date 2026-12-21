// Prints the page views of the last N days (default 7) as Markdown, by day,
// country, linking site and page, from the `visits` Analytics Engine dataset.
//
//   bun run visits [days]

import { cell, days, query, since } from "./analytics";

const LIMIT = 25;

async function table(
  title: string,
  column: string,
  where = "",
  order = "views DESC",
): Promise<string[]> {
  const rows = await query(
    `SELECT ${column} AS name, SUM(_sample_interval) AS views FROM visits WHERE ${since}${where} GROUP BY name ORDER BY ${order} LIMIT ${LIMIT}`,
  );
  return [
    "",
    `## ${title}`,
    "",
    `| ${title} | Views |`,
    "| --- | --: |",
    ...rows.map((r) => `| ${cell(r.name || "—")} | ${r.views} |`),
  ];
}

const [[totals], ...tables] = await Promise.all([
  query(`SELECT SUM(_sample_interval) AS views FROM visits WHERE ${since}`),
  table("Day", "toDate(timestamp)", "", "name DESC"),
  table("Country", "blob3"),
  table("Linked from", "blob2", " AND blob2 != ''"),
  table("Page", "blob1"),
]);

console.log(
  [
    `# Page views, last ${days} days`,
    "",
    `${Number(totals?.views ?? 0)} page views.`,
    ...tables.flat(),
  ].join("\n"),
);
