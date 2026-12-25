// The experiments of the exam problems on the home page, once answered: blocks
// that move up and down in water, and a polarizer that turns. CSS runs the rest.
// Keeps the names of this file out of the global scope.
export {};

const UNIT = 1000;

for (const block of document.querySelectorAll<SVGGElement>(".scene-block")) {
  startBlock(block);
}

// The blocks join the tab order once the problem is answered.
document.querySelector(".home-problems")?.addEventListener("change", () => {
  const answered = ".home-problem:has(.home-options :checked) .scene-block";
  for (const block of document.querySelectorAll<SVGGElement>(answered)) {
    block.tabIndex = 0;
  }
});
const angle = document.querySelector<HTMLInputElement>(".scene-angle input");
if (angle) startPolarizer(angle);

/** --rise is how far a block is above its first place, in units of the drawing. */
function startBlock(block: SVGGElement) {
  const svg = block.ownerSVGElement;
  if (!svg) return;
  const { start, top, bottom, surface, size } = Object.fromEntries(
    Object.entries(block.dataset).map(([name, value]) => [name, Number(value)]),
  );
  let center = start;
  let grabbedAt = 0;

  const move = (to: number) => {
    center = Math.min(bottom, Math.max(top, to));
    const under = Math.min(
      1,
      Math.max(0, (center + size / 2 - surface) / size),
    );
    block.style.setProperty("--drop", `${center - start}px`);
    block.style.setProperty("--under", String(Math.round(under * UNIT) / UNIT));
    block.setAttribute("aria-valuenow", String(Math.round(under * 100)));
    block.setAttribute(
      "aria-valuetext",
      `${Math.round(under * 100)} % bajo el agua`,
    );
  };
  const pointerY = (event: PointerEvent) => {
    const matrix = svg.getScreenCTM()?.inverse();
    return new DOMPoint(event.clientX, event.clientY).matrixTransform(matrix).y;
  };

  block.addEventListener("pointerdown", (event) => {
    if (event.button !== 0) return;
    grabbedAt = pointerY(event) - center;
    block.setPointerCapture(event.pointerId);
  });
  block.addEventListener("pointermove", (event) => {
    if (block.hasPointerCapture(event.pointerId)) {
      move(pointerY(event) - grabbedAt);
    }
  });
  block.addEventListener("keydown", (event) => {
    const step = { ArrowUp: -8, ArrowDown: 8 }[event.key];
    if (!step) return;
    event.preventDefault();
    move(center + step);
  });
}

function startPolarizer(input: HTMLInputElement) {
  const scene = input.closest<HTMLElement>(".home-scene");
  const reading = scene?.querySelector("output");
  if (!scene || !reading) return;

  input.addEventListener("input", () => {
    const degrees = Number(input.value);
    const passed = Math.sin((degrees * Math.PI) / 90) ** 2 / 8;
    scene.style.setProperty("--angle", `${degrees}deg`);
    // The turn that answers the problem is slow. A hand on the slider is not.
    scene.classList.add("is-turning");
    reading.textContent = `${degrees}°: pasa el ${(passed * 100).toLocaleString("es-PE", { maximumFractionDigits: 1 })} %`;
  });
}
