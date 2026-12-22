#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Bands and density of states of aluminium. Dashed: free electrons.
// The CSV files are computed with bands_sim.py and dos_sim.py of github.com/caefisica/animations.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (abajo, arriba) = (0, 16)
  let (ex, ey) = (1.6, 0.36)
  let numeros(archivo) = csv(archivo).map(fila => fila.map(float))
  let bandas = numeros("al-bandas.csv")
  let estados = numeros("al-estados.csv")
  let marcas = ((0, "L"), (0.866, "Γ"), (1.866, "X"), (2.366, "W"), (2.7196, "K"), (3.7802, "Γ"))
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

  for (x, nombre) in marcas {
    line((x * ex, 0), (x * ex, y(arriba)), stroke: 0.6pt + tenue)
    content((x * ex, -0.12), nombre, anchor: "north")
  }
  for n in range(1, bandas.first().len()) {
    tramos(bandas.map(fila => (fila.at(0) * ex, fila.at(n))), 1.2pt + acento)
  }
  rect((0, 0), (fin, y(arriba)), stroke: 0.8pt + tinta)
  for e in (0, 5, 10, 15) {
    line((0, y(e)), (-0.1, y(e)), stroke: 0.8pt + tinta)
    content((-0.18, y(e)), if e < 0 [−#calc.abs(e)] else [#e], anchor: "east")
  }
  content((-0.7, y(arriba) + 0.25), [$E$ (eV)], anchor: "south-west")

  let (origen, eg) = (fin + 0.35, 3.4)
  tramos(estados.map(((e, g)) => (origen + g * eg, e)), 1.2pt + acento)
  line((origen, 0), (origen, y(arriba)), stroke: 0.8pt + tinta)
  line((origen, 0), (origen + 2.1, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((origen + 1.05, -0.12), $g(E)$, anchor: "north")
  // Free electrons: g = 1.5 * 3 / E0 * sqrt(E / E0), with E0 = 11.65 eV.
  let libre = range(81).map(i => {
    let e = i / 5
    (origen + 4.5 / 11.65 * calc.sqrt(e / 11.65) * eg, y(e))
  })
  line(..libre, stroke: (paint: tenue, thickness: 0.9pt, dash: "dashed"))
  line((0, y(11.62)), (origen + 2.1, y(11.62)), stroke: (paint: calido, thickness: 1pt, dash: "dashed"))
  content((origen + 2.15, y(11.62)), text(fill: calido)[$E_F$], anchor: "west")
})
