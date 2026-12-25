// The land and the countries as grids of cells, read from the land.bin that
// scripts/landmask.ts writes.

export interface Mask {
  south: number;
  west: number;
  north: number;
  east: number;
  /** Cells per degree. */
  res: number;
  /** Row r's run boundaries are bounds[starts[r]] up to bounds[starts[r + 1]]. */
  starts: Uint32Array;
  bounds: Uint16Array;
}

export interface Masks {
  land: Mask[];
  /** The territory of each country that can be lit, by its code. */
  countries: Map<string, Mask>;
}

export const NO_MASKS: Masks = { land: [], countries: new Map() };

const HEADER_BYTES = 20;

export async function loadMasks(url: string): Promise<Masks> {
  const response = await fetch(url);
  if (!response.ok) throw new Error(`${url}: ${response.status}`);
  return readMasks(await response.arrayBuffer());
}

function readMasks(buf: ArrayBuffer): Masks {
  const masks: Masks = { land: [], countries: new Map() };
  const count = new Uint8Array(buf)[0];
  let at = 1;

  for (let m = 0; m < count; m++) {
    const { code, mask, end } = readMask(buf, at);
    if (code) masks.countries.set(code, mask);
    else masks.land.push(mask);
    at = end;
  }

  // The finest mask that covers a point decides it.
  masks.land.sort((a, b) => b.res - a.res);
  return masks;
}

function readMask(
  buf: ArrayBuffer,
  at: number,
): { code: string; mask: Mask; end: number } {
  const header = new DataView(buf, at, HEADER_BYTES);
  const [first, second] = [header.getUint8(0), header.getUint8(1)];
  const south = header.getInt32(2, true) / 100;
  const west = header.getInt32(6, true) / 100;
  const res = header.getUint16(10, true);
  const width = header.getUint16(12, true);
  const height = header.getUint16(14, true);
  const length = header.getUint32(16, true);

  const rows = new Uint8Array(buf, at + HEADER_BYTES, length);
  const mask = {
    south,
    west,
    north: south + height / res,
    east: west + width / res,
    res,
    ...readRows(rows, width, height),
  };
  const code = first ? String.fromCharCode(first, second) : "";
  return { code, mask, end: at + HEADER_BYTES + length };
}

// Run lengths as varints, turned into the columns where each row changes.
function readRows(
  rows: Uint8Array,
  width: number,
  height: number,
): Pick<Mask, "starts" | "bounds"> {
  const starts = new Uint32Array(height + 1);
  const bounds: number[] = [];
  let at = 0;

  const run = (): number => {
    let n = 0;
    let shift = 0;
    let b: number;
    do {
      b = rows[at++];
      n |= (b & 0x7f) << shift;
      shift += 7;
    } while (b & 0x80);
    return n;
  };

  for (let r = 0; r < height; r++) {
    starts[r] = bounds.length;
    for (let x = run(); x < width; x += run()) bounds.push(x);
  }
  starts[height] = bounds.length;

  if (at !== rows.length) throw new Error("land.bin: row length mismatch");
  return { starts, bounds: Uint16Array.from(bounds) };
}

/** Whether the first mask that covers a point holds it. */
export function inside(masks: Mask[], lat: number, lon: number): boolean {
  for (const m of masks) {
    if (lat < m.south || lat >= m.north || lon < m.west || lon >= m.east)
      continue;

    const r = Math.floor((lat - m.south) * m.res);
    const c = Math.floor((lon - m.west) * m.res);
    let lo = m.starts[r];
    let hi = m.starts[r + 1];
    const first = lo;

    // Count the boundaries at or before the cell: an odd count is inside.
    while (lo < hi) {
      const mid = (lo + hi) >> 1;
      if (m.bounds[mid] <= c) lo = mid + 1;
      else hi = mid;
    }
    return ((lo - first) & 1) === 1;
  }
  return false;
}
