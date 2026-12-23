#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-1, 1), (0, 85), ancho: 7, alto: 5.8)
  let f(x) = calc.cos(x) + 3 * calc.sin(x) / x
  let k(x) = calc.acos(calc.clamp(f(x), -1, 1)) / 180deg
  for (a, b) in ((9.87, 18.916), (39.478, 50.187)) { rect(en(p, -1, a), en(p, 1, b), fill: tenue.transparentize(70%), stroke: none) }
  marco(p, xs: ((-1, $-pi \/ a$), (0, $0$), (1, $pi \/ a$)), ys: (0, 20, 40, 60, 80), nombres: ($k$, $E med (planck^2 \/ 2 m a^2)$))
  for (a, b) in ((1.9765, 3.14159), (4.3493, 6.28318), (7.0843, 9.21)) {
    for s in (-1, 1) { line(..puntos(x => en(p, s * k(x), x * x), a, b, n: 400), stroke: objeto) }
  }
  rotulo(en(p, 0.05, 14.4), [banda prohibida], ancla: "west", sep: 0)
  rotulo(en(p, 0.05, 44.8), [banda prohibida], ancla: "west", sep: 0)
})
