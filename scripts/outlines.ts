// Writes data/outlines.json: the outline of each country of data/abroad.yaml on
// its own square, as an SVG path, and the numbers that place a city on it. The
// projection is Mercator, with both axes in degrees of longitude:
//   x = scale * lon + x0
//   y = y0 - scale * degrees(ln(tan(45° + lat / 2)))
// layouts/_partials/posgrado/outline.html repeats it.
import { YAML } from "bun";
import { readFile, writeFile } from "node:fs/promises";
import { countryShapes, readCountries, rings, type Point } from "./atlas";

const OUT = "data/outlines.json";
const SIZE = 240;
const MARGIN = 10;
/** Points closer than this, and islands smaller than its square, are dropped. */
const DETAIL = 1.5;

// Overseas lands and far islands would shrink the country to a corner of the
// square. Only rings inside [west, south, east, north] are drawn.
const REACH: Record<string, [number, number, number, number]> = {
  BR: [-75, -34, -34, 6],
  CA: [-142, 41, -52, 75],
  CL: [-77, -56, -66, -17],
  CO: [-80, -5, -66, 13],
  ES: [-10, 35, 5, 44],
  FR: [-5.5, 41, 10, 51.5],
  NL: [3, 50, 8, 54],
  US: [-126, 24, -66, 50],
};

const mercator = ([lon, lat]: Point): Point => [
  lon,
  (Math.log(Math.tan(Math.PI / 4 + (lat * Math.PI) / 360)) * 180) / Math.PI,
];

function isWithinReach(ring: Point[], code: string): boolean {
  const reach = REACH[code];
  if (!reach) return true;
  const [west, south, east, north] = reach;
  return ring.every(
    ([lon, lat]) => lon >= west && lon <= east && lat >= south && lat <= north,
  );
}

function simplify(ring: Point[]): Point[] {
  const kept = [ring[0]];
  for (const point of ring) {
    const last = kept[kept.length - 1];
    if (Math.hypot(point[0] - last[0], point[1] - last[1]) >= DETAIL)
      kept.push(point);
  }
  return kept;
}

function area(ring: Point[]): number {
  const doubled = ring.reduce((sum, [x, y], i) => {
    const [nextX, nextY] = ring[(i + 1) % ring.length];
    return sum + x * nextY - nextX * y;
  }, 0);
  return Math.abs(doubled) / 2;
}

function outline(code: string, shapes: Point[][]) {
  const drawn = shapes
    .filter((ring) => isWithinReach(ring, code))
    .map((ring) => ring.map(mercator));
  if (!drawn.length) throw new Error(`REACH leaves nothing of ${code}`);

  const xs = drawn.flat().map(([x]) => x);
  const ys = drawn.flat().map(([, y]) => y);
  const bounds = (values: number[]) =>
    values.reduce(
      ([low, high], value) => [Math.min(low, value), Math.max(high, value)],
      [Infinity, -Infinity],
    );
  const [west, east] = bounds(xs);
  const [south, north] = bounds(ys);
  const scale = (SIZE - 2 * MARGIN) / Math.max(east - west, north - south);
  const x0 = SIZE / 2 - (scale * (west + east)) / 2;
  const y0 = SIZE / 2 + (scale * (south + north)) / 2;

  const path = drawn
    .map((ring) =>
      simplify(ring.map(([x, y]): Point => [scale * x + x0, y0 - scale * y])),
    )
    .filter((ring) => area(ring) >= DETAIL ** 2 * 2)
    .map(
      (ring) =>
        `M${ring.map(([x, y]) => `${x.toFixed(1)} ${y.toFixed(1)}`).join("L")}Z`,
    )
    .join("");
  const round = (value: number) => Number(value.toFixed(3));
  return { path, scale: round(scale), x0: round(x0), y0: round(y0) };
}

const { institutions } = YAML.parse(
  await readFile("data/abroad.yaml", "utf8"),
) as { institutions: { country: string }[] };
const countries = await readCountries();
const codes = [...new Set(institutions.map(({ country }) => country))].sort();
const outlines = Object.fromEntries(
  codes.map((code) => [
    code,
    outline(code, rings(countries, countryShapes(countries, code))),
  ]),
);
const json = `${JSON.stringify(outlines, null, 2)}\n`;
await writeFile(OUT, json);
console.log(`${OUT}: ${codes.length} countries, ${json.length} bytes`);
