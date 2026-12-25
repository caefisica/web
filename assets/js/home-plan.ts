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
  path: SVGPathElement;
}

interface Reached {
  role: Role;
  distance: number;
}

const SVG = "http://www.w3.org/2000/svg";
const HOVER_INTENT_MS = 70;
const STEP_MS = 90;
const DRAW_MS = 450;
const CORNER = 8;
/** From a row of dots up to the lowest line that crosses above it, and from a dot to the nearest line that passes at its left. */
const CROSS_ABOVE = 13;
const PASS_BESIDE = 10;
/** Between two lines that run side by side. */
const TRACK = 5;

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

  /** The opening path is drawn down the plan from its first cycle; every other one grows outwards from the chosen course. */
  function choose(id: string, isOpening = false) {
    if (id === chosen) return;
    chosen = id;
    const reached = reach(courses, id);

    for (const course of courses.values()) {
      const state = reached.get(course.id);
      const step = isOpening ? course.row : (state?.distance ?? 0);
      course.link.dataset.role = state?.role ?? "";
      course.link.style.setProperty("--step", String(step));
    }
    const fresh = lines.filter((line) => light(line, reached));
    // Where lines join, the ones that touch the chosen course stay on top.
    const near = lines.filter((line) => "near" in line.path.dataset);
    canvas.append(...near.map((line) => line.path));
    placeLit();

    if (!calm.matches) {
      for (const line of fresh) {
        if (isOpening) draw(line, "forwards", line.from.row);
        else drawOutwards(line, reached);
      }
    }
    for (const card of cards) {
      card.classList.toggle("is-on", card.dataset.card === id);
    }
  }

  /** Only the lit lines take room, so a path never bends around lines nobody sees. */
  function placeLit() {
    const lit = lines.filter((line) => line.path.dataset.role);
    place(lit, board, courses);
  }

  new ResizeObserver(placeLit).observe(board);
  listen(board, choose, () => chosen);

  // The first path draws itself when the map comes into view.
  const seen = new IntersectionObserver(
    (entries) => {
      if (!entries.some((entry) => entry.isIntersecting)) return;
      seen.disconnect();
      if (!chosen) choose(root.dataset.first ?? "", true);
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
      lines.push({ from, to, path: document.createElementNS(SVG, "path") });
    }
  }
  canvas.append(...lines.map((line) => line.path));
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

/** Lights a line when it belongs to the chosen path, and says whether it has to be drawn. A line that stays lit stays drawn. */
function light(line: Line, reached: Map<string, Reached>): boolean {
  const from = reached.get(line.from.id);
  const to = reached.get(line.to.id);
  const isBefore = from?.role === "before" && to && to.role !== "after";
  const isAfter = to?.role === "after" && from && from.role !== "before";
  const role = isBefore ? "before" : isAfter ? "after" : "";

  line.path.toggleAttribute(
    "data-near",
    from?.role === "self" || to?.role === "self",
  );

  const isFresh = role !== "" && line.path.dataset.role !== role;
  line.path.dataset.role = role;
  return isFresh;
}

/** Draws a line away from the chosen course: up to what it needs, or down to what it opens. */
function drawOutwards(line: Line, reached: Map<string, Reached>) {
  const isBefore = line.path.dataset.role === "before";
  const start = reached.get(isBefore ? line.to.id : line.from.id);
  draw(line, isBefore ? "backwards" : "forwards", start?.distance ?? 0);
}

function draw(line: Line, direction: "forwards" | "backwards", step: number) {
  const length = line.path.getTotalLength();
  // A path runs from the earlier course to the later one, so a negative offset
  // draws it from its end.
  const hidden = direction === "backwards" ? -length : length;
  line.path.animate(
    [
      { strokeDasharray: `${length} ${length}`, strokeDashoffset: hidden },
      { strokeDasharray: `${length} ${length}`, strokeDashoffset: 0 },
    ],
    {
      duration: DRAW_MS,
      delay: step * STEP_MS,
      easing: "cubic-bezier(0.23, 1, 0.32, 1)",
      fill: "backwards",
    },
  );
}

/** Lines that leave the same course or reach the same one may run as one line. */
const canJoin = (a: Line, b: Line) => a.from === b.from || a.to === b.to;

