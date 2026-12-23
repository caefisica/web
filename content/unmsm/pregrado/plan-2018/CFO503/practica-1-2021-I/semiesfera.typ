#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (r, a) = (2.3, -42deg)
  line(..puntos(t => polar(r, t), 180deg, 360deg), close: true, fill: relleno, stroke: none)
  line(..puntos(t => polar(r, t), 180deg, 360deg), stroke: borde)
  anillo((0, 0), r, 0.55)
  line((0, 0), (0, -r), stroke: guia)
  line((0, 0), polar(r, a), stroke: objeto)
  rotulo((0, -1.45), $R$, ancla: "east")
  angulo((0, 0), -90deg, a, radio: 0.95, nombre: $theta$)
  giro((0, 1), 0.7)
  masa(polar(r, a), nombre: $m$, ancla: "north-west", radio: 0.15)
})
