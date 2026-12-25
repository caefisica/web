// The experiments of the exam problems on the home page, once answered: blocks
// that move up and down in water, sliders that change a drawing, a ball in a
// loop and a wave. CSS runs the rest.
import { startBlock } from "./problems/block";
import { crossSea, rollLoop } from "./problems/motions";
import { startSlider } from "./problems/slider";

for (const block of document.querySelectorAll<SVGGElement>(".scene-block")) {
  startBlock(block);
}
for (const input of document.querySelectorAll<HTMLInputElement>(
  ".scene-slider input",
)) {
  startSlider(input);
}
for (const problem of document.querySelectorAll<HTMLElement>(".home-problem")) {
  startProblem(problem);
}

function startProblem(problem: HTMLElement) {
  const ball = problem.querySelector<SVGElement>(".scene-rizo .ball");
  const wave = problem.querySelector<SVGElement>(".scene-tsunami .is-moving");

  problem.querySelector(".home-options")?.addEventListener("change", () => {
    // The blocks join the tab order once the problem is answered.
    for (const block of problem.querySelectorAll<SVGGElement>(".scene-block")) {
      block.tabIndex = 0;
    }
    if (matchMedia("(prefers-reduced-motion: reduce)").matches) return;
    if (ball) play(ball, rollLoop(), 2600);
    if (wave) play(wave, crossSea(), 3200);
  });

  // The loops of a drawing play only while its problem is on the screen.
  new IntersectionObserver(([entry]) =>
    problem.classList.toggle("is-seen", entry.isIntersecting),
  ).observe(problem);
}

function play(shape: SVGElement, transforms: string[], duration: number) {
  for (const animation of shape.getAnimations()) animation.cancel();
  shape.animate(
    transforms.map((transform) => ({ transform })),
    { duration },
  );
}
