import type { Chapters, Entry } from "../numbers";
import {
  NA,
  c,
  deg,
  e,
  eps0,
  fermiE,
  fermiK,
  h,
  hbar,
  kB,
  m,
  mu0,
  n,
  rad,
  t,
  u,
} from "./common";

const { PI, sqrt, exp, log, cos, sin, tan, acos, asin, atan, cbrt } = Math;
const R = NA * kB;
const a0 = 5.29177211e-11;
const muB = (e * hbar) / (2 * m);
const flux = h / (2 * e);
const A = 1e-10;

const Ry = 13.605693; // eV
const hc = (h * c) / e / A; // eV·Å
const coulomb = e / (4 * PI * eps0) / A; // e²/4πε₀ in eV·Å
const kT = (T: number) => (kB * T) / e; // eV

const densityOf = (E: number) =>
  sqrt((2 * m * E * e) / hbar ** 2) ** 3 / (3 * PI ** 2);
const wave = (E: number, mass = 1) => (sqrt(2 * mass * m * E * e) / hbar) * A; // Å⁻¹
const plasma = (density: number, mass = 1) =>
  (hbar * sqrt((density * e ** 2) / (eps0 * mass * m))) / e; // eV

// Lowest value of f between a and b, by golden section.
function minimum(f: (x: number) => number, a: number, b: number) {
  const g = (sqrt(5) - 1) / 2;
  for (let i = 0; i < 100; i++) {
    const x = b - g * (b - a);
    const y = a + g * (b - a);
    if (f(x) < f(y)) b = y;
    else a = x;
  }
  return { x: (a + b) / 2, f: f((a + b) / 2) };
}

function freeElectrons(): Entry[] {
  const density = 4 / (3.615 * A) ** 3;
  const tau = m / (density * e ** 2 * 1.725e-8);
  const thermal = sqrt((3 * kB * 300) / m);
  const drift = 1e7 / (density * e);
  const kF = fermiK(density);
  const vF = (hbar * kF) / m;
  const TF = 8.16e4;
  const thomasFermi =
    sqrt((2 * eps0 * fermiE(density) * e) / (3 * density * e ** 2)) / A;
  const richardson = (4 * PI * m * e * kB ** 2) / h ** 3;
  const emission = (W: number, T: number) =>
    richardson * T ** 2 * exp(-W / kT(T));
  const schottky = sqrt((e * 1e7) / (4 * PI * eps0));
  const sheet = 5e15;
  const box = 21 * 1.4 * A;
  const jump = (h ** 2 * (12 ** 2 - 11 ** 2)) / (8 * m * box ** 2) / e;
  const bulk = (E: number) => ((2 / 3) * densityOf(E) * E * e) / 1e9;
  const metal = (name: string, E: number, T: string, v: string) => {
    const speed = sqrt((2 * E * e) / m) / 1e6;
    const row = (temperature: string, velocity: string) =>
      `| ${name} | ${E.toFixed(2)} | ${temperature} | ${velocity} |`;
    return [
      n(row(`[[${T}]]`, v), (E * e) / kB / 1e4),
      // The book rounds the energies, so the velocities differ slightly.
      n(row(T, `[[${v}]]`), speed, 0.005),
    ];
  };
  return [
    n(t`resulta $n = [[8.47\times 10^{28}]]\ \text{m}^{-3}$`, density),
    n(t`= [[2.4\times 10^{-14}]]\ \text{s}`, tau),
    n(t`K da $v = [[1.2\times 10^5]]\ \text{m/s}$`, thermal),
    n(t`$v_d = J/(ne) = [[0.74]]\ \text{mm/s}$`, drift * 1e3),
    n(t`resulta $\ell = [[2.8]]\ \text{nm}$`, thermal * tau * 1e9),
    n(
      t`{(1.36\times 10^{10}\ \text{C/m}^3)(10^{-4}\ \text{m})} = [[0.74]]\ \mu\text{V}`,
      1e6 / (density * e * 1e-4),
    ),
    n(t`= [[1.11\times 10^{-8}]]\ \text{W}`, 1.5 * (kB / e) ** 2),
    n(t`$\frac{3}{2}R = [[12.5]]\ \text{J mol}`, 1.5 * R),
    n(t`es de unos $[[0.21]]\ \text{J`, 0.69e-3 * 300),
    n(t`En el cobre, $E_F = [[7.0]]\ \text{eV}$`, fermiE(density)),
    n(t`$v_F = [[1.57\times 10^6]]\ \text{m/s}$`, vF),
    ...metal("Sodio   ", 3.14, "3.64", "1.05"),
    ...metal("Litio   ", 4.7, "5.45", "1.29"),
    ...metal("Plata   ", 5.5, "6.38", "1.39"),
    ...metal("Cobre   ", 7.03, "8.16", "1.57"),
    ...metal("Aluminio", 11.65, "13.52", "2.03"),
    n(t`$\delta k = [[6.4]]\ \text{m}^{-1}$`, (m * drift) / hbar),
    n(t`$k_F = [[1.36\times 10^{10}]]\ \text{m}^{-1}$`, kF),
    n(
      t`= [[2.44\times 10^{-8}]]\ \text{W}\,\Omega/\text{K}^2,`,
      (PI ** 2 / 3) * (kB / e) ** 2,
    ),
    n(
      t`su $c_v$ es unas [[80]] veces mayor`,
      1.5 / (((PI ** 2 / 2) * 300) / TF),
      0.05,
    ),
    n(t`su $v^2$ es unas [[180]] veces menor`, (vF / thermal) ** 2, 0.05),
    n(t`$\ell = v_F\tau = [[38]]\ \text{nm}$`, vF * tau * 1e9),
    n(t`libres da $\lambda = [[0.55]]\ \text{Å}$`, thomasFermi),
    n(t`$A = [[1.20\times 10^6]]\ \text{A}`, richardson),
    n(t`$\Delta W = [[0.12]]\ \text{eV}$`, schottky),
    n(
      t`\pi\hbar^2n/m^* = [[18]]\ \text{meV}$`,
      ((PI * hbar ** 2 * sheet) / (0.067 * m) / e) * 1e3,
    ),
    n(
      t`$\lambda_F = \sqrt{2\pi/n} = [[35]]\ \text{nm}$`,
      sqrt((2 * PI) / sheet) * 1e9,
    ),
    n(t`$k_BT = [[26]]\ \text{meV}$ es mayor`, kT(300) * 1e3),
    n(t`relativa es $[[1.1\times 10^{-5}]]$`, (PI ** 2 / 12) * (300 / TF) ** 2),
    n(t`unos [[78]] µeV`, (PI ** 2 / 12) * (300 / TF) ** 2 * 7.03e6),
    n(t`Obtienes [[3.2]] GPa para el potasio`, bulk(2.12)),
    n(t`[[64]] GPa para el cobre`, bulk(7.03)),
    n(t`[[225]] GPa para el`, bulk(11.65)),
    n(
      t`{12\pi^4R}} = [[3.8]]\ \text{K}`,
      sqrt((5 * 0.69e-3 * 343 ** 3) / (12 * PI ** 4 * R)),
    ),
    n(t`$L = 21\times 1.40\ \text{Å} = [[2.94]]\ \text{nm}$`, box * 1e9),
    n(t`\left(12^2 - 11^2\right) = [[1.0]]\ \text{eV}`, jump),
    n(t`\lambda = [[1240]]\ \text{nm}.`, hc / jump / 10, 0.01),
    n(t`$e^{-2.56/0.553} = [[1]]\,\%$`, 100 * exp(-2.56 / thomasFermi)),
    n(t`= [[3.2\times 10^{18}]]\ \text{cm}^{-3}`, 1 / (4 * 1.7e-7) ** 3),
    n(
      t`A 2500 K, $J = [[5.0\times 10^3]]\ \text{A/m}^2$`,
      emission(4.55, 2500),
      0.02,
    ),
    n(t`A 2000 K baja a [[16]] A/m²`, emission(4.55, 2000)),
    n(t`$e^{\Delta W/k_BT} = [[1.75]]$`, exp(schottky / kT(2500))),
    n(
      t`a 1800 K se obtienen $[[1.1\times 10^5]]\ \text{A/m}^2$`,
      emission(2.7, 1800),
    ),
    n(t`El wolframio solo daría [[0.7]] A/m²`, emission(4.55, 1800)),
  ];
}

