#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let energia(r) = calc.exp(1 / r) / r - calc.pow(r, -6)
  let p = plano((0.07, 0.2), (-1.4, 1.4), ancho: 5, alto: 4)
  marco(p, xs: (0.08, 0.12, 0.16, 0.2), ys: (-1, -0.5, 0, 0.5, 1), nombres: ($R \/ rho$, $U \/ g med (times 10^6)$))
  traza(p, r => energia(r) / 1000000, 0.0755, 0.2, n: 400)
  let q = plano((0.5, 5), (-2, 2), ancho: 5, alto: 4, origen: (7.4, 0))
  marco(q, xs: (1, 2, 3, 4, 5), ys: (-2, -1, 0, 1, 2), nombres: ($R \/ rho$, $U \/ g$))
  traza(q, energia, 0.7, 5, n: 400)
})
