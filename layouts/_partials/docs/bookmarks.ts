function topic(path: string) {
  return path.replace(/\/$/, "").replace(/\/\d+-([^/]+)$/, "/$1");
}

export function matchingChapter(path: string, chapters: string[]) {
  if (!path.startsWith("/apuntes/")) return;

  const wanted = topic(path);
  const matches = chapters.filter((chapter) => topic(chapter) === wanted);
  if (matches.length === 1) return matches[0];
}
