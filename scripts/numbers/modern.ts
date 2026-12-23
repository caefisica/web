// The calculations behind the worked numbers of the modern physics notes, with
// the inputs that each chapter states.
import type { Chapters, Entry } from "../numbers";
import { c, e, h, kB, m, n, t } from "./common";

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

export const modern: Chapters = {
  "2-cuerpo-negro": blackBody(),
  "3-efecto-fotoeléctrico": photoelectric(),
};
