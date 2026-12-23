// The worked numbers of content/apuntes/sismología.
import type { Chapters, Entry } from "../numbers";
import { deg, n, rad, t } from "./common";

const { PI, asin, atan, cos, exp, log, log10, sin, sqrt, tan } = Math;
const a = 6371; // km
const cmb = 3480; // km
const myr = 3.156e13; // s

function waves(): Entry[] {
  const [lame, rho] = [30e9, 2700];
  const [alpha, beta] = [sqrt((3 * lame) / rho), sqrt(lame / rho)];
  const factor = 1 / (sqrt(3) / 6 - 1 / 6);
  const peak = (T: number) => (1e-8 * 10e3 * T) / (2 * PI);
  return [
    n(t`$K = [[50]]$ GPa`, (lame * 5) / 3 / 1e9),
    n(t`$E = [[75]]$ GPa`, (lame * 5) / 2 / 1e9),
    n(t`$\alpha = [[5.77]]$ km/s y`, alpha / 1e3),
    n(t`$\beta = [[3.33]]$ km/s.`, beta / 1e3),
    n(t`$d = [[8.2]]\,\Delta t$`, factor),
    n(t`pone el sismo a [[197]] km`, factor * 24, 0.005),
    n(t`$\Lambda = [[16]]$ km`, 8 / 0.5),
    n(t`$k = [[0.39]]$ km⁻¹`, (2 * PI) / 16),
    n(t`Son [[16]] µm`, peak(1) * 1e6),
    n(t`µm, [[0.16]] mm`, peak(10) * 1e3),
    n(t`mm y [[1.6]] mm.`, peak(100) * 1e3),
  ];
}

function interfaces(): Entry[] {
  const [z1, z2] = [2.8 * 3.9, 3.3 * 4.6];
  const R = (z1 - z2) / (z1 + z2);
  const speed = (density: number) => sqrt(50 / density);
  const [s1, s2] = [3.5e-3 * speed(3.5e-3), 5e-4 * speed(5e-4)];
  const r = (s1 - s2) / (s1 + s2);
  const power = 0.5 * s1 * (1e-3 * ((2 * PI * speed(3.5e-3)) / 0.05)) ** 2;
  const depth = (f: number) =>
    1 / (2 * PI * f * sqrt((sin(rad(60)) / 3) ** 2 - 1 / 16));
  return [
    n(t`$j = [[16.8]]°$`, deg(asin(0.5 / sqrt(3)))),
    n(t`$R = [[-0.163]]$`, R),
    n(t`$T = [[0.837]]$`, 1 + R),
    n(t`Se refleja el [[2.7]] %`, R * R * 100),
    n(t`$j_c = [[58.0]]°$`, deg(asin(3.9 / 4.6))),
    n(t`velocidades son [[119.5]] y`, speed(3.5e-3)),
    n(t`y [[316.2]] m/s, y`, speed(5e-4)),
    n(t`las impedancias, [[0.418]] y`, s1),
    n(t`y [[0.158]] kg/s`, s2),
    n(t`$R = [[0.451]]$ y`, r),
    n(t`$T = [[1.451]]$: las`, 1 + r),
    n(t`$\Lambda_2 = 5(316.2/119.5) = [[13.2]]$ cm`, (5 * 316.2) / 119.5),
    n(t`Llegan [[47.2]] W`, power),
    n(t`$47.2R^2 = [[9.6]]$ W`, power * r * r),
    n(t`se transmiten [[37.6]] W`, power * (1 - r * r)),
    n(t`El ángulo crítico es [[48.6]]°`, deg(asin(3 / 4))),
    n(t`$\delta = [[1.10]]$ km para 1 Hz`, depth(1)),
    n(t`y [[11.0]] km para 0.1 Hz`, depth(0.1)),
  ];
}

