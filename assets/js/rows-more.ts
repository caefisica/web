// Shortens long lists to their first items and a button that shows the rest.
// Without this script every item shows. A list inside an article keeps five
// rows and a group on an index keeps fifteen. list-filter.ts cuts the lists it filters.
const cuts = [
  { lists: ".story-body .rows", items: ":scope > li", keep: 5, min: 8 },
  {
    lists: ".band .rows:not(.story-body .rows, .filtered .rows)",
    items: ":scope > li",
    keep: 15,
    min: 16,
  },
  { lists: ".playlists", items: ":scope > li", keep: 6, min: 8 },
];

const reveals: ((target: Element) => void)[] = [];

function cut(list: HTMLElement, items: string, keep: number, min: number) {
  const all = [...list.querySelectorAll<HTMLElement>(items)];
  if (all.length < min) return;
  const rest = all.slice(keep);
  for (const item of rest) item.hidden = true;
  const button = document.createElement("button");
  button.type = "button";
  button.className = "rows-more";
  button.textContent = `Mostrar ${rest.length} más`;
  const reveal = () => {
    for (const item of rest) item.hidden = false;
    button.remove();
  };
  button.addEventListener("click", () => {
    reveal();
    rest[0]?.querySelector<HTMLElement>("a")?.focus();
  });
  reveals.push((target) => {
    if (rest.some((item) => item.contains(target))) reveal();
  });
  list.after(button);
}

for (const { lists, items, keep, min } of cuts)
  for (const list of document.querySelectorAll<HTMLElement>(lists))
    cut(list, items, keep, min);

// The address follows the open view, so a copied link opens the same one.
const tabs = document.querySelectorAll<HTMLInputElement>(
  '.views input[name="vista"]',
);
for (const tab of tabs)
  tab.addEventListener("change", () =>
    history.replaceState(history.state, "", `#${tab.value}`),
  );

// A link to an item the cut hid shows that item, and one to a view, such as /oportunidades/#calendario,
// opens it.
const follow = () => {
  const id = decodeURIComponent(location.hash.slice(1));
  for (const tab of tabs) if (tab.value === id) tab.checked = true;
  const target = id && document.getElementById(id);
  if (!target) return;
  for (const reveal of reveals) reveal(target);
  target.scrollIntoView({ block: "start" });
};
addEventListener("hashchange", follow);
follow();
