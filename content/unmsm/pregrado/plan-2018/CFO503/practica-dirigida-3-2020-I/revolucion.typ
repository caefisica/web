#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (y1, y2) = (1, 3.9)
  let x(y) = 1 + 1.35 * calc.pow((y - y1) / (y2 - y1), 1.7)
  let franja(y) = (x(y), y)
  let e = 0.24
  anillo((0, y1), x(y1), e * x(y1), oculta: true)
  let (a, b) = (2.35, 2.6)
  let borde-de(y, s, t) = puntos(u => (x(y) * calc.cos(u), y + e * x(y) * calc.sin(u)), s, t)
  line(..borde-de(a, 180deg, 360deg), ..borde-de(b, 360deg, 180deg), close: true, fill: calido.transparentize(65%), stroke: calido + 0.6pt)
  line(..puntos(y => (-x(y), y), y1, y2), stroke: borde)
  line(..puntos(franja, y1, y2), stroke: objeto)
  anillo((0, y2), x(y2), e * x(y2))
  line((0, b), (x(b), b), stroke: guia)
  rotulo((x(b) / 2, b), $x$, ancla: "south")
  rotulo((x(b), 2.45), $dif s$, ancla: "west", sep: 0.2)
  ejes((0, 3.4), (0, 5.2))
  flecha((0, 0), (-1.3, -1), nombre: $z$, ancla: "north-east", sep: 0.02)
  punto(franja(y1), nombre: $(x_1, y_1)$, color: acento)
  punto(franja(y2), nombre: $(x_2, y_2)$, color: acento)
})
