// Prints an exam or a topic with every solution open or every one closed, then puts them back as the reader had them. The print styles leave a closed solution out. The rows of a topic are problems, which always print.
const folds = [
  ...document.querySelectorAll<HTMLDetailsElement>(".markdown details"),
];

let before: boolean[] | undefined;

function prepare(solutions?: boolean): void {
  before ??= folds.map((fold) => fold.open);
  for (const fold of folds) {
    if (fold.classList.contains("problem")) fold.open = true;
    else if (solutions !== undefined) fold.open = solutions;
  }
}

// The browser's own print command opens the problems too.
addEventListener("beforeprint", () => {
  prepare();
});
addEventListener("afterprint", () => {
  folds.forEach((fold, i) => {
    fold.open = before?.[i] ?? false;
  });
  before = undefined;
});

async function print(solutions: boolean): Promise<void> {
  prepare(solutions);
  // A lazy image that never came into view prints as a blank.
  const images = [
    ...document.querySelectorAll<HTMLImageElement>(".markdown img"),
  ].filter((image) => !image.complete);
  for (const image of images) image.loading = "eager";
  await Promise.allSettled(images.map((image) => image.decode()));
  window.print();
}

for (const button of document.querySelectorAll<HTMLButtonElement>(
  "[data-print]",
)) {
  button.addEventListener("click", () => {
    void print(button.dataset.print === "open");
  });
  button.parentElement?.removeAttribute("hidden");
}
