#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for x in (0, 2.7, 6.6) { circle((x, 0), radius: 1, fill: relleno, stroke: borde) }
  flecha((0, 0), polar(1, -37deg), nombre: $a$, en: 0.5, ancla: "south-west", sep: 0.05)
  for a in (45deg, 135deg) { line(polar(1, a, desde: (2.7, 0)), polar(-1, a, desde: (2.7, 0)), stroke: segundo) }
  rotulo((3.7, 0), $m &= 2 \ n &= 1$, ancla: "west", sep: 0.2)
  circle((6.6, 0), radius: 0.35, fill: fondo, stroke: borde)
  flecha((6.6, 0), polar(1, -37deg, desde: (6.6, 0)), nombre: $a$, en: 0.68, ancla: "south-west", sep: 0.04)
  flecha((6.6, 0), polar(0.35, 135deg, desde: (6.6, 0)), nombre: $b$, ancla: "south-east", sep: 0.04)
  content((-1.3, 0.9), [a)])
  content((5.3, 0.9), [b)])
})
