#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for i in range(5) { circle((1.3 * i, 0), radius: 0.17, fill: acento, stroke: none) }
  for i in range(3) { flecha((-3, 0.6 * i - 0.6), (-1, 0.6 * i - 0.6), color: calido, grosor: 1pt) }
  line((-1, 0), (7.6, 0), stroke: guia)
  cota((2.6, 0.45), (3.9, 0.45), $ell$)
  let o = (2.6, 0)
  let d = polar(4.4, -35deg, desde: o)
  line(o, d, stroke: segundo)
  angulo(o, 0deg, -35deg, radio: 1.7, nombre: $theta$)
  bloque(polar(0.25, -35deg, desde: d), 0.5, 0.7, giro: -35deg)
  rotulo(polar(0.5, -35deg, desde: d), [detector], ancla: "north-west", sep: 0.1)
  rotulo((-3, 0.6), [neutrones], ancla: "south-west", sep: 0.15)
})
