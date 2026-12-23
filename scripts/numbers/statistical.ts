// The calculations behind the worked numbers of the statistical physics notes,
// with the inputs that each chapter states.
import type { Chapters, Entry } from "../numbers";
import {
  NA,
  all,
  c,
  e,
  fermiE,
  fermiK,
  h,
  hbar,
  kB,
  m,
  n,
  t,
  u,
} from "./common";

const { PI, sqrt, exp, log, tanh, cosh } = Math;
const R = 8.314; // the value of chapter 6
const kT = (kB * 300) / e; // eV
const zeta3 = 1.2020569;
const muB = (e * hbar) / (2 * m);
const thermalWave = (mass: number, T: number) =>
  sqrt((2 * PI * hbar ** 2) / (mass * kB * T));

function logFactorial(N: number) {
  let sum = 0;
  for (let i = 2; i <= N; i++) sum += log(i);
  return sum;
}

// Highest value of f between a and b, on a fine grid.
function maximum(f: (x: number) => number, a: number, b: number) {
  let best = { x: a, f: f(a) };
  for (let i = 1; i <= 1e5; i++) {
    const x = a + ((b - a) * i) / 1e5;
    if (f(x) > best.f) best = { x, f: f(x) };
  }
  return best;
}

// Heat capacity over kB of a two-level system and an oscillator, x = ε/kT.
const twoLevels = (x: number) => (x ** 2 * exp(x)) / (exp(x) + 1) ** 2;
const oscillator = (x: number) => (x ** 2 * exp(x)) / (exp(x) - 1) ** 2;
const schottky = maximum((T) => twoLevels(1 / T), 0.1, 2);

function randomVariables(): Entry[] {
  const goals = (k: number) => (exp(-2.5) * 2.5 ** k) / exp(logFactorial(k));
  const shown = "0.082 0.205 0.257 0.214 0.134 0.067 0.028 0.010 0.003";
  return [
    ...shown.split(" ").map((p, k) => n(`| ${k} | [[${p}]] |`, goals(k))),
    n("solo [[3]] de cada 1000 partidos", goals(8) * 1000),
    n("la distancia típica es de unos [[10]]", sqrt(100)),
  ];
}

function continuousVariables(): Entry[] {
  return [n(t`$e^{-1.5} \approx [[0.22]]$`, exp(-3 / 2))];
}

function markov(): Entry[] {
  const rows = [
    "| 1 | [[0.8]] | [[0.2]] |",
    "| 2 | [[0.72]] | [[0.28]] |",
    "| 3 | [[0.688]] | [[0.312]] |",
    "| 4 | [[0.6752]] | [[0.3248]] |",
    "| 5 | [[0.67008]] | [[0.32992]] |",
    "| 6 | [[0.668032]] | [[0.331968]] |",
  ];
  let sun = 1;
  return [
    ...rows.flatMap((row) => {
      sun = 0.8 * sun + 0.4 * (1 - sun);
      return all(row, sun, 1 - sun);
    }),
    ...all("| 1000 | [[0.666667]] | [[0.333333]] |", 2 / 3, 1 / 3),
  ];
}

function gibbs(): Entry[] {
  const solid = (row: string, perGram: number, molar: number) =>
    all(row, perGram * molar, (perGram * molar) / R);
  const spread = (N: number) => sqrt(2 / (3 * N)) * 100;
  return [
    n(t`&= [[8.617333 \times 10^{-5}]]\ \text{eV/K}`, kB / e),
    n(t`= [[26.5]]\ \text{J/mol K}`, 0.128 * 207.2),
    ...solid("| Cobre | [[24.5]] | [[2.95]] |", 0.386, 63.546),
    ...solid("| Plomo | [[26.5]] | [[3.19]] |", 0.128, 207.2),
    ...solid("| Plata | [[24.8]] | [[2.98]] |", 0.23, 107.868),
    ...solid("| Zinc | [[25.5]] | [[3.07]] |", 0.39, 65.38),
    ...solid("| Aluminio | [[24.3]] | [[2.92]] |", 0.9, 26.982),
    n("la energía fluctúa un [[26]] %", spread(10)),
    n("Con 1000, un [[2.6]] %", spread(1000)),
  ];
}

