// A block that floats: a hand or the arrow keys move it up and down in the water.

const UNIT = 1000;

/** --drop is how far a block is below its first place, in units of the drawing. */
export function startBlock(block: SVGGElement) {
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