function crystals(): Entry[] {
  const copper = 0.3615; // nm
  const cell = (sqrt(3) / 2) * 1.586 * 2.95 ** 3;
  return [
    n(t`= \frac{\pi}{3\sqrt{2}} = [[0.74]].`, PI / (3 * sqrt(2))),
    n(t`La arista, $a = 2r$        | 6            | [[0.52]] `, PI / 6),
    n(t`= \frac{\sqrt{3}\,\pi}{8} = [[0.68]].`, (sqrt(3) * PI) / 8),
    n(t`= \sqrt{\frac{8}{3}} = [[1.633]]`, sqrt(8 / 3)),
    n(
      t`\text{cm})^3} = [[8.93]]\ \text{g/cm}^3.`,
      (4 * 63.546 * u * 1e3) / (copper * 1e-7) ** 3,
    ),
    n(t`y hay [[3.91]] por nanómetro`, sqrt(2) / copper),
    n(t`uno cada $a$, [[2.77]] por nanómetro`, 1 / copper),
    n(t`| [[17.7]] nm$^{-2}$ |`, 4 / (sqrt(3) * copper ** 2)),
    n(t`| [[15.3]] nm$^{-2}$ |`, 2 / copper ** 2),
    n(t`| [[10.8]] nm$^{-2}$ |`, sqrt(2) / copper ** 2),
    n(t`(2.95\ \text{Å})^3 = [[35.3]]\ \text{Å}^3`, cell),
    n(
      t`10^{-24}\ \text{cm}^3) = [[4.51]]\ \text{g/cm}^3$`,
      (2 * 47.87 * u * 1e3) / (cell * 1e-24),
    ),
    n(t`Antes es $a^3/2 = [[12.24]]\ `, 2.904 ** 3 / 2, 0.001),
    n(t`$a^3/4 = [[12.13]]\ \text{Å}^3$`, 3.647 ** 3 / 4),
  ];
}

function diffraction(): Entry[] {
  const line = 1.542;
  const nickel = 3.52 / sqrt(2);
  const aluminium = (2 * 4.05) / sqrt(3);
  const silver = (angle: number, sum: number) =>
    (line * sqrt(sum)) / (2 * sin(rad(angle / 2)));
  const bragg = asin(line / (2 * (5.431 / sqrt(3))));
  const shift = (angle: number) => -deg(2 * tan(rad(angle / 2)) * 0.0017);
  // The Lorentz and polarization factor of a powder peak at 2θ = angle.
  const height = (angle: number) => {
    const theta = rad(angle / 2);
    return (1 + cos(2 * theta) ** 2) / (sin(theta) ** 2 * cos(theta));
  };
  return [
    n(t`$d = a/\sqrt{3} = [[3.136]]\ \text{Å}$`, 5.431 / sqrt(3)),
    n(t`\frac{1.542}{2(3.136)} = [[0.246]]`, sin(bragg)),
    n(t`\qquad 2\theta = [[28.5]]^\circ`, deg(2 * bragg)),
    n(t`| 3     | $(111)$ | [[4.08]]    |`, silver(38.2, 3)),
    n(t`| 3.98  | $(200)$ | [[4.09]]    |`, silver(44.3, 4)),
    n(t`| 7.98  | $(220)$ | [[4.09]]    |`, silver(64.5, 8)),
    n(t`| 10.98 | $(311)$ | [[4.09]]    |`, silver(77.5, 11)),
    n(t`| 11.96 | $(222)$ | [[4.09]]    |`, silver(81.6, 12)),
    n(t`\frac{hc}{eV} = \frac{[[12.4]]\ \text{Å·kV}}{V}`, hc / 1e3),
    n(t`la $K_\alpha$ tiene [[8.04]] keV`, hc / line / 1e3),
    n(t`| Electrones | [[150]] eV `, h ** 2 / (2 * m * A ** 2) / e),
    n(
      t`| Neutrones  | [[82]] meV `,
      (h ** 2 / (2 * 1.674927e-27 * A ** 2) / e) * 1e3,
    ),
    n(t`< 2a/\lambda = [[5.25]]$`, (2 * 4.05) / line),
    n(t`$d = a/\sqrt{2} = [[2.49]]$ Å`, nickel),
    n(
      t`\frac{150.4\ \text{eV}}{(2.49)^2} = [[24]]\ \text{eV}`,
      h ** 2 / (2 * m * (nickel * A) ** 2) / e,
    ),
    n(
      t`1.542/(0.0087\times 0.97) = [[180]]$ Å`,
      line / (rad(0.5) * cos(bragg)),
      0.03,
    ),
    n(t`En $30^\circ$ son $[[-0.05]]^\circ$`, shift(30)),
    n(t`en $150^\circ$, $[[-0.73]]^\circ$`, shift(150)),
    n(t`$d_{111} = 4.05/\sqrt{3} = [[2.34]]$ Å`, aluminium / 2),
    n(t`no puede pasar de [[4.68]] Å`, aluminium),
    n(t`$12.4/4.68 = [[2.65]]$ keV`, hc / aluminium / 1e3),
    n(t`da un factor [[16.0]]. Para`, height(38.2)),
    n(t`$2\theta = 44.3^\circ$ da [[11.5]]`, height(44.3)),
    n(
      t`\frac{6(11.5)}{8(16.0)} = [[0.54]].`,
      (6 * height(44.3)) / (8 * height(38.2)),
    ),
    n(
      t`(2\operatorname{sen}\theta) = [[3.165]]$ Å`,
      (line * sqrt(2)) / (2 * sqrt(0.1187)),
    ),
    n(t`$\sqrt{2}$ veces menor, [[2.24]] Å`, line / (2 * sqrt(0.1187))),
    n(t`$V = 12.4/0.5 = [[24.8]]$ kV`, hc / 0.5 / 1e3),
    n(t`$12.4/0.71 = [[17.5]]$ keV`, hc / 0.71 / 1e3),
  ];
}

