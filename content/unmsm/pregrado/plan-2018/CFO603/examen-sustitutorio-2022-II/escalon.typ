#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  rect((-3.6, -3), (3.6, 0), fill: relleno, stroke: none)
  flecha((3.6, 0), (-3.9, 0), nombre: $x$, ancla: "east")
  line((0, -3), (0, 3), stroke: guia)
  let k(a, b, n, ancla) = {
    recorrido((a, b), color: calido)
    rotulo(entre(a, b, 0.55), text(calido, n), ancla: ancla, sep: 0.15)
  }
  let (p, q, r) = (polar(3, 130deg), polar(3, 50deg), polar(3, -65deg))
  k(p, (0, 0), $arrow(k)_1$, "north-east")
  k((0, 0), q, $arrow(k)'_1$, "north-west")
  k((0, 0), r, $arrow(k)_2$, "south-west")
  angulo((0, 0), 130deg, 90deg, radio: 1.1, nombre: $theta_1$)
  angulo((0, 0), 90deg, 50deg, radio: 1.1, nombre: $theta'_1$)
  angulo((0, 0), -90deg, -65deg, radio: 1.4, nombre: $theta_2$)
  content((-3, 2.4), $y > 0$)
  content((-3, -2.5), $y < 0$)
})
