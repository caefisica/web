// The area chosen on /posgrado/ keeps the places that research it, their dots
// and their countries, and counts the professors of that area. The address keeps the choice, so /posgrado/?area=medica opens
// it, and a place then opens at that area.
const finder = document.querySelector<HTMLElement>(".place-finder");
const radios = [
  ...(finder?.querySelectorAll<HTMLInputElement>('input[name="area"]') ?? []),
];

function researches(place: HTMLElement | SVGElement, area: string): boolean {
  return !area || place.dataset.areas!.split(" ").includes(area);
}

function professorsOf(place: HTMLElement, area: string): number {
  const counts: Record<string, number> = JSON.parse(place.dataset.professors!);
  return counts[area || "all"] ?? 0;
}

// The markup of posgrado/count.html.
function writeCount(place: HTMLElement, n: number): void {
  place.querySelector(".professors")?.remove();
  if (!n) return;

  const number = document.createElement("b");
  number.textContent = "least" in place.dataset ? `${n}+` : String(n);
  const count = document.createElement("span");
  count.className = "professors";
  count.append(number, n === 1 ? " profesor" : " profesores");
  place.querySelector("a")!.append(count);
}

// The place with most professors of the area goes first, as posgrado/ranked.html
// orders them. The sort is stable, so equal places keep their order.
function countProfessors(list: HTMLElement, area: string): void {
  const places = [...list.querySelectorAll<HTMLElement>("[data-professors]")];
  for (const place of places) writeCount(place, professorsOf(place, area));
  places.sort((a, b) => professorsOf(b, area) - professorsOf(a, area));
  list.append(...places);
}

function show(area: string): void {
  for (const mark of finder!.querySelectorAll<HTMLElement | SVGElement>(
    ".country-outline [data-areas]",
  ))
    mark.classList.toggle("is-off", !researches(mark, area));

  for (const row of finder!.querySelectorAll<HTMLElement>(
    ".travel li [data-areas]:not(circle)",
  ))
    row.hidden = !researches(row, area);

  for (const list of finder!.querySelectorAll<HTMLElement>(".travel ul"))
    countProfessors(list, area);

  for (const country of finder!.querySelectorAll<HTMLElement>(".travel > li"))
    country.hidden = !country.querySelector("li:not([hidden])");

  for (const link of finder!.querySelectorAll<HTMLAnchorElement>(
    "[data-areas] a",
  ))
    link.hash = area;
}

function saveInAddress(area: string): void {
  const url = new URL(location.href);
  if (area) url.searchParams.set("area", area);
  else url.searchParams.delete("area");
  history.replaceState(history.state, "", url);
}

for (const radio of radios)
  radio.addEventListener("change", () => {
    show(radio.value);
    saveInAddress(radio.value);
  });

// The browser may restore the last choice when the reader comes back.
const wanted = new URLSearchParams(location.search).get("area");
const start =
  radios.find((radio) => wanted && radio.value === wanted) ??
  radios.find((radio) => radio.checked);
if (start) {
  start.checked = true;
  show(start.value);
}
