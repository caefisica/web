#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (ancho, alto, agua) = (2.8, 4.4, 0.8)
  let caliente = calido.lighten(72%)
  rect((0, 0), (ancho, alto), fill: caliente, stroke: borde)
  rect((4.5, 0), (4.5 + ancho, alto - agua), fill: gradient.linear(acento.lighten(35%), caliente, angle: 90deg), stroke: borde)
  rect((4.5, alto - agua), (4.5 + ancho, alto), fill: acento.lighten(88%), stroke: borde)
  line((ancho, alto), (4.5, alto), stroke: guia)
  line((ancho, 0), (4.5, 0), stroke: guia)
  cota((4.2, alto - agua), (4.2, alto), $s$, ancla: "east")
  rotulo((ancho / 2, alto), [dorsal], ancla: "south")
  rotulo((4.5 + ancho / 2, alto), [placa vieja], ancla: "south")
  rotulo((ancho / 2, alto / 2), [roca caliente], ancla: "center", sep: 0)
  rotulo((4.5 + ancho, alto - agua / 2), [agua], ancla: "west")
  rotulo((4.5 + ancho, alto - agua - 0.6), [roca fría], ancla: "west")
  rotulo((4.5 + ancho, 0.5), [roca caliente], ancla: "west")
})