/**
 * Hands out parallel tracks. Lines that can join share a track and other lines
 * never overlap, so each line can be followed by eye.
 */
class Tracks {
  private readonly used = new Map<
    string,
    { line: Line; track: number; start: number; end: number }[]
  >();

  take(strip: string, line: Line, from: number, to: number): number {
    const start = Math.min(from, to);
    const end = Math.max(from, to);
    const others = this.used.get(strip) ?? [];
    const isBusy = (track: number) =>
      others.some(
        (other) =>
          !canJoin(other.line, line) &&
          other.track === track &&
          other.start < end &&
          other.end > start,
      );

    const joined = others
      .filter((other) => canJoin(other.line, line) && !isBusy(other.track))
      .map((other) => other.track);
    let track = joined.length ? Math.min(...joined) : 0;
    while (isBusy(track)) track += 1;
    this.used.set(strip, [...others, { line, track, start, end }]);
    return track;
  }
}

function place(
  lines: Line[],
  board: HTMLElement,
  courses: Map<string, Course>,
) {
  const origin = board.getBoundingClientRect();
  const taken = new Set([...courses.values()].map((c) => `${c.lane},${c.row}`));
  const crossings = new Tracks();
  const passes = new Tracks();
  const columns = new Map<number, Line[]>();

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
  const rows = new Map(
    [...courses.values()].map((course) => [course.row, dot(course).y]),
  );
  /** The height of a line that crosses above a row, from one lane to another. */
  const crossing = (row: number, line: Line, from: number, to: number) =>
    (rows.get(row) ?? 0) -
    CROSS_ABOVE -
    crossings.take(String(row), line, from, to) * TRACK;

  /** Whether a line can go down a lane, through no other course and over no line it cannot join. */
  const isFree = (lane: number, line: Line) => {
    for (let row = line.from.row + 1; row < line.to.row; row += 1) {
      if (taken.has(`${lane},${row}`)) return false;
    }
    return !(columns.get(lane) ?? []).some(
      (other) =>
        !canJoin(other, line) &&
        other.from.row < line.to.row &&
        other.to.row > line.from.row,
    );
  };
  const occupy = (lane: number, line: Line) =>
    columns.set(lane, [...(columns.get(lane) ?? []), line]);

  const route = (line: Line) => {
    const { from, to } = line;
    const a = dot(from);
    const b = dot(to);
    const isSameLane = from.lane === to.lane;

    if (isFree(from.lane, line)) {
      occupy(from.lane, line);
      if (isSameLane) return [a, b];
      const y = crossing(to.row, line, a.x, b.x);
      return [a, { x: a.x, y }, { x: b.x, y }, b];
    }

    const next = from.row + 1;
    if (isFree(to.lane, line)) {
      occupy(to.lane, line);
      const y = crossing(next, line, a.x, b.x);
      return [a, { x: a.x, y }, { x: b.x, y }, b];
    }

    // Both lanes are taken, so the line goes down at the left of the end's lane and enters the dot from its side.
    const track = passes.take(String(to.lane), line, from.row, to.row);
    const x = b.x - PASS_BESIDE - track * TRACK;
    if (isSameLane) return [a, { x, y: a.y }, { x, y: b.y }, b];
    const y = crossing(next, line, a.x, x);
    return [a, { x: a.x, y }, { x, y }, { x, y: b.y }, b];
  };

  // The lines of the chosen course get the straight ways, and then the short ones. The rest go around.
  const isFar = ({ path }: Line) => Number(!("near" in path.dataset));
  const reachOf = ({ from, to }: Line) =>
    (to.row - from.row) * 10 + Math.abs(to.lane - from.lane);
  const inOrder = [...lines].sort(
    (a, b) => isFar(a) - isFar(b) || reachOf(a) - reachOf(b),
  );
  for (const line of inOrder) {
    line.path.setAttribute("d", rounded(route(line)));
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
    // Two corners share the stretch between them; the first and last stretches have one corner each.
    const roomIn = index === 0 ? lengthIn : lengthIn / 2;
    const roomOut = index === rest.length - 2 ? lengthOut : lengthOut / 2;
    const radius = Math.min(CORNER, roomIn, roomOut);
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
