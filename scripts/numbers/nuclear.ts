// The calculations behind the worked numbers of the nuclear physics notes. The
// notes work in MeV, fm and u.
import type { Chapters, Entry } from "../numbers";
import { c, e, h, hbar, kB, m, mp, n, NA, t, u } from "./common";

const { PI, sqrt, exp, log, cbrt } = Math;

const MeV = 931.494;
const r0 = 1.2;
const radius = (A: number) => r0 * cbrt(A);
const year = 3.156e7;

// Atomic masses.
const H = 1.007825;
const neutron = 1.008665;
const He = 4.002603;

const alpha = (A: number) => ((A - 1) / (A + 1)) ** 2;
const xi = (A: number) =>
  A === 1 ? 1 : 1 + (alpha(A) * log(alpha(A))) / (1 - alpha(A));

function binding(): Entry[] {
  const iron = (26 * H + 30 * neutron - 55.934936) * MeV;
  return [
    n(
      t`\approx [[2.3\times10^{17}]]\ `,
      u / ((4 / 3) * PI * (r0 * 1e-15) ** 3),
    ),
    n(t`(931.494) = [[492.3]]\ `, iron),
    n(t`$B/A = [[8.79]]$ MeV`, iron / 56),
    n(t`hacen falta [[8.4]] MeV`, (39.962591 + neutron - 40.962278) * MeV),
    n(
      t`$^{40}\text{Ca}$, [[15.6]] MeV`,
      (38.970711 + neutron - 39.962591) * MeV,
    ),
    n(t`(208)^{1/3} = [[7.1]]$ fm`, radius(208)),
    n(t`del aluminio, [[3.6]] fm`, radius(26)),
    n(t`(931.494) = [[4.1]]\ `, (15.994915 + neutron - 16.999132) * MeV),
    n(t`3(4.002603) = [[12.007809]]$ u`, 3 * He),
    n(t`(931.494) = [[7.3]]$ MeV`, (3 * He - 12) * MeV),
  ];
}

function moments(): Entry[] {
  const muN = hbar / (2 * mp); // eV/T
  const gap = (B: number) => 5.586 * muN * B; // eV
  const kT = (kB * 310) / e;
  return [
    n(t`= [[3.152\times10^{-8}]]\ `, muN),
    n(t`Es unas [[1836]] veces`, mp / m),
    n(t`$\mu = [[-1.91]]\,\mu_N$`, -3.826 / 2),
    n(t`= [[0.12]]\,\mu_N`, (3 / 5) * (3 - 5.586 / 2)),
    n(t`$\Delta E = [[1.76\times10^{-7}]]$ eV`, gap(1)),
    n(t`= [[42.6]]\ \text{MHz}`, (gap(1) * e) / h / 1e6),
    n(t`= [[3.79]]\,\mu_N$`, 1 + 5.586 / 2),
    n(t`= [[0.64]]\,\mu_N$`, 3.826 / 2 / 3),
    n(t`difiere un [[16]] %`, 100 * (3.793 / 3.26 - 1)),
    n(t`3(42.58) = [[128]]$ MHz`, (gap(3) * e) / h / 1e6),
    n(t`$\Delta E = [[5.28\times10^{-7}]]$ eV`, gap(3)),
    n(t`k_BT = [[0.0267]]$`, kT),
    n(t`= [[9.9\times10^{-6}]]`, gap(3) / (2 * kT)),
    n(t`unos [[10]] protones por millón`, (1e6 * gap(3)) / (2 * kT)),
  ];
}

