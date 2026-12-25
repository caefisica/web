// The lines between courses: which ones are lit, and how they draw themselves.
import type { Course, Reached } from "./courses";

export interface Line {
  from: Course;
  to: Course;
  path: SVGPathElement;
}

const SVG = "http://www.w3.org/2000/svg";
const STEP_MS = 90;
const DRAW_MS = 450;

export function makeCanvas(board: HTMLElement): SVGElement {
  const canvas = document.createElementNS(SVG, "svg");
  canvas.setAttribute("aria-hidden", "true");
  board.prepend(canvas);
  return canvas;
}

export function makeLines(
  canvas: SVGElement,
  courses: Map<string, Course>,
): Line[] {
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

/** Lights a line when it belongs to the chosen path, and says whether it has to be drawn. A line that stays lit stays drawn. */
export function light(line: Line, reached: Map<string, Reached>): boolean {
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
export function drawOutwards(line: Line, reached: Map<string, Reached>) {
  const isBefore = line.path.dataset.role === "before";
  const start = reached.get(isBefore ? line.to.id : line.from.id);
  draw(line, isBefore ? "backwards" : "forwards", start?.distance ?? 0);
}

export function draw(
  line: Line,
  direction: "forwards" | "backwards",
  step: number,
) {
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
