#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The energy per ion pair of NaCl in eV, against the distance between nearest
// neighbours in angstroms: Coulomb, a repulsion C/R^n and their sum.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ex, ey, x0) = (1.7, 0.28, 1.8)
  let (madelung, r0, n) = (1.7476 * 14.40, 2.82, 7.8)
  let coulomb(r) = -madelung / r
  let repulsion(r) = madelung / (n * r0) * calc.pow(r0 / r, n)
  let punto(f, r) = ((r - x0) * ex, f(r) * ey)
  let curva(f, desde) = range(0, 121).map(i => punto(f, desde + (6 - desde) * i / 120))
  let fin = (6 - x0) * ex

  line((0, 0), (fin + 0.3, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, -13 * ey), (0, 7.5 * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((0.15, 7.5 * ey), [$U$ (eV)], anchor: "west")
  content((fin + 0.4, 0), [$R$ (Å)], anchor: "west")
  for y in (-10, -5, 5) {
    line((-0.08, y * ey), (0.08, y * ey), stroke: 0.8pt + tinta)
    content((-0.18, y * ey), if y < 0 { $-#calc.abs(y)$ } else { $#y$ }, anchor: "east")
  }
  for r in (3, 4, 5) {
    line(((r - x0) * ex, -0.08), ((r - x0) * ex, 0.08), stroke: 0.8pt + tinta)
    content(((r - x0) * ex, -0.16), $#r$, anchor: "north")
  }
  line(..curva(coulomb, 2.0), stroke: (paint: calido, thickness: 1.2pt, dash: "dashed"))
  line(..curva(repulsion, 2.3), stroke: (paint: tenue, thickness: 1.2pt, dash: "dashed"))
  line(..curva(r => coulomb(r) + repulsion(r), 2.07), stroke: 1.4pt + acento)
  circle(punto(r => coulomb(r) + repulsion(r), r0), radius: 0.06, fill: acento, stroke: none)
  content(((2.62 - x0) * ex, 4.4 * ey), text(fill: tenue)[repulsión], anchor: "west")
  content(((2.5 - x0) * ex, -11.8 * ey), text(fill: calido)[Coulomb], anchor: "west")
  content(((3.75 - x0) * ex, -7.9 * ey), text(fill: acento)[suma], anchor: "west")
})
