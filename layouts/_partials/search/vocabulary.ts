// The words of the site, and the one closest to a word typed wrong.
import { fold } from "./fold";

type Word = { word: string; folded: string };

let vocabulary: Promise<Word[]> | undefined;

/** A failed load is forgotten, so the next search tries again. */
export function loadVocabulary(): Promise<Word[]> {
  vocabulary ??= fetch("/search-words.json")
    .then((response) => response.json())
    .then((words: string[]) =>
      words.map((word) => ({ word, folded: fold(word) })),
    )
    .catch((error: unknown) => {
      vocabulary = undefined;
      throw error;
    });
  return vocabulary;
}

export async function startsWord(folded: string): Promise<boolean> {
  const words = await loadVocabulary();
  return words.some((word) => word.folded.startsWith(folded));
}

export async function closestWord(typed: string): Promise<string | undefined> {
  const folded = fold(typed);
  let best: string | undefined;
  let least = folded.length <= 5 ? 2 : 3;

  for (const { word, folded: other } of await loadVocabulary()) {
    const d = distance(folded, other, least - 1);
    if (d > 0 && d < least) {
      best = word;
      least = d;
    }
  }
  return best;
}

/** How many letters to add, drop, change or swap to get from a to b. Returns max + 1 once it must exceed max. */
function distance(a: string, b: string, max: number): number {
  if (Math.abs(a.length - b.length) > max) return max + 1;
  let before: number[] = [];
  let previous = Array.from({ length: b.length + 1 }, (_, j) => j);

  for (let i = 1; i <= a.length; i++) {
    const row = [i];
    for (let j = 1; j <= b.length; j++) {
      let d = Math.min(
        previous[j] + 1,
        row[j - 1] + 1,
        previous[j - 1] + (a[i - 1] === b[j - 1] ? 0 : 1),
      );
      if (i > 1 && j > 1 && a[i - 1] === b[j - 2] && a[i - 2] === b[j - 1])
        d = Math.min(d, before[j - 2] + 1);
      row.push(d);
    }

    if (Math.min(...row) > max) return max + 1;
    before = previous;
    previous = row;
  }
  return previous[b.length];
}