function quantumSystems(): Entry[] {
  const oxygen = 1 / (exp(2300 / 300) - 1);
  const x = muB / kB / 2; // half a tesla at 1 K
  return [
    n(t`cerca de $k_B T = [[0.42]]\,\epsilon$`, schottky.x),
    n(t`$\langle n \rangle$ es cerca de $[[0.0005]]$`, oxygen),
    n(t`&= [[5.788 \times 10^{-5}]]\ \text{eV/T}`, muB / e),
    n(t`&= [[9.274 \times 10^{-24}]]\ \text{J/T}`, muB),
    n(t`\simeq [[0.672]]\ \text{K/T}`, muB / kB),
    n("un campo de unos [[450]] T", (300 * kB) / muB, 0.01),
    n("la diferencia es de un [[4]] %", (x / tanh(x) - 1) * 100),
  ];
}

function laws(): Entry[] {
  return [n(t`\ln 2 \approx [[0.693]]\, k_B`, log(2))];
}

function entropy(): Entry[] {
  return [
    n(t`$p = 1/(e + 1) \approx [[0.27]]$`, 1 / (exp(1) + 1)),
    n("un mínimo de menos [[0.31]] en p", log(1 + exp(-1))),
  ];
}

function idealGas(): Entry[] {
  const reduced = (12 * 16) / 28;
  const inertia = reduced * u * 1.13e-10 ** 2;
  const rotation = hbar ** 2 / (2 * inertia);
  const x = rotation / (kB * 300);
  let states = 0;
  for (let l = 0; l < 200; l++) states += (2 * l + 1) * exp(-l * (l + 1) * x);
  const helium = thermalWave(4.0026 * u, 300);
  // The text rounds this quantum, 559.7 cm⁻¹, to 0.07 eV.
  const chlorine = (h * c * 55970) / e;
  return [
    n("| He | 12.5 | [[1.503]] |", 12.5 / R),
    n("| Ar | 12.5 | [[1.503]] |", 12.5 / R),
    n("| Xe | 12.7 | [[1.528]] |", 12.7 / R),
    n("| Kr | 12.3 | [[1.479]] |", 12.3 / R),
    n("| H₂ | 20.18 | [[2.427]] |", 20.18 / R),
    n("| CO | 20.2 | [[2.43]] |", 20.2 / R),
    n("| N₂ | 19.9 | [[2.39]] |", 19.9 / R),
    n("| Cl₂ | 25.4 | [[3.06]] |", 25.4 / R),
    ...all(
      t`máximo de $[[0.44]]\, k_B$ en $k_B T \approx [[0.42]]\, \epsilon$`,
      schottky.f,
      schottky.x,
    ),
    n(t`\quad k_B T = [[0.026]]\ \text{eV}`, kT),
    n(t`\frac{0.026}{0.2} = [[0.13]]`, kT / 0.2),
    n(t`$c \approx [[0.027]]\, k_B$`, oscillator(0.2 / 0.026)),
    n(t`cerca de $[[0.57]]\, k_B$`, oscillator(chlorine / kT)),
    n("La masa reducida es [[6.86]] g/mol", reduced),
    n(t`$[[1.14 \times 10^{-26}]]$ kg por molécula`, reduced * u),
    n(t`I \approx [[1.45 \times 10^{-46}]]`, inertia),
    n(t`\approx [[3.8 \times 10^{-23}]]\ \text{J}`, rotation),
    n(t`\text{J} \approx [[0.00024]]\ \text{eV}`, rotation / e),
    n(t`\frac{0.00024}{0.026} \approx [[0.0092]]`, x),
    ...all(
      "esta fórmula da [[108.3]] y la suma exacta da [[108.6]]",
      1 / x,
      states,
    ),
    n("hay unos [[300 000]] estados", (kB * 300) / 101325 / helium ** 3, 0.1),
  ];
}

