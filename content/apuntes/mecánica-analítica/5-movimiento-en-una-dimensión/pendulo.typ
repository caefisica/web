#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  line((-5, 0), (5.2, 0), stroke: eje, mark: punta)
  line((0, -1.8), (0, 2.6), stroke: eje, mark: punta)
  content((5.3, 0), $theta$, anchor: "west")
  content((0, 2.7), $U(theta)$, anchor: "south")
  let s = 0.7
  let a = 1.2
  line(..range(0, 121).map(i => {
    let t = -6.9 + 13.8 * i / 120
    (s * t, -a * calc.cos(t))
  }), stroke: curva)
  let e = 0.45
  let t = calc.acos(-e / a).rad()
  line((-s * t, e), (s * t, e), stroke: (paint: calido, thickness: 2pt))
  for x in (-t, t) { circle((s * x, e), radius: 0.09, fill: tinta, stroke: none) }
  line((-4.8, 1.85), (4.8, 1.85), stroke: (paint: calido, thickness: 2pt))
  content((4.9, 1.85), $E > m g ell$, anchor: "west")
  line((s * t, e), (s * t, 0), stroke: guia)
  line((-s * t, e), (-s * t, 0), stroke: guia)
  content((s * t, -0.12), $theta^*$, anchor: "north-west")
  content((-s * t, -0.12), $-theta^*$, anchor: "north-east")
  for (x, l) in ((-calc.pi, $-pi$), (calc.pi, $pi$)) {
    line((s * x, -0.08), (s * x, 0.08), stroke: eje)
    content((s * x, a + 0.1), l, anchor: "south")
  }
})
