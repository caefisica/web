#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 9.6), (0, 3.3), ancho: 9.6, alto: 4.4)
  let datos = ((1, 2.9), (2, 1.8), (3, 2.4), (4, 2.6), (5, 1.3), (6, 1.2), (7, 2.1), (8, 0.9), (9, 0.4))
  let curva = suave(datos.map(q => en(p, ..q)))
  line(en(p, 1, 0), ..curva, en(p, 9, 0), close: true, fill: relleno, stroke: none)
  marco(p, xs: range(1, 10), ys: range(1, 4), rejilla: false)
  line(en(p, 1, 0), en(p, 1, 2.9), stroke: borde)
  line(en(p, 9, 0), en(p, 9, 0.4), stroke: borde)
  line(..curva, stroke: objeto)
  let lado = ("south-west", "north", "south-east", "south-west", "south-west", "north", "south", "south-west", "south-west")
  for (i, (x, y)) in datos.enumerate() {
    punto(en(p, x, y), nombre: text(size: 0.8em, $(#x";" #numero(y))$), ancla: lado.at(i), color: acento, sep: 0)
  }
})
