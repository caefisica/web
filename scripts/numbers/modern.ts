import type { Chapters, Entry } from "../numbers";
import { c, e, eps0, h, hbar, kB, m, mp, n, t } from "./common";

const { PI, sqrt, exp } = Math;

function blackBody(): Entry[] {
  const c1 = 2 * h * c ** 2 * 1e27; // erg Å²/s
  const c2 = ((h * c) / kB) * 1e10; // Å K
  const wien = c2 / 4.965114 / 1e10; // m K
  const sigma = (2 * PI ** 5 * kB ** 4) / (15 * h ** 3 * c ** 2);
  const B = (wave: number) =>
    (c1 / wave ** 5 / (exp(c2 / wave / 14000) - 1)) * 1e9;
  return [
    n(t`T\lambda_{\text{máx}} = [[2{,}8978 \times 10^{-3}]]`, wien),
    n(t`\sigma = [[5{,}67 \times 10^{-8}]]`, sigma),
    n(t`= [[1{,}191 \times 10^{11}]]\ \text{erg`, c1),
    n(t`= [[1{,}4388 \times 10^{8}]]\ \text{Å K}`, c2),
    n("| 1000 | [[4,099]] |", B(1000)),
    n("| 2000 | [[21,96]] |", B(2000)),
    n("| 2070 (máximo) | [[22,03]] |", B(2070)),
    n("| 3000 | [[16,48]] |", B(3000)),
    n("| 4000 | [[9,648]] |", B(4000)),
    n(t`\approx [[2{,}070 \times 10^{-7}]]\ \text{m}`, wien / 14000),
    n(t`\approx [[2{,}898 \times 10^{-3}]]\ \text{m K}$`, wien),
  ];
}

function photoelectric(): Entry[] {
  const hc = 12398; // eV Å
  const energy = hc / 4000 - hc / 5420;
  return [
    n(t`= [[3{,}04 \times 10^{-19}]]\ \text{J}`, 1.9 * 1.6e-19),
    n(t`\approx [[1800]]\ \text{Å}`, hc / (5 + 1.9), 0.005),
    n(t`v \approx [[5{,}34 \times 10^5]]`, sqrt((2 * energy * e) / m)),
  ];
}

function bohr(): Entry[] {
  const coulomb = 1 / (4 * PI * eps0);
  const coulombEvNm = (coulomb * e ** 2) / (e * 1e-9);
  const closestNm = (2 * 79 * coulombEvNm) / 5e6;
  const a0 = (4 * PI * eps0 * hbar ** 2) / (m * e ** 2);
  const v1 = (coulomb * e ** 2) / hbar;
  const t1 = (2 * PI * a0) / v1;
  const energyInfinite =
    (m * e ** 4) / (2 * (4 * PI * eps0) ** 2 * hbar ** 2) / e;
  const reducedMass = (m * mp) / (m + mp);
  const energyHydrogen = energyInfinite * (reducedMass / m);
  const rydbergHydrogen = (reducedMass * e ** 4) / (8 * eps0 ** 2 * h ** 3 * c);
  const hAlphaEnergy = energyHydrogen * (1 / 2 ** 2 - 1 / 3 ** 2);
  const hAlphaNm = ((h * c) / (hAlphaEnergy * e)) * 1e9;
  const lymanAlphaNm =
    ((h * c) / (energyHydrogen * (1 - 1 / 2 ** 2) * e)) * 1e9;
  const closeMev = ((2 * 79 * coulomb * e ** 2) / 1e-14 / e) * 1e-6;
  const balmerLimitNm = (4 / rydbergHydrogen) * 1e9;
  return [
    n(t`$e^2/(4\pi\varepsilon_0)=[[1{,}44]]\ \text{eV nm}$`, coulombEvNm),
    n(t`\text{eV}} =[[4{,}55\times10^{-5}]]\ \text{nm}`, closestNm),
    n(
      t`a_0=\frac{4\pi\varepsilon_0\hbar^2}{m_ee^2} =[[5{,}29\times10^{-11}]]\ \text m`,
      a0,
    ),
    n(t`v_1=[[2{,}19\times10^6]]\ \text{m/s}`, v1),
    n(t`T_1=[[1{,}52\times10^{-16}]]\ \text s`, t1),
    n(t`pasa de $[[13{,}6057]]$ eV`, energyInfinite),
    n(t`infinita a $[[13{,}5983]]$ eV`, energyHydrogen),
    n(t`aproximadamente $[[54{,}4]]\ \text{eV}$`, 4 * energyInfinite),
    n(t`R_H=[[1{,}0968\times10^7]]\ \text{m}^{-1}`, rydbergHydrogen),
    n(t`= [[1{,}889]]\ \text{eV}`, hAlphaEnergy),
    n(t`= [[656{,}5]]\ \text{nm}`, hAlphaNm),
    n(t`tiene $\lambda=[[121{,}6]]\ \text{nm}$`, lymanAlphaNm),
    n(t`\text m)} =[[22{,}8]]\ \text{MeV}`, closeMev),
    n(t`\lambda_{\min}=\frac4{R_H}=[[364{,}7]]\ \text{nm}`, balmerLimitNm),
  ];
}

