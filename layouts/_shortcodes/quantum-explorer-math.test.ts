import { expect, test } from "bun:test";
import {
  associatedLegendre,
  generalizedLaguerre,
  hermite,
  hydrogenRadial,
  oscillatorWavefunction,
  sphericalHarmonic,
} from "./quantum-explorer-math";

const close = (actual: number, expected: number, tolerance = 1e-10) => {
  expect(Math.abs(actual - expected)).toBeLessThan(tolerance);
};

test("the lowest associated Legendre polynomials carry the standard phase", () => {
  close(associatedLegendre(0, 0, 0.4), 1);
  close(associatedLegendre(1, 0, 0.4), 0.4);
  close(associatedLegendre(1, 1, 0.4), -Math.sqrt(1 - 0.4 ** 2));
  close(associatedLegendre(2, 0, 0.4), (3 * 0.4 ** 2 - 1) / 2);
});

test("the lowest spherical harmonics are normalized and signed as expected", () => {
  const y00 = sphericalHarmonic(0, 0, 0.2, 1.7);
  close(y00.re, 1 / Math.sqrt(4 * Math.PI));
  close(y00.im, 0);

  const y10 = sphericalHarmonic(1, 0, 0.2, 1.7);
  close(y10.re, Math.sqrt(3 / (4 * Math.PI)) * 0.2);

  const thetaSin = Math.sqrt(1 - 0.2 ** 2);
  const y1m = sphericalHarmonic(1, -1, 0.2, 0);
  close(y1m.abs, Math.sqrt(3 / (8 * Math.PI)) * thetaSin, 1e-9);
});

test("spherical harmonics are orthonormal on a numerical sphere grid", () => {
  const nTheta = 80;
  const nPhi = 160;
  let integral = 0;
  for (let i = 0; i < nTheta; i += 1) {
    const theta = ((i + 0.5) * Math.PI) / nTheta;
    const x = Math.cos(theta);
    for (let j = 0; j < nPhi; j += 1) {
      const phi = (2 * Math.PI * j) / nPhi;
      const a = sphericalHarmonic(2, 1, x, phi);
      const b = sphericalHarmonic(2, 1, x, phi);
      integral +=
        (a.re * b.re + a.im * b.im) *
        Math.sin(theta) *
        (Math.PI / nTheta) *
        ((2 * Math.PI) / nPhi);
    }
  }
  close(integral, 1, 1e-5);
});

test("oscillator eigenfunctions are normalized and Hermite starts correctly", () => {
  close(hermite(0, 0.7), 1);
  close(hermite(1, 0.7), 1.4);
  close(hermite(2, 0.7), 4 * 0.7 ** 2 - 2);

  const steps = 2000;
  const width = 14;
  const dx = width / steps;
  let integral = 0;
  for (let i = 0; i < steps; i += 1) {
    const x = -width / 2 + (i + 0.5) * dx;
    integral += oscillatorWavefunction(4, x) ** 2 * dx;
  }
  close(integral, 1, 1e-9);
});

test("hydrogen radial functions are normalized with the r squared measure", () => {
  close(generalizedLaguerre(0, 1, 2), 1);
  close(generalizedLaguerre(1, 1, 2), 0);

  const steps = 3000;
  const width = 90;
  const dr = width / steps;
  for (const [n, l] of [
    [1, 0],
    [2, 1],
    [4, 2],
  ]) {
    let integral = 0;
    for (let i = 0; i < steps; i += 1) {
      const r = (i + 0.5) * dr;
      integral += r ** 2 * hydrogenRadial(n, l, r) ** 2 * dr;
    }
    close(integral, 1, 1e-7);
  }
});
