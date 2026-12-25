import type { Data, Lesson } from "./data";
import { tidy } from "./text";
import { ytDlp } from "./yt-dlp";

interface Entry {
  id: string;
  title: string;
  duration: number | null;
}

interface Playlist {
  title: string;
  channel: string;
  description: string;
  modified_date: string;
  entries: Entry[];
}

// One YouTube playlist of a course that joins several.
export interface Part {
  id: string;
  title: string;
}

async function fetchPlaylist(id: string, lang: string): Promise<Playlist> {
  const text = await ytDlp([
    "--flat-playlist",
    "-J",
    "--extractor-args",
    `youtube:lang=${lang}`,
    `https://www.youtube.com/playlist?list=${id}`,
  ]);
  return JSON.parse(text) as Playlist;
}

// YouTube machine-translates some titles into the language a request asks
// for, and has no way to ask for the original. It rarely translates into
// Basque, so a Basque request returns the original, and whichever of the
// English and Spanish titles matches it is kept.
function originalTitles(
  en: Entry[],
  es: Entry[],
  eu: Entry[],
): Map<string, string> {
  const spanish = new Map(es.map((e) => [e.id, e.title]));
  const basque = new Map(eu.map((e) => [e.id, e.title]));
  return new Map(
    en.map((e) => {
      const title = spanish.get(e.id) ?? e.title;
      return [e.id, basque.get(e.id) === title ? title : e.title];
    }),
  );
}

// Unlisted and deleted videos stay in a playlist under placeholder titles
// such as "[Private video]" and no duration.
function playable(e: Entry): e is Entry & { duration: number } {
  return e.duration !== null && !/^\[(private|deleted)/i.test(e.title);
}

export async function youtube(id: string): Promise<Data> {
  const [playlist, spanish, basque] = await Promise.all([
    fetchPlaylist(id, "en"),
    fetchPlaylist(id, "es"),
    fetchPlaylist(id, "eu"),
  ]);
  const titles = originalTitles(
    playlist.entries,
    spanish.entries,
    basque.entries,
  );

  return {
    host: "youtube",
    title: playlist.title,
    channel: playlist.channel,
    description: playlist.description.trim(),
    updated: playlist.modified_date.replace(
      /(\d{4})(\d{2})(\d{2})/,
      "$1-$2-$3",
    ),
    lessons: playlist.entries.filter(playable).map((e) => ({
      id: e.id,
      title: tidy(titles.get(e.id) ?? e.title),
      duration: e.duration,
    })),
  };
}

// A lecturer who keeps one playlist per topic has the whole course only as a set of them. Each
// becomes a section. A video that two of them hold stays in the first.
export async function joined(parts: Part[]): Promise<Data> {
  const seen = new Set<string>();
  const lessons: Lesson[] = [];
  let updated: string | undefined;
  let channel: string | undefined;

  for (const { id, title } of parts) {
    const data = await youtube(id);
    channel ??= data.channel;
    if (data.updated && data.updated > (updated ?? "")) updated = data.updated;

    for (const lesson of data.lessons) {
      if (seen.has(lesson.id)) continue;
      seen.add(lesson.id);
      lessons.push({ ...lesson, section: title });
    }
  }

  return { host: "youtube", channel, updated, lessons };
}
