// `bun run playlists` refreshes data/playlists/. `bun run playlists ID…` refreshes only those lists.

import { mkdir, writeFile } from "node:fs/promises";
import { listed, type Listed } from "./playlists/courses";
import { DATA_DIR, dataFile, type Data } from "./playlists/data";
import { drive } from "./playlists/drive";
import { nptel } from "./playlists/nptel";
import { joined, youtube } from "./playlists/youtube";

const only = new Set(Bun.argv.slice(2));

async function fetchData(list: Listed): Promise<Data> {
  const { id, host, key, parts, sections } = list;

  if (parts.length) return joined(parts);
  if (host === "youtube") return youtube(key);
  if (host === "nptel") return nptel(id, key);
  return drive(key, sections);
}

async function refresh(list: Listed): Promise<void> {
  const data = await fetchData(list);
  const lessons = data.lessons.filter((lesson) => !list.skip.has(lesson.id));
  const fetched = new Date().toISOString().slice(0, 10);

  await writeFile(
    dataFile(list.id),
    `${JSON.stringify({ fetched, ...data, lessons }, null, 2)}\n`,
  );
  console.log(`${list.id}: ${lessons.length} lessons`);
}

await mkdir(DATA_DIR, { recursive: true });

for (const list of await listed()) {
  if (only.size > 0 && !only.has(list.id)) continue;

  try {
    await refresh(list);
  } catch (error) {
    console.error(`${list.id}: ${String(error)}`);
  }
}
