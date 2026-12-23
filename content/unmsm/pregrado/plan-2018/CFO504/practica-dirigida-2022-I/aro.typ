#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (a, b) = ((0, 2.4), (5.4, 0))
  line((0, 0), a, b, close: true, fill: relleno, stroke: borde)
  let c = polar(0.6, rumbo(a, b) + 90deg, desde: entre(a, b, 0.36))
  circle(c, radius: 0.6, stroke: objeto)
  line(c, suma(c, (-0.6, 0)), stroke: objeto)
})
