#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-3, 5), (-2.2, 2.2), ancho: 5.6, alto: 3.8)
  marco(p, xs: (-2, 1, 2, 3, 4), ys: (-1, 1), rejilla: false)
  traza(p, x => x * x / 2 + x / 2 - 5 / 6, -3, 0)
  traza(p, x => x * x / 2 - x * x * x / 6 + x / 2 - 5 / 6, 0, 2)
  traza(p, x => -x * x / 2 + 5 * x / 2 - 13 / 6, 2, 5)
  punto(en(p, -0.5, -23 / 24), color: calido)
  punto(en(p, 2.5, 23 / 24), color: calido)
  rotulo(en(p, 1, -2.8), [Parte 1], ancla: "north")
  let q = plano((0, 4.4), (-1.5, 1.5), ancho: 4.4, alto: 3.8, origen: (7.6, 0))
  marco(q, xs: range(1, 5), ys: (-1, 1), rejilla: false)
  line(en(q, 2, 0), en(q, 2, -1), stroke: guia)
  line(en(q, 3, 0), en(q, 3, 1), stroke: guia)
  line(en(q, 0, 1), en(q, 2, -1), en(q, 3, 1), en(q, 4, 1), stroke: objeto)
  for c in ((0, 1), (2, -1), (3, 1), (4, 1)) { punto(en(q, ..c), color: acento) }
  rotulo(en(q, 2.2, -1.91), [Parte 2], ancla: "north")
})
