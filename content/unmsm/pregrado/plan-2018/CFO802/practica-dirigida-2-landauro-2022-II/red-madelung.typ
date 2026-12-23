#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let nombres = ("0,0": $i$, "1,0": $+$, "1,1": $-$)
  for i in range(-2, 3) {
    for j in range(-2, 3) {
      let negativo = calc.even(i + j)
      circle((i, j), radius: if negativo { 0.36 } else { 0.2 }, fill: (if negativo { acento } else { calido }).transparentize(60%), stroke: borde)
      let nombre = nombres.at(str(i) + "," + str(j), default: none)
      if nombre != none { content((i, j), nombre) }
    }
  }
  for x in (0, 2) { line((x, -2.42), (x, -2.85), stroke: guia) }
  cota((0, -2.7), (2, -2.7), $a$, ancla: "north")
})
