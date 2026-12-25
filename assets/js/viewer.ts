// The photo viewer. A link marked data-photo leads to its image file, so it
// works without this script; with it, the photo opens over the page together
// with the others. A value in data-photo is the caption, and without one the
// figcaption is.
const dialog = document.getElementById("viewer") as HTMLDialogElement;
const strip = dialog.querySelector<HTMLElement>(".viewer-strip")!;
const count = dialog.querySelector<HTMLElement>(".viewer-count")!;
const prev = dialog.querySelector<HTMLButtonElement>(".viewer-prev")!;
const next = dialog.querySelector<HTMLButtonElement>(".viewer-next")!;
const links = [
  ...document.querySelectorAll<HTMLAnchorElement>("a[data-photo]"),
];

let current = 0;

for (const part of [count, prev, next]) part.hidden = links.length === 1;

function captionOf(link: HTMLAnchorElement): Node[] {
  if (link.dataset.photo) return [document.createTextNode(link.dataset.photo)];
  const caption = link.closest("figure")?.querySelector("figcaption");
  return caption ? [...caption.cloneNode(true).childNodes] : [];
}

function slideOf(link: HTMLAnchorElement): HTMLElement {
  const image = new Image();
  image.loading = "lazy";
  image.decoding = "async";
  image.alt = link.querySelector("img")!.alt;
  // The photo takes its final size before the file arrives.
  image.style.setProperty("--width", link.dataset.width!);
  image.style.setProperty("--height", link.dataset.height!);
  image.src = link.href;

  const figure = document.createElement("figure");
  figure.append(image);
  const caption = captionOf(link);
  if (caption.length > 0) {
    const text = document.createElement("figcaption");
    text.append(...caption);
    figure.append(text);
  }

  const slide = document.createElement("li");
  slide.append(figure);
  return slide;
}

function show(index: number): void {
  current = index;
  count.textContent = `${index + 1} de ${links.length}`;
  // aria-disabled keeps the focus on a button that reaches the end.
  prev.setAttribute("aria-disabled", String(index === 0));
  next.setAttribute("aria-disabled", String(index === links.length - 1));
}

function go(index: number): void {
  if (index < 0 || index >= links.length) return;
  show(index);
  strip.scrollTo({ left: index * strip.clientWidth, behavior: "instant" });
}

function open(index: number): void {
  if (strip.children.length === 0) strip.append(...links.map(slideOf));
  dialog.showModal();
  go(index);
}

for (const [index, link] of links.entries()) {
  link.addEventListener("click", (event) => {
    if (event.ctrlKey || event.metaKey || event.shiftKey || event.altKey)
      return;
    event.preventDefault();
    open(index);
  });
}

// A finger moves the strip without the buttons.
strip.addEventListener(
  "scroll",
  () => {
    if (!dialog.open) return;
    const index = Math.round(strip.scrollLeft / strip.clientWidth);
    if (index !== current) show(index);
  },
  { passive: true },
);

prev.addEventListener("click", () => go(current - 1));
next.addEventListener("click", () => go(current + 1));

dialog.addEventListener("keydown", (event) => {
  const target = new Map([
    ["ArrowLeft", current - 1],
    ["ArrowRight", current + 1],
    ["Home", 0],
    ["End", links.length - 1],
  ]).get(event.key);
  if (target === undefined) return;
  event.preventDefault();
  go(target);
});

// A click beside the photo closes the viewer, as the close button does.
dialog.addEventListener("click", (event) => {
  const kept = "img, figcaption, .viewer-prev, .viewer-next";
  if (!(event.target as Element).closest(kept)) dialog.close();
});

// The page is left at the photo seen last, not at the one that was pressed.
dialog.addEventListener("close", () => links[current].focus());

export {};
