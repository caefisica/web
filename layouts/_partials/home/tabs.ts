// Radios that switch the panels beside them, with a mark that slides to the
// chosen one. With data-tabs="follow" the choice also follows the mouse.
// Keeps the names of this file out of the global scope.
export {};

const HOVER_INTENT_MS = 60;

for (const tabs of document.querySelectorAll<HTMLElement>("[data-tabs]")) {
  start(tabs);
}

function start(tabs: HTMLElement) {
  const list = tabs.querySelector<HTMLElement>(".home-tablist");
  const mark = list?.querySelector<HTMLElement>(".home-tab-mark");
  if (!list || !mark) return;
  const radios = [...list.querySelectorAll<HTMLInputElement>("input")];
  const panels = [...tabs.querySelectorAll<HTMLElement>("[data-panel]")];

  const show = () => {
    const chosen = radios.findIndex((radio) => radio.checked);
    panels.forEach((panel, index) =>
      panel.classList.toggle("is-on", index === chosen),
    );
    const tab = radios[chosen]?.closest<HTMLElement>(".home-tab");
    if (tab) moveMark(list, mark, tab);
  };

  list.addEventListener("change", (event) => {
    show();
    bringIntoRow(list, event.target as HTMLElement);
  });
  new ResizeObserver(show).observe(list);
  if (tabs.dataset.tabs === "follow") followMouse(list, show);
  watchView(tabs);
}

/** The mark covers the whole list and is cut to the chosen tab, so its move costs no layout. */
function moveMark(list: HTMLElement, mark: HTMLElement, tab: HTMLElement) {
  const right = list.scrollWidth - tab.offsetLeft - tab.offsetWidth;
  const bottom = list.scrollHeight - tab.offsetTop - tab.offsetHeight;
  mark.style.width = `${list.scrollWidth}px`;
  mark.style.clipPath = `inset(${tab.offsetTop}px ${right}px ${bottom}px ${tab.offsetLeft}px round var(--mark-radius))`;

  // The first placement is a jump, not a slide.
  if (mark.dataset.placed === undefined) {
    requestAnimationFrame(() => (mark.dataset.placed = ""));
  }
}

function bringIntoRow(list: HTMLElement, input: HTMLElement) {
  const tab = input.closest<HTMLElement>(".home-tab");
  if (!tab || list.scrollWidth <= list.clientWidth) return;
  const left = tab.offsetLeft - (list.clientWidth - tab.offsetWidth) / 2;
  const calm = matchMedia("(prefers-reduced-motion: reduce)").matches;
  list.scrollTo({ left, behavior: calm ? "auto" : "smooth" });
}

function followMouse(list: HTMLElement, show: () => void) {
  let intent = 0;
  list.addEventListener("pointerover", (event) => {
    if (event.pointerType !== "mouse") return;
    clearTimeout(intent);
    const radio = (event.target as Element)
      .closest(".home-tab")
      ?.querySelector("input");
    if (!radio || radio.checked) return;
    intent = window.setTimeout(() => {
      radio.checked = true;
      show();
    }, HOVER_INTENT_MS);
  });
  list.addEventListener("pointerleave", () => clearTimeout(intent));
}

/** Entrances and loops play only while the section is on the screen. */
function watchView(tabs: HTMLElement) {
  new IntersectionObserver(
    ([entry]) => tabs.classList.toggle("is-seen", entry.isIntersecting),
    { rootMargin: "-15% 0px" },
  ).observe(tabs);
}
