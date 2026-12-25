// The letters to fill in (letter.html). A blank fills every blank of its name on the page, and each letter leaves as Word, as PDF through the browser's print dialog, or as text to paste.
import { docxOf } from "./letter-docx";
import type { Letter, Paragraph, Part, Run } from "./letter-model";
import { printLetter } from "./letter-print";

type Blank = HTMLInputElement | HTMLTextAreaElement;

const DOCX_TYPE =
  "application/vnd.openxmlformats-officedocument.wordprocessingml.document";

const isBlank = (node: Node): node is Blank =>
  node instanceof HTMLInputElement || node instanceof HTMLTextAreaElement;

const blanksOf = (root: ParentNode, name: string): Blank[] =>
  [...root.querySelectorAll<Blank>("input, textarea")].filter(
    (blank) => blank.name === name,
  );

function runOf(node: Node): Run {
  if (!isBlank(node)) return { text: node.textContent ?? "", blank: false };

  const value = node.value.trim();
  return { text: value || `[${node.placeholder}]`, blank: value === "" };
}

const paragraphsOf = (letter: HTMLElement): Paragraph[] =>
  [...letter.querySelectorAll<HTMLElement>("[data-part]")].map((element) => ({
    part: element.dataset.part as Part,
    runs: [...element.childNodes].map(runOf),
  }));

/** The subject without the blanks nobody filled: the name of the file. */
function titleOf(paragraphs: Paragraph[]): string {
  const subject = paragraphs.find(({ part }) => part === "subject")!;
  return subject.runs
    .filter(({ blank }) => !blank)
    .map(({ text }) => text)
    .join("")
    .replace("Asunto:", "")
    .replace(/[\\/:*?"<>|\s]+/g, " ")
    .trim()
    .slice(0, 90);
}

function read(element: HTMLElement): Letter {
  const paragraphs = paragraphsOf(element);

  return {
    title: titleOf(paragraphs) || "Solicitud",
    paragraphs,
    signers: "signers" in element.dataset,
  };
}

/** The lines of the address and of the signature go together; the rest is a paragraph each. */
const textOf = ({ paragraphs }: Letter): string =>
  paragraphs
    .map(({ part, runs }, i) => {
      const isNextLine =
        (part === "to" || part === "sign") && paragraphs[i - 1]?.part === part;
      const separator = isNextLine ? "\n" : "\n\n";
      return (i === 0 ? "" : separator) + runs.map(({ text }) => text).join("");
    })
    .join("");

function downloadWord(letter: Letter): void {
  const file = new Blob([docxOf(letter) as BlobPart], { type: DOCX_TYPE });
  const link = document.createElement("a");
  link.href = URL.createObjectURL(file);
  link.download = `${letter.title}.docx`;
  link.click();

  // Safari reads the file after the click returns.
  setTimeout(() => URL.revokeObjectURL(link.href), 60_000);
}

const letters = [...document.querySelectorAll<HTMLElement>(".letter")];

function refreshCopies(): void {
  for (const letter of letters) {
    letter.querySelector<HTMLElement>(
      "[data-clipboard-text]",
    )!.dataset.clipboardText = textOf(read(letter));
  }
}

function fill(name: string, value: string, source?: Blank): void {
  for (const blank of letters.flatMap((letter) => blanksOf(letter, name))) {
    if (blank !== source) blank.value = value;
  }
}

function startToday(): void {
  const isWritten = letters
    .flatMap((letter) => blanksOf(letter, "fecha"))
    .some(({ value }) => value !== "");
  if (isWritten) return;

  fill("fecha", new Date().toLocaleDateString("es-PE", { dateStyle: "long" }));
}

function listen(letter: HTMLElement): void {
  letter.addEventListener("input", ({ target }) => {
    if (!(target instanceof Node) || !isBlank(target)) return;
    fill(target.name, target.value, target);
    refreshCopies();
  });

  letter
    .querySelector('[data-letter="word"]')!
    .addEventListener("click", () => downloadWord(read(letter)));
  letter
    .querySelector('[data-letter="pdf"]')!
    .addEventListener("click", () => printLetter(read(letter)));

  letter.querySelector(".letter-actions")!.removeAttribute("hidden");
}

letters.forEach(listen);
startToday();
// A page the browser restores keeps what the blanks held.
refreshCopies();
