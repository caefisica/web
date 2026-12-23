#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let espiras(x) = {
    line(..puntos(t => (x + 0.9 + 1.8 * t / 2880deg - 0.16 * calc.sin(t), 2.4 + 0.6 * calc.cos(t)), 0deg, 2880deg, n: 320), stroke: objeto)
  }
  for (x, n) in ((0, [1]), (4.6, [2])) {
    espiras(x)
    content((x + 1.8, 3.4), n)
    cable((x + 0.9, 3), (x, 3))
    cable((x + 2.7, 3), (x + 3.6, 3), (x + 3.6, 0))
  }
  interruptor((0, 1.4), (0, 3))
  pila((0, 0), (0, 1.4))
  cable((0, 0), (3.6, 0))
  cable((4.6, 3), (4.6, 0))
  medidor((4.6, 0), (8.2, 0), [A])
})
