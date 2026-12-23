#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 6.3), (0, 1), ancho: 8, alto: 4.6)
  marco(p, xs: range(7), ys: (0, 0.2, 0.4, 0.6, 0.8, 1), nombres: (none, [orden de enlace]))
  rotulo(suma(en(p, 3, 0), (0, -0.45)), [número de electrones], ancla: "north")
  let serie(ys, color, trazo) = {
    let ps = ys.enumerate().map(((n, y)) => en(p, n, y))
    line(..ps, stroke: trazo)
    for q in ps { punto(q, color: color) }
  }
  serie((0, 1 / 3, 2 / 3, 0.5, 1 / 3, 1 / 6, 0), calido, segundo + (dash: "dashed"))
  serie((0, 0.35355, 0.7071, 0.7071, 0.7071, 0.35355, 0), acento, objeto)
  rotulo(en(p, 3, 0.7071), text(acento)[cadena], ancla: "south")
  rotulo(en(p, 2.9, 0.51), text(calido)[triángulo], ancla: "north-east")
})