function bands(): Entry[] {
  const mass = (B: number) => hbar ** 2 / (2 * B * e * (3 * A) ** 2) / m;
  const kF = sqrt(4 * PI);
  // Area of the circle beyond the four sides of the square, over its own.
  const outside =
    (4 * (kF ** 2 * acos(PI / kF) - PI * sqrt(kF ** 2 - PI ** 2))) /
    (PI * kF ** 2);
  const dos = cbrt(0.92 * 0.19 ** 2);
  const kinetic = 21.22 - 4.65 - 2;
  const surface = wave(0.44, 0.41);
  const free = wave(21.22 - 4.94);
  return [
    n(t`$m^* = [[0.42]]\,m$. Con $B = 0.1`, mass(1)),
    n(t`la masa sube a $[[4.2]]\,m$`, mass(0.1)),
    n(t`$k_F = \sqrt{4\pi}/a = [[3.54]]/a$`, kF),
    n(t`$\sqrt{2}\,\pi/a = [[4.44]]/a$`, sqrt(2) * PI),
    n(t`El [[9]] % de los`, 100 * outside),
    n(t`$k_BT = [[0.026]]$ eV. Compara`, kT(300)),
    n(t`| $[[2\times 10^{-6}]]$  |`, exp(-0.67 / (2 * kT(300)))),
    n(t`| $[[4\times 10^{-10}]]$ |`, exp(-1.12 / (2 * kT(300)))),
    n(t`| $[[6\times 10^{-47}]]$ |`, exp(-5.5 / (2 * kT(300)))),
    n(t`{3\pi^2\cdot 4} = [[1.36]]`, (sqrt(3) * PI) ** 3 / (12 * PI ** 2)),
    n(t`{3\pi^2\cdot 2} = [[1.48]]`, (sqrt(2) * PI) ** 3 / (6 * PI ** 2)),
    n(t`$k_Fa = (12\pi^2)^{1/3} = [[4.91]]$`, cbrt(12 * PI ** 2)),
    n(t`$\sqrt{3}\,\pi = [[5.44]]$`, sqrt(3) * PI),
    n(
      t`\frac{h}{eEa} = [[1.4\times 10^{-11}]]\ \text{s}`,
      h / (e * 1e6 * 3 * A),
    ),
    n(t`\right)^{1/3}m = [[0.32]]\,m`, dos),
    n(t`$6^{2/3}\,m_d = [[1.06]]\,m$`, 6 ** (2 / 3) * dos),
    n(t`corresponden al naranja, [[620]] nm`, hc / 2 / 10),
    n(t`\text{eV}/2k_BT} = [[0.38]]$`, exp(-0.05 / (2 * kT(300)))),
    n(t`21.22 - 4.65 - 2 = [[14.57]]\ \text{eV}$`, kinetic),
    n(t`Fuera, $k = [[1.96]]\ \text{Å}^{-1}$`, wave(kinetic)),
    n(t`\operatorname{sen}30° = [[0.98]]\ \text{Å}^{-1}`, wave(kinetic) / 2),
    n(t`$k_\perp = [[2.53]]\ \text{Å}^{-1}$`, wave(kinetic * 0.75 + 13.5)),
    n(t`\text{eV})}}{\hbar} = [[0.22]]\ \text{Å}^{-1}`, surface),
    n(t`$E_{\text{cin}} = [[16.28]]\ \text{eV}$`, 21.22 - 4.94),
    n(t`con $k = [[2.07]]\ \text{Å}^{-1}$`, free),
    n(t`(0.22/2.07) = [[6]]°$`, deg(asin(surface / free))),
    n(t`$E_0\ln 1000 = [[0.35]]\ \text{eV}$`, 0.05 * log(1000)),
    n(t`$4B\delta = 1.5$ eV, sale $\delta = [[0.15]]$`, 1.5 / 10),
    n(
      t`- 0.5\right) = [[0.10]]\ \text{eV}`,
      ((2 * 2.5) / PI) * 0.15 ** 2 * (log(4 / 0.15) - 0.5),
    ),
  ];
}

function vibrations(): Entry[] {
  const neutron = h / sqrt(2 * 1.674927e-27 * 0.025 * e) / A;
  const A3 = (12 * PI ** 4 * R) / (5 * 343 ** 3);
  const mass = 58.7 * u;
  const omega = 2 * PI * 8.85e12;
  const spring = (mass * omega ** 2) / 8;
  const long = 3.52 * A * sqrt(spring / (2 * mass));
  const laser = 1e7 / 532;
  const phonon = (hc * 521) / 1e8; // eV
  const boltzmann = exp(-phonon / kT(300));
  const power = ((laser + 521) / (laser - 521)) ** 4;
  const debye = cbrt((0.01 * 5) / (4 * PI ** 4));
  // Both models over 3R at T = 0.05 Θ_D, where Debye's follows the T³ law.
  const cold = 0.05;
  const x = sqrt(3 / 5) / cold; // Θ_E / T
  const einstein = (x ** 2 * exp(-x)) / (1 - exp(-x)) ** 2;
  const ratio = (4 * PI ** 4 * cold ** 3) / 5 / einstein;
  return [
    n(t`Einstein es unas [[200]] veces menor`, ratio, 0.1),
    n(t`longitud de onda de [[1.8]] Å`, neutron),
    n(t`tiene unos [[7]] keV`, hc / neutron / 1e3),
    n(t`C = 3R = [[24.9]]\ \text{J mol}`, 3 * R),
    n(t`(13) da $A = [[4.8\times 10^{-5}]]\ \text{J mol}`, A3),
    n(t`\sqrt{\frac{\gamma}{A}} = [[3.8]]\ \text{K}`, sqrt(6.9e-4 / A3)),
    n(t`$58.7\ \text{u} = [[9.75\times 10^{-26}]]$ kg`, mass),
    n(t`$\omega = [[5.56\times 10^{13}]]\ \text{s}^{-1}$`, omega),
    n(t`$K = m\omega^2/8 = [[37.7]]$ N/m`, spring),
    n(t`$v_L = a\sqrt{K/2m} = [[4900]]$ m/s`, long, 0.01),
    n(t`$v_T = v_L/\sqrt{2} = [[3460]]$ m/s`, long / sqrt(2), 0.005),
    n(t`$10^7/532 = [[18797]]\ \text{cm}^{-1}$`, laser),
    n(t`$[[18276]]\ \text{cm}^{-1}$, que son`, laser - 521),
    n(t`que son [[547.2]] nm`, 1e7 / (laser - 521)),
    n(t`$[[19318]]\ \text{cm}^{-1}$, que son`, laser + 521),
    n(t`que son [[517.7]] nm`, 1e7 / (laser + 521)),
    n(t`La energía del fonón es [[64.6]] meV`, phonon * 1e3),
    n(t`$e^{-64.6/25.9} = [[0.082]]$`, boltzmann),
    n(t`$(19318/18276)^4 = [[1.25]]$`, power),
    n(t`El cociente es [[0.10]].`, power * boltzmann),
    n(t`Con $m' = m/2$ es [[15]] % mayor`, 100 * (1 / sqrt(0.75) - 1)),
    n(t`$T/\Theta_D = [[0.050]]$`, debye),
    n(t`$T = [[112]]$ K. En el plomo`, 2230 * debye),
  ];
}