function models(): Entry[] {
  const volume = (A: number) => 15.56 * A;
  const surface = (A: number) => 17.23 * cbrt(A) ** 2;
  const coulomb = (A: number, Z: number) => (0.697 * Z * (Z - 1)) / cbrt(A);
  const asymmetry = (A: number, Z: number) => (23.29 * (A - 2 * Z) ** 2) / A;
  const uranium =
    volume(238) -
    surface(238) -
    coulomb(238, 92) -
    asymmetry(238, 92) +
    12 / sqrt(238);
  const palladium =
    volume(119) - surface(119) - coulomb(119, 46) - asymmetry(119, 46);
  const top = 1 + ((neutron - H) * MeV) / (4 * 23.29);
  const bottom = 0.697 / (4 * 23.29);
  const pF = (((hbar * c) / e / 1e-9) * cbrt((9 * PI) / 8)) / r0;
  return [
    n(t`B = [[3703]] - 662`, volume(238)),
    n(t`3703 - [[662]] - 942`, surface(238)),
    n(t`662 - [[942]] - 285`, coulomb(238, 92)),
    n(t`942 - [[285]] + 1`, asymmetry(238, 92)),
    n(t`285 + [[1]] = 1815`, 12 / sqrt(238)),
    n(t`+ 1 = [[1815]].`, uranium),
    n(t`Son [[7.63]] MeV`, uranium / 238),
    n(t`\frac{[[1.008]]}{1 +`, top),
    n(t`{1 + [[0.0075]]A^{2/3}}`, bottom),
    n(t`$Z_{\min} = [[43.8]]$`, (50.5 * top) / (1 + bottom * cbrt(101) ** 2)),
    n(t`^{1/3} = [[250]]\ \text{MeV}`, pF, 0.005),
    n(t`{2m} = [[33]]\ \text{MeV}`, pF ** 2 / (2 * 938.9)),
    n(t`unos [[40]] MeV de profundidad`, pF ** 2 / (2 * 938.9) + 8, 0.05),
    n(t`$20/6 = [[3.33]]$`, 20 / 6),
    n(t`$B = [[1852]] - 417`, volume(119)),
    n(t`1852 - [[417]] - 293`, surface(119)),
    n(t`417 - [[293]] - 143`, coulomb(119, 46)),
    n(t`293 - [[143]] = 999`, asymmetry(119, 46)),
    n(t`- 143 = [[999]]$`, palladium),
    n(t`- 1815.4 = [[182]]$ MeV`, 2 * palladium - uranium),
    n(t`de 942 a [[587]] MeV`, 2 * coulomb(119, 46)),
    n(t`da [[355]] MeV`, coulomb(238, 92) - 2 * coulomb(119, 46)),
    n(t`cuesta [[172]] MeV`, 2 * surface(119) - surface(238)),
  ];
}

function decay(): Entry[] {
  const lambda = log(2) / (1600 * year);
  const atoms = NA / 226;
  const Q = (209.9828741 - 205.9744657 - 4.0026033) * MeV;
  return [
    n(t`$Q = [[5.41]]$ MeV`, Q),
    n(t`$K_\alpha = [[5.30]]$ MeV`, (Q * 206) / 210),
    n(t`al menos [[1.022]] MeV`, (2 * m * c ** 2) / e / 1e6),
    n(t`= [[1.37\times10^{-11}]]\ `, lambda),
    n(t`/226 = [[2.66\times10^{21}]]$`, atoms),
    n(t`$A = [[3.7\times10^{10}]]$ Bq`, lambda * atoms),
    n(t`(1/0.60) = [[4200]]$ años`, 5730 * Math.log2(1 / 0.6), 0.01),
    n(t`(238 - 206)/4 = [[8]]$`, (238 - 206) / 4),
    n(t`hacen falta [[6]] decaimientos`, 82 - (92 - 16)),
    n(t`(4.47\times10^9) = [[3.6\times10^{-7}]]$`, 1600 / 4.47e9),
    n(t`por cada [[2.8]] millones`, 4.47e9 / 1600 / 1e6),
  ];
}

function reactions(): Entry[] {
  const fusion = (2.014102 + 3.016049 - He - neutron) * MeV;
  const rutherford = (14.003074 + He - H - 16.999132) * MeV;
  const nuclei = (1000 * NA) / 235;
  const fission = 200 * 1e6 * e;
  return [
    n(t`(931.494) = [[17.6]]\ `, fusion),
    n(t`\frac{4}{5}Q = [[14.1]]$ MeV`, (4 / 5) * fusion),
    n(t`Rutherford, $Q = [[-1.19]]$ MeV`, rutherford),
    n(t`\frac{18}{14} = [[1.53]]$ MeV`, (-rutherford * 18) / 14),
    n(t`\sqrt{3}/3 = [[0.58]]$`, sqrt(3) / 3),
    n(t`m_pc^2 = [[2.45]]\,m_pc^2$`, sqrt(6)),
    n(t`solo $[[0.45]]\,m_pc^2$`, sqrt(6) - 2),
    n(
      t`Q = [[173]]\ \text{MeV}`,
      (235.04393 - 140.914411 - 91.926156 - 2 * neutron) * MeV,
    ),
    n(t`libera [[26.7]] MeV`, (4 * H - He) * MeV),
    n(t`+ 135.0 = [[3888]]$ MeV`, 4 * 938.3 + 135),
    n(t`{2\times938.3} = [[280]]\ `, (135 * (4 * 938.3 + 135)) / (2 * 938.3)),
    n(t`$K = 6m_pc^2 = [[5.6]]$ GeV`, (6 * 938.3) / 1000),
    n(t`/235 = [[2.56\times10^{24}]]$`, nuclei),
    n(t`$= [[3.2\times10^{-11}]]$ J`, fission),
    n(t`son $[[8.2\times10^{13}]]$ J`, nuclei * fission),
    n(t`unas [[2700]] toneladas`, (nuclei * fission) / 3e7 / 1000, 0.02),
  ];
}

