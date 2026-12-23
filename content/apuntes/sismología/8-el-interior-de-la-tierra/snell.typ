#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (r1, r2, d, rumbo) = (5, 3.6, 2.6, -60deg)
  let O = (0, 0)
  let N = polar(d, rumbo + 90deg)
  let A = polar(-calc.sqrt(r1 * r1 - d * d), rumbo, desde: N)
  let B = polar(-calc.sqrt(r2 * r2 - d * d), rumbo, desde: N)
  let (ga, gb) = (calc.atan2(..A), calc.atan2(..B))
  for r in (r1, r2) {
    line(..puntos(a => polar(r, a), 35deg, 120deg, n: 60), stroke: borde)
  }
  line(O, A, stroke: guia)
  line(O, polar(r2 + 0.9, gb), stroke: guia)
  line(B, N, stroke: guia)
  line(O, N, stroke: segundo)
  recorrido((A, B), color: acento)
  angulo(A, ga - 180deg, rumbo, radio: 0.8, nombre: $i_1$)
  angulo(B, gb - 180deg, rumbo, radio: 0.7, nombre: $i_2$)
  punto(O)
  rotulo(O, $O$, ancla: "north")
  rotulo(N, $N$, ancla: "west")
  rotulo(entre(O, A, 0.4), $r_1$, ancla: "east")
  rotulo(entre(O, B, 0.55), $r_2$, ancla: "east")
})
