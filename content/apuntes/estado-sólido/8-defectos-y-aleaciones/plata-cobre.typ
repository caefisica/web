#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Ag/Cu phase diagram of a solid and a liquid whose mixing energies have two
// constants each, fitted to the eutectic: 779 °C and 13.5, 39.9 and 95.1 % Cu.
// The CSV holds the two concentrations in equilibrium at each temperature.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let filas = csv("plata-cobre.csv", row-type: dictionary)
  let (ancho, alto) = (8, 6)
  let (tmin, tmax) = (200, 1150)
  let p(x, t) = (x * ancho, (t - tmin) / (tmax - tmin) * alto)
  let curva(nombre, columna) = filas.filter(f => f.frontera == nombre).map(f => p(float(f.at(columna)), float(f.t)))

  for t in (200, 400, 600, 800, 1000) {
    line(p(0, t), p(1, t), stroke: 0.4pt + tenue.transparentize(60%))
    content(p(0, t), text(fill: tenue)[#t], anchor: "east", padding: 0.15)
  }
  for x in (0, 20, 40, 60, 80, 100) {
    content(p(x / 100, tmin), text(fill: tenue)[#x], anchor: "north", padding: 0.15)
  }
  content((ancho / 2, -0.8), [cobre (% de los átomos)], anchor: "north")
  content((-1.35, alto / 2), angle: 90deg, [temperatura (°C)])

  line(..curva("hueco", "x1"), ..curva("hueco", "x2").rev(), close: true, fill: acento.transparentize(88%), stroke: none)
  for lado in ("alfa", "beta") {
    line(..curva(lado, "x1"), stroke: 1.5pt + acento)
    line(..curva(lado, "x2"), stroke: 1.5pt + calido)
  }
  line(..curva("hueco", "x1"), stroke: 1.5pt + acento)
  line(..curva("hueco", "x2"), stroke: 1.5pt + acento)
  line(p(0.135, 779), p(0.951, 779), stroke: 1.5pt + tinta)
  circle(p(0.399, 779), radius: 0.09, fill: tinta, stroke: none)
  content(p(0.399, 779), [eutéctico], anchor: "north", padding: 0.18)

  content(p(0.42, 1030), [líquido])
  content(p(0.045, 800), $alpha$)
  content(p(0.977, 830), $beta$)
  content(p(0.5, 480), $alpha + beta$)
})
