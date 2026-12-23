#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  line((0, -1.4), (0, 0), (-3.6, 0), (-3.6, 2.6), (0, 2.6), (0, 4), (-5, 4), (-5, -1.4), close: true, fill: relleno, stroke: none)
  line((0, -1.4), (0, 0), (-3.6, 0), (-3.6, 2.6), (0, 2.6), (0, 4), stroke: objeto)
  rotulo((-3.2, 3.3), [conductor])
  rotulo((-1.8, 1.7), [aire])
  cota((-3.6, 0.6), (0, 0.6), $a$)
  flecha((0, 0), (2.8, 0), nombre: $x$)
  flecha((0, 4), (0, 4.8), nombre: $y$, ancla: "south")
  line((0, 0), (0, 2.6), stroke: guia)
  cota((0.5, 0.05), (0.5, 2.6), $b$, ancla: "west")
  rotulo((1.1, 2.1), [$V_s (y)$ en $x = 0$], ancla: "west")
  rotulo((0, 0), $0$, ancla: "north-west")
})
