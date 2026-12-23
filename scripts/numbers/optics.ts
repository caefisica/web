// The calculations behind the worked numbers of the optics notes.
import type { Chapters, Entry } from "../numbers";
import { c, deg, e, eps0, h, kB, mu0, n, rad, t } from "./common";

const { PI, sqrt, exp, log, sin, asin, atan, cos } = Math;

function waves(): Entry[] {
  const pointer = 5e-3 / (PI * 1e-6);
  const field = sqrt((2 * pointer) / (eps0 * c));
  const speed = 400e-9 * 5e14;
  const bulb = 3 / (4 * PI * 2 ** 2);
  const beam = 1e-3 / (PI * 1e-6);
  return [
    n(t`= [[2.998\times10^8]]\ \text{m/s}`, 1 / sqrt(eps0 * mu0)),
    n(t`= [[1.6\times10^3]]\ \text{W/m}^2`, pointer),
    n(t`$E_0 = [[1.1\times10^3]]$ V/m`, field),
    n(t`E_0/c = [[3.7\times10^{-6}]]$ T`, field / c),
    n(t`)/c = [[3.3\times10^{-11}]]$ N`, (2 * 5e-3) / c),
    n(t`(5\times10^{14}) = [[2.0\times10^8]]$ m/s`, speed),
    n(t`$n = c/v = [[1.5]]$`, c / speed),
    n(t`n\lambda = [[600]]$ nm`, (400 * c) / speed),
    n(t`E_0/v = [[1.5\times10^{-7}]]$ T`, 30 / speed),
    n(t`cE_0^2 = [[1.8]]\ \text{W/m}^2$`, 0.5 * (c / speed) * eps0 * c * 900),
    n(t`(4\pi\,2^2) = [[0.060]]\ `, bulb),
    n(t`(\pi\,10^{-6}) = [[320]]\ `, beam, 0.01),
    n(t`unas [[5000]] veces mayor`, beam / bulb, 0.1),
    n(
      t`\approx [[650]]\ \text{m}^2/\text{kg}`,
      (5.93e-3 * c) / (2 * 1361),
      0.01,
    ),
  ];
}

function rays(): Entry[] {
  const image = (s: number, f: number) => 1 / (1 / f - 1 / s);
  const first = image(15, 10);
  const second = image(20 - first, -20);
  const mirror = image(60, -30);
  return [
    n(t`$\theta_c = [[48.8]]^\circ$`, deg(asin(1 / 1.33))),
    n(t`hasta $[[14]]^\circ$`, deg(asin(sqrt(1.48 ** 2 - 1.46 ** 2)))),
    n(t`$s_1' = [[30]]$ cm`, first),
    n(t`$M_1 = [[-2]]$`, -first / 15),
    n(t`20 - 30 = [[-10]]$ cm`, 20 - first),
    n(t`$s_2' = [[20]]$ cm`, second),
    n(t`$M = [[-4]]$`, (-first / 15) * (-second / (20 - first))),
    n(t`$s = [[50]]$ cm`, 300 / 6),
    n(t`$s' = [[250]]$ cm`, (5 * 300) / 6),
    n(t`{300} = [[42]]$ cm`, (50 * 250) / 300),
    n(t`{n} = [[1.5]]\ \text{m}`, 2 / 1.33),
    n(t`$s' = [[-20]]$ cm`, mirror),
    n(t`(30^\circ) = [[1.50]]$`, sin(rad((60 + 37.2) / 2)) / sin(rad(30))),
  ];
}

function polarization(): Entry[] {
  const passes = (N: number) => 100 * cos(PI / 2 / N) ** (2 * N);
  let needed = 1;
  while (passes(needed) < 90) needed++;
  return [
    n(t`$\theta_B = [[56.3]]^\circ$`, deg(atan(1.5))),
    n(t`(4\times0.0091) = [[16]]$ µm`, 0.589 / (4 * 0.0091)),
    n(t`(3 + 1) = [[0.5]]$`, (3 - 1) / (3 + 1)),
    n(t`dejan pasar el [[89.8]] %`, passes(23)),
    n(t`y 24, el [[90.2]] %`, passes(24)),
    n(t`Se necesitan **[[24]]**`, needed),
  ];
}

