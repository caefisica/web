#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (r, g) = (1.35, 1.4)
  let k = calc.pow(r, 1 / (g - 1))
  let p = plano((0, 4.8), (0, 1.6), ancho: 8, alto: 5)
  marco(p, nombres: ($V$, $P$))
  let tramo(f, a, b) = recorrido(puntos(v => en(p, v, f(v)), a, b))
  tramo(v => r / v, 1, 2)
  tramo(v => r / 2 * calc.pow(2 / v, g), 2, 2 * k)
  tramo(v => 1 / v, 2 * k, k)
  tramo(v => r * calc.pow(1 / v, g), k, 1)
  for (v, q, n, a) in ((1, r, $1$, "south-east"), (2, r / 2, $2$, "south-west"), (2 * k, 1 / (2 * k), $3$, "south-west"), (k, 1 / k, $4$, "north-east")) {
    punto(en(p, v, q), nombre: n, ancla: a, sep: 0)
  }
  rotulo(en(p, 1.5, r / 1.5), $T_1$, ancla: "south-west", sep: 0.2)
  rotulo(en(p, 2.9, 1 / 2.9), $T_2$, ancla: "north-east", sep: 0.15)
})
