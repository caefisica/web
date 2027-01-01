#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The infinite well of width L, with the first three states each drawn at the
// height of its energy. The levels grow as n², the waves are sin(n π x / L).
#let ancho = 4
#let nivel(n) = 0.42 * n * n
#let amplitud = 0.34
#let tope = 4.4

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // The walls and the floor of the well.
  line((0, 0), (0, tope), stroke: 1.4pt + tinta)
  line((ancho, 0), (ancho, tope), stroke: 1.4pt + tinta)
  line((0, 0), (ancho, 0), stroke: 0.8pt + tinta)

  for n in (1, 2, 3) {
    let altura = nivel(n)

    // The energy level, dashed across the box.
    line((0.06, altura), (ancho - 0.06, altura), stroke: (paint: tenue, thickness: 0.7pt, dash: "dashed"))
    content((ancho + 0.45, altura), text(fill: tenue)[$E_#n$])

    // The wavefunction sin(n π x / L) sitting on its level.
    let puntos = ()
    for i in range(0, 121) {
      let x = ancho * i / 120
      puntos.push((x, altura + amplitud * calc.sin(n * 180deg * i / 120)))
    }
    line(..puntos, stroke: 1.2pt + acento)
  }

  content((-0.14, -0.32), text(fill: tinta)[$0$])
  content((ancho + 0.1, -0.32), text(fill: tinta)[$L$])
})
