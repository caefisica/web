// Reads the Analytics Engine datasets that worker/index.ts writes, for the
// report scripts. Needs CLOUDFLARE_ANALYTICS_TOKEN, a token with the account
// permission Account Analytics: Read. The first argument is the number of days.

const ACCOUNT = "165a663123262d8ba6c08e92cff7e056";

const token = process.env.CLOUDFLARE_ANALYTICS_TOKEN;
if (!token) {
  console.error("Set CLOUDFLARE_ANALYTICS_TOKEN.");
  process.exit(1);
}

export const days = Number(process.argv[2] ?? 7);
if (!Number.isInteger(days) || days < 1 || days > 90) {
  console.error("days must be a whole number from 1 to 90.");
  process.exit(1);
}

export const since = `timestamp > NOW() - INTERVAL '${days}' DAY`;

export type Row = Record<string, string | number>;

// Analytics Engine samples heavy traffic; count with SUM(_sample_interval),
// how many events each stored row stands for.
export async function query(sql: string): Promise<Row[]> {
  const response = await fetch(
    `https://api.cloudflare.com/client/v4/accounts/${ACCOUNT}/analytics_engine/sql`,
    {
      method: "POST",
      headers: { Authorization: `Bearer ${token}` },
      body: `${sql} FORMAT JSON`,
    },
  );
  if (!response.ok) {
    console.error(`${response.status}: ${await response.text()}`);
    process.exit(1);
  }
  return ((await response.json()) as { data: Row[] }).data;
}

export function cell(text: string | number): string {
  return String(text).replace(/\|/g, "\\|");
}
