// The map of the study plan on the home page. Pointing at a course, or focusing
// it, lights every course before it and every one it opens, and the lines
// between them draw themselves outwards from it.
// Keeps the names of this file out of the global scope.
export {};

type Role = "self" | "before" | "after";

interface Course {
  id: string;
  link: HTMLAnchorElement;
  needs: string[];
  lane: number;
  row: number;
}

interface Line {
  from: Course;
  to: Course;
  quiet: SVGPathElement;
  lit: SVGPathElement;
}

interface Reached {
  role: Role;
  distance: number;
}

const SVG = "http://www.w3.org/2000/svg";
const HOVER_INTENT_MS = 70;
const STEP_MS = 90;
const DRAW_MS = 450;
const CORNER = 9;
/** From a course's dot up to the space where lines change lane, and between two such lines. */
const TURN_ABOVE = 15;
const TRACK = 3.5;
const CHANNEL = 12;

const plan = document.querySelector<HTMLElement>(".home-plan");
const map = plan?.querySelector<HTMLElement>(".home-plan-map");
if (plan && map) start(plan, map);

function start(root: HTMLElement, board: HTMLElement) {
  const courses = readCourses(board);
  const cards = [...root.querySelectorAll<HTMLElement>("[data-card]")];
  const calm = matchMedia("(prefers-reduced-motion: reduce)");
  const canvas = document.createElementNS(SVG, "svg");
  canvas.setAttribute("aria-hidden", "true");
  board.prepend(canvas);

  const lines = makeLines(canvas, courses);
  let chosen = "";

  function choose(id: string) {
    if (id === chosen) return;
    chosen = id;
    const reached = reach(courses, id);

    for (const course of courses.values()) {
      const state = reached.get(course.id);
      course.link.dataset.role = state?.role ?? "";
      course.link.style.setProperty("--step", String(state?.distance ?? 0));
    }
    for (const line of lines) light(line, reached, calm.matches);
    for (const card of cards) {
      card.classList.toggle("is-on", card.dataset.card === id);
    }
  }

  new ResizeObserver(() => place(lines, board, courses)).observe(board);
  listen(board, choose, () => chosen);

  // The first path draws itself when the map comes into view.
  const seen = new IntersectionObserver(
    (entries) => {
      if (!entries.some((entry) => entry.isIntersecting)) return;
      seen.disconnect();
      if (!chosen) choose(root.dataset.first ?? "");
    },
    { rootMargin: "0px 0px -35% 0px" },
  );
  seen.observe(board);
}

function readCourses(board: HTMLElement): Map<string, Course> {
  const courses = new Map<string, Course>();
  [...board.children].forEach((cycle, row) => {
    for (const link of cycle.querySelectorAll<HTMLAnchorElement>("a")) {
      const id = link.dataset.course ?? "";
      const needs = (link.dataset.needs ?? "").split(" ").filter(Boolean);
      const lane = Number(link.parentElement?.style.getPropertyValue("--lane"));
      courses.set(id, { id, link, needs, lane, row });
    }
  });
  return courses;
}

function makeLines(canvas: SVGElement, courses: Map<string, Course>): Line[] {
  const lines: Line[] = [];
  for (const to of courses.values()) {
    for (const need of to.needs) {
      const from = courses.get(need);
      if (!from) continue;
      const quiet = document.createElementNS(SVG, "path");
      const lit = document.createElementNS(SVG, "path");
      lit.classList.add("lit");
      lines.push({ from, to, quiet, lit });
    }
  }
  canvas.append(...lines.map((line) => line.quiet));
  canvas.append(...lines.map((line) => line.lit));
  return lines;
}

/** The courses joined to one, by how many lines away they are. */
function reach(courses: Map<string, Course>, id: string): Map<string, Reached> {
  const reached = new Map<string, Reached>([
    [id, { role: "self", distance: 0 }],
  ]);

  const walk = (role: Role, next: (course: Course) => string[]) => {
    let edge = [id];
    for (let distance = 1; edge.length; distance += 1) {
      edge = edge
        .flatMap((at) => {
          const course = courses.get(at);
          return course ? next(course) : [];
        })
        .filter((at) => courses.has(at) && !reached.has(at));
      for (const at of edge) reached.set(at, { role, distance });
    }
  };

  walk("before", (course) => course.needs);
  walk("after", (course) =>
    [...courses.values()]
      .filter((other) => other.needs.includes(course.id))
      .map((other) => other.id),
  );
  return reached;
}

