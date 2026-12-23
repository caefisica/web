#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0.5, 9), (0, 6), ancho: 8.5, alto: 5.4)
  let (a, b, c, d) = ((2, 2), (2.45, 3), (5.55, 3), (6, 2))
  marco(p, xs: ((2, $V_1$), (6, $V_2$)), nombres: ($V$, $P$), rejilla: false)
  let isoterma(f) = line(..puntos(f, 0, 1).map(q => en(p, ..q)), stroke: objeto)
  isoterma(u => (2 - 0.9 * u, 2 + 2.6 * calc.pow(u, 1.6) + 0.6 * u))
  isoterma(u => (2.45 - 0.9 * u, 3 + 2.3 * calc.pow(u, 1.6) + 0.6 * u))
  isoterma(u => (6 + 2.4 * u, 12 / (6 + 2.4 * u) - 0.25 * u))
  isoterma(u => (5.55 + 2.8 * u, 16.65 / (5.55 + 2.8 * u) - 0.1 * u))
  line(en(p, ..a), en(p, ..d), stroke: objeto)
  line(en(p, ..b), en(p, ..c), stroke: objeto)
  line(en(p, ..a), en(p, ..b), stroke: borde + (dash: "dashed"))
  line(en(p, ..c), en(p, ..d), stroke: borde + (dash: "dashed"))
  for x in (2, 6) { line(en(p, x, 0), en(p, x, 2), stroke: guia) }
  for (q, n, s) in ((a, $A$, "north-west"), (b, $B$, "south-west"), (c, $C$, "south"), (d, $D$, "north-east")) { punto(en(p, ..q), nombre: n, ancla: s, sep: 0) }
  rotulo(en(p, 4, 2), $L$, ancla: "south")
  rotulo(en(p, 4, 3), $L + d L$, ancla: "south")
  rotulo(en(p, 1.65, 5.4), [Isotermas], ancla: "west")
  content(en(p, 1.23, 1.2), text(size: 0.85em)[Líquido])
  content(en(p, 7.6, 0.8))[Gas]
})