function surfaceWaves(): Entry[] {
  const root = (f: (x: number) => number, low: number, high: number) => {
    let [lo, hi] = [low, high];
    for (let j = 0; j < 60; j++) {
      const mid = (lo + hi) / 2;
      if (f(lo) * f(mid) <= 0) hi = mid;
      else lo = mid;
    }
    return (lo + hi) / 2;
  };
  const x = root(
    (c) => (2 - c * c) ** 2 - 4 * sqrt(1 - (c * c) / 3) * sqrt(1 - c * c),
    0.5,
    0.999,
  );
  const [q, s] = [sqrt(1 - (x * x) / 3), sqrt(1 - x * x)];
  const ratio = (1.47 - 0.85) / (1 - 0.58);
  const [b1, b2, h] = [3.9, 4.6, 40];
  const mu = (3.3 * b2 ** 2) / (2.8 * b1 ** 2);
  const love = (T: number) =>
    root(
      (c) =>
        ((2 * PI) / T) * h * sqrt(1 / b1 ** 2 - 1 / c ** 2) -
        atan((mu * sqrt(1 - (c / b2) ** 2)) / sqrt((c / b1) ** 2 - 1)),
      b1 + 1e-9,
      b2 - 1e-9,
    );
  const tsunami = (d: number) => sqrt(9.81 * d);
  return [
    n(t`$c = [[0.919]]\,\beta$`, x),
    n(t`\left[e^{-[[0.85]]kz} - 0.58`, q),
    n(t`- 0.58e^{-[[0.39]]kz}\right],`, s),
    n(t`- [[0.58]]e^{-0.39kz}\right],`, 1 - (x * x) / 2),
    n(t`+ [[1.47]]e^{-0.39kz}`, q / (1 - (x * x) / 2)),
    n(t`eje vertical es [[1.5]] veces`, ratio),
    n(t`A la profundidad de $[[0.19]]\Lambda$`, -log(0.58) / 0.46 / (2 * PI)),
    n(t`menores que [[10.9]] s`, 2 * h * sqrt(1 / b1 ** 2 - 1 / b2 ** 2)),
    n(t`va a [[3.98]] km/s con $T = 10$ s`, love(10), 0.002),
    n(t`y a [[4.50]] km/s con $T = 60$ s`, love(60)),
    n(t`$U = [[3.7]]$ km/s`, 4200 / 1145),
    n(t`$c = [[198]]$ m/s`, tsunami(4000)),
    n(t`unos [[713]] km/h`, tsunami(4000) * 3.6),
    n(t`en [[14.0]] h`, 1e7 / tsunami(4000) / 3600),
    n(t`baja a [[80]] km/h`, tsunami(50) * 3.6),
    n(t`$kz = [[1.18]]$`, -log(0.58) / 0.46),
  ];
}

function modes(): Entry[] {
  const days = (Q: number, minutes: number) => (Q * minutes) / 60 / 24;
  const length = (2 * PI * a) / 2.5;
  return [
    n(t`queda $e^{-\pi}$, el [[4.3]] %`, exp(-PI) * 100),
    n(t`tarda [[19]] días`, days(510, 53.9)),
    n(t`tarda [[75]] días`, days(5300, 20.5)),
    n(t`unas [[59]] h`, 1 / 0.0047e-3 / 3600),
    n(t`en $\theta = [[63.4]]°$`, deg(Math.acos(sqrt(1 / 5)))),
    n(t`$\Lambda = 2\pi(6371)/2.5 = [[16012]]$`, length),
    n(t`(44.2\times60) = [[6.0]]$ km/s`, length / (44.2 * 60)),
  ];
}

function exploration(): Entry[] {
  const s = (v: number) => 1 / (v * v);
  const ic = asin(6 / 8);
  const dix = sqrt((2.5 ** 2 * 1.8 - 2 ** 2 * 1) / 0.8);
  const h = 6 / (2 * sqrt(s(6) - s(8)));
  const [down, up] = [asin(2 / 3.6), asin(2 / 4.8)];
  return [
    n(t`$i_c = [[48.6]]°$`, deg(ic)),
    n(t`$x_c = [[79.4]]$ km`, 70 * tan(ic)),
    n(t`$x_d = [[185.2]]$ km`, 70 * sqrt(7)),
    n(t`$\tau = [[7.72]]$ s`, 70 * sqrt(s(6) - s(8))),
    n(t`la velocidad es [[3.01]] km/s`, dix),
    n(t`$3.01(0.8)/2 = [[1.20]]$ km`, (dix * 0.8) / 2),
    n(t`= [[27.2]]$ km`, h),
    n(t`$x_d = [[144]]$ km`, 2 * h * sqrt(7)),
    n(t`(2/3.6) = [[33.7]]°$`, deg(down)),
    n(t`(2/4.8) = [[24.6]]°$`, deg(up)),
    n(t`$\theta = [[4.6]]°$`, deg((down - up) / 2)),
    n(t`$i_c = [[29.2]]°$`, deg((down + up) / 2)),
    n(t`\text{sen}\,i_c = [[4.10]]$ km/s`, 2 / sin((down + up) / 2)),
  ];
}

