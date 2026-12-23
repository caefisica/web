#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let rayo(a, b, mitad: 0.5) = recorrido((a, b), color: calido, mitad: mitad)
  let paso = 0.8 / calc.tan(30deg)
  rect((0, -0.8), (5 * paso, 0.8), fill: relleno, stroke: borde)
  line((-1.8, 0), (1.6, 0), stroke: guia)
  rayo(polar(1.8, 228deg), (0, 0))
  rayo((0, 0), (paso, 0.8))
  rayo((paso, 0.8), (3 * paso, -0.8))
  rayo((3 * paso, -0.8), (5 * paso, 0.8))
  angulo((0, 0), 180deg, 228deg, radio: 0.75, nombre: $theta$)
  rotulo((3 * paso, 0.4), $n$, ancla: "center", sep: 0)
})
