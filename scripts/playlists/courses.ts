// The lists of videos that the courses name in their playlists.yaml.

import type { Data } from "./data";
import type { Part } from "./youtube";

const COURSES = "content/unmsm/pregrado/plan-2018/*/material/playlists.yaml";

interface Item {
  url: string;
  lists?: Record<string, string>[];
  sections?: string[];
  skip?: string[];
}

interface Source {
  host: Data["host"];
  /** What the host calls the list: a playlist, a folder or a course number. */
  key: string;
}

export interface Listed extends Source {
  /** The name of its file in data/playlists/. */
  id: string;
  parts: Part[];
  sections: string[];
  skip: Set<string>;
}

function sourceOf(url: URL): Source | undefined {
  const playlist = url.searchParams.get("list");
  if (playlist) return { host: "youtube", key: playlist };

  const [, folder] = /^\/drive\/folders\/([\w-]+)/.exec(url.pathname) ?? [];
  if (url.hostname === "drive.google.com" && folder)
    return { host: "drive", key: folder };

  const [, course] = /^\/courses\/(\d+)/.exec(url.pathname) ?? [];
  if (url.hostname === "nptel.ac.in" && course)
    return { host: "nptel", key: course };
}

// The same ids as layouts/_partials/videos/list-id.html, which finds the data a list's page
// reads. A course joined from several YouTube playlists goes under the first of them.
function toListed(item: Item): Listed | undefined {
  const parts = (item.lists ?? [])
    .flatMap((part) => Object.entries(part))
    .map(([id, title]) => ({ id, title }));

  const [first] = parts;
  const source: Source | undefined = first
    ? { host: "youtube", key: first.id }
    : sourceOf(new URL(item.url));
  if (!source) return;

  return {
    ...source,
    id: source.host === "nptel" ? `nptel-${source.key}` : source.key,
    parts,
    sections: item.sections ?? [],
    skip: new Set(item.skip ?? []),
  };
}

export async function listed(): Promise<Listed[]> {
  const lists = new Map<string, Listed>();

  for await (const path of new Bun.Glob(COURSES).scan()) {
    const items = Bun.YAML.parse(await Bun.file(path).text()) as Item[];

    for (const item of items) {
      const list = toListed(item);
      if (list) lists.set(list.id, list);
    }
  }

  return [...lists.values()];
}
