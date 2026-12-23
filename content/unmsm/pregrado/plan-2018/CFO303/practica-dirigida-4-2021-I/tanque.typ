#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let a = 30deg
  let (y, w) = (0.6, 0.14)
  let v = (2.8, y)
  let q(s, n) = suma(polar(s, a, desde: v), polar(n, a + 90deg))
  line((0, y), (7, y), stroke: guia)
  rect((0, 0), (2.8, 3.6), fill: agua, stroke: none)
  line(q(0, w), q(2.8, w), q(2.8, -w), q(0, -w), close: true, fill: agua, stroke: none)
  line((0, 3.6), (2.8, 3.6), stroke: acento + 0.9pt)
  line((0, 4.3), (0, 0), (2.8, 0), (2.8, y - 0.16), q(2.8, -w), stroke: borde)
  line((2.8, 4.3), (2.8, y + 0.16), q(2.8, w), stroke: borde)
  circle(q(0.45, 0), radius: 0.22, fill: calido, stroke: none)
  rotulo((2.95, y), text(size: 0.85em)[válvula], ancla: "north-west", sep: 0.06)
  rotulo(q(1.8, -w), $L$, ancla: "north-west", sep: 0.05)
  rotulo(q(2.8, 0), $B$, ancla: "south-west", sep: 0.08)
  rotulo((1.4, 3.6), $A$, ancla: "south")
  angulo(v, 0deg, a, radio: 3.3, nombre: $theta$)
  cota((-0.4, y), (-0.4, 3.6), $h$, ancla: "east")
})
