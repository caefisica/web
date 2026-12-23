#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  line((-0.5, 0), (6.5, 0), stroke: eje)
  for i in range(4) {
    let mas = calc.even(i)
    line((2 * i, -0.6), (2 * i, -1.1), stroke: guia)
    punto((2 * i, 0), radio: 0.14, color: if mas { calido } else { acento })
    rotulo((2 * i, 0), [#(i + 1)], ancla: "south", sep: 0.22)
    rotulo((2 * i, 0), if mas { $q$ } else { $-q$ }, ancla: "north", sep: 0.22)
    if i < 3 { cota((2 * i, -0.95), (2 * i + 2, -0.95), $d$, ancla: "north") }
  }
})
