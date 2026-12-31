// Special functions for the quantum explorers. The degrees used here are
// small, so the recurrences favor clarity over asymptotic scaling.

export function factorial(n: number): number {
  let result = 1;
  for (let k = 2; k <= n; k += 1) result *= k;
  return result;
}

export function doubleFactorialOdd(n: number): number {
  let result = 1;
  for (let k = n; k > 1; k -= 2) result *= k;
  return result;
}

/** Associated Legendre polynomial P_l^m(x), with the Condon-Shortley phase. */
export function associatedLegendre(l: number, m: number, x: number): number {
  if (m < 0) {
    const sign = Math.abs(m) % 2 === 0 ? 1 : -1;
    return (
      sign *
      (factorial(l - Math.abs(m)) / factorial(l + Math.abs(m))) *
      associatedLegendre(l, Math.abs(m), x)
    );
  }
  if (m > l) return 0;

  let pmm =
    (m % 2 === 0 ? 1 : -1) *
    doubleFactorialOdd(2 * m - 1) *
    Math.pow(1 - x * x, m / 2);
  if (l === m) return pmm;

  const pmmp1 = x * (2 * m + 1) * pmm;
  if (l === m + 1) return pmmp1;

  let previous = pmm;
  let current = pmmp1;
  for (let degree = m + 2; degree <= l; degree += 1) {
    const next =
      ((2 * degree - 1) * x * current - (degree + m - 1) * previous) /
      (degree - m);
    previous = current;
    current = next;
  }
  return current;
}

export interface ComplexValue {
  re: number;
  im: number;
  abs: number;
  phase: number;
}

/** Complex spherical harmonic Y_l^m(theta, phi); x is cos(theta). */
export function sphericalHarmonic(
  l: number,
  m: number,
  x: number,
  phi: number,
): ComplexValue {
  const magnitude =
    Math.sqrt(
      ((2 * l + 1) / (4 * Math.PI)) * (factorial(l - m) / factorial(l + m)),
    ) * associatedLegendre(l, m, x);
  return {
    re: magnitude * Math.cos(m * phi),
    im: magnitude * Math.sin(m * phi),
    abs: Math.abs(magnitude),
    phase: Math.atan2(
      magnitude * Math.sin(m * phi),
      magnitude * Math.cos(m * phi),
    ),
  };
}

/** Physicists' Hermite polynomial H_n(x). */
export function hermite(n: number, x: number): number {
  if (n === 0) return 1;
  if (n === 1) return 2 * x;
  let previous = 1;
  let current = 2 * x;
  for (let degree = 2; degree <= n; degree += 1) {
    const next = 2 * x * current - 2 * (degree - 1) * previous;
    previous = current;
    current = next;
  }
  return current;
}

/** Normalized one-dimensional harmonic-oscillator eigenfunction in x sqrt(m omega / hbar). */
export function oscillatorWavefunction(n: number, x: number): number {
  return (
    (Math.pow(Math.PI, -0.25) / Math.sqrt(Math.pow(2, n) * factorial(n))) *
    hermite(n, x) *
    Math.exp(-(x * x) / 2)
  );
}

/** Generalized Laguerre polynomial L_n^alpha(x). */
export function generalizedLaguerre(
  n: number,
  alpha: number,
  x: number,
): number {
  if (n === 0) return 1;
  if (n === 1) return 1 + alpha - x;
  let previous = 1;
  let current = 1 + alpha - x;
  for (let degree = 2; degree <= n; degree += 1) {
    const next =
      ((2 * degree - 1 + alpha - x) * current -
        (degree - 1 + alpha) * previous) /
      degree;
    previous = current;
    current = next;
  }
  return current;
}

/** Hydrogen radial function R_nl(r), with r in units of the Bohr radius. */
export function hydrogenRadial(n: number, l: number, r: number): number {
  const rho = (2 * r) / n;
  const normalization = Math.sqrt(
    Math.pow(2 / n, 3) * (factorial(n - l - 1) / (2 * n * factorial(n + l))),
  );
  return (
    normalization *
    Math.exp(-rho / 2) *
    Math.pow(rho, l) *
    generalizedLaguerre(n - l - 1, 2 * l + 1, rho)
  );
}
