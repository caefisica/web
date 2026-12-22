#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// T / T0 = 1 / agm(1, cos(theta/2)), the arithmetic-geometric mean form of K.
#let t(q) = {
  let (a, b) = (1.0, calc.cos(q / 2))
  for _ in range(8) { (a, b) = ((a + b) / 2, calc.sqrt(a * b)) }
  1 / a
}
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let x(q) = 1.6 * q
  let y(v) = 1.1 * v
  line((0, 0), (5.7, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 4.4), stroke: eje, mark: punta)
  content((5.8, 0), $theta^*$, anchor: "west")
  content((0, 4.5), $T$, anchor: "south")
  line((0, y(1)), (x(calc.pi), y(1)), stroke: guia)
  line((x(calc.pi), 0), (x(calc.pi), 4.2), stroke: guia)
  let qs = range(0, 100).map(i => 3.1 * i / 99).filter(q => t(q) < 3.8)
  line(..qs.map(q => (x(q), y(t(q)))), stroke: curva)
  content((-0.15, y(1)), $2 pi \/ omega$, anchor: "east")
  content((x(calc.pi / 2), -0.15), $pi \/ 2$, anchor: "north")
  line((x(calc.pi / 2), -0.08), (x(calc.pi / 2), 0.08), stroke: eje)
  content((x(calc.pi), -0.15), $pi$, anchor: "north")
})
