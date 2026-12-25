import type { Data } from "./data";
import { decode, tidy } from "./text";
import { durationsOf } from "./yt-dlp";

interface DriveFile {
  id: string;
  name: string;
  path: string[];
}

// Drive's public folder view lists a shared folder without an API key: one entry per file or
// subfolder, each with its id, name and a type icon.
async function driveFolder(id: string, path: string[]): Promise<DriveFile[]> {
  const response = await fetch(
    `https://drive.google.com/embeddedfolderview?id=${id}`,
  );
  if (!response.ok) throw new Error(`Drive folder ${id}: ${response.status}`);

  const html = await response.text();
  const files: DriveFile[] = [];

  for (const entry of html
    .split('<div class="flip-entry" id="entry-')
    .slice(1)) {
    const entryId = entry.slice(0, entry.indexOf('"'));
    const name = decode(/flip-entry-title">([^<]*)/.exec(entry)?.[1] ?? "");

    if (entry.includes("/drive/folders/")) {
      files.push(...(await driveFolder(entryId, [...path, name])));
    } else if (entry.includes("/type/video/")) {
      files.push({ id: entryId, name, path });
    }
  }

  return files;
}

// A lecturer numbers folders and files ("2 - Dinámica", "Clase 10, …") and Drive sorts names
// as text, so they sort by their numbers. The numbers then go: the list numbers its lessons.
const order = new Intl.Collator("es", { numeric: true }).compare;
const drop = {
  folderNumber: /^\d+\s*-\s*/,
  lessonNumber: /^clase\s*\d+\s*[,;:.-]?\s*/i,
  extension: /\.\w{2,4}$/,
  encoding: /\s*\(\d+p_[^)]*\)/,
};

function lessonTitle(name: string): string {
  return tidy(
    name
      .replace(drop.extension, "")
      .replace(drop.encoding, "")
      .replace(drop.lessonNumber, "")
      // Windows file names cannot hold a colon, so lecturers write "_ " for one.
      .replace(/_ /g, ": ")
      .replace(/\.+$/, ""),
  );
}

// A folder's own names may carry no order at all, so playlists.yaml can list its top-level
// folders in teaching order. A folder it does not name goes after those it names.
function inTeachingOrder(sections: string[]) {
  const rank = (name: string) => {
    const i = sections.indexOf(name);
    return i < 0 ? sections.length : i;
  };

  return (a: DriveFile, b: DriveFile): number => {
    const x = [...a.path, a.name];
    const y = [...b.path, b.name];

    if (a.path.length && b.path.length) {
      const step = rank(x[0]!) - rank(y[0]!);
      if (step) return step;
    }

    for (let i = 0; i < Math.min(x.length, y.length); i++) {
      const step = order(x[i]!, y[i]!);
      if (step) return step;
    }
    return x.length - y.length;
  };
}

export async function drive(folder: string, sections: string[]): Promise<Data> {
  const files = await driveFolder(folder, []);
  files.sort(inTeachingOrder(sections));

  const durations = await durationsOf(
    folder,
    files.map(({ id }) => ({
      id,
      url: `https://drive.google.com/file/d/${id}/view`,
    })),
  );

  return {
    host: "drive",
    lessons: files
      .filter((f) => durations.has(f.id))
      .map((f) => ({
        id: f.id,
        title: lessonTitle(f.name),
        duration: durations.get(f.id)!,
        section:
          f.path
            .map((p) => tidy(p.replace(drop.folderNumber, "")))
            .join(" · ") || undefined,
      })),
  };
}
