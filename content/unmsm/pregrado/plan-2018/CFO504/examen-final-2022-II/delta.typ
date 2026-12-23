#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let anchos = ((0.6, (paint: tinta, thickness: 1pt)), (0.3, segundo), (0.15, objeto))
  for (i, (f, y, marcas, nombre)) in (
    ((x, e) => calc.atan(x / e).rad() / calc.pi, (-0.55, 0.55), ((-0.5, $-0.5$), 0, (0.5, $0.5$)), $gamma_epsilon (x)$),
    ((x, e) => e / calc.pi / (x * x + e * e), (0, 2.25), (0, 1, 2), $delta_epsilon (x)$),
    ((x, e) => -2 * e * x / calc.pi / calc.pow(x * x + e * e, 2), (-10, 10), (-10, -5, 0, 5, 10), $delta'_epsilon (x)$),
  ).enumerate() {
    let p = plano((-3, 3), y, ancho: 4, alto: 3.4, origen: (6 * i, 0))
    marco(p, xs: (-2, 0, 2), ys: marcas, nombres: ($x$, nombre))
    for (e, trazo) in anchos { traza(p, x => f(x, e), -3, 3, trazo: trazo, n: 400) }
  }
  for (i, (e, trazo)) in anchos.enumerate() {
    let x = 4.8 + 2.6 * i
    line((x, -1.1), (x + 0.6, -1.1), stroke: trazo)
    rotulo((x + 0.6, -1.1), $epsilon = #str(e)$, ancla: "west")
  }
})
