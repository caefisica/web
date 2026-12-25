import type { Data } from "./data";
import { decode, tidy } from "./text";
import { durationsOf } from "./yt-dlp";

async function nptelPage(url: string): Promise<string> {
  const response = await fetch(url);
  if (!response.ok) throw new Error(`${url}: ${response.status}`);
  return response.text();
}

// An NPTEL course has no YouTube playlist of its own. Its page lists the lessons in order, and
// the page of each lesson names its video.
export async function nptel(list: string, course: string): Promise<Data> {
  const root = `https://nptel.ac.in/courses/${course}`;
  const links = [
    ...(await nptelPage(root)).matchAll(
      /<a class="lec" href="[^"]*\/lesson\/(\d+)">.*?<span>([^<]+)<\/span>/g,
    ),
  ];
  if (!links.length) throw new Error(`${root} lists no lessons`);

  const video = async ([, lesson, name]: RegExpExecArray) => {
    const html = await nptelPage(`${root}/lesson/${lesson}`);
    const id = /\/vi\/([\w-]{11})\//.exec(html)?.[1];
    if (!id) throw new Error(`lesson ${lesson} has no video`);

    return {
      id,
      title: tidy(decode(name!).replace(/^Lecture\s*-?\s*\d+\s*:\s*/, "")),
      url: `https://www.youtube.com/watch?v=${id}`,
    };
  };

  const videos: Awaited<ReturnType<typeof video>>[] = [];
  for (let i = 0; i < links.length; i += 8)
    videos.push(...(await Promise.all(links.slice(i, i + 8).map(video))));

  const durations = await durationsOf(list, videos);

  return {
    host: "nptel",
    channel: "NPTEL",
    lessons: videos
      .filter((v) => durations.has(v.id))
      .map(({ id, title }) => ({ id, title, duration: durations.get(id)! })),
  };
}
