#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let escala = 2.1
  let altura = calc.sqrt(3) / 2
  let red(i, j) = (escala * (i + 0.5 * calc.rem(j, 2)), escala * altura * j)

  let esquinas = (red(0, 0), red(1, 0), red(1, 2), red(0, 2))
  line(..esquinas, close: true, fill: relleno, stroke: objeto)

  let centro = red(2, 1)
  let radio = escala / calc.sqrt(3)
  let vertices = range(6).map(i => suma(centro, polar(radio, 30deg + 60deg * i)))
  line(..vertices, close: true, fill: relleno, stroke: objeto)

  for i in range(4) { for j in range(3) { punto(red(i, j)) } }

  flecha(red(0, 0), red(1, 0), nombre: $arrow(a)$, ancla: "north", color: calido, grosor: 1.4pt)
  flecha(red(0, 0), red(0, 2), nombre: $arrow(b)$, ancla: "south", color: calido, grosor: 1.4pt)
})