function interior(): Entry[] {
  const p = 4371 / 12.9;
  const [mantle, core] = [5.5 * 13.7, 9.9 * 8.1];
  return [
    n(t`$p = 4371/12.9 = [[339]]$ s`, p),
    n(t`o [[5.91]] s por grado`, rad(p)),
    n(t`$R = [[-0.031]]$`, (mantle - core) / (mantle + core)),
    n(t`$p = 8.0(180/\pi) = [[458]]$ s`, deg(8)),
    n(t`$i = [[24.7]]°$`, deg(asin((deg(8) * 5.8) / a))),
    n(t`tarda [[10.6]] min`, a / 10 / 60),
    n(t`$5782/930 = [[6.2]]$ km/s`, 5782 / 930),
  ];
}

function composition(): Entry[] {
  const G = 6.6743e-11;
  const mass = (9.81 * (a * 1e3) ** 2) / G;
  const mean = mass / ((4 / 3) * PI * (a * 1e3) ** 3) / 1e3;
  const [x3, x5] = [(cmb / a) ** 3, (cmb / a) ** 5];
  // Mass and moment of inertia: two linear equations for the two densities.
  const inertia = (0.331 * mean) / 0.4;
  const mantle = (inertia - (x5 / x3) * mean) / (1 - x5 / x3);
  const core = (mean - mantle * (1 - x3)) / x3;
  const trial = 12 * x3 + 5 * (1 - x3);
  const phi = 8.1 ** 2 - (4 / 3) * 4.5 ** 2;
  return [
    n(t`la masa, $[[5.97\times10^{24}]]$ kg`, mass),
    n(t`la densidad media, [[5.51]] g/cm³`, mean),
    n(t`resulta [[12.5]] g/cm³`, core),
    n(t`núcleo y [[4.15]] g/cm³`, mantle),
    n(t`ocupa solo el [[16.3]] %`, x3 * 100),
    n(t`$\Phi = [[38.6]]$ km²/s²`, phi),
    n(t`crece [[0.86]] kg/m³`, ((3370 * 9.8) / (phi * 1e6)) * 1e3),
    n(t`410 km sube [[43]] km`, (3 * 500) / 35),
    n(t`660 km baja [[25]] km`, (2 * 500) / 40),
    n(t`= [[6.14]]$ g/cm³`, trial),
    n(t`= [[0.348]].`, (0.4 * (12 * x5 + 5 * (1 - x5))) / trial),
    n(t`= [[10.7]]$ m/s²`, (G * 0.325 * mass) / (cmb * 1e3) ** 2),
  ];
}

function attenuation(): Entry[] {
  const left = (f: number, star: number) => exp(-PI * f * star);
  return [
    n(t`es el [[24.6]] % del promedio`, ((9.89 - 7.72) / 8.805) * 100),
    n(t`$\delta t = [[0.89]]$ s`, (100 / 4.5) * 0.04),
    n(t`$Q = \pi/\ln(1/0.97) = [[103]]$`, PI / log(1 / 0.97)),
    n(t`queda el [[45.6]] %`, left(1, 125 / 500) * 100),
    n(t`a 5 Hz, el [[2.0]] %`, left(5, 125 / 500) * 100),
    n(t`$Q_\alpha = [[450]]$`, (200 * 9) / 4),
    n(t`va [[0.73]] % más lento`, (log(100) / (PI * 200)) * 100),
    n(t`$e^{-4\pi} = [[3.5\times10^{-6}]]$`, left(1, 4)),
    n(t`$e^{-0.2\pi} = [[0.53]]$`, left(0.05, 4)),
  ];
}

function mechanisms(): Entry[] {
  const dip = rad(30);
  return [
    n(t`$M_0 = [[1.2\times10^{20}]]$ N·m`, 30e9 * 2 * 100e3 * 20e3),
    n(t`$\hat n = (0, [[-0.5]], 0.866)$`, -sin(dip)),
    n(t`$\hat d = (0, [[0.866]], 0.5)$`, cos(dip)),
    n(t`$n_3d_3 = [[0.433]]$`, cos(dip) * sin(dip)),
    n(t`n_3d_2 = [[0.5]]$`, cos(dip) ** 2 - sin(dip) ** 2),
    n(t`$(0, [[0.259]], 0.966)$`, (cos(dip) - sin(dip)) / sqrt(2)),
    n(t`$(0, 0.259, [[0.966]])$`, (cos(dip) + sin(dip)) / sqrt(2)),
  ];
}