function microcanonical(): Entry[] {
  const short = 10 * log(10) - 10;
  return [
    n(t`el valor exacto de $\ln N!$ es $[[15.104]]$`, logFactorial(10)),
    n("términos dan $[[13.026]]$", short),
    n("los tres juntos dan $[[15.096]]$", short + log(20 * PI) / 2),
  ];
}

function photons(): Entry[] {
  const sigma = (PI ** 2 * kB ** 4) / (60 * hbar ** 3 * c ** 2);
  const density = (2 * zeta3 * (kB / (hbar * c)) ** 3) / PI ** 2;
  return [
    n(t`= [[5.67 \times 10^{-8}]]`, sigma),
    n(t`\frac{x^2}{e^x - 1}}_{[[2.404]]}`, 2 * zeta3),
    n(t`N = ([[2.029 \times 10^7]])\, V T^3`, density),
    n(t`A 300 K hay $[[5.48 \times 10^{14}]]$`, density * 300 ** 3),
    n(t`A 6000 K hay $[[4.38 \times 10^{18}]]$`, density * 6000 ** 3),
    n(t`\frac{U}{N} = [[2.7]]\, k_B T}`, PI ** 4 / (15 * 2 * zeta3)),
    n(t`$1024 \times 10/2 \simeq [[5000]]$`, (1024 * 10) / 2, 0.03),
    n("es unas [[200]] veces más rápida", 1024 ** 2 / 5120, 0.03),
  ];
}

function ising(): Entry[] {
  const chain = maximum((T) => (1 / T / cosh(1 / T)) ** 2, 0.2, 3);
  // The Landau energy at T = 0.9 Tc has h = Tc (-0.1 m + m³/3). The jump is at
  // the extreme of h.
  const coercive = ((2 / (3 * sqrt(3))) * 0.1 ** 1.5) / sqrt(1 / 3);
  return [
    n(t`cerca de $T = [[0.83]]\,J$`, chain.x),
    ...all(t`entre $[[1.8]]\,J$ y $[[2.9]]\,J$`, 2 / log(3), 2 / log(2)),
    n(t`la red cuadrada es $[[2.269]]\,J$`, 2 / log(1 + sqrt(2))),
    n(t`$[[0.021]]\,T_c$`, coercive),
  ];
}

function grandCanonical(): Entry[] {
  const helium = 4.0026 * u;
  const gas = thermalWave(helium, 300);
  const liquid = thermalWave(helium, 4.2);
  const electron = thermalWave(m, 300);
  return [
    ...all(
      "| Gas de ⁴He a 300 K y 1 atm | [[0.05]] | [[0.000003]] |",
      gas * 1e9,
      (gas ** 3 * 101325) / (kB * 300),
    ),
    // Liquid helium has 125 kg/m³ at 4.2 K.
    ...all(
      "| ⁴He líquido a 4.2 K | [[0.43]] | [[1.5]] |",
      liquid * 1e9,
      (liquid ** 3 * 125) / helium,
    ),
    n("| Electrones del cobre a 300 K | [[4.3]] |", electron * 1e9),
    n("| 4.3 | [[6800]] |", electron ** 3 * 8.47e28, 0.01),
  ];
}

