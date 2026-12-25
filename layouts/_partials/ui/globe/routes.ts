// The paths of people from place to place.
import { reducedMotion } from "./motion";
import type { Place, Traveller } from "./places";
import { between, clamp, RAD, slerp, vec } from "./sphere";
import type { Surface } from "./surface";
import type { View } from "./view";

type Spot = [x: number, y: number];

/** An arc rises to this share of the radius for every radian it spans. */
const LIFT = 0.12;
const DRAW_MS = 900;
const HEAD_PX = 7;

export class Routes {
  private shown: Traveller[] = [];
  /** The person whose path is drawn on top. */
  private focus?: string;
  private start = 0;

  constructor(private readonly places: Map<string, Place>) {}

  stopsOf(person: Traveller): Place[] {
    return person.path.flatMap((id) => this.places.get(id) ?? []);
  }

  show(people: Traveller[], focus?: string): void {
    this.shown = people;
    this.focus = focus;
    this.start = performance.now();
  }

  /** Brings one path to the front, or none. Returns whether that changed anything. */
  highlight(slug: string | undefined): boolean {
    if (slug === this.focus) return false;
    this.focus = slug;
    return true;
  }

  /** The legs draw in order after show(). Returns whether there is more to draw. */
  paint({ ctx, view, colors }: Surface): boolean {
    if (!this.shown.length) return false;
    const t = reducedMotion.matches
      ? 1
      : clamp((performance.now() - this.start) / DRAW_MS, 0, 1);
    const drawn = 1 - (1 - t) ** 3;

    ctx.strokeStyle = colors.accent;
    ctx.fillStyle = colors.accent;
    ctx.lineCap = "round";
    ctx.lineJoin = "round";

    const screen = view.lifted();
    const isAlone = this.shown.length === 1;
    const isFocus = (person: Traveller) => person.slug === this.focus;
    const order = [...this.shown].sort(
      (a, b) => Number(isFocus(a)) - Number(isFocus(b)),
    );
    for (const person of order) {
      const isOn = isAlone || isFocus(person);
      ctx.globalAlpha = isOn ? 1 : this.focus ? 0.12 : 0.4;
      ctx.lineWidth = isOn ? 2 : 1.25;
      paintPath(ctx, this.stopsOf(person), drawn, screen, isOn);
    }
    ctx.globalAlpha = 1;
    return t < 1;
  }
}

function paintPath(
  ctx: CanvasRenderingContext2D,
  stops: Place[],
  drawn: number,
  screen: ReturnType<View["lifted"]>,
  hasArrows: boolean,
): void {
  const reach = drawn * (stops.length - 1);
  for (let i = 0; i < stops.length - 1 && i < reach; i++) {
    const share = Math.min(1, reach - i);
    const end = paintLeg(ctx, stops[i], stops[i + 1], share, screen);
    if (hasArrows && end) paintArrow(ctx, ...end);
  }
}

// A leg is a great circle lifted off the ground in proportion to its length, so a long
// one reads as a flight. Draws the given share of it and returns its last two points.
function paintLeg(
  ctx: CanvasRenderingContext2D,
  from: Place,
  to: Place,
  share: number,
  screen: ReturnType<View["lifted"]>,
): [Spot, Spot] | undefined {
  const a = vec(from);
  const b = vec(to);
  const omega = between(a, b);
  const n = clamp(Math.ceil(omega / RAD), 12, 120);

  let isDrawing = false;
  let tip: Spot | undefined;
  let back: Spot | undefined;
  ctx.beginPath();
  for (let s = 0; s <= n; s++) {
    const u = (share * s) / n;
    const height = LIFT * omega * Math.sin(Math.PI * u);
    const [x, y, isSeen] = screen(slerp(a, b, u, omega), height);
    if (!isSeen) {
      isDrawing = false;
      continue;
    }

    if (isDrawing) ctx.lineTo(x, y);
    else ctx.moveTo(x, y);
    isDrawing = true;
    back = tip;
    tip = [x, y];
  }
  ctx.stroke();

  return tip && back ? [back, tip] : undefined;
}

// A small head on a leg's end shows which way the person went.
function paintArrow(
  ctx: CanvasRenderingContext2D,
  [x0, y0]: Spot,
  [x1, y1]: Spot,
): void {
  const angle = Math.atan2(y1 - y0, x1 - x0);
  ctx.beginPath();
  ctx.moveTo(x1, y1);
  for (const side of [-0.45, 0.45]) {
    ctx.lineTo(
      x1 - HEAD_PX * Math.cos(angle + side),
      y1 - HEAD_PX * Math.sin(angle + side),
    );
  }
  ctx.closePath();
  ctx.fill();
}