function matter(): Entry[] {
  const closest = (1.44 * 2 * 79) / 5;
  const impact = closest / 2;
  const fraction = 5.9e28 * 0.4e-6 * PI * (impact * 1e-15) ** 2;
  const electron = (m * c ** 2) / e / 1e6;
  const lead = 0.11 * 11.35;
  const collisions = (A: number) => log(2e6 / 0.025) / xi(A);
  const touching = radius(197) + radius(4);
  const back = 662 / (1 + (2 * 662) / 511);
  const water = 0.112 * 0.1263 + 0.888 * 0.0637;
  return [
    n(t`$d = [[46]]$ fm`, closest),
    n(t`del oro es [[7]] fm`, radius(197)),
    n(t`$b = [[22.8]]$ fm`, impact),
    n(t`$f = [[3.8\times10^{-5}]]$`, fraction),
    n(t`una de cada [[26 000]]`, 1 / fraction, 0.01),
    n(t`$v > [[0.75]]c$`, 1 / 1.33),
    n(t`con solo [[0.26]] MeV`, electron * (1 / sqrt(1 - 1 / 1.33 ** 2) - 1)),
    n(t`= [[2.43]]\ \text{pm}`, (h / (m * c)) * 1e12),
    n(t`$\mu = [[1.25]]\ `, lead),
    n(t`pasa con [[0.56]] cm`, log(2) / lead),
    n(t`\ln(100)/\mu = [[3.7]]$ cm`, log(100) / lead),
    n(t`| 1      | [[18]]      |`, collisions(1)),
    n(t`| Carbono   | [[0.158]]  |`, xi(12)),
    n(t`| 0.158  | [[115]]     |`, collisions(12)),
    n(t`| Plomo     | [[0.0096]] |`, xi(207)),
    n(t`| 0.0096 | [[1890]]    |`, collisions(207), 0.005),
    n(t`4^{1/3}) = [[8.9]]$ fm`, touching),
    n(t`79/8.9 = [[26]]$ MeV`, (1.44 * 2 * 79) / touching),
    n(t`= [[184]]\ \text{keV}`, back),
    n(t`662 - 184 = [[478]]$ keV`, 662 - back),
    n(t`hidrógeno es el [[11.2]] %`, (100 * 2 * 1.008) / 18.015),
    n(t`= [[0.0707]]\ `, water),
    n(t`\ln2/0.0707 = [[9.8]]$ cm`, log(2) / water),
  ];
}

function particles(): Entry[] {
  const range = 197 / 80400;
  return [
    n(t`{mc} = \frac{[[197]]\ \text{MeV fm}}`, (hbar * c) / e / 1e-9),
    n(t`de unos [[140]] MeV`, 197 / 1.4, 0.01),
    n(t`Sobran [[0.78]] MeV`, (neutron - H) * MeV),
    n(t`197/80\,400 = [[2.5\times10^{-3}]]$ fm`, range),
    n(t`unas [[350]] veces menor`, 0.84 / range, 0.03),
    n(t`$2(6) + 8 = [[20]]$ quarks`, 2 * 6 + 8),
    n(t`$6 + 2(8) = [[22]]$ quarks`, 6 + 2 * 8),
  ];
}

function counting(): Entry[] {
  const counts = [98, 110, 91, 104, 97];
  const mean = counts.reduce((a, b) => a + b) / counts.length;
  const chi2 = counts.reduce((sum, x) => sum + (x - mean) ** 2 / mean, 0);
  return [
    n(t`$P(3) = 5^3e^{-5}/3! = [[0.14]]$`, (125 * exp(-5)) / 6),
    n(t`$P(0) = e^{-5} = [[0.0067]]$`, exp(-5)),
    n(t`uno de cada [[150]] segundos`, exp(5), 0.02),
    n(t`$10^4/50 = [[200]]$ s`, 1e4 / 50),
    n(t`\sqrt{250 + 25} = [[17]]`, sqrt(1000 / 4 + 400 / 16)),
    n(t`La media es [[100]].`, mean),
    n(t`{100} = [[2.1]].`, chi2),
    n(t`$4 \pm [[2.8]]$`, sqrt(2 * 4)),
    n(t`100.0 \pm [[4.5]]$`, sqrt(100 / 5)),
    n(t`$n = 1000/0.80 = [[1250]]$`, 1000 / (1 - 1000 * 200e-6)),
  ];
}

export const nuclear: Chapters = {
  "1-propiedades-del-núcleo": binding(),
  "2-momento-magnético": moments(),
  "3-modelos-nucleares": models(),
  "4-radiactividad": decay(),
  "5-reacciones-nucleares": reactions(),
  "6-radiación-y-materia": matter(),
  "7-partículas-elementales": particles(),
  "8-estadística-nuclear": counting(),
};
