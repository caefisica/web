#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Real pendulum flow, q'' = -sin q, stepped with velocity Verlet, which keeps
// areas as the exact motion does.
#let avanza(z, t) = {
  let (q, p) = z
  let h = 0.05
  for _ in range(int(calc.round(t / h))) {
    p -= h / 2 * calc.sin(q)
    q += h * p
    p -= h / 2 * calc.sin(q)
  }
  (q, p)
}
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let e(z) = (1.9 * z.at(0), 1.9 * z.at(1))
  line((-5.2, 0), (5.4, 0), stroke: eje, mark: punta)
  line((0, -3.8), (0, 4), stroke: eje, mark: punta)
  content((5.5, 0), $q$, anchor: "west")
  content((0, 4.1), $p$, anchor: "south")
  for p0 in (1.05, 1.75) {
    line(..range(0, 121).map(i => e(avanza((0, p0), i * 0.1))), stroke: guia)
  }
  let nube(t) = range(0, 60).map(i => e(avanza((-1.0 + 0.35 * calc.cos(i * 6deg), 1.05 + 0.35 * calc.sin(i * 6deg)), t)))
  for (t, c) in ((0, tinta), (2.4, acento), (9, calido)) {
    line(..nube(t), close: true, stroke: (paint: c, thickness: 1.2pt), fill: c.transparentize(75%))
  }
  content((-2.7, 2.7), $t = 0$, anchor: "south-east")
  content((3.6, 1.6), $t = t_1$, anchor: "west")
  content((2.1, 3), $t = t_2$, anchor: "west")
})