function matterWaves(): Entry[] {
  const mn = 1.6749275e-27; // neutron mass, kg
  const coulomb = 1 / (4 * PI * eps0);
  const a0 = (4 * PI * eps0 * hbar ** 2) / (m * e ** 2);
  const v1 = (coulomb * e ** 2) / hbar;
  const thermalK = 1.5 * kB * 300;
  const confinedPc = (hbar * c) / 10e-15 / e / 1e6; // MeV
  const restNeutron = (mn * c ** 2) / e / 1e6; // MeV
  const microscopeK = 1e5 * e; // J
  const microscopePc = sqrt(microscopeK ** 2 + 2 * microscopeK * m * c ** 2);
  return [
    n(t`\lambda=\frac{h}{m_ev_1}=[[3{,}32\times10^{-10}]]`, h / (m * v1)),
    n(t`2\pi a_0=[[3{,}32\times10^{-10}]]`, 2 * PI * a0),
    n(t`\approx[[2\times10^{-34}]]\ \text m`, h / 3),
    n(t`K=\tfrac32k_BT=[[38{,}8]]\ \text{meV}`, (thermalK / e) * 1e3),
    n(
      t`\frac{h}{\sqrt{2m_nK}}=[[0{,}15]]\ \text{nm}`,
      (h / sqrt(2 * mn * thermalK)) * 1e9,
    ),
    n(t`=[[0{,}167]]\ \text{nm}`, (h / sqrt(2 * m * 54 * e)) * 1e9),
    n(t`=[[7{,}3\times10^6]]\ \text{m/s}`, h / (m * 1e-10)),
    n(t`=[[23]]\ \text{m/s}`, hbar / (2 * m * 2.5e-6)),
    n(
      t`\Delta f=\frac{1}{4\pi\,\Delta t}=[[2{,}0\times10^6]]\ \text{Hz}`,
      1 / (4 * PI * 4e-8),
    ),
    n(
      t`(0{,}0529\ \text{nm})^2} =[[13{,}6]]\ \text{eV}`,
      hbar ** 2 / (2 * m * a0 ** 2) / e,
    ),
    n(t`\text{fm}}=[[19{,}7]]\ \text{MeV}`, confinedPc),
    n(
      t`K=\frac{(pc)^2}{2m_nc^2}=[[0{,}21]]\ \text{MeV}`,
      confinedPc ** 2 / (2 * restNeutron),
    ),
    n(t`eV\,nm}}{[[3{,}35\times10^5]]\ \text{eV}`, microscopePc / e),
    n(t`=[[3{,}7]]\ \text{pm}`, (h / (microscopePc / c)) * 1e12),
  ];
}

function schrodinger(): Entry[] {
  const cajaL = 5e-10;
  const e1 = h ** 2 / (8 * m * cajaL ** 2) / e;
  return [
    n(t`(5\times10^{-10})^2} =[[1{,}5]]\ \text{eV}`, e1),
    n(t`E_2-E_1=3E_1=[[4{,}5]]\ \text{eV}`, 3 * e1),
    n(t`hc/\Delta E=[[275]]\ \text{nm}`, ((h * c) / (3 * e1 * e)) * 1e9),
  ];
}

export const modern: Chapters = {
  "2-cuerpo-negro": blackBody(),
  "3-efecto-fotoeléctrico": photoelectric(),
  "5-el-átomo-de-bohr": bohr(),
  "6-ondas-de-materia": matterWaves(),
  "7-la-ecuación-de-schrödinger": schrodinger(),
};
