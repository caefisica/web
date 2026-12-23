#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let alfa = 52deg
  ejes((-0.4, 4), (-2.7, 3), nombres: ($x$, $y$))
  for s in (-1, 1) {
    line((0, 0), polar(3, s * alfa), stroke: guia)
    angulo((0, 0), 0deg, s * alfa, radio: 0.8, nombre: $alpha$)
  }
  recorrido(puntos(t => polar(3, t), -alfa, alfa), mitad: 0.72)
  rotulo(polar(3, 27deg), text(acento, $I$), ancla: "south-west")
})
