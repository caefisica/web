#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let rayo(a, b, mitad: 0.5) = recorrido((a, b), color: calido, mitad: mitad)
  let (T, th, tr) = (1.9, 50deg, calc.asin(calc.sin(50deg) / 1.6))
  let Q = (T * calc.tan(tr), -T)
  let u = polar(1, th - 90deg)
  rect((-2.8, -T), (4.2, 0), fill: relleno, stroke: borde)
  let e = (T + 1.2) / calc.cos(th)
  line((0, 1.7), (0, -T), stroke: guia)
  line((0, 0), (e * u.at(0), e * u.at(1)), stroke: guia)
  line((Q.at(0), -T + 0.8), (Q.at(0), -T - 1.2), stroke: guia)
  rayo((-2.3 * u.at(0), -2.3 * u.at(1)), (0, 0))
  rayo((0, 0), Q)
  rayo(Q, suma(Q, (1.8 * u.at(0), 1.8 * u.at(1))), mitad: 0.35)
  let q = suma(Q, (1.3 * u.at(0), 1.3 * u.at(1)))
  let s = q.at(0) * u.at(0) + q.at(1) * u.at(1)
  cota(q, (s * u.at(0), s * u.at(1)), $d$, ancla: "north-west", sep: 0.05)
  angulo((0, 0), 90deg, 140deg, radio: 1, nombre: $theta_1$, sep: 0.3)
  angulo((0, 0), -90deg, tr - 90deg, radio: 0.85, nombre: $theta_2$, sep: 0.28)
  angulo(Q, -90deg, th - 90deg, radio: 0.65, nombre: $theta_3$, sep: 0.28)
  cota((-1.6, -T), (-1.6, 0), $t$, ancla: "east")
  rotulo((-2.8, -0.35), $n_2$, ancla: "west")
  rotulo((-2.8, 0.3), [medio 1], ancla: "west")
})
