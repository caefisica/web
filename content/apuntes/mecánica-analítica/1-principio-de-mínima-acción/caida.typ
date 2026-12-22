#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#let x0 = 4
#let f(t) = x0 - t * t / 6

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  line((0, 0), (6.4, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 5), stroke: eje, mark: punta)
  content((6.5, 0), $t$, anchor: "west")
  content((0, 5.1), $x(t)$, anchor: "south")
  content((-0.2, x0), $x_0$, anchor: "east")
  let fin = calc.sqrt(6 * x0)
  line(..range(0, 41).map(i => {
    let t = fin * i / 40
    (t, f(t))
  }), stroke: (paint: acento, thickness: 1.3pt))
  circle((0, x0), radius: 0.08, fill: tinta, stroke: none)
})
