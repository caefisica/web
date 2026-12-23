#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  recipiente((0, 0), 6, 4.6, 4)
  circle((3, 2.3), radius: 1.7, fill: tenue.transparentize(50%), stroke: borde)
  circle((3, 2.3), radius: 1.3, fill: fondo, stroke: borde)
})
