#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let cuerpo = suave(((-1.5, 0.35), (-0.4, 0.45), (0.8, 0.2), (2, 0.1), (2.7, -1), (2.2, -2.9), (0.9, -3.9), (-0.2, -3.3), (-1.2, -2.1), (-1.9, -0.8)), cerrada: true)
  line(..cuerpo, close: true, fill: relleno, stroke: borde)
  let c = polar(2.3, -65deg)
  line((0, 0), (0, -4.2), stroke: guia)
  line((0, 0), c, stroke: objeto)
  rotulo(entre((0, 0), c, 0.45), $d$, ancla: "south-west", sep: 0.08)
  angulo((0, 0), -90deg, -65deg, radio: 1.5, nombre: $theta$)
  punto((0, 0), nombre: $O$, ancla: "east")
  punto(c, nombre: [CM], color: calido)
})
