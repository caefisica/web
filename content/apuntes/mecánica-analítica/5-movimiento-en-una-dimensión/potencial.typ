#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The three-term potential has a well and a second, lower maximum. The turning
// points are found by bisection so that they sit on the curve.
#let u(x) = 0.35 + 2.6 * calc.exp(-calc.pow((x - 0.2) / 0.9, 2)) + 1.7 * calc.exp(-calc.pow((x - 4.2) / 0.95, 2))
#let e = 1.35
#let raiz(a, b) = {
  let (a, b) = (a, b)
  let s = u(a) > e
  for _ in range(40) {
    let m = (a + b) / 2
    if (u(m) > e) == s { a = m } else { b = m }
  }
  a
}
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  line((0, 0), (7.6, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 3.6), stroke: eje, mark: punta)
  content((7.7, 0), $x$, anchor: "west")
  content((0, 3.7), $U(x)$, anchor: "south")
  let xs = (raiz(0.2, 2.2), raiz(2.2, 4.2), raiz(4.2, 7))
  line((xs.at(0), e), (xs.at(1), e), stroke: (paint: calido, thickness: 2pt))
  line((xs.at(2), e), (7.2, e), stroke: (paint: calido, thickness: 2pt))
  line((0, e), (7.2, e), stroke: guia)
  content((-0.15, e), $E$, anchor: "east")
  line(..range(0, 91).map(i => (7.2 * i / 90, u(7.2 * i / 90))), stroke: curva)
  for (x, n) in xs.zip(($A$, $B$, $C$)) {
    line((x, 0), (x, e), stroke: guia)
    circle((x, e), radius: 0.09, fill: tinta, stroke: none)
    content((x, -0.15), n, anchor: "north")
  }
})
