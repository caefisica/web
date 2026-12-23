#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for i in range(3) {
    let (y, c) = (3.2 - 1.6 * i, 1.6 + 2.2 * i)
    line((0, y), (8.4, y), stroke: guia)
    line(..puntos(x => (x, y + 0.95 * calc.exp(-calc.pow((x - c) / 0.5, 2))), 0, 8.4, n: 200), stroke: objeto)
    rotulo((0, y), ($t = 0$, $t = Delta t$, $t = 2 Delta t$).at(i), ancla: "east")
  }
  flecha((1.6, -0.5), (3.8, -0.5), color: calido)
  rotulo((3.8, -0.5), $v Delta t$, ancla: "west")
  line((1.6, 3.2), (1.6, -0.5), stroke: guia)
  line((3.8, 1.6), (3.8, -0.5), stroke: guia)
})
