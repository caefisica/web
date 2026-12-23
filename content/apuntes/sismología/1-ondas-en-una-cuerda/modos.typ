#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for i in range(3) {
    let (n, y) = (i + 1, 3.6 - 1.8 * i)
    let forma(s) = puntos(x => (x, y + s * 0.62 * calc.sin(n * 180deg * x / 7)), 0, 7, n: 120)
    line(..forma(-1), stroke: guia)
    line(..forma(1), stroke: objeto)
    for j in range(n + 1) { punto((7 * j / n, y), radio: 0.07) }
    rotulo((-0.2, y), $n = #n$, ancla: "east")
  }
  cota((0, -0.95), (7, -0.95), $L$, ancla: "north")
})