function transport(): Entry[] {
  const L0 = (PI ** 2 / 3) * (kB / e) ** 2;
  const seebeck = (TF: number) =>
    ((-(PI ** 2) / 2) * (kB / e) * 1e6 * 300) / TF;
  const quantum = (2 * e ** 2) / h;
  const hop = ((64 * 1e27) / (9 * PI * kT(300) * 1e24)) ** 0.25;
  const colder = hop * 2 ** 0.25;
  const channel = sqrt((2 * PI) / 3.6e15);
  const ring = hbar ** 2 / (2 * 0.026 * m * 50e-9 ** 2) / e;
  return [
    n(t`$k_B\Theta_D = [[0.03]]\ \text{eV}$`, kT(343)),
    n(t`En el cobre a 300 K es $[[1.4\times 10^{-5}]]$`, (300 / 8.16e4) ** 2),
    n(t`= [[2.44\times 10^{-8}]]\ \text{W}`, L0),
    n(t`El factor $k_B/e$ vale [[86]] µV/K`, (kB / e) * 1e6),
    n(t`da $[[-0.9]]$ µV/K para el aluminio`, seebeck(13.52e4)),
    n(t`y $[[-1.6]]$ µV/K para el cobre`, seebeck(8.16e4)),
    n(t`[[7.75\times 10^{-5}]]\ \text{S}$`, quantum),
    n(t`una resistencia de [[12.9]] kΩ`, 1e-3 / quantum),
    n(t`pide un periodo de [[7.8]] mT`, (h / e / (PI * 0.41e-6 ** 2)) * 1e3),
    n(t`es decir, [[7.6]] mT`, 1e3 / 131),
    n(t`1/(1 - 0.985) = [[66]]$`, 1 / (1 - cos(rad(10)))),
    n(t`\frac{eB}{2\pi\nu} = [[0.19]]\,m`, (e * 0.16) / (2 * PI * 23e9) / m),
    n(t`$\tau > [[6.9\times 10^{-12}]]\ \text{s}$`, 1 / (2 * PI * 23e9)),
    n(t`$e\tau/m^* = 1/B = [[6.2]]\ \text{m}^2`, 1 / 0.16, 0.01),
    n(t`$\ell = [[3.8]]$ µm`, 38 * 0.1),
    n(t`= [[3.1\times 10^{-4}]]\ \text{S/m}`, 1e16 * e * (0.15 + 0.045)),
    n(
      t`= [[-336]]\ \text{m}^3/\text{C}`,
      (0.045 - 0.15) / (0.045 + 0.15) / (1e16 * e),
    ),
    n(t`$1200/42 = [[29]]\ \text{K}$`, 1200 / 42),
    n(t`La longitud es $R = [[13]]\ \text{nm}$`, (3 / 4) * hop),
    n(t`\frac{4}{3}\alpha R$ vale [[17.2]]`, hop),
    n(t`y vale [[20.5]].`, colder),
    n(t`$e^{3.3} \simeq [[26]]$ veces`, exp(colder - hop)),
    n(t`$\lambda_F = \sqrt{2\pi/n} = [[42]]\ \text{nm}$`, channel * 1e9),
    n(t`$2a/\lambda_F = [[9.6]]$`, 400e-9 / 2 / channel / 0.5),
    n(t`/9 = [[1.43]]\ \text{kΩ}$`, 1e-3 / quantum / 9),
    n(t`(h/e)/\pi r^2 = [[0.53]]\ \text{T}$`, h / e / (PI * 50e-9 ** 2)),
    n(t`El factor de energía es [[0.59]] meV`, ring * 1e3),
    n(t`equivale a [[6.8]] K`, (ring * e) / kB),
  ];
}

