#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Measured ionization energies in silicon, in meV (Ibach and Lüth, tables
// 12.5 and 12.6), and the 30 meV of the hydrogen model.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let ey = 0.02
  let (ancho, alto) = (9.6, 6.4)
  let nivel(x, y, nombre, color, lado) = {
    line((x - 0.5, y), (x + 0.5, y), stroke: 1.6pt + color)
    content((x, y + lado * 0.15), text(fill: color)[#nombre], anchor: if lado > 0 { "south" } else { "north" })
  }
  rect((0, alto), (ancho, alto + 0.7), fill: tenue.transparentize(75%), stroke: none)
  rect((0, -0.7), (ancho, 0), fill: acento.transparentize(75%), stroke: none)
  line((0, alto), (ancho, alto), stroke: 1.2pt + tinta)
  line((0, 0), (ancho, 0), stroke: 1.2pt + tinta)
  content((ancho / 2, alto + 0.35), [banda de conducción])
  content((ancho / 2, -0.35), [banda de valencia])
  for (i, d) in (("P", 45), ("As", 54), ("Sb", 43)).enumerate() {
    nivel(1.6 + 3.2 * i, alto - d.at(1) * ey, [#d.at(0), #d.at(1) meV], calido, -1)
  }
  for (i, a) in (("B", 45), ("Al", 67), ("Ga", 74), ("In", 153)).enumerate() {
    nivel(1.2 + 2.4 * i, a.at(1) * ey, [#a.at(0), #a.at(1) meV], acento, 1)
  }
  for y in (alto - 30 * ey, 30 * ey) {
    line((0, y), (ancho, y), stroke: (paint: tenue, thickness: 0.9pt, dash: "dashed"))
  }
  content((ancho + 0.15, alto - 30 * ey), text(fill: tenue)[30 meV], anchor: "west")
  content((ancho + 0.15, 30 * ey), text(fill: tenue)[30 meV], anchor: "west")
})
