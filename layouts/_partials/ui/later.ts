// Lays out what later.css leaves for later, a few items at a time, so that the
// scrollbar and every jump on the page become exact without a long task.

/** How many elements one step lays out: about 30 ms on a slow phone. */
const STEP = 300;

const waiting = [...document.querySelectorAll<HTMLElement>(".later > *")];

function show(item: HTMLElement): void {
  item.style.contentVisibility = "visible";
}

function showAll(): void {
  waiting.splice(0).forEach(show);
}

function showSome(): void {
  let elements = 0;
  while (waiting.length && elements < STEP) {
    const item = waiting.shift()!;
    elements += 1 + item.getElementsByTagName("*").length;
    show(item);
  }

  // The next step waits for this one's frame, or both would lay out in one task.
  if (waiting.length) requestAnimationFrame(showSoon);
}

function showSoon(): void {
  // Safari has no requestIdleCallback.
  if ("requestIdleCallback" in window) requestIdleCallback(showSome);
  else setTimeout(showSome, 20);
}

// A jump needs the true height of everything above its target. So does going
// back to where the reader was.
document.addEventListener(
  "click",
  (event) => {
    const link = (event.target as Element).closest?.('a[href*="#"]');
    if (link) showAll();
  },
  { capture: true },
);

const [visit] = performance.getEntriesByType(
  "navigation",
) as PerformanceNavigationTiming[];
if (location.hash || visit?.type !== "navigate") showAll();
else if (document.readyState === "complete") showSoon();
else addEventListener("load", showSoon, { once: true });

export {};
