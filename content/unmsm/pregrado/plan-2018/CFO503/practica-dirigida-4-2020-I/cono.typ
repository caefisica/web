#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (h, k, e) = (4, 0.56, 0.24)
  let z = 2.4
  let r = k * z
  line((0, 0), (0, h), stroke: guia)
  flecha((0, h), (0, h + 1.2), nombre: $z$, ancla: "south")
  flecha((0, 0), (3.2, 0), nombre: $y$)
  flecha((0, 0), polar(1.9, 217deg), nombre: $x$, ancla: "north-east", sep: 0.02)
  line((-k * h, h), (0, 0), (k * h, h), stroke: borde)
  anillo((0, h), k * h, e * k * h)
  anillo((0, z), r, e * r, oculta: true, trazo: eje)
  let t = -30deg
  let m = (r * calc.cos(t), z + e * r * calc.sin(t))
  let pie = suma(m, (0, -z))
  line(m, pie, (0, 0), stroke: guia)
  line((0, z), m, stroke: objeto)
  rotulo(entre((0, z), m, 0.5), $r$, ancla: "south")
  rotulo(entre(pie, m, 0.35), $z$, ancla: "west")
  angulo((0, 0), 90deg - calc.atan(k), 90deg, radio: 1.1, nombre: $alpha$)
  line(..puntos(u => (0.6 * calc.cos(u), 0.42 * calc.sin(u)), 224deg, 340deg), stroke: eje)
  rotulo((0.1, -0.42), $phi$, ancla: "north", sep: 0.1)
  masa(m, nombre: $m$, radio: 0.14, sep: 0.35)
})
