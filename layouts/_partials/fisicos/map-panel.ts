// The panel beside the map of /fisicos/: the people of the places picked, or
// one person and the path the globe draws; see docs/physicists.md.
import type { Globe, Place } from "../ui/globe";
import { avatar, type Person as Found } from "./people-search";

/** A person, with the mapped places of their path (degrees first, then work) for the globe. */
export interface Person extends Found {
  works: number | null;
  cited: number | null;
  path: string[];
}

interface Way {
  label: string;
  go: () => void;
}

export interface Panel {
  pick(places: Place[]): void;
  show(person: Person, back?: Way): void;
}

type Icon = (name: string) => Node;

function el<K extends keyof HTMLElementTagNameMap>(
  tag: K,
  className: string,
  ...children: (Node | string)[]
): HTMLElementTagNameMap[K] {
  const node = document.createElement(tag);
  if (className) node.className = className;
  node.append(...children);
  return node;
}

/** As Hugo's lang.FormatNumber on the profile, which groups every thousand with a point: 1.234 and 26.040. */
function count(n: number): string {
  return String(n).replace(/\B(?=(\d{3})+(?!\d))/g, ".");
}

// The people of a place are on its own page, so the panel reads them from there.
async function peopleOf(place: Place): Promise<Element> {
  const response = await fetch(place.url);
  if (!response.ok) throw new Error(`${place.url}: ${response.status}`);
  const page = new DOMParser().parseFromString(
    await response.text(),
    "text/html",
  );

  const groups = page.querySelector(".map-groups");
  if (!groups) throw new Error(`${place.url}: no people`);
  return document.adoptNode(groups);
}

function placeSection(place: Place): HTMLElement {
  const link = el("a", "", place.name);
  link.href = place.url;
  const people = el("p", "text-muted", "Cargando…");

  peopleOf(place)
    .then((groups) => people.replaceWith(groups))
    .catch((error: unknown) => {
      console.error(error);
      people.textContent = "No se pudo cargar la lista. Está en su página.";
    });

  const heading = el("h2", "", link, el("span", "map-where", place.country));
  return el("section", "map-place", heading, people);
}

function factsOf(person: Person): HTMLElement {
  const facts: [label: string, value: string][] = [["Grado", person.degree]];
  if (person.area) facts.push(["Área", person.area]);
  if (person.works) {
    const cited = count(person.cited ?? 0);
    facts.push(["Obra", `${count(person.works)} trabajos · ${cited} citas`]);
  }

  const rows = facts.map(([label, value]) =>
    el("div", "", el("dt", "", label), el("dd", "", value)),
  );
  return el("dl", "map-facts", ...rows);
}

function stopsOf(person: Person): HTMLElement {
  const stops = person.stops.map((stop) => {
    const item = el("li", "", el("span", "map-stop-name", stop.name));
    if (stop.note) item.append(el("span", "map-stop-note", stop.note));
    return item;
  });
  return el("ol", "map-stops", ...stops);
}

function personSection(person: Person): HTMLElement {
  const heading = el("div", "", el("h2", "", person.name));
  if (person.role) heading.append(el("p", "map-where", person.role));

  return el(
    "section",
    "map-person",
    el("header", "map-person-head", avatar(person, 40), heading),
    factsOf(person),
    el("h3", "map-label", "Ruta"),
    stopsOf(person),
  );
}

function backButton(back: Way, icon: Icon): HTMLElement {
  const button = el("button", "map-back", icon("chevron-left"), back.label);
  button.type = "button";
  button.addEventListener("click", back.go);
  return button;
}

function profileLink(person: Person, icon: Icon): HTMLElement {
  const link = el("a", "btn", "Ver perfil", icon("chevron-right"));
  link.href = person.url;
  return link;
}

function personAt(target: EventTarget | null): string | undefined {
  return (target as Element).closest<HTMLElement>("[data-person]")?.dataset
    .person;
}

export function startPanel(
  root: HTMLElement,
  people: Map<string, Person>,
  globe: () => Globe | undefined,
): Panel {
  const box = root.querySelector<HTMLElement>(".map-panel")!;
  const body = box.querySelector<HTMLElement>(".map-panel-body")!;
  const footer = box.querySelector<HTMLElement>(".map-panel-foot")!;
  const icons = box.querySelector<HTMLTemplateElement>(".map-icons")!.content;
  const icon: Icon = (name) =>
    icons.querySelector(`[data-icon="${name}"] svg`)!.cloneNode(true);
  let picked: Place[] = [];

  function fill(nodes: Node[], foot?: Node) {
    body.replaceChildren(...nodes);
    footer.replaceChildren(...(foot ? [foot] : []));
    footer.hidden = !foot;
  }

  function open(nodes: Node[], foot?: Node) {
    fill(nodes, foot);
    box.hidden = false;
    body.scrollTop = 0;
  }

  function close() {
    box.hidden = true;
    fill([]);
    globe()?.select([]);
    if (/^#(ruta|lugar)-/.test(location.hash))
      history.replaceState(null, "", location.pathname + location.search);
  }

  function show(person: Person, back?: Way) {
    const section = personSection(person);
    const nodes = back ? [backButton(back, icon), section] : [section];
    open(nodes, profileLink(person, icon));
    globe()?.follow(person);
  }

  function pick(places: Place[]) {
    picked = places;
    open(places.map(placeSection));
    globe()?.select(places.map((place) => place.id));
  }

  // A name in a place's list opens that person here, with a way back to the
  // place; a modified click still follows the link to the profile.
  function openPerson(event: MouseEvent) {
    if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey)
      return;
    const link = (event.target as Element).closest("[data-person] .card-link");
    const person = link && people.get(personAt(link) ?? "");
    if (!person) return;

    event.preventDefault();
    const places = picked;
    const label = places.length === 1 ? places[0].short : "Instituciones";
    show(person, { label, go: () => pick(places) });
  }

  // A row brings its person's path to the front while it has the pointer or focus.
  const highlight = (event: Event) =>
    globe()?.highlight(personAt(event.target));
  body.addEventListener("pointerover", highlight);
  body.addEventListener("focusin", highlight);
  body.addEventListener("pointerleave", () => globe()?.highlight(undefined));
  body.addEventListener("click", openPerson);

  box.querySelector(".map-panel-close")!.addEventListener("click", close);
  root.addEventListener("keydown", (event) => {
    if (event.key === "Escape" && !box.hidden) close();
  });

  return { pick, show };
}
