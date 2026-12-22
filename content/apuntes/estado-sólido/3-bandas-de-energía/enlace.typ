#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The s band of a simple cubic lattice with nearest neighbours, in units of B
// from its centre, along the edges of the Brillouin zone.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let vertices = (("Γ", (0, 0, 0)), ("X", (1, 0, 0)), ("M", (1, 1, 0)), ("R", (1, 1, 1)), ("Γ", (0, 0, 0)))
  let largo = (1, 1, 1, calc.sqrt(3))
  let (ex, ey) = (1.5, 0.27)
  let energia(k) = -2 * k.map(c => calc.cos(c * 180deg)).sum()
  let puntos = ()
  let x = 0
  let marcas = ((0, "Γ"),)
  for (i, l) in largo.enumerate() {
    let (a, b) = (vertices.at(i).at(1), vertices.at(i + 1).at(1))
    for j in range(31) {
      let t = j / 30
      let k = a.zip(b).map(((u, v)) => u + (v - u) * t)
      puntos.push(((x + l * t) * ex, energia(k) * ey))
    }
    x += l
    marcas.push((x, vertices.at(i + 1).at(0)))
  }
  let fin = x * ex
  for (x, nombre) in marcas {
    line((x * ex, -7 * ey), (x * ex, 7 * ey), stroke: 0.6pt + tenue)
    content((x * ex, -7 * ey - 0.12), nombre, anchor: "north")
  }
  line((0, 0), (fin, 0), stroke: (paint: tenue, thickness: 0.9pt, dash: "dashed"))
  line((0, -7 * ey), (fin, -7 * ey), stroke: 0.8pt + tinta)
  line(..puntos, stroke: 1.4pt + acento)
  content((-0.15, 0), $E_i - A$, anchor: "east")
  let f = fin + 0.25
  line((f, -6 * ey), (f, 6 * ey), stroke: 0.9pt + calido, mark: (start: "stealth", end: "stealth", fill: calido, scale: 0.6))
  content((f + 0.1, 0), text(fill: calido)[$12B$], anchor: "west")
})
