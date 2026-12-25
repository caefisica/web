// The geometry of the sphere, in degrees unless a name says otherwise.

export const RAD = Math.PI / 180;

export interface Point {
  lat: number;
  lon: number;
}

/** A point as a unit vector from the centre of the sphere. */
export type Vec = [number, number, number];

export function clamp(v: number, lo: number, hi: number): number {
  return Math.min(hi, Math.max(lo, v));
}

export function wrap(lon: number): number {
  return ((((lon + 180) % 360) + 360) % 360) - 180;
}

export function vec({ lat, lon }: Point): Vec {
  const p = lat * RAD;
  const l = lon * RAD;
  return [Math.cos(p) * Math.cos(l), Math.cos(p) * Math.sin(l), Math.sin(p)];
}

/** The angle between two vectors, in radians. */
export function between(a: Vec, b: Vec): number {
  const dot = a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
  return Math.acos(clamp(dot, -1, 1));
}

/** The great circle from a to b, `omega` radians apart, at t = 0 … 1. */
export function slerp(a: Vec, b: Vec, t: number, omega: number): Vec {
  if (omega < 1e-9) return a;
  const s = Math.sin(omega);
  const ka = Math.sin((1 - t) * omega) / s;
  const kb = Math.sin(t * omega) / s;
  return [ka * a[0] + kb * b[0], ka * a[1] + kb * b[1], ka * a[2] + kb * b[2]];
}

function angle(a: Point, b: Point): number {
  const h =
    Math.sin(((b.lat - a.lat) * RAD) / 2) ** 2 +
    Math.cos(a.lat * RAD) *
      Math.cos(b.lat * RAD) *
      Math.sin(((b.lon - a.lon) * RAD) / 2) ** 2;
  return (2 * Math.asin(Math.sqrt(h))) / RAD;
}

/** The mean of some points, and the widest arc they cover around it. */
export function centre(points: Point[]): Point & { arc: number } {
  let [x, y, z] = [0, 0, 0];
  for (const point of points) {
    const v = vec(point);
    x += v[0];
    y += v[1];
    z += v[2];
  }

  const mean = {
    lat: Math.atan2(z, Math.hypot(x, y)) / RAD,
    lon: Math.atan2(y, x) / RAD,
  };
  const arc = Math.max(0, ...points.map((point) => 2 * angle(mean, point)));
  return { ...mean, arc };
}
