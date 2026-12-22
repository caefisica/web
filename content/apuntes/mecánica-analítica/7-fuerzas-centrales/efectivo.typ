#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Units with p = 1 and alpha/p = 1: U = 1/(2 x^2) - 1/x, minimum -1/2 at x = 1.
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let (sx, sy) = (1.3, 3.2)
  let f(g, a, b) = range(0, 81).map(i => {
    let x = a + (b - a) * i / 80
    (sx * x, sy * g(x))
  })
  line((0, -3), (0, 3.6), stroke: eje, mark: punta)
  line((0, 0), (8, 0), stroke: eje, mark: punta)
  content((8.1, 0), $r$, anchor: "west")
  content((0.15, 3.6), $U_"ef"$, anchor: "west")
  line(..f(x => 1 / (2 * x * x), 0.7, 5.8), stroke: guia)
  line(..f(x => -1 / x, 1.08, 5.8), stroke: guia)
  line(..f(x => 1 / (2 * x * x) - 1 / x, 0.375, 5.8), stroke: curva)
  content((1.5, 1.5), $J^2 \/ 2 m r^2$, anchor: "west")
  content((1.65, -2.6), $-alpha \/ r$, anchor: "west")
  line((0, -0.5 * sy), (sx, -0.5 * sy), (sx, 0), stroke: guia)
  circle((sx, -0.5 * sy), radius: 0.09, fill: tinta, stroke: none)
  content((-0.15, -0.5 * sy), $-m alpha^2 \/ 2 J^2$, anchor: "east")
  content((sx, 0.12), $r_0$, anchor: "south")
})
