#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  rect((-4, -4.2), (6, 0), fill: relleno, stroke: none)
  line((-4, 0), (6, 0), stroke: borde)
  line((0, -4.2), (0, 0), stroke: guia)
  line((-1.7, -3.2), (0, -3.2), stroke: guia)
  line(..puntos(x => (x, 1.2 * calc.exp(-x * x * 1.6)), -2.4, 2.4), stroke: segundo)
  rotulo((0, 1.2), text(fill: calido, $sigma$), ancla: "south")
  punto((0, -3.2), nombre: $q$, color: acento, radio: 0.14)
  punto((2.2, 0), nombre: $P$, ancla: "south-west")
  cota((-1.5, -3.2), (-1.5, 0), $d$, ancla: "east")
  cota((0, -0.6), (2.2, -0.6), $r$, ancla: "north")
  rotulo((4.4, 0.8), [atmósfera])
  rotulo((4.2, -0.45), [superficie terrestre])
  rotulo((3.4, -2.4), $epsilon$)
})
