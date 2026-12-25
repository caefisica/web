// What every layer of the globe paints on.
import type { View } from "./view";

const COLORS = ["fg", "bg", "surface", "line", "muted", "accent"] as const;

export type Colors = Record<(typeof COLORS)[number], string>;

export interface Surface {
  ctx: CanvasRenderingContext2D;
  view: View;
  colors: Colors;
}

export function readColors(canvas: HTMLCanvasElement): Colors {
  const style = getComputedStyle(canvas);
  const colors = COLORS.map((name) => [
    name,
    style.getPropertyValue(`--${name}`).trim(),
  ]);
  return Object.fromEntries(colors) as Colors;
}

export function paintDisc({ ctx, view, colors }: Surface): void {
  const { width, height, radius } = view;
  ctx.clearRect(0, 0, width, height);

  ctx.beginPath();
  ctx.arc(width / 2, height / 2, radius, 0, 2 * Math.PI);
  ctx.fillStyle = colors.surface;
  ctx.fill();
  ctx.strokeStyle = colors.line;
  ctx.lineWidth = 1;
  ctx.stroke();
}
