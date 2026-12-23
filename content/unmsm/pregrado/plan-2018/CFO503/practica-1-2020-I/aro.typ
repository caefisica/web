#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (r, a) = (1.6, 28deg)
  line((0, r), (0, r + 1.1), stroke: borde)
  line((0, -r), (0, -r - 0.6), stroke: borde)
  line((0, r), (0, -r), stroke: guia)
  circle((0, 0), radius: r, stroke: objeto)
  giro((0, r + 0.6), 0.5, nombre: $omega$)
  flecha((0, 0), polar(r - 0.14, a), nombre: $r$, en: 0.5, ancla: "south-east", sep: 0.05)
  masa(polar(r, a), nombre: $m$, radio: 0.14)
})
