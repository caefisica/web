#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Energy of an electron at a metal surface: the well, the image potential and
// the same with a field of 1 V/nm. Energies in eV above the Fermi level, x in
// nm. The work function is 4.5 eV and the well is cut short.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (w, imagen) = (4.5, 0.36)
  let (ex, ey) = (2.4, 0.9)
  let fondo-pozo = -1.6
  let inicio = imagen / (w + 0)
  let curva(campo) = range(0, 121).map(i => {
    let x = inicio + (3 - inicio) * calc.pow(i / 120, 2)
    (x * ex, (w - imagen / x - campo * x) * ey)
  })
  rect((-2.6, fondo-pozo * ey), (0, 0), fill: acento.transparentize(80%), stroke: none)
  line((-2.6, 0), (0, 0), stroke: 1.2pt + acento)
  content((-2.7, 0), $E_F$, anchor: "east")
  line((0, fondo-pozo * ey), (0, 0), (inicio * ex, 0), stroke: 1.4pt + tinta)
  line((-0.3, w * ey), (3.1 * ex, w * ey), stroke: (paint: tenue, thickness: 0.8pt, dash: "dashed"))
  content((3.1 * ex + 0.1, w * ey), text(fill: tenue)[vacío], anchor: "west")
  line(..curva(0), stroke: 1.5pt + tinta)
  line(..curva(1), stroke: 1.5pt + calido)
  let cima = w - 1.2
  line((-1.3, 0), (-1.3, w * ey), stroke: 0.8pt + tinta, mark: (start: "stealth", end: "stealth", fill: tinta))
  line((-1.7, w * ey), (-0.3, w * ey), stroke: (paint: tenue, thickness: 0.8pt, dash: "dashed"))
  content((-1.45, w * ey / 2), $W$, anchor: "east")
  line((0.6 * ex, cima * ey), (0.6 * ex, w * ey), stroke: 0.8pt + calido, mark: (start: "stealth", end: "stealth", fill: calido, scale: 0.6))
  content((0.6 * ex, w * ey + 0.1), text(fill: calido)[$Delta W$], anchor: "south")
  content((2.5 * ex, 4.2 * ey), [sin campo], anchor: "north")
  content((2.5 * ex, 1.6 * ey), text(fill: calido)[con campo], anchor: "north-east")
  content((-1.3, -0.8 * ey), [electrones])
  line((0, fondo-pozo * ey), (3.1 * ex, fondo-pozo * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  for x in (1, 2) {
    line((x * ex, fondo-pozo * ey), (x * ex, fondo-pozo * ey - 0.1), stroke: 0.8pt + tinta)
    content((x * ex, fondo-pozo * ey - 0.2), [#x], anchor: "north")
  }
  content((3.1 * ex + 0.1, fondo-pozo * ey), $x " (nm)"$, anchor: "west")
})
