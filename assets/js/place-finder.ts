// The area chosen on /posgrado/ keeps the places that research it, in the list
// and on the map. The address keeps the choice, so /posgrado/?area=medica opens
// it, and a place then opens at that area.
const finder = document.querySelector<HTMLElement>(".place-finder");
const radios = [
  ...(finder?.querySelectorAll<HTMLInputElement>('input[name="area"]') ?? []),
];

function show(area: string): void {
  for (const place of finder!.querySelectorAll<HTMLElement>("[data-areas]")) {
    const has = !area || place.dataset.areas!.split(" ").includes(area);
    if (place.matches(".place-dot")) place.classList.toggle("is-off", !has);
    else place.hidden = !has;
  }

  for (const country of finder!.querySelectorAll<HTMLElement>(
    ".place-list > section",
  ))
    country.hidden = !country.querySelector("li:not([hidden])");

  for (const link of finder!.querySelectorAll<HTMLAnchorElement>(
    "[data-areas] a, a[data-areas]",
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
