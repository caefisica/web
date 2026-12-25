// Prints one letter alone, on a sheet that only paper shows (letter-print.css). The browser saves it as PDF. A blank nobody filled prints as a line to write on by hand.
import {
  signerColumns,
  signerRows,
  signersTitle,
  type Letter,
  type Paragraph,
  type Run,
} from "./letter-model";

const BLANK_LINES = 4;

function element<K extends keyof HTMLElementTagNameMap>(
  tag: K,
  className: string,
  ...children: (Node | string)[]
): HTMLElementTagNameMap[K] {
  const node = document.createElement(tag);
  if (className) node.className = className;
  node.append(...children);
  return node;
}

const written = ({ text, blank }: Run): Node | string =>
  blank ? element("span", "sheet-blank") : text;

const linesToWriteOn = (): Node[] =>
  Array.from({ length: BLANK_LINES }, () => element("span", "sheet-line"));

/** A blank that is a whole paragraph asks for an explanation, or for the name under the signature. */
function contentsOf({ part, runs }: Paragraph): (Node | string)[] {
  const isAllBlank = runs.length === 1 && runs[0]!.blank;

  if (isAllBlank && part === "body") return linesToWriteOn();
  if (isAllBlank && part === "sign") return ["Nombre ", ...runs.map(written)];
  return runs.map(written);
}

function paragraph(value: Paragraph): HTMLElement {
  const node = element("p", "", ...contentsOf(value));
  node.dataset.part = value.part;
  return node;
}

function signersTable(): HTMLTableElement {
  const head = element(
    "tr",
    "",
    ...signerColumns.map((title) => element("th", "", title)),
  );
  const rows = Array.from({ length: signerRows }, (_, i) =>
    element(
      "tr",
      "",
      ...signerColumns.map((_, column) =>
        element("td", "", column === 0 ? String(i + 1) : ""),
      ),
    ),
  );

  return element(
    "table",
    "sheet-signers",
    element("thead", "", head),
    element("tbody", "", ...rows),
  );
}

function sheetOf({ paragraphs, signers }: Letter): HTMLElement {
  const sheet = element("div", "sheet", ...paragraphs.map(paragraph));
  if (!signers) return sheet;

  const subject = paragraphs.filter(({ part }) => part === "subject");
  sheet.append(
    element("p", "sheet-signers-title", signersTitle),
    ...subject.map(paragraph),
    signersTable(),
  );
  return sheet;
}

export function printLetter(letter: Letter): void {
  const sheet = sheetOf(letter);
  const pageTitle = document.title;

  // The browser names the PDF after the title of the page.
  document.title = letter.title;
  document.body.append(sheet);
  addEventListener(
    "afterprint",
    () => {
      sheet.remove();
      document.title = pageTitle;
    },
    { once: true },
  );

  window.print();
}
