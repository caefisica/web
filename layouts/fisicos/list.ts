import params from "@params";
import { Globe, loadMasks, type Place } from "../_partials/ui/globe";
import {
  avatar,
  startSearch,
  type Person as Found,
} from "../_partials/fisicos/people-search";

// The map of /fisicos/ and its panel; see docs/en/fisicos.md.

// A person, the mapped places of their path (degrees first, then work) for
// the globe, and every stop of the path with what they did there for the panel.
interface Person extends Found {
  works: number | null;
  cited: number | null;
  path: string[];
}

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

function panel(
  root: HTMLElement,
  byId: Map<string, Place>,
  people: Map<string, Person>,
  globe: () => Globe | undefined,
) {
  const box = root.querySelector<HTMLElement>(".map-panel")!;
  const body = box.querySelector<HTMLElement>(".map-panel-body")!;
  const footer = box.querySelector<HTMLElement>(".map-panel-foot")!;
  const icons = box.querySelector<HTMLTemplateElement>(".map-icons")!.content;
  const icon = (name: string) =>
    icons.querySelector(`[data-icon="${name}"] svg`)!.cloneNode(true);
  // Matches Hugo's lang.FormatNumber on the profile, which groups every
  // thousand with a point: 1.234 and 26.040.
  const count = (n: number) => String(n).replace(/\B(?=(\d{3})+(?!\d))/g, ".");
  const close = () => {
    box.hidden = true;
    body.replaceChildren();
    footer.replaceChildren();
    footer.hidden = true;
    globe()?.select([]);
    if (/^#(ruta|lugar)-/.test(location.hash))
      history.replaceState(null, "", location.pathname + location.search);
  };
  box.querySelector(".map-panel-close")!.addEventListener("click", close);
  root.addEventListener("keydown", (e) => {
    if (e.key === "Escape" && !box.hidden) close();
  });
  // A row brings its person's path to the front while it has the pointer
  // or focus.
  const lit = (e: Event) => {
    const row = (e.target as Element).closest<HTMLElement>("[data-person]");
    globe()?.highlight(row?.dataset.person);
  };
  body.addEventListener("pointerover", lit);
  body.addEventListener("focusin", lit);
  body.addEventListener("pointerleave", () => globe()?.highlight(undefined));
  // A name in a place's list opens that person here, with a way back to the
  // place; a modified click still follows the link to the profile.
  let picked: Place[] = [];
  body.addEventListener("click", (e) => {
    if (e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
    const link = (e.target as Element).closest<HTMLAnchorElement>(
      "[data-person] .card-link",
    );
    const row = link?.closest<HTMLElement>("[data-person]");
    const person = row && people.get(row.dataset.person!);
    if (!person) return;
    e.preventDefault();
    const places = picked;
    const label =
      places.length === 1
        ? (byId.get(places[0].id)?.short ?? "")
        : "Instituciones";
    show(person, { label, go: () => pick(places) });
  });

  const open = (nodes: Node[], foot?: Node) => {
    body.replaceChildren(...nodes);
    footer.replaceChildren(...(foot ? [foot] : []));
    footer.hidden = !foot;
    box.hidden = false;
    body.scrollTop = 0;
  };

  const show = (person: Person, back?: { label: string; go: () => void }) => {
    const nodes: Node[] = [];
    if (back) {
      const button = el("button", "map-back", icon("chevron-left"), back.label);
      button.type = "button";
      button.addEventListener("click", back.go);
      nodes.push(button);
    }
    const heading = el("div", "", el("h2", "", person.name));
    if (person.role) heading.append(el("p", "map-where", person.role));
    const facts = el("dl", "map-facts");
    const fact = (label: string, value: string) =>
      facts.append(el("div", "", el("dt", "", label), el("dd", "", value)));
    fact("Grado", person.degree);
    if (person.area) fact("Área", person.area);
    if (person.works)
      fact(
        "Obra",
        `${count(person.works)} trabajos · ${count(person.cited ?? 0)} citas`,
      );
    const stops = el("ol", "map-stops");
    for (const stop of person.stops) {
      const item = el("li", "", el("span", "map-stop-name", stop.name));
      if (stop.note) item.append(el("span", "map-stop-note", stop.note));
      stops.append(item);
    }
    nodes.push(
      el(
        "section",
        "map-person",
        el("header", "map-person-head", avatar(person, 40), heading),
        facts,
        el("h3", "map-label", "Ruta"),
        stops,
      ),
    );
    const link = el("a", "btn", "Ver perfil", icon("chevron-right"));
    link.href = person.url;
    open(nodes, link);
    globe()?.follow(person);
  };

  const pick = (places: Place[]) => {
    picked = places;
    open(places.map(placeSection));
    globe()?.select(places.map((p) => p.id));
  };

  return { pick, show };
}

async function load(url: string): Promise<Response> {
  const response = await fetch(url);
  if (!response.ok) throw new Error(`${url}: ${response.status}`);
  return response;
}

function start(root: HTMLElement, arriving: Promise<Person[]>): void {
  const places = (JSON.parse(params.places) as Place[]).sort(
    (a, b) => b.n - a.n,
  );
  const byId = new Map(places.map((p) => [p.id, p]));
  const bySlug = new Map<string, Person>();
  let globe: Globe | undefined;
  const { pick, show } = panel(root, byId, bySlug, () => globe);
  globe = new Globe(root.querySelector("canvas")!, {
    places,
    lit: ["PE"],
    hasWheelZoom: true,
    onPick: pick,
  });

  // A profile links its route here with #ruta-<slug>, and an institution's page
  // its place with #lugar-<id>.
  const route = () => {
    const [, kind, id] =
      decodeURIComponent(location.hash).match(/^#(ruta|lugar)-(.+)$/) ?? [];
    const person = kind === "ruta" && bySlug.get(id);
    const place = kind === "lugar" && byId.get(id);
    if (person) show(person);
    else if (place) pick([place]);
    else return;
    root.scrollIntoView({ block: "start" });
  };

  const actions: Record<string, () => void> = {
    in: () => globe.zoomBy(2),
    out: () => globe.zoomBy(0.5),
    peru: () => globe.peru(),
    world: () => globe.world(),
  };
  for (const button of root.querySelectorAll<HTMLButtonElement>("[data-map]")) {
    button.addEventListener("click", () => actions[button.dataset.map!]?.());
  }

  loadMasks(params.land)
    .then((masks) => globe.setMasks(masks))
    .catch((error: unknown) => console.error(error));

  arriving
    .then((people) => {
      for (const person of people) bySlug.set(person.slug, person);
      globe.setPeople(people);
      addEventListener("hashchange", route);
      route();
    })
    .catch((error: unknown) => console.error(error));
}

const people = load(params.people).then(
  (response) => response.json() as Promise<Person[]>,
);

const search = document.querySelector<HTMLElement>(".people-search");
if (search) {
  people
    .then((found) => startSearch(search, found))
    .catch(() => (search.hidden = true));
}

const map = document.querySelector<HTMLElement>(".map");
if (map) start(map, people);
