#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-0.6, 6.6), (0, 0.42), ancho: 8.5, alto: 4.6)
  marco(p, xs: range(7), ys: (0, 0.1, 0.2, 0.3, 0.4), nombres: ($n$, $P(n)$))
  let barra(x, y, color) = rect(en(p, x - 0.16, 0), en(p, x + 0.16, y), fill: color.transparentize(45%), stroke: color + 0.8pt)
  for n in range(7) {
    barra(n - 0.18, calc.binom(6, n) * calc.pow(1 / 6, n) * calc.pow(5 / 6, 6 - n), acento)
    barra(n + 0.18, calc.exp(-1) / calc.fact(n), calido)
  }
  for (y, color, nombre) in ((0.36, acento, [binomial, $N = 6$, $p = 1 \/ 6$]), (0.32, calido, [Poisson, $a = 1$])) {
    rect(en(p, 2.7, y - 0.01), en(p, 3, y + 0.01), fill: color.transparentize(45%), stroke: color + 0.8pt)
    rotulo(en(p, 3, y), nombre, ancla: "west")
  }
})
