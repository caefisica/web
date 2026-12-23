#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (r, e, h) = (1.4, 0.36, 3.9)
  anillo((0, 0), r, e, oculta: true)
  line((0, 0), (0, h), stroke: guia)
  line((0, 0), (r, 0), stroke: guia)
  line((0, 0), polar(0.75, 217deg), stroke: guia)
  flecha((0, h), (0, h + 1.1), nombre: $z$, ancla: "south")
  flecha((r, 0), (r + 1.3, 0), nombre: $y$)
  flecha(polar(0.52, 217deg), polar(2.3, 217deg), nombre: $x$, ancla: "north-east", sep: 0.02)
  line((-r, 0), (-r, h), stroke: borde)
  line((r, 0), (r, h), stroke: borde)
  anillo((0, h), r, e)
  line((0, h), (r * calc.cos(-35deg), h + e * calc.sin(-35deg)), stroke: eje)
  rotulo((0.6, h - 0.32), $R$, ancla: "north")
  let q(t) = (r * calc.cos(t), 1.6 + e * calc.sin(t) + 1.5 * (t - 230deg) / 100deg)
  line(..puntos(q, 230deg, 330deg), stroke: segundo)
  punto(q(230deg), color: calido)
  punto(q(330deg), color: calido)
})
