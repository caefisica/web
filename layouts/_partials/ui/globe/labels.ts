// The names on the map. Each takes free room beside its marker, or stays out.
import { LIMB, type Cluster, type Markers } from "./markers";
import { reducedMotion } from "./motion";
import type { Town } from "./places";
import type { Surface } from "./surface";
import type { View } from "./view";

type Box = [left: number, top: number, right: number, bottom: number];

const TOWN_R = 2.5;

/** The room of the canvas that markers and names have taken. */
export class Room {
  private readonly taken: Box[];

  constructor(
    private readonly view: View,
    clusters: Cluster[],
  ) {
    this.taken = clusters.map(({ x, y, r }) => [x - r, y - r, x + r, y + r]);
  }

  /**
   * Takes the first free side of a circle for a label of this width: the last
   * one it had, then right, left, above and below.
   */
  take(
    { x: cx, y: cy, r }: { x: number; y: number; r: number },
    width: number,
    last = 0,
  ): { x: number; y: number; side: number } | undefined {
    const gap = r + 5;
    const spots: [number, number][] = [
      [cx + gap, cy],
      [cx - gap - width, cy],
      [cx - width / 2, cy - gap - 4],
      [cx - width / 2, cy + gap + 4],
    ];

    for (const side of [last, 0, 1, 2, 3]) {
      const [x, y] = spots[side];
      const box: Box = [x - 2, y - 8, x + width + 2, y + 8];
      if (!this.isFree(box)) continue;
      this.taken.push(box);
      return { x, y, side };
    }
    return undefined;
  }

  private isFree([left, top, right, bottom]: Box): boolean {
    const { width, height } = this.view;
    if (left < 0 || right > width || top < 0 || bottom > height) return false;
    return !this.taken.some(
      (t) => t[0] < right && left < t[2] && t[1] < bottom && top < t[3],
    );
  }
}

function startText({ ctx, colors }: Surface): void {
  ctx.font = "500 12px Jost, sans-serif";
  ctx.textAlign = "left";
  ctx.textBaseline = "middle";
  ctx.lineJoin = "round";
  ctx.lineWidth = 3;
  ctx.strokeStyle = colors.bg;
}

/**
 * Names each marker after its biggest place, biggest marker first. Returns
 * whether any name is still appearing.
 */
export function paintLabels(
  surface: Surface,
  markers: Markers,
  room: Room,
  hovered: Cluster | undefined,
): boolean {
  const { ctx, colors } = surface;
  let isAppearing = false;
  startText(surface);

  for (const c of markers.clusters) {
    const marker = markers.of(c);
    const [lead, ...others] = c.places;
    const text = lead.short + (others.length ? ` y ${others.length} más` : "");
    const spot = room.take(c, ctx.measureText(text).width, marker.side);
    if (!spot) {
      marker.label = 0;
      continue;
    }

    marker.side = spot.side;
    marker.label = reducedMotion.matches ? 1 : Math.min(1, marker.label + 0.12);
    if (marker.label < 1) isAppearing = true;

    const isHovered = lead.id === hovered?.places[0].id;
    ctx.globalAlpha = marker.label;
    ctx.fillStyle = isHovered ? colors.accent : colors.fg;
    ctx.strokeText(text, spot.x + marker.dx, spot.y + marker.dy);
    ctx.fillText(text, spot.x + marker.dx, spot.y + marker.dy);
  }
  ctx.globalAlpha = 1;
  return isAppearing;
}

/** Names towns in the room the places leave. One under a marker keeps only its name. */
export function paintTowns(
  surface: Surface,
  towns: Town[],
  clusters: Cluster[],
  room: Room,
): void {
  const { ctx, view, colors } = surface;
  startText(surface);

  for (const town of towns) {
    const [x, y, facing] = view.project(town);
    if (facing <= LIMB) continue;

    const marker = clusters.find(
      (c) => Math.hypot(c.x - x, c.y - y) < c.r + TOWN_R,
    );
    if (!marker) {
      ctx.beginPath();
      ctx.arc(x, y, TOWN_R, 0, 2 * Math.PI);
      ctx.fillStyle = colors.fg;
      ctx.fill();
      ctx.stroke();
    }

    const width = ctx.measureText(town.name).width;
    const spot = room.take(marker ?? { x, y, r: TOWN_R }, width);
    if (!spot) continue;
    ctx.fillStyle = colors.muted;
    ctx.strokeText(town.name, spot.x, spot.y);
    ctx.fillText(town.name, spot.x, spot.y);
  }
}
