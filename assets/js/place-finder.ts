// The area chosen on /posgrado/ keeps the places that research it, in the list
// and on the map. The address keeps the choice, so /posgrado/?area=medica opens
// it, and a place then opens at that area.
const finder = document.querySelector<HTMLElement>(".place-finder");
const radios = [
  ...(finder?.querySelectorAll<HTMLInputElement>('input[name="area"]') ?? []),
];

function researches(place: HTMLElement | SVGElement, area: string): boolean {
  return !area || place.dataset.areas!.split(" ").includes(area);
}

function show(area: string): void {
  for (const mark of finder!.querySelectorAll<HTMLElement | SVGElement>(
    ".place-map [data-areas]",
  ))
    mark.classList.toggle("is-off", !researches(mark, area));

  for (const row of finder!.querySelectorAll<HTMLElement>(
    ".place-list [data-areas]",
  ))
    row.hidden = !researches(row, area);

  for (const country of finder!.querySelectorAll<HTMLElement>(
    ".place-list > section",
  ))
    country.hidden = !country.querySelector("li:not([hidden])");

  // A dot of several institutions opens its country in the list and stays so.
  for (const link of finder!.querySelectorAll<HTMLAnchorElement>(
    "[data-areas] a, a[data-areas]",
  ))
    if (link.pathname !== location.pathname) link.hash = area;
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
