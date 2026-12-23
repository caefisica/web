#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let h = (270, 318, 360, 390, 405, 414, 420, 423, 420, 405, 375).map(v => v / 200)
  // The lower side of the wing curves up as the upper one does.
  let abajo = h.map(v => 0.55 * (v - h.first()))
  let x(i) = 0.95 * i
  let a = abajo.enumerate().map(((i, y)) => (x(i), y))
  let b = h.enumerate().map(((i, v)) => (x(i), abajo.at(i) + v))
  line(..a, ..b.rev(), close: true, fill: relleno, stroke: borde)
  for i in range(1, 10) { line(a.at(i), b.at(i), stroke: guia) }
  for (i, v) in (270, 318, 360, 390, 405, 414, 420, 423, 420, 405, 375).enumerate() {
    rotulo(b.at(i), text(size: 0.8em, str(v)), ancla: "south", sep: 0.08)
  }
  line((0, -0.1), (0, -0.55), stroke: eje)
  line((x(1), 0), (x(1), -0.55), stroke: eje)
  cota((0, -0.4), (x(1), -0.4), text(size: 0.8em)[150], ancla: "north")
  rotulo((x(10), -0.4), text(size: 0.85em)[medidas en mm], ancla: "east", sep: 0)
})
