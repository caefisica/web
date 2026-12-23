#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let q = (0, 1.7)
  let p = (4.6, 0)
  flecha((0, -3), (0, 3.5), nombre: $y$)
  rect((-0.1, -2.5), (0.1, 2.5), fill: relleno, stroke: borde)
  rect((-0.1, 1.42), (0.1, 1.98), fill: acento, stroke: borde)
  rotulo((-0.1, 2.5), $a$, ancla: "east")
  rotulo((-0.1, -2.5), $-a$, ancla: "east")
  rotulo((-0.1, 1.7), $d arrow(l)$, ancla: "east")
  rotulo((-0.1, 0), $O$, ancla: "east")
  cota((-0.35, 0.25), (-0.35, 1.35), $y$, ancla: "east")
  flecha((0.1, 0), (6.2, 0), nombre: $x$)
  rotulo((2.3, 0), $x$, ancla: "north")
  line(q, p, stroke: eje)
  flecha(q, entre(q, p, 0.26), nombre: $hat(r)$, ancla: "south", color: calido, grosor: 1.4pt)
  rotulo(entre(q, p, 0.58), $r = sqrt(x^2 + y^2)$, ancla: "south-west", sep: 0.08)
  angulo(q, -20.3deg, 90deg, radio: 0.6, nombre: $phi.alt$, sep: 0.22)
  angulo(q, -90deg, -20.3deg, radio: 0.75, nombre: $pi - phi.alt$, sep: 0.5)
  circle(p, radius: 0.18, fill: fondo, stroke: borde)
  for s in (1, -1) { line(suma(p, (-0.127, -0.127 * s)), suma(p, (0.127, 0.127 * s)), stroke: borde) }
  rotulo(p, $P$, ancla: "south", sep: 0.28)
  rotulo(p, $d arrow(B)$, ancla: "north", sep: 0.28)
  flecha((0.5, -2.1), (0.5, -0.9), nombre: $I$, en: 0.5, color: acento, grosor: 1.2pt)
})