function fermiGases(): Entry[] {
  const wave = thermalWave(m, 300);
  const gold = fermiE(5.9e28);
  const pressure = 0.4 * 5.9e28 * gold * e;
  const copper = (PI ** 2 / 2) * (kT / fermiE(8.47e28));
  // μ = 0 where (2/3) T_F^(3/2) = Γ(3/2) η(3/2) T^(3/2).
  const eta = (1 - 1 / sqrt(2)) * 2.6123753;
  const zeroMu = (2 / 3 / ((sqrt(PI) / 2) * eta)) ** (2 / 3);
  const metal = (row: string, density: number) =>
    all(row, fermiE(density), (hbar * fermiK(density)) / m / 1e6);
  const temperature = (row: string, density: number) =>
    n(row, (fermiE(density) * e) / kB, 0.02);
  // Sommerfeld coefficient per mole of atoms, in mJ mol⁻¹ K⁻².
  const gamma = (density: number, valence = 1) =>
    (((PI ** 2 / 2) * NA * kB ** 2) / (fermiE(density) * e)) * valence * 1e3;
  return [
    n(t`$\lambda \approx [[4.3 \times 10^{-9}]]$ m`, wave),
    n(t`\approx [[1.25 \times 10^{25}]]\ \text{m}^{-3}`, 1 / wave ** 3),
    n("es unas [[4700]] veces mayor", 5.9e28 * wave ** 3, 0.01),
    ...metal("| Sodio | 2.65 | [[3.2]] | 38 000 | [[1.1]] |", 2.65e28),
    ...metal("| Potasio | 1.40 | [[2.1]] | 25 000 | [[0.9]] |", 1.4e28),
    ...metal("| Cobre | 8.47 | [[7.0]] | 82 000 | [[1.6]] |", 8.47e28),
    ...metal("| Plata | 5.86 | [[5.5]] | 64 000 | [[1.4]] |", 5.86e28),
    ...metal("| Oro | 5.90 | [[5.5]] | 64 000 | [[1.4]] |", 5.9e28),
    ...metal("| Aluminio | 18.1 | [[11.7]] | 135 000 | [[2.0]] |", 18.1e28),
    temperature("| 2.65 | 3.2 | [[38 000]] |", 2.65e28),
    temperature("| 1.40 | 2.1 | [[25 000]] |", 1.4e28),
    temperature("| 8.47 | 7.0 | [[82 000]] |", 8.47e28),
    temperature("| 5.86 | 5.5 | [[64 000]] |", 5.86e28),
    temperature("| 5.90 | 5.5 | [[64 000]] |", 5.9e28),
    temperature("| 18.1 | 11.7 | [[135 000]] |", 18.1e28),
    n(t`son unos $[[2.1 \times 10^{10}]]$ Pa`, pressure),
    n("unas [[200 000]] veces la presión", pressure / 101325, 0.05),
    n(t`A 300 K, $k_B T = [[0.026]]$ eV`, kT),
    n(t`\epsilon_F = [[5.53]]$ eV`, gold),
    n("solo [[2]] partes en 100 000", (PI * (kT / gold)) ** 2 / 12 / 1e-5),
    n(t`$T = [[0.99]]\, T_F$`, zeroMu),
    n(t`$\pi^2/2 \approx [[4.9]]$`, PI ** 2 / 2),
    n(t`cada electrón aporta $[[0.018]]\, k_B$`, copper),
    n("unas [[80]] veces más", 1.5 / copper, 0.05),
    n("| Sodio | [[1.09]] | 1.38 |", gamma(2.65e28)),
    n("| Potasio | [[1.67]] | 2.08 |", gamma(1.4e28)),
    n("| Cobre | [[0.50]] | 0.69 |", gamma(8.47e28)),
    n("| Plata | [[0.64]] | 0.64 |", gamma(5.86e28)),
    n("| Aluminio | [[0.91]] | 1.35 |", gamma(18.1e28, 3)),
  ];
}

export const statistical: Chapters = {
  "1-variables-aleatorias": randomVariables(),
  "2-variables-aleatorias-continuas": continuousVariables(),
  "5-cadenas-de-markov": markov(),
  "6-formalismo-de-gibbs": gibbs(),
  "7-sistemas-cuánticos": quantumSystems(),
  "8-leyes-de-la-termodinámica": laws(),
  "8a-entropía": entropy(),
  "9-gas-ideal": idealGas(),
  "10-ensamble-microcanónico": microcanonical(),
  "11-fotones-y-fonones": photons(),
  "12-modelo-de-ising": ising(),
  "13-ensamble-gran-canónico": grandCanonical(),
  "14-gases-de-fermi": fermiGases(),
};
