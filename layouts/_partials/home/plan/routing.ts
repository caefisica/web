// Finds a way for each lit line, so that each can be followed by eye.
import type { Course } from "./courses";
import type { Line } from "./lines";

interface Spot {
  x: number;
  y: number;
}

const CORNER = 8;
/** From a row of dots up to the lowest line that crosses above it, and from a dot to the nearest line that passes at its left. */
const CROSS_ABOVE = 13;
const PASS_BESIDE = 10;
/** Between two lines that run side by side. */
const TRACK = 6;

/** Lines that leave the same course or reach the same one may run as one line. */
const canJoin = (a: Line, b: Line) => a.from === b.from || a.to === b.to;

export function place(
  lines: Line[],
  board: HTMLElement,
  courses: Map<string, Course>,
) {
  const router = new Router(board, [...courses.values()]);
  for (const line of inOrder(lines)) {
    line.path.setAttribute("d", rounded(router.route(line)));
  }
}

/** The lines of the chosen course get the straight ways, and then the short ones. The rest go around. */
function inOrder(lines: Line[]): Line[] {
  const isFar = ({ path }: Line) => Number(!("near" in path.dataset));
  const length = ({ from, to }: Line) =>
    (to.row - from.row) * 10 + Math.abs(to.lane - from.lane);
  return [...lines].sort(
    (a, b) => isFar(a) - isFar(b) || length(a) - length(b),
  );
}

/** The centre of a course's dot, which its link draws as ::before. */
function dotOf({ link }: Course, origin: DOMRect): Spot {
  const box = link.getBoundingClientRect();
  const style = getComputedStyle(link, "::before");
  const middle = (start: string, size: string) =>
    parseFloat(start) + parseFloat(size) / 2;
  return {
    x: box.left - origin.left + middle(style.left, style.width),
    y: box.top - origin.top + middle(style.top, style.height),
  };
}

class Router {
  private readonly dots: Map<Course, Spot>;
  /** The height of each row of dots. */
  private readonly rows: Map<number, number>;
  private readonly taken: Set<string>;
  /** The lines that go down each lane. */
  private readonly columns = new Map<number, Line[]>();
  private readonly crossings = new Tracks();
  private readonly passes = new Tracks();

  constructor(board: HTMLElement, courses: Course[]) {
    const origin = board.getBoundingClientRect();
    this.dots = new Map(courses.map((c) => [c, dotOf(c, origin)]));
    this.rows = new Map(courses.map((c) => [c.row, this.dots.get(c)!.y]));
    this.taken = new Set(courses.map((c) => `${c.lane},${c.row}`));
  }

  route(line: Line): Spot[] {
    const { from, to } = line;
    const a = this.dots.get(from)!;
    const b = this.dots.get(to)!;
    const isSameLane = from.lane === to.lane;

    if (this.goDown(from.lane, line)) {
      if (isSameLane) return [a, b];
      const y = this.crossAbove(to.row, line, a.x, b.x);
      return [a, { x: a.x, y }, { x: b.x, y }, b];
    }

    const next = from.row + 1;
    if (this.goDown(to.lane, line)) {
      const y = this.crossAbove(next, line, a.x, b.x);
      return [a, { x: a.x, y }, { x: b.x, y }, b];
    }

    // Both lanes are taken, so the line goes down at the left of the end's lane and enters the dot from its side.
    const track = this.passes.take(String(to.lane), line, from.row, to.row);
    const x = b.x - PASS_BESIDE - track * TRACK;
    if (isSameLane) return [a, { x, y: a.y }, { x, y: b.y }, b];
    const y = this.crossAbove(next, line, a.x, x);
    return [a, { x: a.x, y }, { x, y }, { x, y: b.y }, b];
  }

  /** Takes a lane for a line that can go down it, through no other course and over no line it cannot join. */
  private goDown(lane: number, line: Line): boolean {
    for (let row = line.from.row + 1; row < line.to.row; row += 1) {
      if (this.taken.has(`${lane},${row}`)) return false;
    }

    const others = this.columns.get(lane) ?? [];
    const isBusy = others.some(
      (other) =>
        !canJoin(other, line) &&
        other.from.row < line.to.row &&
        other.to.row > line.from.row,
    );
    if (isBusy) return false;

    this.columns.set(lane, [...others, line]);
    return true;
  }

  /** The height of a line that crosses above a row, between two points of it. */
  private crossAbove(row: number, line: Line, from: number, to: number) {
    const track = this.crossings.take(String(row), line, from, to);
    return (this.rows.get(row) ?? 0) - CROSS_ABOVE - track * TRACK;
  }
}

/**
 * Hands out parallel tracks. Lines that can join share a track and other lines
 * never overlap.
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

/** A path through points, with its corners rounded. */
function rounded(points: Spot[]): string {
  const [first] = points;
  const last = points[points.length - 1];
  const corners = points
    .slice(1, -1)
    .map((_, index) => corner(points, index + 1));
  return `M${first.x} ${first.y}${corners.join("")}L${last.x} ${last.y}`;
}

function corner(points: Spot[], at: number): string {
  const [before, point, after] = points.slice(at - 1, at + 2);
  const lengthIn = Math.hypot(point.x - before.x, point.y - before.y);
  const lengthOut = Math.hypot(after.x - point.x, after.y - point.y);
  if (!lengthIn || !lengthOut) return "";

  // Two corners share the stretch between them; the first and last stretches have one corner each.
  const roomIn = at === 1 ? lengthIn : lengthIn / 2;
  const roomOut = at === points.length - 2 ? lengthOut : lengthOut / 2;
  const radius = Math.min(CORNER, roomIn, roomOut);
  const towards = (end: Spot, length: number) => {
    const share = radius / length;
    return `${point.x + (end.x - point.x) * share} ${point.y + (end.y - point.y) * share}`;
  };
  return `L${towards(before, lengthIn)}Q${point.x} ${point.y} ${towards(after, lengthOut)}`;
}
