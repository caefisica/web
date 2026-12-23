#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let R = 1.6
  line(..puntos(a => polar(R, a), 0deg, 180deg), stroke: (paint: calido, thickness: 2pt))
  line(..puntos(a => polar(R, a), 180deg, 360deg), stroke: (paint: acento, thickness: 2pt))
  flecha((-2.4, 0), (2.5, 0), nombre: $x$)
  flecha((0, -2.3), (0, 2.5), nombre: $y$, ancla: "south")
  rotulo(polar(R, 50deg), text(calido, $+phi.alt_0$), ancla: "south-west", sep: 0.08)
  rotulo(polar(R, 230deg), text(acento, $-phi.alt_0$), ancla: "north-east", sep: 0.08)
})
