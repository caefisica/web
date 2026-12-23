#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let R = 1.7
  circle((0, 0), radius: R, fill: relleno, stroke: borde)
  anillo((0, 0), R, 0.45, trazo: eje, oculta: true)
  flecha((0, 0), (0, 2.6), nombre: $z$, ancla: "south")
  flecha((0, 0), (2.6, 0), nombre: $y$)
  flecha((0, 0), (-1.9, -1), nombre: $x$, ancla: "north-east", sep: 0.05)
  flecha((0, 0), (0.95, -0.37), nombre: $a$, en: 0.6, ancla: "north-east", sep: 0.05)
  rotulo(polar(R, 50deg), $+sigma$, ancla: "south-west", sep: 0.08)
  rotulo(polar(R, -50deg), $-sigma$, ancla: "north-west", sep: 0.08)
})
