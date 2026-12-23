// What the calculations of every subject share.
import type { Entry } from "../numbers";

// Bun returns accented letters of a raw string as \uXXXX.
export const t = (parts: TemplateStringsArray) =>
  String.raw(parts).replace(/\\u([0-9A-F]{4})/g, (_, code: string) =>
    String.fromCharCode(parseInt(code, 16)),
  );
export const n = (text: string, value: number, about?: number): Entry =>
  about === undefined ? { text, value } : { text, value, about };
// One entry for each [[number]] of a text that has several, such as a table row.
export const all = (text: string, ...values: number[]): Entry[] =>
  values.map((value, i) => {
    let k = 0;
    const keep = (mark: string, shown: string) => (k++ === i ? mark : shown);
    return n(text.replace(/\[\[(.+?)\]\]/g, keep), value);
  });

// SI units.
export const e = 1.602176634e-19;
export const h = 6.62607015e-34;
export const hbar = h / (2 * Math.PI);
export const kB = 1.380649e-23;
export const NA = 6.02214076e23;
export const c = 299792458;
export const m = 9.1093837e-31;
export const mp = 1.67262192e-27;
export const u = 1.66053907e-27;
export const eps0 = 8.8541878e-12;
export const mu0 = 1.25663706e-6;

// Free electrons at a density in m⁻³: wave number, and energy in eV.
export const fermiK = (density: number) =>
  Math.cbrt(3 * Math.PI ** 2 * density);
export const fermiE = (density: number) =>
  (hbar * fermiK(density)) ** 2 / (2 * m) / e;

export const rad = (degrees: number) => (degrees * Math.PI) / 180;
export const deg = (radians: number) => (radians * 180) / Math.PI;
