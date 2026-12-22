#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#let xm = 3
#let f(x) = 1.1 + 0.42 * calc.pow(x - xm, 2) + 0.03 * calc.pow(x - xm, 3)

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  line((0, 0), (6.4, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 4.6), stroke: eje, mark: punta)
  content((6.5, 0), $x$, anchor: "west")
  content((0, 4.7), $f(x)$, anchor: "south")
  line((xm, 0), (xm, f(xm)), stroke: (paint: tenue, thickness: 0.5pt, dash: "dashed"))
  content((xm, -0.2), $x^*$, anchor: "north")
  line((xm - 1.3, f(xm)), (xm + 1.3, f(xm)), stroke: (paint: calido, thickness: 0.9pt))
  line(..range(0, 51).map(i => {
    let x = 0.45 + i * 0.1
    (x, f(x))
  }), stroke: (paint: acento, thickness: 1.3pt))
  circle((xm, f(xm)), radius: 0.08, fill: tinta, stroke: none)
})