function bonding(): Entry[] {
  // H₂⁺ with 1s states, in atomic units; the zero is a far proton.
  const molecule = minimum(
    (r) => {
      const S = exp(-r) * (1 + r + r ** 2 / 3);
      const J = exp(-2 * r) * (1 + 1 / r);
      const K = S / r - exp(-r) * (1 + r);
      return (J + K) / (1 + S);
    },
    1,
    5,
  );
  const alpha = 1.748;
  const unit = (alpha * coulomb * e * A) / (18 * (2.82 * A) ** 4) / 1e9; // GPa
  const born = 24 / unit + 1;
  const attraction = (alpha * coulomb) / 2.82;
  const jellium = (rc: number) =>
    minimum((r) => 2.21 / r ** 2 - 2.72 / r + (3 * rc ** 2) / r ** 3, 1, 8);
  const sodium = jellium(1.67);
  const bare = jellium(0);
  const gas = minimum((r) => 2 * (12.13 / r ** 12 - 14.45 / r ** 6), 0.9, 2);
  const swell = 80 ** (1 / 7);
  const caesium = 1.763 / (alpha * sqrt(3));
  const zinc = 1.638 / (alpha / sqrt(2));
  const gap = (covalent: number, ionic: number) =>
    sqrt(covalent ** 2 + ionic ** 2);
  return [
    n(t`13\,300/1358 = [[9.8]]$ J/mol·K`, 13300 / 1358),
    n(t`\rho = 2.82/8.8 = [[0.32]]$ Å`, 2.82 / (born + 1)),
    n(t`La energía es $[[-7.91]]$ eV`, -attraction * (1 - 1 / (born + 1))),
    n(t`en $R = [[1.32]]\ \text{Å}$, con`, (molecule.x * a0) / A),
    n(t`energía de enlace de [[1.76]] eV`, -molecule.f * 2 * Ry),
    n(t`$\theta = [[109.5]]^\circ$`, deg(acos(-1 / 3))),
    n(t`La transferencia cuesta [[1.53]] eV`, 5.14 - 3.61),
    n(t`$e^2/4\pi\varepsilon_0 = [[14.40]]\ \text{eV·Å}$`, coulomb),
    n(t`([[3.54]]\ \text{GPa})$`, unit),
    n(t`GPa})$ y $n = [[7.8]]$`, born),
    n(t`U(R_0) = -([[8.92]]\ \text{eV})`, attraction, 0.001),
    n(
      t`\frac{1}{7.8}\right) = [[-7.78]]\ \text{eV}`,
      -attraction * (1 - 1 / born),
    ),
    n(t`$\sqrt{2} - 1 = [[0.414]]$`, sqrt(2) - 1),
    n(t`el mínimo está en $r_s = [[1.6]]$ para`, bare.x),
    n(t`el mínimo pasa a $r_s = [[3.96]]$`, sodium.x),
    n(t`La energía en el mínimo es $[[-5.6]]$ eV`, sodium.f * Ry),
    n(t`está en $R_0 = [[1.09]]\,\sigma$, con`, gas.x),
    n(t`con $U = [[-8.6]]\,\varepsilon$`, gas.f),
    n(t`tener $R_0 = [[3.71]]\ \text{Å}$`, 3.4 * gas.x),
    n(t`cohesión de [[0.089]] eV`, -0.0104 * gas.f, 0.01),
    n(t`Son [[3.37]] J/(mol·K)`, R * log(1.5)),
    n(t`\frac{r_+}{r_-} = [[0.717]]`, 1 / caesium - 1),
    n(t`y resulta $r_+/r_- = [[0.33]]$`, zinc - 1),
    n(t`$80^{1/7} = [[1.87]]$`, swell),
    n(t`pasa de 2.82 a [[5.27]] Å`, 2.82 * swell),
    n(
      t`\frac{1}{8}\right) = [[0.052]]\ \text{eV}`,
      ((alpha * coulomb) / (80 * 2.82 * swell)) * (7 / 8),
    ),
    n(t`$2\times\frac{3}{2}k_BT = [[0.078]]\ \text{eV}$`, 3 * kT(300)),
    n(t`| GaAs    | [[5.20]] `, gap(4.32, 2.9)),
    n(t`| GaAs    | 5.20       | [[0.31]] |`, (2.9 / gap(4.32, 2.9)) ** 2),
    n(t`| ZnSe    | [[7.05]] `, gap(4.29, 5.6)),
    n(t`| ZnSe    | 7.05       | [[0.63]] |`, (5.6 / gap(4.29, 5.6)) ** 2),
    n(t`$R_0 = 2^{1/6}\sigma = [[1.12]]\,\sigma$`, 2 ** (1 / 6)),
    n(t`= [[-0.84]]\ \text{Ry}`, bare.f),
    n(t`\text{Ry} = [[-11.4]]\ \text{eV}`, bare.f * Ry),
  ];
}

function symmetry(): Entry[] {
  return [
    n(t`cerca de $b/a = [[1.29]]$`, sqrt(5 / 3)),
    n(t`1 + \sqrt{2} = [[2.414]]$`, 1 + 2 * cos(rad(45))),
    n(t`$\arctan(1/2) = [[26.6]]°$`, deg(atan(1 / 2))),
  ];
}

function defects(): Entry[] {
  const vacancies = (T: number) => exp(-1.29 / kT(T));
  const fcc = (sqrt(2) * 3.64) / 4;
  const bcc = (sqrt(3) * 2.87) / 4;
  const mixing = (x: number) => (kT(1052) * log((1 - x) / x)) / (1 - 2 * x);
  return [
    n(t`(1) da $[[2\times 10^{-22}]]$`, vacancies(300)),
    n(t`tiene unas [[20]] vacantes`, 8.5e22 * vacancies(300), 0.15),
    n(t`la fracción es $[[10^{-5}]]$. El cálculo`, vacancies(1300)),
    n(
      t`baja por un factor de $[[10^{28}]]$`,
      10 ** Math.round(Math.log10(exp(2.19 / kT(300) - 2.19 / kT(1300)))),
    ),
    n(t`la ecuación (4) da [[8]] GPa`, 48 / (2 * PI)),
    n(
      t`$E_v = k_BT\ln 10^{6} = 0.0862\times 13.8 = [[1.19]]$ eV`,
      kT(1000) * log(1e6),
    ),
    n(t`$r = \sqrt{2}\,a/4 = [[1.29]]$ Å`, fcc),
    n(t`1.82 - 1.29 = [[0.53]]$ Å`, 1.82 - fcc),
    n(t`$r = \sqrt{3}\,a/4 = [[1.24]]$ Å`, bcc),
    n(t`$a/2 - r = [[0.19]]$ Å`, 2.87 / 2 - bcc),
    n(t`(2\times 8.62\times 10^{-5}) = [[870]]$ K`, 0.15 / (2 * kT(1)), 0.005),
    n(t`\frac{0.751}{0.816} = [[0.92]]`, (0.951 - 0.2) / (0.951 - 0.135)),
    n(t`$k_BT = [[0.0907]]$ eV`, kT(1052)),
    n(t`2.97/0.902 = [[0.30]]$ eV`, mixing(0.049)),
    n(t`1.86/0.73 = [[0.23]]$ eV`, mixing(0.135)),
  ];
}

