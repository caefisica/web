#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Elliott's absorption of a direct gap with a Rydberg of R = 4.2 meV (gallium
// arsenide), averaged with a Gaussian of 1 meV. Without attraction it is √E. The
// levels at −R/n² have weight 4πR^(3/2)/n³ and the continuum is
// 2π√R/(1 − exp(−2π√(R/E))).
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (r, s) = (4.2, 1.0)
  let (ex, ey) = (0.3, 0.1)
  let gauss(x) = calc.exp(-x * x / 2) / calc.sqrt(2 * calc.pi)
  let cont(e) = 2 * calc.pi * calc.sqrt(r) / (1 - calc.exp(-2 * calc.pi * calc.sqrt(r / e)))
  let (paso, tope) = (0.2, 25)
  let puntos = range(0, int(tope / paso)).map(i => (i + 0.5) * paso)
  let media(f, e) = puntos.filter(x => calc.abs(x - e) < 5 * s).map(x => f(x) * gauss((x - e) / s) / s * paso).sum(default: 0)
  let lineas(e) = range(1, 16).map(n => 4 * calc.pi * calc.pow(r, 1.5) / calc.pow(n, 3) * gauss((e + r / n / n) / s) / s).sum()
  let es = range(0, 141).map(i => -8 + i * 0.2)
  line((-8 * ex, 0), (20 * ex + 0.6, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 4.4), stroke: (paint: tenue, thickness: 0.7pt, dash: "dotted"))
  line(..range(0, 101).map(i => 0.2 * i).map(e => (e * ex, calc.sqrt(e) * ey * 1.0)), stroke: (paint: tinta, thickness: 1.2pt, dash: "dashed"))
  line(..es.map(e => (e * ex, (media(cont, e) + lineas(e)) * ey)), stroke: 1.6pt + acento)
  for v in (-5, 0, 5, 10, 15, 20) {
    line((v * ex, 0), (v * ex, -0.1), stroke: 0.8pt + tinta)
    content((v * ex, -0.2), $#v$, anchor: "north")
  }
  content((6 * ex, -0.8), [$planck omega - E_g$ (meV)], anchor: "north")
  content((0.2, 3.9), text(fill: acento)[excitón, $n = 1$], anchor: "west")
  content((12 * ex, 1.45), text(fill: acento)[con atracción], anchor: "south")
  content((12 * ex, 0.5), [sin atracción], anchor: "south")
})
