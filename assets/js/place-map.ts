import { Globe, loadMasks, type Place, type Town } from "./globe";

// A globe beside a list that names its places (ui/place-map.html). A list item
// with data-place marks its marker, and the marker its item. One with
// data-country turns the globe to that country.

interface Settings {
  land: string;
  places: Place[];
  lit: string[];
  towns: Town[];
  opensOn: "country" | "places";
}

// A pointer crossing the list to reach the map does not turn the globe.
const INTENT_MS = 90;

function pairPlaces(list: Element, globe: () => Globe | undefined) {
  const items = [...list.querySelectorAll<HTMLElement>("[data-place]")];
  if (!items.length) return undefined;

  const point = (e: Event) =>
    globe()?.point(
      (e.target as Element).closest<HTMLElement>("[data-place]")?.dataset.place,
    );
  list.addEventListener("pointerover", point);
  list.addEventListener("focusin", point);

  return (places: Place[]) => {
    const ids = new Set(places.map((p) => p.id));
    for (const item of items)
      item.classList.toggle("is-lit", ids.has(item.dataset.place!));
  };
}

function followCountries(
  list: Element,
  opening: string | undefined,
  globe: () => Globe | undefined,
): void {
  let wait = 0;
  let shown = opening;

  const turn = (e: Event) => {
    const item = (e.target as Element).closest<HTMLElement>("[data-country]");
    const code = item?.dataset.country;
    clearTimeout(wait);
    if (!code || code === shown) return;
    wait = window.setTimeout(() => {
      shown = code;
      globe()?.country(code);
    }, INTENT_MS);
  };
  list.addEventListener("pointerover", turn);
  list.addEventListener("focusin", turn);
}

function start(root: HTMLElement): void {
  const settings = JSON.parse(root.dataset.map!) as Settings;
  const list = root.closest("[data-map-list]") ?? root;
  let globe: Globe | undefined;
  const onHover = pairPlaces(list, () => globe);
  followCountries(
    list,
    settings.opensOn === "country" ? settings.lit[0] : undefined,
    () => globe,
  );

  loadMasks(settings.land)
    .then((masks) => {
      globe = new Globe(root.querySelector("canvas")!, {
        ...settings,
        onPick: ([place]) => location.assign(place.url),
        onHover,
      });
      globe.setMasks(masks);
    })
    .catch((error: unknown) => console.error(error));

  for (const button of root.querySelectorAll<HTMLButtonElement>("[data-zoom]"))
    button.addEventListener("click", () =>
      globe?.zoomBy(Number(button.dataset.zoom)),
    );
}

// A map that no one scrolls to, or that a phone hides, loads nothing.
const nearby = new IntersectionObserver(
  (entries) => {
    for (const { target, isIntersecting } of entries) {
      if (!isIntersecting) continue;
      nearby.unobserve(target);
      start(target as HTMLElement);
    }
  },
  { rootMargin: "400px" },
);
for (const root of document.querySelectorAll(".place-map"))
  nearby.observe(root);
