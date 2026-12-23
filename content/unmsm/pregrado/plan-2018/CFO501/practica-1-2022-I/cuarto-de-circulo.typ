#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let rayo(a, b, mitad: 0.5) = recorrido((a, b), color: calido, mitad: mitad)
  let (R, L, n) = (3, 2.1, 1.5)
  let i = calc.asin(L / R)
  let dentro = i - calc.asin(L / R / n)
  let P = (-R * calc.cos(i), L)
  let Q = (0, L + P.at(0) * calc.tan(dentro))
  let sale = calc.asin(n * calc.sin(dentro))
  line((0, 0), ..puntos(a => polar(R, a), 90deg, 180deg), close: true, fill: relleno, stroke: borde)
  line(polar(R - 0.9, 180deg - i), polar(R + 0.5, 180deg - i), stroke: guia)
  line(suma(Q, (-0.7, 0)), suma(Q, (1.7, 0)), stroke: guia)
  line((-5, 0), (-R, 0), stroke: guia)
  rayo((-5, L), P)
  rayo(P, Q)
  rayo(Q, polar(2.2, -sale, desde: Q))
  angulo(Q, -sale, 0deg, radio: 0.85, nombre: $theta$)
  cota((-4.5, 0), (-4.5, L), $L$, ancla: "west")
  rotulo((-R / 2, 0), $R$, ancla: "north")
  rotulo((-0.4, 2.45), $n$, ancla: "center", sep: 0)
  rotulo((-5, L), [rayo incidente], ancla: "south-west", sep: 0.08)
  rotulo((0.9, 0.1), [rayo saliente], ancla: "north-west")
})
