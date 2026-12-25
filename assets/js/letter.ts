// The letters to copy (letter.html). A blank fills every blank of its name on
// the page, and each button holds the text of its letter as it now reads.
type Blank = HTMLInputElement | HTMLTextAreaElement;

const letters = [...document.querySelectorAll<HTMLElement>(".letter")];

const isBlank = (node: Node): node is Blank =>
  node instanceof HTMLInputElement || node instanceof HTMLTextAreaElement;

const blanksOf = (root: ParentNode) =>
  root.querySelectorAll<Blank>("input, textarea");

const written = (node: Node): string =>
  isBlank(node)
    ? node.value.trim() || `[${node.placeholder}]`
    : (node.textContent ?? "");

const textOf = (letter: HTMLElement): string =>
  [...letter.querySelectorAll(".letter-body p")]
    .map((paragraph) => [...paragraph.childNodes].map(written).join(""))
    .join("\n\n");

function refresh(): void {
  for (const letter of letters) {
    letter.querySelector<HTMLElement>(
      "[data-clipboard-text]",
    )!.dataset.clipboardText = textOf(letter);
  }
}

for (const letter of letters) {
  letter.addEventListener("input", ({ target }) => {
    if (!(target instanceof Node) || !isBlank(target)) return;
    for (const blank of blanksOf(document.querySelector("main")!)) {
      if (blank !== target && blank.name === target.name) {
        blank.value = target.value;
      }
    }
    refresh();
  });
}

// A page the browser restores keeps what the blanks held.
refresh();
