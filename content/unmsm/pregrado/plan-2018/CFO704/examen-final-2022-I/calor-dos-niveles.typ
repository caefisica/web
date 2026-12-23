#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 4), (0, 0.5), ancho: 7.5, alto: 4.4)
  marco(p, xs: (0, 1, 2, 3, 4), ys: (0, 0.1, 0.2, 0.3, 0.4, 0.5), nombres: ($k_B T \/ epsilon$, $c \/ k_B$))
  traza(p, t => calc.exp(1 / t) / calc.pow(t * (calc.exp(1 / t) + 1), 2), 0.02, 4, n: 240)
})
