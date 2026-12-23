// The calculations behind the worked numbers of the general relativity notes,
// with the inputs that each chapter states.
import type { Chapters, Entry } from "../numbers";
import { c, deg, hbar, kB, n, t } from "./common";

const { PI } = Math;
const sun = 1.32712440018e20 / c ** 2; // GM/c² in m
const earth = 3.986004e14 / c ** 2;
const arcsec = (radians: number) => deg(radians) * 3600;

function geodesics(): Entry[] {
  const orbit = (6 * PI * sun) / ((1 - 0.2056 ** 2) * 5.79e10);
  const light = (4 * sun) / 6.957e8;
  return [
    n(t`$GM_\odot = [[1{,}477\times10^3]]\ \mathrm{m}$`, sun),
    n(t`= [[5{,}02\times10^{-7}]]\ \mathrm{rad}`, orbit),
    n(t`= [[0{,}104]]''/\text{órbita}`, arcsec(orbit)),
    n(t`= [[43{,}0]]''$/siglo`, (arcsec(orbit) * 36525) / 88),
    n(t`\approx [[8{,}5\times10^{-6}]]\ \mathrm{rad}`, light),
    n(t`\simeq [[1{,}75]]''$`, arcsec(light)),
  ];
}

function blackHoles(): Entry[] {
  return [
    n(t`\approx [[8{,}9]]\ \mathrm{mm}`, 2 * earth * 1e3),
    n(t`\approx [[3]]\ \mathrm{km}`, (2 * sun) / 1e3),
  ];
}

function cosmology(): Entry[] {
  const zeta3 = 1.2020569;
  const photons = ((2 * zeta3) / PI ** 2) * ((kB * 2.7255) / (hbar * c)) ** 3;
  const neutrinos = ((3 / 11) * photons) / 1e6; // cm⁻³
  return [n(t`\frac{3}{11}n_\gamma = [[112]]\ \mathrm{cm}^{-3}`, neutrinos)];
}

export const relativity: Chapters = {
  "3-geodésicas": geodesics(),
  "6-agujeros-negros": blackHoles(),
  "7-cosmología": cosmology(),
};
