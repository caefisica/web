// Fails when a source of harvest/opportunities has not finished in three days.
import { file } from "bun";

const HARVESTED = "harvest/opportunities/harvested.tsv";
const DAYS = 3;

const limit = new Date(Date.now() - DAYS * 86_400_000)
  .toISOString()
  .slice(0, 10);
const rows = (await file(HARVESTED).text()).trim().split("\n");
const stale = rows.filter((row) => row.split("\t")[1]! < limit);
if (stale.length) {
  console.error(`::error::Fuentes sin recolectar desde ${limit}:`);
  console.error(stale.join("\n"));
  process.exit(1);
}
console.log(`Las ${rows.length} fuentes se recolectaron desde ${limit}.`);
