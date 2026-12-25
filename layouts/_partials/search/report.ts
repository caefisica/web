// Tells the Worker what was searched when the reader is done, and not at every
// letter; see docs/en/despliegue.md.

export type Searched = {
  query: string;
  results: number;
  shown: string;
  relaxed: number;
};

let settled: Searched | undefined;

/** Keeps the last search that ended, or forgets it while another one runs. */
export function settle(search: Searched | undefined) {
  settled = search;
}

export function report() {
  if (!settled) return;
  navigator.sendBeacon(
    "/api/search",
    new Blob([JSON.stringify(settled)], { type: "application/json" }),
  );
  settled = undefined;
}

// Choosing a result navigates away, which hides the page.
document.addEventListener("visibilitychange", () => {
  if (document.visibilityState === "hidden") report();
});
