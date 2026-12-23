#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (R, r) = (3.2, 0.3)
  let q(d) = a => polar(d, a)
  line(..puntos(q(R), -160deg, -20deg), ..puntos(q(R + 0.35), -20deg, -160deg), close: true, fill: tenue.transparentize(70%), stroke: none)
  line(..puntos(q(R), -160deg, -20deg), stroke: borde)
  line((0, 0), (0, -R), stroke: guia)
  punto((0, 0), radio: 0.06)
  flecha((0, 0), polar(R, -40deg), nombre: $R$, en: 0.5, ancla: "south-west", sep: 0.05)
  let b = polar(R - r, -74deg)
  circle(b, radius: r, fill: calido, stroke: none)
  rotulo(suma(b, (0, r)), [bola], ancla: "south")
  rotulo(polar(R, -155deg), [pista], ancla: "west", sep: 0.3)
})
