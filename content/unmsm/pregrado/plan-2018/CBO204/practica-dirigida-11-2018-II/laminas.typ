#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let u = 0.2
  let q(x, y) = (x * u, y * u)
  for (a, b, c, n) in ((q(6, 18), q(20, 24), q(13, 21), $R_1$), (q(0, 6), q(20, 18), q(10, 12), $R_2$), (q(12, 0), q(20, 6), q(16, 3), $R_3$)) {
    rect(a, b, fill: relleno, stroke: borde)
    punto(c, nombre: n, radio: 0.05)
  }
  ejes((-0.3, 5.6), (-0.3, 5.6))
  cota(q(6, 25.5), q(20, 25.5), $14$)
  cota(q(12, -1.8), q(20, -1.8), $8$, ancla: "north")
  cota(q(0, 4.5), q(12, 4.5), $12$, ancla: "north")
  cota(q(-1.8, 0), q(-1.8, 24), $24$, ancla: "east")
  cota(q(21.6, 18), q(21.6, 24), $6$, ancla: "west")
  cota(q(21.6, 6), q(21.6, 18), $12$, ancla: "west")
  cota(q(21.6, 0.4), q(21.6, 6), $6$, ancla: "west")
  let s(x, y) = (7.6 + x * u, y * u)
  line(s(0, 0), s(18, 9), s(18, 13), s(9, 13), s(9, 9), s(0, 9), close: true, fill: relleno, stroke: borde)
  ejes((-0.3, 4.9), (-0.3, 3.3), origen: s(0, 0))
  line(s(18, 0), s(18, 9), stroke: guia)
  cota(s(0, 10.2), s(9, 10.2), $9$)
  cota(s(9, 14.2), s(18, 14.2), $9$)
  cota(s(19.6, 0.3), s(19.6, 9), $9$, ancla: "west")
  cota(s(19.6, 9), s(19.6, 13), $4$, ancla: "west")
})
