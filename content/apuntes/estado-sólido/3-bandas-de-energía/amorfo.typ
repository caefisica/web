#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Model density of states next to a gap, on a log scale. The crystal has
// parabolic edges; the amorphous solid keeps them above a joining energy and
// falls off as exp(-E / 0.05 eV) into the gap. Energies in eV.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (gap, cola, lo, hi) = (1.6, 0.05, -0.75, 2.35)
  let (ex, ey) = (3.4, 0.85)
  // The slope of ln sqrt(E) equals 1 / cola at this energy above the edge.
  let union = cola / 2
  let g(e) = calc.sqrt(e)
  let y(v) = (calc.log(v) + 5) * ey
  let cristal(signo, borde, largo) = range(0, 81).map(i => {
    let e = 0.0004 + largo * calc.pow(i / 80, 2)
    ((borde + signo * e) * ex, y(g(e)))
  })
  let amorfo(signo, borde, largo) = {
    let caida = cola * calc.ln(g(union) / 1e-5)
    (((borde + signo * (union - caida)) * ex, 0),) + range(0, 61).map(i => {
      let e = union + (largo - union) * i / 60
      ((borde + signo * e) * ex, y(g(e)))
    })
  }
  rect((0, 0), (gap * ex, 5.1 * ey), fill: tenue.transparentize(90%), stroke: none)
  line((lo * ex, 0), (hi * ex + 0.3, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((hi * ex + 0.4, 0), $E$, anchor: "west")
  line((lo * ex, 0), (lo * ex, 5.4 * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((lo * ex + 0.15, 5.5 * ey), [$log g(E)$], anchor: "west")
  for (signo, borde) in ((-1, 0), (1, gap)) {
    let c = cristal(signo, borde, 0.7)
    line((borde * ex, 0), (borde * ex, c.first().at(1)), ..c, stroke: (paint: tenue, thickness: 1.3pt, dash: "dashed"))
    line(..amorfo(signo, borde, 0.7), stroke: 1.5pt + acento)
  }
  content((-0.37 * ex, 2.4 * ey), align(center)[estados\ extendidos])
  content((1.98 * ex, 2.4 * ey), align(center)[estados\ extendidos])
  content((0.8 * ex, 3.4 * ey), align(center, text(fill: acento)[estados\ localizados]))
  line((0.62 * ex, 2.7 * ey), (0.32 * ex, 1.6 * ey), stroke: 0.7pt + acento, mark: (end: "stealth", fill: acento, scale: 0.7))
  line((0.98 * ex, 2.7 * ey), (1.28 * ex, 1.6 * ey), stroke: 0.7pt + acento, mark: (end: "stealth", fill: acento, scale: 0.7))
  content((0, -0.15), $E_v$, anchor: "north")
  content((gap * ex, -0.15), $E_c$, anchor: "north")
})
