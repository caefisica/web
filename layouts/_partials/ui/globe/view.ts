// Which part of the sphere the canvas shows, and how that moves.
import { evenZoom } from "./dots";
import { chase, reducedMotion } from "./motion";
import { clamp, RAD, wrap, type Point, type Vec } from "./sphere";

export interface Camera extends Point {
  zoom: number;
}

interface Flight {
  from: Camera;
  to: Camera;
  start: number;
  ms: number;
}

/** A zoom under way: the ground that has to stay under a point of the screen. */
interface Zooming {
  zoom: number;
  x: number;
  y: number;
  ground: Point;
}

const MIN_ZOOM = 0.8;
const MAX_ZOOM = 512;
const ZOOM_MS = 90;

export class View implements Camera {
  lon = 0;
  lat = 0;
  zoom = 1;
  width = 0;
  height = 0;
  private flight?: Flight;
  private zooming?: Zooming;

  /** `onMove` asks for a frame, where advance() moves the view along. */
  constructor(private readonly onMove: () => void) {}

  /** The globe fills the shorter side at zoom 1. */
  get radius(): number {
    return Math.min(this.width, this.height) * 0.45 * this.zoom;
  }

  get isClosest(): boolean {
    return this.zoom >= MAX_ZOOM * 0.99;
  }

  /** The zoom at which an arc of `degrees` spans most of the shorter side. */
  fitZoom(degrees: number): number {
    const side = Math.min(this.width, this.height);
    const half = Math.sin((Math.min(degrees, 170) / 2) * RAD);
    const zoom = (side * 0.42) / (side * 0.45 * half);
    return evenZoom(clamp(zoom, MIN_ZOOM, MAX_ZOOM));
  }

  /** Where a point falls on the screen, and the cosine of its angle to the viewer: over 0 it faces them. */
  project({ lat, lon }: Point): [x: number, y: number, facing: number] {
    const p = lat * RAD;
    const dl = (lon - this.lon) * RAD;
    const p0 = this.lat * RAD;
    const cp = Math.cos(p);

    const x = cp * Math.sin(dl);
    const y = Math.cos(p0) * Math.sin(p) - Math.sin(p0) * cp * Math.cos(dl);
    const facing =
      Math.sin(p0) * Math.sin(p) + Math.cos(p0) * cp * Math.cos(dl);
    const R = this.radius;
    return [this.width / 2 + R * x, this.height / 2 - R * y, facing];
  }

  /** The ground under a point of the screen, if the globe is there. */
  private groundAt(sx: number, sy: number): Point | undefined {
    const x = sx - this.width / 2;
    const y = this.height / 2 - sy;
    const rho = Math.hypot(x, y);
    const R = this.radius;
    if (rho > R) return undefined;
    if (rho === 0) return { lat: this.lat, lon: this.lon };

    const c = Math.asin(rho / R);
    const p0 = this.lat * RAD;
    const lat = Math.asin(
      Math.cos(c) * Math.sin(p0) + (y * Math.sin(c) * Math.cos(p0)) / rho,
    );
    const dl = Math.atan2(
      x * Math.sin(c),
      rho * Math.cos(c) * Math.cos(p0) - y * Math.sin(c) * Math.sin(p0),
    );
    return { lat: lat / RAD, lon: wrap(this.lon + dl / RAD) };
  }

  /**
   * Where a point lifted off the ground lands on the screen, and whether it
   * shows. The terms of the view are worked out once for all the points of a
   * frame.
   */
  lifted(): (v: Vec, lift: number) => [x: number, y: number, seen: boolean] {
    const R = this.radius;
    const cx = this.width / 2;
    const cy = this.height / 2;
    const cl = Math.cos(this.lon * RAD);
    const sl = Math.sin(this.lon * RAD);
    const cp = Math.cos(this.lat * RAD);
    const sp = Math.sin(this.lat * RAD);

    return (v, lift) => {
      const front = v[0] * cl + v[1] * sl;
      const x = v[1] * cl - v[0] * sl;
      const y = cp * v[2] - sp * front;
      const z = sp * v[2] + cp * front;
      const k = 1 + lift;
      // A point behind the globe still shows where it clears the disc.
      const seen = z > 0 || Math.hypot(x, y) * k > 1;
      return [cx + R * x * k, cy - R * y * k, seen];
    };
  }

