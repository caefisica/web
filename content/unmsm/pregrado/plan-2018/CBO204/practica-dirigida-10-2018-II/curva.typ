#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-2, 8.6), (0, 4.4), ancho: 8.5, alto: 4)
  marco(p, xs: range(-2, 9, step: 2), ys: range(0, 5))
  // Cubes crowd the points at the cusp.
  line(..puntos(t => en(p, t * t * t, t * t), -1, 2), stroke: objeto)
  punto(en(p, -1, 1), nombre: $(-1; 1)$, ancla: "south", color: acento)
  punto(en(p, 8, 4), nombre: $(8; 4)$, ancla: "south-east", color: acento)
  rotulo(en(p, 4, calc.pow(4, 2 / 3)), $y = x^(2\/3)$, ancla: "north-west")
})
