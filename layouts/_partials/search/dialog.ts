import { loadPagefind, type Result } from "./pagefind";
import { find, type Answer } from "./query";
import { report, settle } from "./report";
import {
  moveSelection,
  selected,
  showFailure,
  showNothing,
  showResults,
  showSuggestions,
} from "./results";

const LIMIT = 10;

const dialog = document.getElementById("search") as HTMLDialogElement | null;
const input = document.getElementById("search-input") as HTMLInputElement;
let revision = 0;

async function search(query: string) {
  const current = ++revision;
  const isCurrent = () => current === revision;
  settle(undefined);
  if (!query) return showSuggestions();

  try {
    const answer = await find(query, isCurrent);
    if (!answer || !isCurrent()) return;

    const first = answer.found.results.slice(0, LIMIT);
    const results = await Promise.all(first.map((result) => result.data()));
    if (isCurrent()) present(query, answer, results);
  } catch {
    if (isCurrent()) showFailure();
  }
}

function present(query: string, answer: Answer, results: Result[]) {
  const { found, shown } = answer;
  const total = found.results.length;
  const isOther = shown !== query;
  settle({
    query,
    results: isOther ? 0 : total,
    shown: isOther ? shown : "",
    relaxed: isOther ? total : 0,
  });
  if (!total) return showNothing(query);

  showResults(results, describe(query, answer));
}

function describe(query: string, { found, shown, how }: Answer): string {
  const total = found.results.length;
  const plain = `${total} ${total === 1 ? "resultado" : "resultados"}`;
  const count = total > LIMIT ? `${LIMIT} de ${plain}` : plain;

  if (how === "corrected") return `¿Quisiste decir «${shown}»? · ${count}`;
  if (how === "relaxed")
    return `Sin resultados para «${query}» · ${count} para «${shown}»`;
  return count;
}

function warmUp() {
  loadPagefind().catch(() => {});
}

function isEditable(target: EventTarget | null): boolean {
  return (
    target instanceof HTMLElement &&
    (target.isContentEditable ||
      /^(input|textarea|select)$/i.test(target.tagName))
  );
}

function open(box: HTMLDialogElement) {
  if (!box.open) {
    warmUp();
    box.showModal();
  }
  input.select();
}

function follow(link: HTMLAnchorElement, event: KeyboardEvent) {
  if (event.metaKey || event.ctrlKey)
    window.open(link.href, "_blank", "noopener");
  else link.click();
}

function listenToButtons(box: HTMLDialogElement) {
  for (const trigger of document.querySelectorAll("[data-search-open]")) {
    trigger.addEventListener("click", () => open(box));
    trigger.addEventListener("pointerenter", warmUp, { once: true });
  }
  for (const close of box.querySelectorAll("[data-search-close]")) {
    close.addEventListener("click", () => box.close());
  }

  // A click on the backdrop lands on the dialog itself. The panel covers every other point of it.
  box.addEventListener("click", (event) => {
    if (event.target === box) box.close();
  });
}

function listenToInput(box: HTMLDialogElement) {
  const keys: Record<string, (event: KeyboardEvent) => void> = {
    ArrowDown: () => moveSelection(1),
    ArrowUp: () => moveSelection(-1),
    Enter: (event) => {
      const link = selected();
      if (link) follow(link, event);
    },
    // A search field spends the first Escape on clearing itself. The footer promises that Escape closes.
    Escape: () => box.close(),
  };

  input.addEventListener("input", () => search(input.value.trim()));
  input.addEventListener("keydown", (event) => {
    const act = keys[event.key];
    if (!act) return;
    event.preventDefault();
    act(event);
  });
}

function listenToShortcuts(box: HTMLDialogElement) {
  const isMac = /mac|iphone|ipad/i.test(navigator.platform);
  for (const key of document.querySelectorAll("[data-kbd-mod]")) {
    key.textContent = isMac ? "⌘" : "Ctrl";
  }

  document.addEventListener("keydown", (event) => {
    const hasModifier = event.metaKey || event.ctrlKey;
    const isShortcut = event.key.toLowerCase() === "k" && hasModifier;
    const isSlash =
      event.key === "/" && !hasModifier && !isEditable(event.target);
    if (!isShortcut && !isSlash) return;

    event.preventDefault();
    open(box);
  });
}

if (dialog) {
  listenToButtons(dialog);
  listenToInput(dialog);
  listenToShortcuts(dialog);
  dialog.addEventListener("close", report);
}
