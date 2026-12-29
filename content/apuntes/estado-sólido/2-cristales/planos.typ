#import "/assets/typst/figura.typ": *
#show: figura

// Four planes of a cubic cell. Each one is the polygon it cuts from the cube.
#let lado = 2.1
#let en-cubo(x, y, z) = (lado * (y - 0.42 * x), lado * (z - 0.34 * x))

#let cubo(origen) = {
  let arista(a, b, trazo) = cetz.draw.line(suma(origen, en-cubo(..a)), suma(origen, en-cubo(..b)), stroke: trazo)
  let oculta = (paint: tenue, thickness: 0.6pt, dash: "dashed")

  for fin in ((1, 0, 0), (0, 1, 0), (0, 0, 1)) { arista((0, 0, 0), fin, oculta) }
  for (a, b) in (
    ((1, 0, 0), (1, 1, 0)), ((1, 0, 0), (1, 0, 1)), ((0, 1, 0), (1, 1, 0)),
    ((0, 1, 0), (0, 1, 1)), ((0, 0, 1), (1, 0, 1)), ((0, 0, 1), (0, 1, 1)),
    ((1, 1, 0), (1, 1, 1)), ((1, 0, 1), (1, 1, 1)), ((0, 1, 1), (1, 1, 1)),
  ) { arista(a, b, 0.9pt + tinta) }
}

#let planos = (
  ($(100)$, ((1, 0, 0), (1, 1, 0), (1, 1, 1), (1, 0, 1))),
  ($(200)$, ((0.5, 0, 0), (0.5, 1, 0), (0.5, 1, 1), (0.5, 0, 1))),
  ($(110)$, ((1, 0, 0), (0, 1, 0), (0, 1, 1), (1, 0, 1))),
  ($(111)$, ((1, 0, 0), (0, 1, 0), (0, 0, 1))),
)

#lienzo({
  for (i, (indices, esquinas)) in planos.enumerate() {
    let origen = (3.6 * i, 0)
    cetz.draw.line(
      ..esquinas.map(v => suma(origen, en-cubo(..v))),
      close: true, fill: acento.transparentize(70%), stroke: 1.1pt + acento,
    )
    cubo(origen)
    rotulo(suma(origen, (0.6, -0.95)), indices, ancla: "north")
  }
})
