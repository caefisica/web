#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let ion(p, negativo, signo) = {
    circle(p, radius: if negativo { 0.36 } else { 0.2 }, fill: (if negativo { acento } else { calido }).transparentize(60%), stroke: borde)
    if signo != none { content(p, signo) }
  }
  for i in range(-4, 7) { ion((i, 0), calc.even(i), if i == 0 { $-$ } else if i == 1 { $+$ }) }
  for x in (-1, 1) { line((x, -0.3), (x, -0.9), stroke: guia) }
  cota((-1, -0.75), (1, -0.75), $a$, ancla: "north")
})