function interference(): Entry[] {
  const film = 2 * 1.33 * 320;
  return [
    n(t`(4\times1.38) = [[100]]$ nm`, 550 / (4 * 1.38)),
    n(t`$\sqrt{17} = [[4.1]]$`, sqrt(1 + 16)),
    n(t`\arctan 4 = [[76]]^\circ`, deg(atan(4))),
    n(t`76^\circ = [[1.33]]$ rad`, atan(4)),
    n(t`$2nt = [[851]]$ nm`, film),
    n(t`salen [[1702]], 567`, film / 0.5),
    n(t`1702, [[567]] y 340`, film / 1.5),
    n(t`567 y [[340]] nm`, film / 2.5),
    n(t`= [[0.60]]\ \text{mm}`, ((600e-9 * 0.1) / (2 * 5e-5)) * 1e3),
    n(t`= [[2.9\times10^{-4}]].`, (50 * 589e-9) / (2 * 0.05)),
  ];
}

function diffraction(): Entry[] {
  // The side maxima of (sin β/β)² are where tan β = β.
  const side = (order: number) => {
    let beta = (order + 0.5) * PI;
    for (let i = 0; i < 50; i++) beta = order * PI + atan(beta);
    return 100 * (sin(beta) / beta) ** 2;
  };
  const eye = (1.22 * 550e-9) / 5e-3;
  const slit = ((2 * 633e-9 * 2) / 2e-4) * 1e3;
  const d = 1e6 / 600;
  const angle = (order: number, wavelength: number) =>
    deg(asin((order * wavelength) / d));
  const telescope = (1.22 * 550e-9) / 0.1;
  const arcsecond = rad(1 / 3600);
  return [
    n(t`tiene el [[4.7]] %`, side(1)),
    n(t`el segundo, el [[1.6]] %`, side(2)),
    n(t`0.59\approx[[1000]]$`, 589.3 / 0.59, 0.002),
    n(t`$\theta_{\min} = [[1.3\times10^{-4}]]$ rad`, eye),
    n(t`a unos [[11]] km`, 1.5 / eye / 1e3),
    n(t`(2.0\times10^{-4}) = [[13]]$ mm`, slit),
    n(t`$[[12.7]]/1.33`, slit),
    n(t`12.7/1.33 = [[9.5]]$ mm`, slit / 1.33),
    n(t`$d = [[1667]]$ nm`, d),
    n(t`1667/700 = [[2.4]]$`, d / 700),
    n(t`de [[28.7]]° a`, angle(2, 400)),
    n(t`28.7° a [[57.1]]°`, angle(2, 700)),
    n(t`a [[46.1]]°`, angle(3, 400)),
    n(t`termina en [[24.8]]°`, angle(1, 700)),
    n(t`/0.10 = [[6.7\times10^{-6}]]$ rad`, telescope),
    n(t`o $[[1.4]]$ segundos`, telescope / arcsecond),
    n(t`diámetro de [[14]] cm`, ((1.22 * 550e-9) / arcsecond) * 100),
  ];
}

function lasers(): Entry[] {
  const kT = (kB * 300) / e;
  const photon = (h * c) / 633e-9 / e;
  const equal = (kB * 300 * log(2)) / h;
  const spread = 633e-9 / (PI * 0.5e-3);
  const gain = -log(0.98) / 0.6;
  return [
    n(t`\approx300$ nm | [[1]] µm`, 550 ** 2 / 300 / 1e3),
    n(t`= 10$ nm | [[36]] µm`, 600 ** 2 / 10 / 1e3),
    n(t`GHz | [[20]] cm`, (c / 1.5e9) * 100),
    n(t`es de unas [[60]] µm`, 0.55 / 0.0093, 0.02),
    n(t`se abre $[[4\times10^{-4}]]$ rad`, spread),
    n(t`es de unos [[4]] cm`, spread * 100 * 100),
    n(t`550^2/300\approx[[1000]]$ nm`, 550 ** 2 / 300, 0.01),
    n(t`h\nu = [[1.96]]$ eV`, photon),
    n(t`$k_BT = [[0.0259]]$ eV`, kT),
    n(t`exponente es [[76]]`, photon / kT),
    n(t`unos $[[10^{-33}]]$`, exp(-photon / kT)),
    n(t`\ln2/h = [[4.3\times10^{12}]]$ Hz`, equal),
    n(t`$\lambda = [[69]]$ µm`, (c / equal) * 1e6),
    n(t`(2\times0.30) = [[0.034]]\ `, gain),
    n(t`crezca un [[3.4]] %`, gain * 100),
    n(t`$c/0.60 = [[500]]$ MHz`, c / 0.6 / 1e6),
  ];
}

export const optics: Chapters = {
  "1-ondas-electromagnéticas": waves(),
  "2-óptica-geométrica": rays(),
  "3-polarización": polarization(),
  "4-interferencia": interference(),
  "5-difracción": diffraction(),
  "6-láser-y-coherencia": lasers(),
};
