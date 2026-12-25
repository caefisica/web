// The places as markers. Those that would overlap share one, with their count.
import { chase, reducedMotion } from "./motion";
import type { Place } from "./places";
import type { Surface } from "./surface";
import type { View } from "./view";

/** The places that share a marker, the biggest first: it leads the cluster. */
export interface Cluster {
  x: number;
  y: number;
  r: number;
  places: Place[];
  n: number;
}

/**
 * What is drawn for the cluster its first place leads. It leaves the marker it
 * splits from, and slides into the one it joins, instead of jumping.
 */
export interface Marker {
  x: number;
  y: number;
  /** How far it is drawn from where it belongs. */
  dx: number;
  dy: number;
  r: number;
  alpha: number;
  /** How far its label has appeared, 0 … 1. */
  label: number;
  /** The label side last used, tried first so that it does not flip about. */
  side: number;
}

const CLUSTER_PX = 26;
const MARKER_MS = 70;
/** How much a pointer may miss a marker by. */
const SLOP_PX = 6;
/** The radius of a marker that joins another. */
const JOINED_R = 3;
/** A place that faces the viewer less than this is at the edge of the disc. */
export const LIMB = 0.05;

export class Markers {
  clusters: Cluster[] = [];
  /** By the id of the place that leads each. */
  private readonly byLead = new Map<string, Marker>();
  /** The place that led each place's cluster in the last frame. */
  private readonly leads = new Map<string, string>();

  /** `places` come biggest first. */
  constructor(
    private readonly places: Map<string, Place>,
    private readonly isShown: (place: Place) => boolean,
  ) {}

  of(cluster: Cluster): Marker {
    return this.byLead.get(cluster.places[0].id)!;
  }

  holding(id: string | undefined): Cluster | undefined {
    return this.clusters.find((c) => c.places.some((p) => p.id === id));
  }

  /** The cluster nearest to a point of the screen, among those it touches. */
  at(x: number, y: number): Cluster | undefined {
    let best: Cluster | undefined;
    let least = Infinity;
    for (const c of this.clusters) {
      const distance = Math.hypot(c.x - x, c.y - y);
      if (distance > c.r + SLOP_PX || distance >= least) continue;
      best = c;
      least = distance;
    }
    return best;
  }

  /** Clusters the places for this view and moves each marker towards its own. Returns whether any still moves. */
  update(view: View, dt: number): boolean {
    this.clusters = this.cluster(view);
    const home = new Map<string, Cluster>();
    for (const c of this.clusters) for (const p of c.places) home.set(p.id, c);
    for (const c of this.clusters) this.appear(c);

    const step = reducedMotion.matches ? 1 : chase(dt, MARKER_MS);
    let isMoving = false;
    for (const [id, marker] of this.byLead) {
      const c = home.get(id);
      const state = c
        ? this.approach(id, marker, c, step)
        : this.fadeOut(id, marker, view, step);
      if (state === "gone") this.byLead.delete(id);
      if (state === "moving") isMoving = true;
    }

    this.leads.clear();
    for (const [id, c] of home) this.leads.set(id, c.places[0].id);
    return isMoving;
  }

  // Places merge greedily, largest first, into the marker within reach.
  private cluster(view: View): Cluster[] {
    const clusters: Cluster[] = [];
    for (const place of this.places.values()) {
      if (!this.isShown(place)) continue;
      const [x, y, facing] = view.project(place);
      if (facing <= LIMB) continue;

      const near = clusters.find(
        (c) => Math.hypot(c.x - x, c.y - y) < CLUSTER_PX,
      );
      if (near) {
        near.places.push(place);
        near.n += place.n;
      } else clusters.push({ x, y, r: 0, places: [place], n: place.n });
    }

    for (const c of clusters) {
      c.r = Math.min(18, 4 + 1.3 * Math.sqrt(c.n));
      // A group needs room for its count.
      if (c.places.length > 1) c.r = Math.max(c.r, 8);
    }
    return clusters;
  }

  // A cluster that has no marker yet gets one where its place was drawn before.
  private appear(c: Cluster): void {
    const id = c.places[0].id;
    if (this.byLead.has(id)) return;

    const parent = this.byLead.get(this.leads.get(id) ?? "");
    const { x, y } = parent ?? c;
    this.byLead.set(id, {
      x,
      y,
      dx: x - c.x,
      dy: y - c.y,
      r: parent ? JOINED_R : c.r,
      alpha: parent ? 0 : 1,
      label: 0,
      side: 0,
    });
  }

  private approach(
    id: string,
    m: Marker,
    c: Cluster,
    step: number,
  ): "moving" | "still" | "gone" {
    const lead = c.places[0].id;
    const isLead = lead === id;
    if (this.leads.get(id) !== lead) {
      m.dx = m.x - c.x;
      m.dy = m.y - c.y;
    }

    const r = isLead ? c.r : JOINED_R;
    m.dx -= m.dx * step;
    m.dy -= m.dy * step;
    m.x = c.x + m.dx;
    m.y = c.y + m.dy;
    m.r += (r - m.r) * step;
    m.alpha += (Number(isLead) - m.alpha) * step;

    if (!isLead && m.alpha < 0.02) return "gone";
    const rest = Math.hypot(m.dx, m.dy) + Math.abs(m.r - r);
    return rest > 0.1 || (isLead && m.alpha < 0.99) ? "moving" : "still";
  }

  // The marker of a country that is no longer lit fades where it stands. One
  // that went behind the globe is gone at once.
  private fadeOut(
    id: string,
    m: Marker,
    view: View,
    step: number,
  ): "moving" | "gone" {
    const place = this.places.get(id);
    if (!place || this.isShown(place)) return "gone";
    const [x, y, facing] = view.project(place);
    if (facing <= LIMB) return "gone";

    m.x = x;
    m.y = y;
    m.alpha -= m.alpha * step;
    return m.alpha > 0.02 ? "moving" : "gone";
  }

  paint({ ctx, colors }: Surface, isOn: (cluster: Cluster) => boolean): void {
    const leading = new Map(this.clusters.map((c) => [c.places[0].id, c]));
    // Those on their way into another go under it.
    const order = [...this.byLead].sort(
      ([a], [b]) => Number(leading.has(a)) - Number(leading.has(b)),
    );

    ctx.lineWidth = 2;
    ctx.strokeStyle = colors.bg;
    ctx.font = "600 11px Jost, sans-serif";
    ctx.textAlign = "center";
    ctx.textBaseline = "middle";
    for (const [id, m] of order) {
      const c = leading.get(id);
      const on = c !== undefined && isOn(c);

      ctx.beginPath();
      ctx.arc(m.x, m.y, m.r + (on ? 2 : 0), 0, 2 * Math.PI);
      ctx.fillStyle = colors.accent;
      ctx.globalAlpha = (on ? 1 : 0.88) * m.alpha;
      ctx.fill();
      ctx.globalAlpha = m.alpha;
      ctx.stroke();

      if (!c || c.places.length === 1) continue;
      ctx.fillStyle = "#fff";
      ctx.fillText(String(c.places.length), m.x, m.y + 0.5);
    }
    ctx.globalAlpha = 1;
  }
}
