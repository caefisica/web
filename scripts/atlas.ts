// The world atlas (world-atlas on npm), read as rings of [lon, lat] points.
import { readFile } from "node:fs/promises";

const COUNTRIES = "node_modules/world-atlas/countries-10m.json";

// The atlas names a country by its ISO 3166 number.
const COUNTRY_NUMBERS: Record<string, string> = {
  AR: "032",
  BR: "076",
  CA: "124",
  CL: "152",
  CO: "170",
  DE: "276",
  ES: "724",
  FR: "250",
  IT: "380",
  MX: "484",
  NL: "528",
  PE: "604",
  PR: "630",
  US: "840",
};

// Overseas lands and far islands would shrink a country to a corner of its
// frame. A country is framed inside [west, south, east, north].
export const REACH: Record<string, [number, number, number, number]> = {
  BR: [-75, -34, -34, 6],
  CA: [-142, 41, -52, 75],
  CL: [-77, -56, -66, -17],
  CO: [-80, -5, -66, 13],
  ES: [-10, 35, 5, 44],
  FR: [-5.5, 41, 10, 51.5],
  NL: [3, 50, 8, 54],
  US: [-126, 24, -66, 50],
};

export interface Geometry {
  type: string;
  id?: string;
  arcs: number[][] | number[][][];
}

export interface Topology {
  transform: { scale: [number, number]; translate: [number, number] };
  arcs: [number, number][][];
  objects: Record<string, { geometries: Geometry[] }>;
}

export type Point = [number, number];

export async function readTopology(path: string): Promise<Topology> {
  return JSON.parse(await readFile(path, "utf8")) as Topology;
}

export const readCountries = () => readTopology(COUNTRIES);

export function countryShapes(countries: Topology, code: string): Geometry[] {
  const number = COUNTRY_NUMBERS[code];
  if (!number)
    throw new Error(
      `data/abroad.yaml: add ${code} to COUNTRY_NUMBERS in atlas.ts`,
    );
  return countries.objects.countries.geometries.filter((g) => g.id === number);
}

/** The closed rings of the shapes, holes included. */
export function rings(topo: Topology, geometries: Geometry[]): Point[][] {
  const [sx, sy] = topo.transform.scale;
  const [tx, ty] = topo.transform.translate;
  const decoded = topo.arcs.map((arc) => {
    let x = 0;
    let y = 0;
    return arc.map(([dx, dy]): Point => [
      (x += dx) * sx + tx,
      (y += dy) * sy + ty,
    ]);
  });

  return geometries.flatMap((shape) => {
    const refs = (
      shape.type === "Polygon"
        ? shape.arcs
        : (shape.arcs as number[][][]).flat()
    ) as number[][];
    return refs.map((ring) =>
      ring.flatMap((ref) =>
        (ref < 0 ? [...decoded[~ref]].reverse() : decoded[ref]).map(
          ([lon, lat]): Point => [lon, lat],
        ),
      ),
    );
  });
}
