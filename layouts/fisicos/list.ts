// The map of /fisicos/, its panel and its search; see docs/physicists.md.
import params from "@params";
import {
  startPanel,
  type Panel,
  type Person,
} from "../_partials/fisicos/map-panel";
import { startSearch } from "../_partials/fisicos/people-search";
import { Globe, loadMasks, type Place } from "../_partials/ui/globe";

async function load(url: string): Promise<Response> {
  const response = await fetch(url);
  if (!response.ok) throw new Error(`${url}: ${response.status}`);
  return response;
}

function start(root: HTMLElement, arriving: Promise<Person[]>): void {
  const places = (JSON.parse(params.places) as Place[]).sort(
    (a, b) => b.n - a.n,
  );
  const bySlug = new Map<string, Person>();

  let globe: Globe | undefined;
  const panel = startPanel(root, bySlug, () => globe);
  globe = new Globe(root.querySelector("canvas")!, {
    places,
    lit: ["PE"],
    hasWheelZoom: true,
    onPick: panel.pick,
  });
  listenToButtons(root, globe);

  loadMasks(params.land)
    .then((masks) => globe.setMasks(masks))
    .catch((error: unknown) => console.error(error));

  arriving
    .then((people) => {
      for (const person of people) bySlug.set(person.slug, person);
      globe.setPeople(people);
      followHash(root, panel, bySlug, places);
    })
    .catch((error: unknown) => console.error(error));
}

function listenToButtons(root: HTMLElement, globe: Globe): void {
  const actions: Record<string, () => void> = {
    in: () => globe.zoomBy(2),
    out: () => globe.zoomBy(0.5),
    peru: () => globe.peru(),
    world: () => globe.world(),
  };
  for (const button of root.querySelectorAll<HTMLButtonElement>("[data-map]")) {
    button.addEventListener("click", () => actions[button.dataset.map!]?.());
  }
}

// A profile links its route here with #ruta-<slug>, and an institution's page
// its place with #lugar-<id>.
function followHash(
  root: HTMLElement,
  panel: Panel,
  people: Map<string, Person>,
  places: Place[],
): void {
  const open = () => {
    const [, kind, id] =
      decodeURIComponent(location.hash).match(/^#(ruta|lugar)-(.+)$/) ?? [];
    const person = kind === "ruta" && people.get(id);
    const place = kind === "lugar" && places.find((p) => p.id === id);

    if (person) panel.show(person);
    else if (place) panel.pick([place]);
    else return;
    root.scrollIntoView({ block: "start" });
  };

  addEventListener("hashchange", open);
  open();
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
