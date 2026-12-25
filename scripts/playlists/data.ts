// What the site keeps of a list of videos, in data/playlists/.

import { join } from "node:path";

export const DATA_DIR = "data/playlists";

export interface Lesson {
  id: string;
  title: string;
  duration: number;
  section?: string;
}

export interface Data {
  host: "youtube" | "drive" | "nptel";
  title?: string;
  channel?: string;
  description?: string;
  updated?: string;
  lessons: Lesson[];
}

export const dataFile = (list: string) => join(DATA_DIR, `${list}.json`);
