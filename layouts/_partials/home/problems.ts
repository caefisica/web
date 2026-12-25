// The experiments of the exam problems on the home page, once answered: blocks
// that move up and down in water, sliders that change a drawing, a ball in a
// loop and a wave. CSS runs the rest.
// Keeps the names of this file out of the global scope.
export {};

const UNIT = 1000;

/** What the slider of each scene says about its value. */
const READINGS: Record<string, (value: number) => string> = {
  "scene-polarizadores": (degrees) => {
    const passed = Math.sin((degrees * Math.PI) / 90) ** 2 / 8;
    return `${degrees}°: pasa el ${decimal(passed * 100, 1)} %`;
  },
  "scene-cruz-del-sur": readLatitude,
  "scene-momia": (years) =>
    `${years} años: queda el ${decimal(100 * 2 ** (-years / 5570), 0)} %`,
  "scene-gas": (celsius) =>
    `${celsius} °C: ${times((celsius + 273) / 293, 2)} el volumen`,
  "scene-estrellas": (width) => `${times(width, 1)} el diámetro`,
};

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

function decimal(value: number, digits: number) {
  return value.toLocaleString("es-PE", { maximumFractionDigits: digits });
}

function times(value: number, digits: number) {
  return `${decimal(value, digits)} ${value === 1 ? "vez" : "veces"}`;
}

function readLatitude(degrees: number) {
  const place = degrees < 0 ? `${-degrees}° sur` : `${degrees}° norte`;
  if (degrees === -12) return `${place}, como en Lima: sale completa`;
  if (degrees <= 26) return `${place}: sale completa`;
  // Its northernmost star is 57° south of the equator of the sky.
  return `${place}: ${degrees < 33 ? "sale solo una parte" : "ya no sale"}`;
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

/**
 * Where the ball of rizo.html is at equal steps of time. It rolls without
 * slipping, so 2/7 of its energy goes to the turn, and it leaves the rail where
 * sin θ = 10/17. The lengths are the ones of the drawing and gravity is 1.
 */
function rollLoop() {
  const step = 0.1;
  const start = { x: 31, y: 120 };
  const bend = { x: 250, y: 240, radius: 70 };
  const loop = { x: 345, y: 215, radius: 95 };
  const leaving = Math.asin(10 / 17);

  const ramp = 169.5 * Math.SQRT2;
  const flat = ramp + (bend.radius * Math.PI) / 4;
  const rise = flat + loop.x - bend.x;
  const end = rise + loop.radius * (Math.PI / 2 + leaving);

  const onRail = (way: number) => {
    if (way < ramp) {
      const side = way * Math.SQRT1_2;
      return { x: start.x + side, y: start.y + side };
    }
    if (way < flat) {
      return onCircle(bend, (3 * Math.PI) / 4 - (way - ramp) / bend.radius);
    }
    if (way < rise) return { x: bend.x + way - flat, y: loop.y + loop.radius };
    return onCircle(loop, Math.PI / 2 - (way - rise) / loop.radius);
  };

  const places = [];
  for (let way = 0.5; way < end;) {
    const place = onRail(way);
    places.push(place);
    way += Math.sqrt((10 / 7) * (place.y - start.y)) * step;
  }

  const from = onRail(end);
  const speed = Math.sqrt(loop.radius * Math.sin(leaving));
  // How long the ball flies until it meets the loop again.
  const flight = 24.1;
  for (let time = 0; time < flight; time += step) {
    places.push({
      x: from.x - speed * Math.sin(leaving) * time,
      y: from.y - speed * Math.cos(leaving) * time + time ** 2 / 2,
    });
  }
  return places.map(({ x, y }) => `translate(${x}px, ${y}px)`);
}

function onCircle(
  circle: { x: number; y: number; radius: number },
  angle: number,
) {
  return {
    x: circle.x + circle.radius * Math.cos(angle),
    y: circle.y + circle.radius * Math.sin(angle),
  };
}

/**
 * Where the wave of tsunami.html is at equal steps of time. Its speed and its
 * width follow the square root of the depth, and its height the inverse of the
 * fourth root.
 */
function crossSea() {
  const slope = { from: 180, to: 430 };
  const transforms = [];
  for (let x = 65; x < 414;) {
    const depth = Math.min(1, (slope.to - x) / (slope.to - slope.from));
    transforms.push(
      `translate(${x}px, 150px) scale(${20 * Math.sqrt(depth)}, ${24 * depth ** -0.25})`,
    );
    x += 3 * Math.sqrt(depth);
  }
  return transforms;
}

/** --drop is how far a block is below its first place, in units of the drawing. */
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

/** --value is what the slider of a scene marks. */
function startSlider(input: HTMLInputElement) {
  const scene = input.closest<HTMLElement>(".home-scene");
  const reading = scene?.querySelector("output");
  const name = [...(scene?.classList ?? [])].find((one) => one in READINGS);
  if (!scene || !reading || !name) return;

  input.addEventListener("input", () => {
    scene.style.setProperty("--value", input.value);
    // The change that answers the problem is slow. A hand on the slider is not.
    scene.classList.add("is-held");
    reading.textContent = READINGS[name](Number(input.value));
  });
}
