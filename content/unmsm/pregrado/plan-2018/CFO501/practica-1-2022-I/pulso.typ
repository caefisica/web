#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-0.85, 0.85), (0, 5.4), ancho: 7.5, alto: 3.6)
  marco(p, xs: (-0.8, -0.6, -0.4, -0.2, 0, 0.2, 0.4, 0.6, 0.8), ys: (0, 1, 2, 3, 4, 5), nombres: ($x thick ("m")$, $psi (x, 0)$))
  traza(p, x => 5 * calc.exp(-25 * x * x), -0.8, 0.8, n: 160)
})
