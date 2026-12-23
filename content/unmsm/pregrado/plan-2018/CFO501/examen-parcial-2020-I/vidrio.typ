#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let rayo(a, b, mitad: 0.5) = recorrido((a, b), color: calido, mitad: mitad)
  let (T, th, tr) = (2.2, 50deg, calc.asin(calc.sin(50deg) / 1.4))
  let Q = (T * calc.tan(tr), -T)
  let u = polar(1, th - 90deg)
  rect((-2.8, -T), (4.2, 0), fill: relleno, stroke: borde)
  let x = T * calc.tan(th)
  line((0, 1.2), (0, -0.7), stroke: guia)
  line((0, 0), (x * 1.13, -T * 1.13), stroke: guia)
  for a in (Q.at(0), x) { line((a, -T + 0.75), (a, -T - 0.6), stroke: guia) }
  rayo((-2.3 * u.at(0), -2.3 * u.at(1)), (0, 0))
  rayo((0, 0), Q)
  rayo(Q, suma(Q, (1.7 * u.at(0), 1.7 * u.at(1))))
  angulo((0, 0), 90deg, 140deg, radio: 0.75, nombre: $50 degree$, sep: 0.35)
  cota((Q.at(0), -T + 0.4), (x, -T + 0.4), $x$, ancla: "south")
  cota((-1.6, -T), (-1.6, 0), [10 cm], ancla: "east")
})
