import { dataFile, type Data } from "./data";

// With --ignore-errors yt-dlp exits non-zero when any one URL fails and still prints the rest.
// A rate limit is not a missing video, so it fails the whole list instead of thinning it.
export async function ytDlp(args: string[]): Promise<string> {
  const proc = Bun.spawn(["yt-dlp", ...args], { stderr: "pipe" });
  const [text, errors] = await Promise.all([
    new Response(proc.stdout).text(),
    new Response(proc.stderr).text(),
  ]);
  process.stderr.write(errors);

  const failed = (await proc.exited) !== 0;
  if (errors.includes("HTTP Error 429"))
    throw new Error("rate limited; try again later");
  if (failed && !args.includes("--ignore-errors"))
    throw new Error("yt-dlp failed");

  return text;
}

// A video's length never changes, so a refresh asks yt-dlp only about videos the list's JSON
// does not hold yet. Drive and YouTube answer a burst of lookups with 429.
async function knownDurations(list: string): Promise<Map<string, number>> {
  const file = Bun.file(dataFile(list));
  if (!(await file.exists())) return new Map();

  const data = (await file.json()) as Data;
  return new Map(data.lessons.map((l) => [l.id, l.duration]));
}

// A video that cannot be played yet, or one removed since the listing, has no duration.
export async function durationsOf(
  list: string,
  videos: { id: string; url: string }[],
): Promise<Map<string, number>> {
  const durations = await knownDurations(list);
  const unknown = videos.filter((v) => !durations.has(v.id));
  const lines = unknown.length
    ? await ytDlp(["--ignore-errors", "-j", ...unknown.map((v) => v.url)])
    : "";

  for (const line of lines.split("\n").filter(Boolean)) {
    const info = JSON.parse(line) as { id: string; duration?: number };
    if (info.duration) durations.set(info.id, Math.round(info.duration));
  }

  return durations;
}
