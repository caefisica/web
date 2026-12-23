#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-2.5, 4.2), (-2, 2.2), ancho: 5.4, alto: 3.8)
  marco(p, xs: (1, 2), ys: (-1, 1), rejilla: false)
  line(en(p, -2.5, 1), en(p, 0, 1), en(p, 2, -1), en(p, 4.2, -1), stroke: objeto)
  line(en(p, 2, 0), en(p, 2, -1), stroke: guia)
  rotulo(en(p, 0.8, -2.6), [Figura 1: gráfica de $f''$], ancla: "north")
  let q = plano((0, 4.4), (-2, 2.2), ancho: 4.6, alto: 3.8, origen: (7.6, 0))
  marco(q, xs: (2, 3, 4), ys: (-2, -1, 2), rejilla: false)
  line(en(q, 2, -1), en(q, 2, 2), stroke: guia)
  line(en(q, 3, 0), en(q, 3, 2), stroke: guia)
  line(en(q, 0, -1), en(q, 2, -1), stroke: objeto)
  line(en(q, 2, 2), en(q, 3, 2), stroke: objeto)
  line(en(q, 3, 0), en(q, 4, 0), stroke: objeto)
  for c in ((0, -1), (2, -1), (3, 0), (4, 0)) { punto(en(q, ..c), color: acento) }
  hueco(en(q, 2, 2))
  hueco(en(q, 3, 2))
  rotulo(en(q, 2.2, -2.6), [Figura 2: gráfica de $f'$], ancla: "north")
})
