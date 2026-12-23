#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for i in range(3) { for j in range(4) { flecha((2.6 * i, 1.1 * j), (2.6 * i + 2, 1.1 * j), color: acento, grosor: 1.4pt) } }
  rotulo((7.5, 1.65), $arrow(A)$, ancla: "west", sep: 0.2)
})
