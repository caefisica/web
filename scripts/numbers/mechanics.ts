// The calculations behind the worked numbers of the analytical mechanics notes,
// with the inputs that each chapter states.
import type { Chapters, Entry } from "../numbers";
import { all, c, e, hbar, n, rad, t } from "./common";

const { PI, sqrt, exp, sin, cos, acos } = Math;
const G = 6.674e-11;
const M = 5.972e24;
const R = 6.371e6;
const escape = (GM: number, radius: number) => sqrt((2 * GM) / radius) / 1e3; // km/s

// Exact period of a pendulum over 2π/ω, by the arithmetic-geometric mean.
function period(amplitude: number) {
  let a = 1;
  let b = cos(rad(amplitude) / 2);
  for (let i = 0; i < 20; i++) [a, b] = [(a + b) / 2, sqrt(a * b)];
  return 1 / a;
}

function coordinates(): Entry[] {
  return [n(t`$b \approx [[0.54]]$ nm`, 3.4 / (2 * PI))];
}

function oneDimension(): Entry[] {
  const ve = escape(G * M, R);
  const equator = 0.465;
  const longer = (amplitude: number) => (period(amplitude) - 1) * 100;
  const climb = (ratio: number) => {
    const top = R / (1 - ratio ** 2);
    const theta = acos(sqrt(R / top));
    const time = top * sqrt(top / (2 * G * M)) * (theta + sin(2 * theta) / 2);
    return [(top - R) / 1e3, time / 60] as const;
  };
  return [
    n("| 15° | [[0,43]] % |", longer(15)),
    n("| 30° | [[1,74]] % |", longer(30)),
    n("| 45° | [[4,00]] % |", longer(45)),
    n(t`\simeq [[9{,}82]] \ \mathrm{m/s^2}`, (G * M) / R ** 2),
    n(t`v_e \simeq [[11{,}2]] \ \mathrm{km/s}`, ve),
    n(t`\simeq [[40\,000]] \ \mathrm{km/h}`, ve * 3600, 0.01),
    ...all(
      "Para el Sol es de [[617,7]] km/s y para Plutón, de [[1,2]] km/s",
      escape(1.32712440018e20, 6.957e8),
      escape(G * 1.303e22, 1.1883e6),
    ),
    n("el este a [[0,465]] km/s", (2 * PI * 6.378e6) / 86164 / 1e3),
    n("con unos [[10,7]] km/s", ve - equator),
    n("hacen falta unos [[11,7]] km/s", ve + equator),
    ...all("| 0,2 | [[265]] | [[4,0]] |", ...climb(0.2)),
    ...all("| 0,5 | [[2124]] | [[14,0]] |", ...climb(0.5)),
    ...all("| 0,9 | [[27 161]] | [[173,3]] |", ...climb(0.9)),
    ...all("| 0,99 | [[313 780]] | [[5305,3]] |", ...climb(0.99)),
    n("Se acababa en unos [[150]] s", 2100 / 14),
  ];
}

function rotatingFrames(): Entry[] {
  const omega = 7.292e-5;
  const day = (2 * PI) / omega;
  const hours = day / 3600;
  return [
    n(t`\approx [[86\,165]] \ \text{s}`, day),
    ...all(
      t`\text{s} \approx [[23]] \ \text{h} \ [[56]] \ \text{min}. \tag{20}`,
      Math.floor(hours),
      (hours % 1) * 60,
    ),
    n(t`\omega^2 R \approx [[34]] \ \text{mm/s}^2`, omega ** 2 * R * 1e3),
    n("una parte en [[300]]", 9.82 / (omega ** 2 * R), 0.05),
    n(t`\approx [[2{,}21]] \ \text{rad/s}`, sqrt(9.8 / 2)),
    n("tarda unas [[32]] horas", hours / sin(rad(48.85))),
    n("tarda unas [[115]] horas", hours / sin(rad(12))),
  ];
}

function relativity(): Entry[] {
  const lifetime = 2.2e-6;
  const gamma = 1 / sqrt(1 - 0.994 ** 2);
  return [
    n("recorre unos [[660]] m", lifetime * c),
    n(t`\approx [[9{,}14]]`, gamma),
    n("viven unas [[9]] veces más", gamma),
    n("en promedio unos [[6]] km", (gamma * 0.994 * c * lifetime) / 1e3),
    n(t`$e^{-15/6} \approx [[0{,}08]]$`, exp(-15 / 6)),
    n("$, cerca del [[8]] %", exp(-15 / 6) * 100),
    ...all(
      t`sería $e^{[[-23]]} \approx [[10^{-10}]]$`,
      -15e3 / (lifetime * c),
      exp(-23),
    ),
  ];
}

function fields(): Entry[] {
  const GeV = 1e9 * e;
  return [
    n(t`[[1{,}97 \times 10^{-14}]] \, \text{cm}`, ((hbar * c) / GeV) * 100),
    n(t`[[6{,}58 \times 10^{-25}]] \, \text{s}`, hbar / GeV),
    n(t`[[1{,}78 \times 10^{-24}]] \, \text{g}`, (GeV / c ** 2) * 1e3),
  ];
}

export const mechanics: Chapters = {
  "3-coordenadas-generalizadas": coordinates(),
  "5-movimiento-en-una-dimensión": oneDimension(),
  "8-sistemas-no-inerciales": rotatingFrames(),
  "10-relatividad-especial": relativity(),
  "11-teoría-de-campos": fields(),
};