function semiconductors(): Entry[] {
  const T = kT(300);
  const states = (mass: number) =>
    2 * ((2 * PI * mass * m * kB * 300) / h ** 2) ** 1.5 * 1e-6;
  const donor = (mass: number, eps: number) => (Ry * mass) / eps ** 2;
  const radius = (mass: number, eps: number) => ((a0 / A) * eps) / mass;
  const junction = T * log(1e33 / 1e20);
  const width = (V: number) =>
    sqrt(((2 * 11.7 * eps0 * V) / e) * (1e-23 + 1e-22));
  const field = (V: number) => (2 * V) / width(V) / 100;
  const current = (U: number) => 40 - 1e-9 * (exp(U / T) - 1); // mA/cm²
  const best = minimum((U) => -U * current(U), 0.3, 0.63);
  const indium = 4 * radius(0.015, 16.8);
  const level = 0.75 * T * log(0.5 / 0.07);
  const acceptors = (Ea: number) => (states(0.81) / 4) * exp(-Ea / T);
  const ionized = (Ea: number) => {
    const K = acceptors(Ea);
    return ((K / 2) * (sqrt(1 + 4e17 / K) - 1)) / 1e17;
  };
  const well = (mass: number) =>
    (hbar ** 2 * PI ** 2) / (2 * mass * m * 1e-16) / e;
  const photon = 1.43 + well(0.07) + well(0.5);
  return [
    n(t`= [[2.5\times 10^{19}]]\ \text{cm}^{-3}\left(`, states(1)),
    n(
      t`(0.92\times 0.19^2)^{1/3} = [[1.06]]$`,
      6 ** (2 / 3) * cbrt(0.92 * 0.19 ** 2),
    ),
    n(t`$N_c = [[3.2\times 10^{19}]]$ y`, states(1.18)),
    n(t`$N_v = [[1.8\times 10^{19}]]\ \text{cm}^{-3}$`, states(0.81)),
    n(t`La energía es de [[30]] meV y`, donor(0.3, 11.7) * 1e3),
    n(t`y el radio, de [[21]] Å`, radius(0.3, 11.7)),
    n(t`por 10 cada [[60]] mV`, T * log(10) * 1e3),
    n(t`+ 1\right) = [[0.63]]\ \text{V}`, T * log(0.04 / 1e-12 + 1)),
    n(t`de la figura es de [[21]] mW/cm²`, -best.f),
    n(
      t`hay $[[4.3\times 10^{12}]]$ electrones`,
      ((3.9 * eps0) / (e * 5e-9)) * 1e-4,
    ),
    n(t`$E_d = [[0.72]]$ meV`, donor(0.015, 16.8) * 1e3),
    n(t`$a_d = [[593]]\ \text{Å}$`, radius(0.015, 16.8)),
    n(t`$4a_d = [[237]]$ nm`, indium / 10),
    n(
      t`(4a_d)^{-3} = [[7.5\times 10^{13}]]\ \text{cm}^{-3}$`,
      1 / (indium * 1e-8) ** 3,
    ),
    n(t`\ln(0.5/0.07) = [[38]]$ meV`, level * 1e3),
    n(t`$715 - 38 = [[677]]$ meV`, 715 - level * 1e3),
    n(t`$p = 10^{20}/n = [[3.3\times 10^4]]\ \text{cm}^{-3}$`, 1e20 / 3e15),
    n(
      t`k_BT\ln\frac{N_c}{n} = [[0.24]]\ \text{eV}`,
      T * log(states(1.18) / 3e15),
    ),
    n(t`$en\mu_e = [[0.67]]$ S/cm`, e * 3e15 * 1400),
    n(t`la resistividad, [[1.5]] Ω·cm`, 1 / (e * 3e15 * 1400)),
    n(t`$K = [[8.0\times 10^{17}]]$`, acceptors(0.045)),
    n(t`se ioniza el [[90]] %`, 100 * ionized(0.045)),
    n(t`$K = [[1.2\times 10^{16}]]$`, acceptors(0.153)),
    n(t`se ioniza el [[29]] %`, 100 * ionized(0.153)),
    n(t`Por (8), $V_D = [[0.77]]$ V`, junction),
    n(t`$W = [[0.33]]$ µm sin voltaje`, width(junction) * 1e6),
    n(t`sin voltaje y [[1.24]] µm`, width(junction + 10) * 1e6),
    n(t`$[[4.7\times 10^4]]$ y $1.7`, field(junction)),
    n(t`y $[[1.7\times 10^5]]$ V/cm`, field(junction + 10)),
    n(t`El máximo está en [[0.551]] V`, best.x),
    n(t`V y [[38.2]] mA/cm²`, current(best.x)),
    n(t`de [[0.144]] Ω`, best.x / (current(best.x) / 10)),
    n(t`$hc/E_g = 1240/1.12 = [[1107]]$ nm`, hc / 1.12 / 10),
    n(t`$(k_BT/e)\ln 100 = [[0.12]]$ V`, T * log(100)),
    n(t`L^2$: [[54]] meV el electrón`, well(0.07) * 1e3),
    n(t`[[7.5]] meV el hueco`, well(0.5) * 1e3),
    n(t`$1.43 + 0.061 = [[1.49]]$ eV`, photon),
    n(t`es decir, [[831]] nm`, hc / photon / 10),
    n(t`de los [[867]] nm`, hc / 1.43 / 10),
  ];
}

function magnetism(): Entry[] {
  const mB = muB / e; // eV/T
  const helium = (3 * m * 2.4e-11) / (mu0 * NA * e ** 2);
  const model = 3 / (27 / 16) ** 2;
  const lande = (J: number, L: number, S: number) =>
    1.5 + (S * (S + 1) - L * (L + 1)) / (2 * J * (J + 1));
  const moment = (J: number, L: number, S: number) =>
    lande(J, L, S) * sqrt(J * (J + 1));
  const JS = 280 / (2 * 2.87 ** 2);
  const J = JS / 1.11;
  const curie = ((2 / 3) * 8 * J * 1e-3 * 1.11 * 2.11) / kT(1);
  const magnons = 2.612 * (kT(300) / (4 * PI * 0.28 * A ** 2)) ** 1.5;
  const wall = PI * sqrt(3e-11 / 4.1e5);
  const cost = 4 * sqrt(3e-11 * 4.1e5);
  const exchange = (3 * 67) / (2 * 8 * 2.5 * 3.5);
  return [
    n(t`$\mu_B = e\hbar/2m = [[5.79\times 10^{-5}]]$ eV/T`, mB),
    n(
      t`que equivale a [[0.04]] K`,
      (mu0 * muB ** 2) / (4 * PI * (2.5 * A) ** 3) / kB,
    ),
    n(t`k_BT_c/\mu_B = [[930]]$ T`, kT(627) / mB, 0.01),
    n(t`La pared mide [[27]] nm`, wall * 1e9),
    n(t`= [[3.4\times 10^{-21}]]\ \text{m}^2`, helium),
    n(t`\text{m}^2 = [[1.2]]\,a_0^2`, helium / a0 ** 2),
    n(t`3a_0^2/Z^2 = [[1.05]]\,a_0^2$`, model),
    n(t`Es un [[12]] % menor`, 100 * (1 - model / (helium / a0 ** 2)), 0.08),
    n(t`g_J\sqrt{J(J+1)}$ da [[0.77]] y`, moment(1.5, 3, 1.5)),
    n(t`da 0.77 y [[10.6]].`, moment(7.5, 5, 2.5)),
    n(t`$2\sqrt{S(S+1)} = [[3.87]]$`, 2 * sqrt(3.75)),
    n(t`\frac{3\mu_BB}{2E_F} = [[2.7\times 10^{-5}]]`, (3 * mB) / (2 * 3.24)),
    n(t`$\mu_BB/k_BT = [[2.2\times 10^{-3}]]$`, mB / kT(300)),
    n(t`[[84]] veces más`, (2 * 3.24) / (3 * kT(300))),
    n(t`1 - 1/4.5 = [[0.78]]$`, 1 - 1 / 4.5),
    n(t`debe crecer un [[29]] %`, 100 * (1 / (1 - 1 / 4.5) - 1)),
    n(t`$JS = D/2a^2 = [[17]]$ meV`, JS),
    n(t`y $J = [[15]]$ meV`, J),
    n(t`resulta $T_c = [[2200]]$ K`, curie, 0.03),
    n(t`$n_m = [[1.6\times 10^{27}]]\ \text{m}^{-3}$`, magnons),
    n(t`La caída es de [[1.7]] %`, (100 * 2 * magnons) / (8.5e28 * 2.22)),
    n(t`[2zS(S+1)] = [[1.4]]$ K`, exchange),
    n(t`es decir, [[0.12]] meV`, exchange * kT(1) * 1e3),
    n(
      t`4z|J|S/g\mu_B \simeq [[86]]$ T`,
      (4 * 8 * exchange * kT(1) * 2.5) / (2 * mB),
      0.01,
    ),
    n(t`$\gamma = 4\sqrt{AK} = [[14]]\ \text{mJ/m}^2$`, cost * 1e3),
    n(
      t`{\mu_0M^2} = [[48]]\ \text{nm}`,
      ((9 * cost) / (mu0 * 1.45e6 ** 2)) * 1e9,
    ),
  ];
}