function geodesy(): Entry[] {
  const rate = (y: number) => (35 / PI) * atan(y / 15);
  return [
    n(t`cada franja son [[28]] mm`, 56 / 2),
    n(t`produce [[18]] franjas`, 500 / 28),
    n(t`$800(0.056)/10 = [[4.5]]$ km`, (800 * 0.056) / 10),
    n(t`se mueve [[8.75]] mm/año`, rate(15)),
    n(t`a 50 km, [[14.3]] mm/año`, rate(50)),
    n(t`crece $[[3.7\times10^{-7}]]$ por año`, 35e-6 / (2 * PI * 15)),
    n(t`repone [[114]] años`, 4000 / 35),
    n(t`Son [[7.1]] mm/año`, sqrt(2) * 5),
    n(t`y [[1.4]] mm/año con cinco`, sqrt(2)),
  ];
}

function sources(): Entry[] {
  const duration = 100 / (0.7 * 3.5);
  const circle = (16 / 7) * 3e6 * 1e4 ** 3;
  const great = 10 ** (1.5 * 8 + 9.1);
  const omori = (day: number) => 100 / (0.1 + day);
  const total = (days: number) => 100 * log(1 + days / 0.1);
  return [
    n(t`multiplica el momento por [[31.6]]`, 10 ** 1.5),
    n(t`tuvo [[5600]] veces`, 10 ** (1.5 * 2.5), 0.01),
    n(t`dura [[40.8]] s`, duration),
    n(t`$1/\pi T_R = [[0.0078]]$ Hz`, 1 / (PI * duration)),
    n(t`$M_0 = [[6.9\times10^{18}]]$ N·m`, circle),
    n(t`$M_w = [[6.5]]$ con`, (2 / 3) * (log10(circle) - 9.1)),
    n(t`medio de [[0.73]] m`, circle / (30e9 * PI * 1e8)),
    n(t`hay [[91]] réplicas`, omori(1)),
    n(t`día, [[9.9]] a los diez`, omori(10)),
    n(t`y [[1.0]] a los cien`, omori(100)),
    n(t`= [[1.26\times10^{21}]]$ N·m`, great),
    n(t`$\bar D = M_0/\mu S = [[2.0]]$ m`, great / (40e9 * 200e3 * 80e3)),
    n(t`liberan [[3.16]] veces`, 10 ** 0.5),
    n(t`Son [[462]] en 10 días`, total(10)),
    n(t`y [[691]] en 100.`, total(100)),
  ];
}

function plates(): Entry[] {
  const speed = a * rad(0.588); // km/Myr = mm/yr
  const [pole, site, dl] = [rad(56.19), rad(-12), rad(-77.5 + 90.93)];
  const north = speed * cos(pole) * sin(dl);
  const east =
    speed * (sin(pole) * cos(site) - cos(pole) * sin(site) * cos(dl));
  // erf(0.9372) = 1100 / 1350.
  const isotherm = (age: number) => (2 * 0.9372 * sqrt(1e-6 * age * myr)) / 1e3;
  const root = sqrt((1e-6 * 25 * myr) / PI);
  return [
    n(t`da [[8.4]] mm/año al norte`, north),
    n(t`y [[60.5]] mm/año al este`, east),
    n(t`Nazca avanza [[61]] mm/año`, Math.hypot(north, east)),
    n(t`está a [[53]] km`, isotherm(25)),
    n(t`y a [[94]] km`, isotherm(80)),
    n(
      t`el fondo baja [[1.9]] km`,
      (((2 * 3e-5 * 3300 * 1350) / 2270) * root) / 1e3,
    ),
    n(t`de calor baja a [[89]] mW/m²`, (3.3 * 1350 * 1e3) / (PI * root)),
    n(t`$100/\tan30° = [[173]]$ km`, 100 / tan(rad(30))),
    n(t`$0.061(280) = [[17]]$ m`, 0.061 * 280),
  ];
}

export const seismology: Chapters = {
  "1-ondas-elásticas": waves(),
  "2-ondas-en-una-interfaz": interfaces(),
  "3-ondas-superficiales": surfaceWaves(),
  "4-modos-normales": modes(),
  "5-refracción-y-reflexión": exploration(),
  "6-el-interior-de-la-tierra": interior(),
  "7-composición-del-interior": composition(),
  "8-anisotropía-y-atenuación": attenuation(),
  "9-mecanismos-focales": mechanisms(),
  "10-geodesia-de-terremotos": geodesy(),
  "11-magnitud-y-estadística": sources(),
  "12-sismos-y-placas": plates(),
};