function light(line: Line, reached: Map<string, Reached>, calm: boolean) {
  const from = reached.get(line.from.id);
  const to = reached.get(line.to.id);
  const isBefore = from?.role === "before" && to && to.role !== "after";
  const isAfter = to?.role === "after" && from && from.role !== "before";
  const role = isBefore ? "before" : isAfter ? "after" : "";

  // A line that stays lit stays drawn.
  if (line.lit.dataset.role === role) return;
  line.lit.dataset.role = role;
  if (!role || calm) return;

  const length = line.lit.getTotalLength();
  const near = role === "before" ? to : from;
  // A path runs from the earlier course to the later one, so a negative offset
  // draws it from its end.
  const hidden = role === "before" ? -length : length;
  line.lit.animate(
    [
      { strokeDasharray: `${length} ${length}`, strokeDashoffset: hidden },
      { strokeDasharray: `${length} ${length}`, strokeDashoffset: 0 },
    ],
    {
      duration: DRAW_MS,
      delay: (near?.distance ?? 0) * STEP_MS,
      easing: "cubic-bezier(0.23, 1, 0.32, 1)",
      fill: "backwards",
    },
  );
}

function place(
  lines: Line[],
  board: HTMLElement,
  courses: Map<string, Course>,
) {
  const origin = board.getBoundingClientRect();
  const taken = new Set([...courses.values()].map((c) => `${c.lane},${c.row}`));

  const dot = (course: Course) => {
    const box = course.link.getBoundingClientRect();
    const style = getComputedStyle(course.link, "::before");
    return {
      x:
        box.left -
        origin.left +
        parseFloat(style.left) +
        parseFloat(style.width) / 2,
      y:
        box.top -
        origin.top +
        parseFloat(style.top) +
        parseFloat(style.height) / 2,
    };
  };
  const isFree = (lane: number, from: number, to: number) => {
    for (let row = from + 1; row < to; row += 1) {
      if (taken.has(`${lane},${row}`)) return false;
    }
    return true;
  };

  for (const { from, to, quiet, lit } of lines) {
    const a = dot(from);
    const b = dot(to);
    const below = [...courses.values()].find((c) => c.row === from.row + 1);
    const nextRow = below ? dot(below).y : b.y;
    const shift = TURN_ABOVE + from.lane * TRACK;

    let points = [a, { x: a.x, y: b.y - shift }, { x: b.x, y: b.y - shift }, b];
    if (!isFree(from.lane, from.row, to.row)) {
      // The start's lane is taken, so the line changes lane at once, and runs
      // beside the dots when the end's lane is taken too.
      const x = isFree(to.lane, from.row, to.row) ? b.x : b.x - CHANNEL;
      points = [
        a,
        { x: a.x, y: nextRow - shift },
        { x, y: nextRow - shift },
        { x, y: b.y - TURN_ABOVE },
        { x: b.x, y: b.y - TURN_ABOVE },
        b,
      ];
    }
    const d = rounded(points);
    quiet.setAttribute("d", d);
    lit.setAttribute("d", d);
  }
}

/** A path through points, with its corners rounded. */
function rounded(points: { x: number; y: number }[]): string {
  const [first, ...rest] = points;
  const parts = [`M${first.x} ${first.y}`];
  rest.forEach((point, index) => {
    const before = points[index];
    const after = rest[index + 1];
    if (!after) {
      parts.push(`L${point.x} ${point.y}`);
      return;
    }
    const lengthIn = Math.hypot(point.x - before.x, point.y - before.y);
    const lengthOut = Math.hypot(after.x - point.x, after.y - point.y);
    if (!lengthIn || !lengthOut) return;
    const radius = Math.min(CORNER, lengthIn / 2, lengthOut / 2);
    const towards = (end: { x: number; y: number }, length: number) =>
      `${point.x + ((end.x - point.x) / length) * radius} ${point.y + ((end.y - point.y) / length) * radius}`;
    parts.push(
      `L${towards(before, lengthIn)}`,
      `Q${point.x} ${point.y} ${towards(after, lengthOut)}`,
    );
  });
  return parts.join("");
}

function listen(
  board: HTMLElement,
  choose: (id: string) => void,
  current: () => string,
) {
  const courseAt = (target: EventTarget | null) =>
    target instanceof Element
      ? target.closest<HTMLElement>("[data-course]")?.dataset.course
      : undefined;
  let intent = 0;
  let isTouch = false;
  let beforeTouch = "";

  // A short wait lets the pointer cross other courses on its way to the card.
  board.addEventListener("pointerover", (event) => {
    if (event.pointerType !== "mouse") return;
    clearTimeout(intent);
    const id = courseAt(event.target);
    if (id) intent = window.setTimeout(() => choose(id), HOVER_INTENT_MS);
  });
  board.addEventListener("pointerleave", () => clearTimeout(intent));

  board.addEventListener("pointerdown", (event) => {
    isTouch = event.pointerType !== "mouse";
    beforeTouch = current();
  });
  board.addEventListener("focusin", (event) => {
    const id = courseAt(event.target);
    if (id) choose(id);
  });

  // A finger has no hover: the first tap shows the course and the second opens it.
  board.addEventListener("click", (event) => {
    const id = courseAt(event.target);
    if (!id || !isTouch || event.detail === 0 || id === beforeTouch) return;
    event.preventDefault();
    choose(id);
  });
}