function dielectrics(): Entry[] {
  const chloride = (22.99 * 35.45 * u) / (22.99 + 35.45);
  const effective = (
    omega: number,
    density: number,
    mass: number,
    eps: number,
  ) => (omega / e) * sqrt((eps0 * mass * eps) / density);
  const salt = 2 * PI * c * 100 * 164;
  const packing = ((4 * PI) / 3) * 2.66e22 * 1.64e-24;
  const argon = (1 + 2 * packing) / (1 - packing);
  const oxide = 7.5e13;
  const upper = oxide * sqrt(9.8 / 2.95);
  const microns = (omega: number) => ((2 * PI * c) / omega) * 1e6;
  const cell = 4 / (4.21 * A) ** 3;
  const reduced = (24.305 * 15.999) / (24.305 + 15.999);
  const aluminium = plasma(12 / (4.05 * A) ** 3);
  const coating = (wavelength: number) =>
    (eps0 * 4 * 0.35 * m * ((2 * PI * c) / wavelength) ** 2) / e ** 2 / 1e6;
  const sodium = plasma(2.65e28);
  const potassium = plasma(1.4e28);
  const speed = sqrt((2 * 20e3 * e) / m);
  return [
    n(t`una longitud de onda de [[61]] µm`, 1e4 / 164),
    n(
      t`sale $Z^\ast = [[1.1]]$`,
      effective(salt, 4 / (5.64 * A) ** 3, chloride, 5.9 - 2.25),
    ),
    n(
      t`$\omega_L$ equivale a $[[266]]\ \text{cm}^{-1}$`,
      164 * sqrt(5.9 / 2.25),
    ),
    n(t`En la sal da $[[239]]\ \text{cm}^{-1}$`, 164 * sqrt(6.9 / 3.25)),
    n(t`$\varepsilon = [[1.67]]$ y un índice`, argon),
    n(t`y un índice de [[1.29]]`, sqrt(argon)),
    n(t`dan $\hbar\omega_p = [[15.8]]$ eV`, aluminium),
    n(t`$c/\omega_p = [[13]]$ nm`, ((hbar * c) / (aluminium * e)) * 1e9, 0.05),
    n(t`libres da $\hbar\omega_p = [[9.0]]$ eV`, plasma(4 / (4.09 * A) ** 3)),
    n(t`de ligadura es de [[4.7]] meV`, (Ry * 0.058 * 1e3) / 12.9 ** 2),
    n(t`el radio de [[118]] Å`, (12.9 * 0.529177) / 0.058),
    n(t`$q = [[0.028]]\ \text{Å}^{-1}$`, ((15 * e) / hbar / speed) * A, 0.03),
    n(t`\omega_T\sqrt{9.8/2.95} = [[1.37\times 10^{14}]]`, upper),
    n(t`la banda va de [[13.8]] a`, microns(upper)),
    n(t`de 13.8 a [[25]] µm`, microns(oxide)),
    n(t`$N = [[5.36\times 10^{28}]]\ \text{m}^{-3}$`, cell),
    n(t`el oxígeno es [[9.65]] u`, reduced),
    n(t`{N}} = [[2.0]].`, effective(oxide, cell, reduced * u, 9.8 - 2.95)),
    n(t`da [[205]] nm para el sodio`, hc / sodium / 10),
    n(t`($\hbar\omega_p = [[6.0]]$ eV)`, sodium),
    n(t`y [[282]] nm para el potasio`, hc / potassium / 10),
    n(t`para el potasio ([[4.4]] eV)`, potassium),
    n(
      t`$\lambda_p = 1.1$ µm, $n = [[1.3\times 10^{21}]]\ \text{cm}^{-3}$`,
      coating(1.1e-6),
    ),
    n(t`basta con $[[1.6\times 10^{19}]]\ \text{cm}^{-3}$`, coating(10e-6)),
    n(t`$13.6\times 0.18/9.8^2 = [[25]]$ meV`, (13.6 * 0.18 * 1e3) / 9.8 ** 2),
    n(t`0.529/0.18 = [[29]]$ Å`, (9.8 * 0.529177) / 0.18),
    n(t`debajo de unos [[55]] K`, 4.7e-3 / kT(1), 0.02),
    n(t`la sal absorbe a $[[224]]\ \text{cm}^{-1}$`, 164 * sqrt(7.9 / 4.25)),
    n(t`Para el sodio son [[3.5]] eV`, sodium / sqrt(3)),
  ];
}

