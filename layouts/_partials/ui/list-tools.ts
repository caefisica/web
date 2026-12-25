// Filters a page of grouped rows by the words typed and the menu's choice. A row
// stays when its text holds every word, ignoring case and accents, and its
// data attribute named like the menu holds the choice. A group with no row left hides, with its jump link,
// and its count recounts what stays. The address keeps the filter, so
// /tesis/?area=materia opens that list.
//
// A list with data-keep shows only that many rows until someone filters it or
// asks for the rest.
import { fold } from "../search/fold";

const root = document.querySelector<HTMLElement>(".filtered");
const input = root?.querySelector<HTMLInputElement>(".list-filter");
const menu = root?.querySelector<HTMLSelectElement>(".list-menu");
// The menu's name is its parameter in the address and the data attribute it reads.
const key = menu?.name ?? "";

function readAddress(): void {
  const params = new URLSearchParams(location.search);
  input!.value = params.get("q") ?? "";

  const wanted = params.get(key);
  const known = [...(menu?.options ?? [])].some((o) => o.value === wanted);
  if (menu && wanted && known) menu.value = wanted;
}

function saveInAddress(): void {
  const url = new URL(location.href);
  const values: Record<string, string> = { q: input!.value.trim() };
  if (menu) values[key] = menu.value;

  for (const [name, value] of Object.entries(values)) {
    if (value) url.searchParams.set(name, value);
    else url.searchParams.delete(name);
  }

  history.replaceState(history.state, "", url);
}

if (root && input) {
  const groups = [...root.querySelectorAll<HTMLElement>(".section-group")].map(
    (section) => ({
      section,
      count: section.querySelector<HTMLElement>(".count"),
      link: root.querySelector<HTMLElement>(
        `.list-jump a[href="#${section.id}"]`,
      ),
      rows: [...section.querySelectorAll<HTMLElement>(".rows > li")].map(
        (row) => ({
          row,
          text: fold(row.textContent ?? ""),
          choices: (row.dataset[key] ?? "").split(" "),
        }),
      ),
    }),
  );
  const empty = root.querySelector<HTMLElement>(".list-empty");
  const total = groups.reduce((sum, group) => sum + group.rows.length, 0);

  let keep = Number(root.dataset.keep) || Infinity;
  const more = document.createElement("button");
  more.type = "button";
  more.className = "rows-more";
  more.textContent = `Mostrar ${total - keep} más`;

  function apply(): void {
    const words = fold(input!.value).split(/\s+/).filter(Boolean);
    const wanted = menu?.value ?? "";
    const filtering = words.length > 0 || wanted !== "";
    const limit = filtering ? Infinity : keep;

    let found = 0;
    for (const group of groups) {
      const before = found;

      for (const { row, text, choices } of group.rows) {
        const match =
          (!wanted || choices.includes(wanted)) &&
          words.every((word) => text.includes(word));
        row.hidden = !match || found >= limit;
        if (match) found++;
      }

      const matches = found - before;
      group.section.hidden = matches === 0 || before >= limit;
      if (group.link) group.link.hidden = matches === 0;
      if (group.count) {
        const { singular, plural } = group.count.dataset;
        group.count.textContent = `${matches} ${matches === 1 ? singular : plural}`;
      }
    }

    if (empty) empty.hidden = found > 0;
    more.hidden = found <= limit;
  }

  function showAll(): void {
    keep = Infinity;
    apply();
  }

  // A link to a group the cut hid, such as a year of /tesis/, shows it.
  function showLinkedGroup(): void {
    const id = decodeURIComponent(location.hash.slice(1));
    const target = id && document.getElementById(id);
    if (!target || !target.closest("[hidden]")) return;
    showAll();
    target.scrollIntoView({ block: "start" });
  }

  function onFilter(): void {
    apply();
    saveInAddress();
  }

  input.hidden = false;
  input.addEventListener("input", onFilter);
  if (menu) {
    menu.hidden = false;
    menu.addEventListener("change", onFilter);
  }

  more.addEventListener("click", () => {
    const next = root.querySelector<HTMLElement>("li[hidden]");
    showAll();
    next?.querySelector<HTMLElement>("a")?.focus();
  });
  root.append(more);

  readAddress();
  apply();
  addEventListener("hashchange", showLinkedGroup);
  showLinkedGroup();
}
