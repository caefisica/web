#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for (x, n) in ((0, [a)]), (4.4, [b)])) {
    circle((x, 0), radius: 1, fill: relleno, stroke: borde)
    flecha((x, 0), polar(1, 45deg, desde: (x, 0)), nombre: $R$, en: 0.5, ancla: "south-east", sep: 0.05)
    content((x - 1.3, -0.95), n)
  }
  rotulo(polar(1, 135deg), $V_0$, ancla: "south-east", sep: 0.08)
  cable((5.4, 0), (6.1, 0), (6.1, -0.35))
  tierra((6.1, -0.35))
  rotulo((6.1, -0.85), [tierra], ancla: "north")
})