function superconductors(): Entry[] {
  const pressure = (B: number) => B ** 2 / (2 * mu0);
  const aluminium = 12 / (4.05 * A) ** 3;
  const molar = NA / (aluminium / 3); // m³/mol
  const gamma = 1.35e-3;
  // γ = π²k²g/3 per volume gives g(E_F).
  const states = (3 * (gamma / molar)) / (PI ** 2 * kB ** 2);
  const gap = 1.764 * kB * 1.2;
  const tin = 14.48e28;
  const coupling = (theta: number, Tc: number) => 1 / log((1.13 * theta) / Tc);
  const stronger = (theta: number, Tc: number) =>
    1.13 * theta * exp(-1 / (1.1 * coupling(theta, Tc)));
  const spacing = (B: number) => sqrt((2 * flux) / (sqrt(3) * B)) * 1e9;
  const copper = (1.7e-8 * 2 * PI * 0.01) / 1e-6;
  const parabola = (4 * 0.0105 ** 2 * 10e-6) / (mu0 * 1.2);
  const inductive = (1e28 * e ** 2) / (m * 2 * PI * 5e9);
  return [
    n(t`y la energía es de [[44]] J/m³`, pressure(0.0105)),
    n(
      t`Son unos $[[1.5\times 10^{-9}]]$ eV por electrón`,
      pressure(0.0105) / aluminium / e,
    ),
    n(t`$k_BT_c \approx [[10^{-4}]]$ eV`, kT(1.2)),
    n(
      t`da $\lambda = [[12.5]]$ nm`,
      sqrt(m / (mu0 * aluminium * e ** 2)) * 1e9,
    ),
    n(
      t`dan $B_c = [[10.7]]$ mT`,
      sqrt((mu0 * states * gap ** 2) / 2) * 1e3,
      0.02,
    ),
    n(t`$2\Delta/h \approx [[88]]$ GHz`, (2 * gap) / h / 1e9),
    n(
      t`por átomo, (18) da $[[1.2\times 10^8]]$, seis`,
      ((e * tin * 1.75 * kB * 3.75) / (hbar * fermiK(tin))) * 1e-4,
    ),
    n(t`\frac{h}{2e} = [[2.068\times 10^{-15}]]`, flux),
    n(
      t`Ahí un cuanto equivale a [[0.026]] mT`,
      (flux / (PI * 5e-6 ** 2)) * 1e3,
    ),
    n(t`$a = [[206]]$ nm`, spacing(0.056)),
    n(t`es decir, [[483.6]] GHz por cada`, 1e-3 / flux / 1e9),
    n(t`un período corresponde a [[2]] nT`, (flux / 1e-6) * 1e9),
    n(t`= [[1.3\times 10^{-23}]]\ \Omega`, (1e-8 * 4e-8) / 3.15e7),
    n(t`$R = \rho\,2\pi r/A = [[1.1\times 10^{-3}]]$ Ω`, copper),
    n(t`$L/R = [[37]]$ µs`, (4e-8 / copper) * 1e6),
    n(t`da $[[17]]\,B_c`, 2 * sqrt(3) * 5),
    n(t`B_c \approx [[180]]$ mT`, 2 * sqrt(3) * 5 * 10.5, 0.02),
    n(t`condensación: [[44]] J/m³`, pressure(0.0105)),
    n(t`de 10 cm³, son [[2.9]] mJ/mol K`, parabola * 1e3),
    n(t`$1.43\,\gamma T_c = [[2.3]]$ mJ/mol K`, 1.43 * 1.35 * 1.2),
    n(t`Con ella salen [[2.2]].`, parabola * 1e3 * (1.74 / 2) ** 2),
    n(t`A 5 GHz son $[[9\times 10^9]]$ S/m`, inductive),
    n(t`[[150]] veces la del cobre`, inductive / 6e7, 0.03),
    n(t`da [[0.17]] en el aluminio`, coupling(375, 1.2)),
    n(t`y [[0.37]] en el plomo`, coupling(96, 7.22)),
    n(t`| 1.2       | [[2.0]] `, stronger(375, 1.2)),
    n(t`| [[70]] %   |`, 100 * (stronger(375, 1.2) / 1.2 - 1)),
    n(t`| 7.22      | [[9.2]] `, stronger(96, 7.22)),
    n(t`| [[28]] %   |`, 100 * (stronger(96, 7.22) / 7.22 - 1)),
    n(
      t`\frac{199.5}{203.4}} = [[4.145]]\ \text{K}`,
      4.185 * sqrt(199.5 / 203.4),
    ),
    n(t`{2\pi B_{c2}}} = [[3.6]]\ \text{nm}`, sqrt(flux / (2 * PI * 25)) * 1e9),
    n(t`{\sqrt3\,B}} = [[15.5]]\ \text{nm}`, spacing(10)),
    n(t`$B A/\Phi_0 = [[5\times 10^9]]$ vórtices`, 1e-5 / flux),
  ];
}

function aluminiumDiffraction(): Entry[] {
  const spacing = 0.405 / sqrt(3);
  const sine = 0.154 / (2 * spacing);
  const theta = deg(asin(sine));

  return [
    n(t`= [[0{,}2338]]\ \text{nm}`, spacing),
    n(t`= [[0{,}3293]] \quad`, sine),
    n(t`\theta = [[19{,}23]]^\circ`, theta),
    n(t`2\theta = [[38{,}45]]^\circ`, 2 * theta),
  ];
}

function aluminiumElectrons(): Entry[] {
  const density = (3 * 2.7 * NA) / 26.98;
  const x = density / 1e23;
  const energy = fermiE(density * 1e6);

  return [
    n(t`= [[1{,}81\times 10^{23}]]\ \text{cm}^{-3}`, density),
    n(t`x \approx [[1{,}808]]`, x),
    n(t`x^{2/3} \approx [[1{,}484]]`, x ** (2 / 3)),
    n(t`E_F = [[11{,}7]]\ \text{eV}`, energy),
    n(t`T_F = [[1{,}35\times 10^5]]\ \text{K}`, (energy * e) / kB),
  ];
}

function copperElectrons(): Entry[] {
  const density = 4 / 0.361e-9 ** 3;
  const waveNumber = fermiK(density);
  const energy = fermiE(density);

  return [
    n(t`= [[8{,}50\times10^{28}]]\ \text{m}^{-3}`, density),
    n(t`= [[1{,}36\times10^{10}]]\ \text{m}^{-1}`, waveNumber),
    n(t`= [[1{,}13\times10^{-18}]]\ \text{J}`, energy * e),
    n(t`= [[7{,}05]]\ \text{eV}, \qquad`, energy),
    n(t`= [[1{,}57\times10^6]]\ \text{m/s}`, (hbar * waveNumber) / m),
  ];
}

export const solidStateSheets: Chapters = {
  "practica-dirigida-5-landauro-2022-II": aluminiumElectrons(),
  "practica-dirigida-3-landauro-2026-II": [
    n(t`\approx [[0{,}866]]\ \text{nm}^2`, sqrt(3) / 2),
    n(t`\approx [[1{,}732]]\ \text{nm}^2`, sqrt(3)),
    n(t`= [[0{,}577]]\,a`, 1 / sqrt(3)),
    n(t`= [[0{,}354]]\,a`, 1 / sqrt(8)),
    n(t`\alpha = [[35{,}26]]^\circ`, deg(acos(4 / sqrt(24)))),
  ],
  "practica-dirigida-4-landauro-2026-II": aluminiumDiffraction(),
  "practica-dirigida-5-landauro-2026-II": copperElectrons(),
};

export const solidState: Chapters = {
  "1-enlace-químico": bonding(),
  "2-cristales": crystals(),
  "3-simetría": symmetry(),
  "4-red-recíproca-y-difracción": diffraction(),
  "5-defectos-y-aleaciones": defects(),
  "6-electrones-libres": freeElectrons(),
  "7-bandas-de-energía": bands(),
  "8-vibraciones-de-la-red": vibrations(),
  "9-transporte": transport(),
  "10-semiconductores": semiconductors(),
  "11-magnetismo": magnetism(),
  "12-propiedades-dieléctricas": dielectrics(),
  "13-superconductividad": superconductors(),
};
