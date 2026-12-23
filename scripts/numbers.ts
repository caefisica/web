// Recalculates worked numbers of the notes and fails when the text disagrees.
// An entry quotes the text with the number in double brackets. The calculation
// must round to the digits that the text shows.
import { nuclear } from "./numbers/nuclear";
import { optics } from "./numbers/optics";
import { solidState } from "./numbers/solid-state";

export interface Entry {
  text: string;
  value: number;
  // Relative margin for a number the text gives as "about".
  about?: number;
}
export type Chapters = Record<string, Entry[]>;

const MARK = /\[\[(.+?)\]\]/;
const collapse = (text: string) => text.replace(/\s+/g, " ");

// Reads 1.5, -7.78, 26 000, 2.4\times 10^{-14}, 3.8\times10^{-5} and 10^{28}.
function parse(shown: string): { value: number; margin: number } {
  const match = collapse(shown)
    .replace(/(\d) (?=\d{3})/g, "$1")
    .match(/^(-?[\d.]+)??(?:(?:\\times ?)?10\^\{?(-?\d+)\}?)?$/);
  if (!match || (!match[1] && !match[2]))
    throw new Error(`Cannot read the number "${shown}".`);
  const digits = match[1] ?? "1";
  const scale = 10 ** Number(match[2] ?? 0);
  const decimals = digits.split(".")[1]?.length ?? 0;
  return {
    value: Number(digits) * scale,
    margin: 0.5 * 10 ** -decimals * scale,
  };
}

const problems: string[] = [];
let count = 0;
for (const [folder, chapters] of Object.entries({
  "content/apuntes/estado-sólido": solidState,
  "content/apuntes/física-nuclear": nuclear,
  "content/apuntes/óptica": optics,
})) {
  for (const [chapter, entries] of Object.entries(chapters)) {
    const page = collapse(
      await Bun.file(`${folder}/${chapter}/index.md`).text(),
    );
    for (const { text, value, about } of entries) {
      count++;
      const quote = collapse(text);
      const shown = quote.match(MARK)?.[1];
      if (!shown) throw new Error(`No [[number]] in "${text}".`);
      const times = page.split(quote.replace(MARK, "$1")).length - 1;
      if (times !== 1) {
        problems.push(`${chapter}: found ${times} times, not once: ${quote}`);
        continue;
      }
      const printed = parse(shown);
      const margin = about ? about * Math.abs(printed.value) : printed.margin;
      if (!(Math.abs(value - printed.value) <= margin * (1 + 1e-9)))
        problems.push(
          `${chapter}: the calculation gives ${value.toPrecision(4)}: ${quote}`,
        );
    }
  }
}

if (problems.length) {
  console.error(problems.join("\n"));
  console.error(`${problems.length} of ${count} numbers need a look.`);
  process.exit(1);
}
console.log(`The ${count} worked numbers match their calculations.`);
