#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let e = 0.52
  let p(x, y) = (e * x, e * y)
  line(..((2.1875, 1.25), (0.3125, 2.5), (-0.3125, 2.5), (-2.1875, -1.25), (-0.3125, -2.5), (0.3125, -2.5)).map(q => p(..q)), close: true, fill: relleno, stroke: objeto)
  for i in range(-2, 3) {
    for j in range(-3, 4) {
      let (x, y) = (2.5 * i, 5 * j - 1.25 * i)
      if calc.abs(y) < 7 { punto(p(x, y)) }
    }
  }
  flecha((0, 0), p(2.5, -1.25), nombre: $arrow(b)_1$, ancla: "north", color: calido, grosor: 1.4pt)
  flecha((0, 0), p(0, 5), nombre: $arrow(b)_2$, ancla: "west", color: calido, grosor: 1.4pt)
})
