// The search box of /fisicos/. It looks in the people the map already carries:
// their name, area, current post and every place of their path. A place or an
// area works as well as a name, so "ictp" finds everyone who was there.
import { fold } from "../search/fold";

export interface Person {
  slug: string;
  name: string;
  initials: string;
  image: string;
  role: string;
  area: string | null;
  degree: string;
  stops: { name: string; note: string }[];
  url: string;
}

const SHOWN = 12;

function searchText(person: Person): string {
  const places = person.stops.map((stop) => stop.name);
  return fold(
    [person.name, person.area ?? "", person.role, ...places].join(" "),
  );
}

export function avatar(person: Person, size: number): HTMLElement {
  if (person.image) {
    const image = document.createElement("img");
    image.className = "avatar";
    image.src = person.image;
    image.width = image.height = size;
    image.alt = "";
    return image;
  }

  const initials = document.createElement("span");
  initials.className = "avatar avatar-initial";
  initials.textContent = person.initials;
  initials.style.setProperty("--avatar-size", `${size}px`);
  initials.setAttribute("aria-hidden", "true");
  return initials;
}

function row(person: Person): HTMLElement {
  const link = document.createElement("a");
  link.className = "card-link";
  link.href = person.url;
  link.textContent = person.name;

  const note = document.createElement("p");
  note.textContent = person.role || person.degree;

  const main = document.createElement("div");
  main.className = "row-main";
  main.append(link, note);

  const item = document.createElement("li");
  item.className = "group";
  item.append(avatar(person, 32), main);

  if (person.area) {
    const area = document.createElement("span");
    area.className = "row-meta max-md:hidden";
    area.textContent = person.area;
    item.append(area);
  }
  return item;
}

export function startSearch(root: HTMLElement, people: Person[]): void {
  const input = root.querySelector<HTMLInputElement>(".list-filter")!;
  const status = root.querySelector<HTMLElement>(".people-status")!;
  const results = root.querySelector<HTMLElement>(".rows")!;
  const entries = people.map((person) => ({
    person,
    name: fold(person.name),
    text: searchText(person),
  }));

  function find(words: string[]): Person[] {
    const matches = entries.filter(({ text }) =>
      words.every((word) => text.includes(word)),
    );
    // People whose name matches come before those who match by place or area.
    const byName = matches.filter(({ name }) =>
      words.every((word) => name.includes(word)),
    );
    const others = matches.filter((entry) => !byName.includes(entry));
    return [...byName, ...others].map(({ person }) => person);
  }

  function describe(found: number): string {
    if (found === 0) return "Nadie coincide.";
    if (found === 1) return "1 persona";
    if (found <= SHOWN) return `${found} personas`;
    return `${found} personas; se ven las primeras ${SHOWN}. Escribe más para acotar.`;
  }

  function update(): void {
    const words = fold(input.value).split(/\s+/).filter(Boolean);
    const found = words.length > 0 ? find(words) : [];

    results.replaceChildren(...found.slice(0, SHOWN).map(row));
    status.textContent = words.length > 0 ? describe(found.length) : "";
  }

  // The box is there before the people are, so what the reader typed stays.
  input.value ||= new URLSearchParams(location.search).get("q") ?? "";
  input.addEventListener("input", update);
  update();
}
