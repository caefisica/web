// Prints an exam with every solution open or every one closed, then puts them back as the reader had them. The print styles leave a closed solution out.
const solutions = [
  ...document.querySelectorAll<HTMLDetailsElement>(".markdown details"),
];

async function print(open: boolean): Promise<void> {
  const before = solutions.map((solution) => solution.open);
  for (const solution of solutions) solution.open = open;
  addEventListener(
    "afterprint",
    () => {
      solutions.forEach((solution, i) => {
        solution.open = before[i] ?? false;
      });
    },
    { once: true },
  );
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
