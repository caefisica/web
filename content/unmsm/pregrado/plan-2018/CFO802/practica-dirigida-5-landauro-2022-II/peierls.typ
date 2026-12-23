#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-1, 1), (-1.8, 1.8), ancho: 7, alto: 4.8)
  let energia(k) = calc.sqrt(0.25 + 2 * calc.pow(calc.cos(calc.pi * k / 2), 2))
  marco(p, xs: ((-1, $-pi \/ 2a$), (1, $pi \/ 2a$)), ys: (-1.5, -0.5, 0.5, 1.5), nombres: ($k$, $E \/ beta_1$))
  traza(p, energia, -1, 1, trazo: segundo)
  traza(p, k => -energia(k), -1, 1)
})
