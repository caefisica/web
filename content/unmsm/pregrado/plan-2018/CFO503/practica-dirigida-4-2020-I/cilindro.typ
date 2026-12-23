#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (r, e, h, t) = (1.5, 0.38, 2.4, 38deg)
  anillo((0, -h), r, e, oculta: true)
  line((0, -h), (0, h), stroke: guia)
  line((0, 0), (r, 0), stroke: guia)
  line((-r, -h), (-r, h), stroke: borde)
  line((r, -h), (r, h), stroke: borde)
  anillo((0, h), r, e)
  flecha((0, h), (0, h + 1.2), nombre: $z$, ancla: "south")
  flecha((r, 0), (r + 1.3, 0), nombre: $y$)
  flecha((0, 0), polar(2.7, 217deg), nombre: $x$, ancla: "north-east", sep: 0.02)
  let pie = (r * calc.cos(-t), e * calc.sin(-t))
  let m = suma(pie, (0, 1.5))
  line((0, 0), pie, m, stroke: guia)
  flecha((0, 0), m, nombre: $arrow(r)$, en: 0.6, ancla: "south-east", sep: 0.04, color: acento, grosor: 1.2pt)
  rotulo(entre(pie, m, 0.45), $z$, ancla: "east", sep: 0.08)
  line(..puntos(u => (0.55 * calc.cos(u), 0.36 * calc.sin(u)), 222deg, 340deg), stroke: eje)
  rotulo((0.32, -0.33), $phi$, ancla: "north")
  line((0, -h), (r * calc.cos(-t), -h + e * calc.sin(-t)), stroke: eje)
  rotulo((0.6, -h - 0.02), $R$, ancla: "south", sep: 0.03)
  masa(m, nombre: $m$, radio: 0.14, sep: 0.3)
})
