#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let r = 1.05
  let q(t) = (r * (t / 1rad - calc.sin(t)), -r * (1 - calc.cos(t)))
  let (p0, p) = (q(95deg), q(180deg))
  ejes((0, 7.4), (0, -2.9))
  line(..puntos(q, 0deg, 360deg), stroke: objeto)
  rotulo((0, 0), $theta_0 = 0$, ancla: "south-east")
  rotulo((3.3, 0), $U = 0$, ancla: "south")
  line(p0, (0, p0.at(1)), stroke: guia)
  line(p, (0, p.at(1)), stroke: guia)
  rotulo((0, p0.at(1)), $y_0$, ancla: "east")
  rotulo((0, p.at(1)), $y$, ancla: "east")
  punto(p0, nombre: $P_0$, ancla: "north-east", color: calido, radio: 0.12, sep: 0)
  rotulo(p0, $0 < theta_0 < pi$, ancla: "west", sep: 0.3)
  punto(p, nombre: $P$, ancla: "north", color: calido, radio: 0.12)
  rotulo(p, $theta_0 = pi$, ancla: "south", sep: 0.25)
  gravedad((-1.5, -0.6))
})
