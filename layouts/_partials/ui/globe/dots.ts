// The land as a grid of dots.
import { inside, type Mask, type Masks } from "./masks";
import { clamp, RAD } from "./sphere";
import type { Surface } from "./surface";
import type { View } from "./view";

// Dot rows at level 0 sit 180/190 ≈ 0.95° apart, and each zoom doubling
// halves the spacing. Level 7 is about 0.0074°, under the 0.01° detail mask.
const ROWS = 190;
const MAX_LEVEL = 7;
/** The part of each doubling of the zoom over which a level's own dots appear. */
const FADE = 0.3;

/** A tone has a path for the dots kept from the level below and one for those fading in. */
interface Tone {
  kept: Path2D;
  added: Path2D;
}

/**
 * The nearest zoom, at or under this one, where no dot is half faded. A view at
 * rest there has one even grid.
 */
export function evenZoom(zoom: number): number {
  const z = Math.log2(zoom);
  const level = Math.floor(z);
  if (level < 1 || level >= MAX_LEVEL || z - level >= FADE) return zoom;
  return 2 ** level;
}

/**
 * The land on a canvas of its own. Placing its thousands of dots takes far
 * longer than the rest of a frame, and most frames move only markers and names
 * over a globe at rest.
 */
export class Land {
  private readonly ctx = document.createElement("canvas").getContext("2d")!;
  /** What the canvas shows. */
  private drawn: unknown[] = [];

  /** `lit` and `masks` count as changed when they are another object. */
  paint({ ctx, view, colors }: Surface, masks: Masks, lit: string[]): void {
    // The first frames come before the masks do.
    if (!masks.land.length) return;

    const { canvas } = this.ctx;
    const { width, height } = ctx.canvas;
    const { lon, lat, zoom } = view;
    const wanted = [width, height, lon, lat, zoom, colors.fg, masks, lit];

    if (wanted.some((value, i) => value !== this.drawn[i])) {
      this.drawn = wanted;
      canvas.width = width;
      canvas.height = height;
      this.ctx.setTransform(ctx.getTransform());
      paintDots({ ctx: this.ctx, view, colors }, masks, lit);
    }

    // Pixel for pixel: the canvases have the same size.
    ctx.save();
    ctx.resetTransform();
    ctx.drawImage(canvas, 0, 0);
    ctx.restore();
  }
}

/** Paints the dots of the land, those of the lit countries brighter than their neighbours'. */
function paintDots(
  { ctx, view, colors }: Surface,
  masks: Masks,
  lit: string[],
): void {
  const z = Math.log2(Math.max(view.zoom, 1));
  const level = Math.min(MAX_LEVEL, Math.floor(z));
  const fade = level === MAX_LEVEL ? 1 : Math.min(1, (z - level) / FADE);

  const plain: Tone = { kept: new Path2D(), added: new Path2D() };
  const bright: Tone = { kept: new Path2D(), added: new Path2D() };
  const litMasks = lit.flatMap((code) => masks.countries.get(code) ?? []);
  placeDots(view, level, masks.land, (lat, lon) =>
    litMasks.some((mask) => inside([mask], lat, lon)) ? bright : plain,
  );

  ctx.fillStyle = colors.fg;
  for (const [tone, alpha] of [
    [plain, 0.3],
    [bright, 0.62],
  ] as const) {
    ctx.globalAlpha = alpha;
    ctx.fill(tone.kept);
    ctx.globalAlpha = alpha * fade;
    ctx.fill(tone.added);
  }
  ctx.globalAlpha = 1;
}

// The dots of level L sit on rows i·s and, in each row, columns k·360/n.
// Level L+1 keeps every one of them and adds the odd rows and columns, so
// a dot never moves as the zoom grows; the added ones fade in. A dot keeps one
// size through every level, or all of them would shrink at once at each step.
function placeDots(
  view: View,
  level: number,
  land: Mask[],
  toneAt: (lat: number, lon: number) => Tone,
): void {
  const { width, height, radius: R } = view;
  const step = 180 / (ROWS << level);
  const spacing = ((R / Math.max(view.zoom, 1)) * Math.PI) / ROWS;
  const size = clamp(spacing * 0.36, 0.9, 2.6);

  const { first, last, lonReach } = rowsInView(view, step);
  const sinView = Math.sin(view.lat * RAD);
  const cosView = Math.cos(view.lat * RAD);
  for (let i = first; i <= last; i++) {
    const lat = -90 + i * step;
    const n =
      (1 << level) * Math.max(1, Math.round(2 * ROWS * Math.cos(lat * RAD)));
    const colStep = 360 / n;

    // What View.project() works out, with the terms the whole row shares taken out.
    const cosLat = Math.cos(lat * RAD);
    const up = Math.sin(lat * RAD);
    const across = R * cosLat;
    const k0 = Math.floor((view.lon - lonReach + 180) / colStep);
    const k1 = Math.ceil((view.lon + lonReach + 180) / colStep);

    for (let k = k0; k <= k1 && k - k0 < n; k++) {
      const column = ((k % n) + n) % n;
      const lon = -180 + column * colStep;
      const dl = (lon - view.lon) * RAD;
      const front = cosLat * Math.cos(dl);
      const facing = sinView * up + cosView * front;
      const x = width / 2 + across * Math.sin(dl);
      const y = height / 2 - R * (cosView * up - sinView * front);
      if (facing <= 0 || x < -4 || y < -4 || x > width + 4 || y > height + 4)
        continue;
      if (!inside(land, lat, lon)) continue;

      const isAdded = level > 0 && ((i & 1) === 1 || (column & 1) === 1);
      const path = toneAt(lat, lon)[isAdded ? "added" : "kept"];
      // Dots shrink toward the limb, as a sphere's surface does.
      const r = size * (0.45 + 0.55 * Math.sqrt(facing));
      path.moveTo(x + r, y);
      path.arc(x, y, r, 0, 2 * Math.PI);
    }
  }
}

/** The rows of dots in view, from first to last, and how far to each side they show. */
function rowsInView(
  view: View,
  step: number,
): { first: number; last: number; lonReach: number } {
  // Angular radius of the visible cap.
  const corner = Math.hypot(view.width, view.height) / 2;
  const reach = Math.asin(Math.min(1, corner / view.radius)) / RAD;
  const latLo = Math.max(-90 + step, view.lat - reach);
  const latHi = Math.min(90 - step, view.lat + reach);

  const isPolar = view.lat + reach >= 90 || view.lat - reach <= -90;
  const widest = Math.sin(reach * RAD) / Math.cos(view.lat * RAD);
  return {
    first: Math.ceil((latLo + 90) / step),
    last: Math.floor((latHi + 90) / step),
    lonReach: isPolar
      ? 180
      : Math.min(180, Math.asin(Math.min(1, widest)) / RAD + step),
  };
}
