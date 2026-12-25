// The list under the search box: suggestions, results or a message, and which
// one is selected.
import type { Result } from "./pagefind";

const input = document.getElementById("search-input") as HTMLInputElement;
const list = document.getElementById("search-results") as HTMLElement;
const label = document.getElementById("search-label") as HTMLElement;
const status = document.getElementById("search-status") as HTMLElement;
const suggestions = list ? [...list.children] : [];
const enterIcon = list?.querySelector("svg")?.outerHTML ?? "";

const entities: Record<string, string> = {
  "&": "&amp;",
  "<": "&lt;",
  ">": "&gt;",
  '"': "&quot;",
};

function escape(text: string): string {
  return text.replace(/[&<>"]/g, (c) => entities[c]);
}

function setHeading(heading: string, announce: string) {
  label.textContent = heading;
  label.hidden = !heading;
  status.textContent = announce;
}

function setMessage(html: string, announce: string) {
  list.innerHTML = `<p class="search-empty">${html}</p>`;
  select(undefined);
  setHeading("", announce);
}

export function showSuggestions() {
  list.replaceChildren(...suggestions);
  setHeading("Sugerencias", "");
  select(undefined);
}

export function showFailure() {
  setMessage(
    "La búsqueda no está disponible. Revisa tu conexión y vuelve a intentarlo.",
    "La búsqueda no está disponible.",
  );
}

export function showNothing(query: string) {
  setMessage(
    `Sin resultados para <strong>«${escape(query)}»</strong>.<br>Prueba con el nombre o el código del curso.`,
    `Sin resultados para ${query}.`,
  );
}

export function showResults(results: Result[], heading: string) {
  list.innerHTML = results.map(render).join("");
  setHeading(heading, heading);
  select(options()[0]);
}

function render(result: Result, index: number): string {
  const trail = result.meta.section
    ? `<span class="search-trail">${escape(result.meta.section)}</span>`
    : "";
  // Pagefind escapes the excerpt and wraps each match in <mark>.
  return `<a class="search-option" role="option" id="search-option-${index}" href="${escape(result.url)}" aria-selected="false">${trail}<span class="search-title">${escape(result.meta.title ?? result.url)}</span><span class="search-excerpt">${result.excerpt}</span>${enterIcon}</a>`;
}

function options(): HTMLAnchorElement[] {
  return [...list.querySelectorAll<HTMLAnchorElement>("[role=option]")];
}

export function selected(): HTMLAnchorElement | undefined {
  return options().find((o) => o.getAttribute("aria-selected") === "true");
}

export function select(option: HTMLAnchorElement | undefined) {
  for (const o of options())
    o.setAttribute("aria-selected", String(o === option));

  if (option) {
    option.id ||= `search-option-${options().indexOf(option)}`;
    input.setAttribute("aria-activedescendant", option.id);
    option.scrollIntoView({ block: "nearest" });
  } else {
    input.removeAttribute("aria-activedescendant");
  }
}

export function moveSelection(step: 1 | -1) {
  const all = options();
  if (!all.length) return;
  const at = all.findIndex((o) => o === selected());
  // With nothing selected, up goes to the last one.
  const from = at < 0 && step < 0 ? 0 : at;
  select(all[(from + step + all.length) % all.length]);
}

list?.addEventListener("pointermove", (event) => {
  const option = (event.target as Element).closest<HTMLAnchorElement>(
    "[role=option]",
  );
  if (option && option !== selected()) select(option);
});