  jumpTo({ lon, lat, zoom }: Camera): void {
    Object.assign(this, { lon, lat, zoom });
  }

  stop(): void {
    this.flight = undefined;
    this.zooming = undefined;
  }

  rotate(dx: number, dy: number): void {
    const deg = 1 / (this.radius * RAD);
    const across = deg / Math.max(0.2, Math.cos(this.lat * RAD));
    this.lon = wrap(this.lon - dx * across);
    this.lat = clamp(this.lat + dy * deg, -85, 85);
    this.onMove();
  }

  flyTo({ lon, lat, zoom }: Camera): void {
    const from = { lon: this.lon, lat: this.lat, zoom: this.zoom };
    const change = Math.abs(Math.log(zoom / from.zoom));
    const ms = reducedMotion.matches ? 0 : clamp(600 + 110 * change, 600, 1200);
    const to = { lon, lat, zoom };

    this.zooming = undefined;
    this.flight = { from, to, start: performance.now(), ms };
    this.onMove();
  }

  /**
   * Zooms over some frames, the ground under (x, y) staying put. The factor
   * counts from where a zoom under way ends, so quick notches or presses add up.
   */
  zoomBy(factor: number, x = this.width / 2, y = this.height / 2): void {
    const goal = this.zooming?.zoom ?? this.zoom;
    const zoom = clamp(goal * factor, MIN_ZOOM, MAX_ZOOM);
    const ground = this.groundAt(x, y);

    this.flight = undefined;
    this.zooming = ground
      ? { zoom, x, y, ground }
      : {
          zoom,
          x: this.width / 2,
          y: this.height / 2,
          ground: { lat: this.lat, lon: this.lon },
        };
    this.onMove();
  }

  /** Zooms at once, the ground under (x, y) staying put. */
  zoomAt(x: number, y: number, factor: number): void {
    const zoom = clamp(this.zoom * factor, MIN_ZOOM, MAX_ZOOM);
    const ground = this.groundAt(x, y);
    if (ground) this.settleAt({ zoom, x, y, ground });
    else this.zoom = zoom;
    this.onMove();
  }

  /** Moves the view one frame along. Returns whether there is more to go. */
  advance(now: number, dt: number): boolean {
    if (this.flight) return this.fly(this.flight, now);
    if (!this.zooming) return false;

    const { zoom } = this.zooming;
    const left = Math.log(zoom / this.zoom);
    const isDone = reducedMotion.matches || Math.abs(left) < 0.002;
    const next = isDone
      ? zoom
      : this.zoom * Math.exp(left * chase(dt, ZOOM_MS));

    this.settleAt({ ...this.zooming, zoom: next });
    if (isDone) this.zooming = undefined;
    return !isDone;
  }

  private fly({ from, to, start, ms }: Flight, now: number): boolean {
    const t = ms ? clamp((now - start) / ms, 0, 1) : 1;
    const eased = t < 0.5 ? 4 * t ** 3 : 1 - (2 - 2 * t) ** 3 / 2;
    const ratio = to.zoom / from.zoom;

    // Close up, a degree covers more of the screen. The turn follows the zoom so
    // that the ground crosses the screen at an even pace.
    const turned =
      Math.abs(ratio - 1) < 0.01
        ? eased
        : (1 - ratio ** -eased) / (1 - 1 / ratio);
    this.lon = wrap(from.lon + wrap(to.lon - from.lon) * turned);
    this.lat = from.lat + (to.lat - from.lat) * turned;
    this.zoom = from.zoom * ratio ** eased;

    if (t === 1) this.flight = undefined;
    return t < 1;
  }

  // Two passes correct the curvature that the first one leaves.
  private settleAt({ zoom, x, y, ground }: Zooming): void {
    this.zoom = zoom;
    for (let pass = 0; pass < 2; pass++) {
      const now = this.groundAt(x, y);
      if (!now) break;
      this.lon = wrap(this.lon + wrap(ground.lon - now.lon));
      this.lat = clamp(this.lat + ground.lat - now.lat, -85, 85);
    }
  }
}
