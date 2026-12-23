#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let R = 1.8
  let t = 35deg
  let (p, q) = (polar(R, 90deg + t), polar(R, 90deg - t))
  line(..puntos(a => polar(R, a), 90deg + t, 450deg - t, n: 90), stroke: objeto)
  line(..puntos(a => polar(R, a), 90deg - t, 90deg + t), stroke: guia)
  line(p, q, stroke: eje)
  line(p, (0, 0), q, stroke: borde)
  flecha((0, 0), (0, 2.6), nombre: $z$, ancla: "south")
  angulo((0, 0), 90deg - t, 90deg, radio: 0.65, nombre: $alpha$)
  angulo((0, 0), 90deg, 90deg + t, radio: 0.65, nombre: $alpha$)
  rotulo(entre((0, 0), q, 0.6), $a$, ancla: "north-west", sep: 0.06)
})
