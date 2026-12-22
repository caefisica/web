#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Bands and density of states of silicon, from the top of the valence band.
// The CSV files are computed with bands_sim.py and dos_sim.py of github.com/caefisica/animations.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (abajo, arriba) = (-13, 5)
  let (ex, ey) = (1.75, 0.33)
  let numeros(archivo) = csv(archivo).map(fila => fila.map(float))
  let bandas = numeros("si-bandas.csv")
  let estados = numeros("si-estados.csv")
  let marcas = ((0, "L"), (0.866, "Γ"), (1.866, "X"), (2.2196, "U,K"), (3.2802, "Γ"))
  let fin = marcas.last().at(0) * ex
  let y(e) = (e - abajo) * ey
  let dentro(e) = e >= abajo and e <= arriba
  // Draws the runs of points that fall inside the frame.
  let tramos(puntos, trazo) = {
    let tramo = ()
    for (x, e) in puntos {
      if dentro(e) { tramo.push((x, y(e))) } else {
        if tramo.len() > 1 { line(..tramo, stroke: trazo) }
        tramo = ()
      }
    }
    if tramo.len() > 1 { line(..tramo, stroke: trazo) }
  }
  rect((0, y(0)), (fin + 2.4, y(0.82)), fill: calido.transparentize(80%), stroke: none)
  for (x, nombre) in marcas {
    line((x * ex, 0), (x * ex, y(arriba)), stroke: 0.6pt + tenue)
    content((x * ex, -0.12), nombre, anchor: "north")
  }
  for n in range(1, bandas.first().len()) {
    tramos(bandas.map(fila => (fila.at(0) * ex, fila.at(n))), 1.2pt + acento)
  }
  rect((0, 0), (fin, y(arriba)), stroke: 0.8pt + tinta)
  for e in (-10, -5, 0, 5) {
    line((0, y(e)), (-0.1, y(e)), stroke: 0.8pt + tinta)
    content((-0.18, y(e)), if e < 0 [−#calc.abs(e)] else [#e], anchor: "east")
  }
  content((-0.7, y(arriba) + 0.25), [$E$ (eV)], anchor: "south-west")

  let (origen, eg) = (fin + 0.35, 1.0)
  tramos(estados.map(((e, g)) => (origen + g * eg, e)), 1.2pt + acento)
  line((origen, 0), (origen, y(arriba)), stroke: 0.8pt + tinta)
  line((origen, 0), (origen + 2.1, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((origen + 1.05, -0.12), $g(E)$, anchor: "north")
  content((origen + 2.15, y(0.41)), text(fill: calido)[$E_g$], anchor: "west")
})
