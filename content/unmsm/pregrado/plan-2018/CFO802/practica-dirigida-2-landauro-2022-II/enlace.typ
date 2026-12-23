#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let b = 2.5
  let s = (1 + b) * calc.exp(-b)
  let orbital(x, c) = calc.exp(-calc.abs(x - c))
  let suelta(x) = (calc.pow(orbital(x, b / 2), 2) + calc.pow(orbital(x, -b / 2), 2)) / 2
  let densidad(signo) = x => calc.pow(orbital(x, b / 2) + signo * orbital(x, -b / 2), 2) / (2 * (1 + signo * s))
  let xs = (-4, (-1.25, $-1","25$), 0, (1.25, $1","25$), 4)
  let p = plano((-5, 5), (0, 0.65), ancho: 8, alto: 3.4, origen: (0, 4.9))
  let q = plano((-5, 5), (-0.1, 0.1), ancho: 8, alto: 3.4)
  marco(p, xs: xs, ys: (0.2, 0.4, 0.6), nombres: ($x \/ a$, $a |phi.alt^((plus.minus))|^2$))
  marco(q, xs: xs, ys: (-0.1, -0.05, 0.05), nombres: ($x \/ a$, $a thin delta n^((plus.minus))$))
  for (signo, trazo) in ((1, objeto), (-1, segundo)) {
    traza(p, densidad(signo), -5, 5, trazo: trazo, n: 400)
    traza(q, x => densidad(signo)(x) - suelta(x), -5, 5, trazo: trazo, n: 400)
  }
  for (i, (n, trazo)) in (([enlace ($+$)], objeto), ([antienlace ($-$)], segundo)).enumerate() {
    line(en(p, 2.6, 0.55 - 0.1 * i), en(p, 3.2, 0.55 - 0.1 * i), stroke: trazo)
    rotulo(en(p, 3.2, 0.55 - 0.1 * i), n, ancla: "west")
  }
})
