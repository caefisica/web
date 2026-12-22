#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Regular polygons of side 1 around a point: as many as fit without overlap.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let poligonos(x, n, nombre) = {
    let interior = 180deg - 360deg / n
    let cabe = calc.floor(360deg / interior + 0.001)
    for k in range(cabe) {
      let puntos = ((x, 0),)
      let rumbo = 90deg + k * interior
      for _ in range(n - 1) {
        let (a, b) = puntos.last()
        puntos.push((a + 0.95 * calc.cos(rumbo), b + 0.95 * calc.sin(rumbo)))
        rumbo += 360deg / n
      }
      line(..puntos, close: true, stroke: 1pt + acento, fill: acento.transparentize(82%))
    }
    let sobra = 360deg - cabe * interior
    if sobra > 1deg {
      let (a, b) = (90deg - sobra, 90deg)
      line((x, 0), (x + 1.5 * calc.cos(a), 1.5 * calc.sin(a)), stroke: (paint: calido, dash: "dashed"))
      line((x, 0), (x, 1.5), stroke: (paint: calido, dash: "dashed"))
      content((x + 1.75 * calc.cos(90deg - sobra / 2), 1.75 * calc.sin(90deg - sobra / 2)), text(fill: calido)[36°])
    }
    circle((x, 0), radius: 0.07, fill: tinta, stroke: none)
    content((x, -2.15), nombre)
  }
  poligonos(0, 3, [orden 3])
  poligonos(2.9, 4, [orden 4])
  poligonos(6.1, 5, [orden 5])
  poligonos(9.7, 6, [orden 6])
})
