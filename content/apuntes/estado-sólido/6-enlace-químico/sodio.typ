#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The energy per electron of a simple metal in eV, against r_s in Bohr radii,
// with the core radius of sodium and with none.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ex, ey) = (0.95, 0.36)
  let energia(rc, r) = 13.606 * (2.21 / (r * r) - 2.716 / r + 3 * rc * rc / (r * r * r))
  let curva(rc, desde) = range(0, 121).map(i => {
    let r = desde + (8 - desde) * i / 120
    (r * ex, energia(rc, r) * ey)
  })

  line((3.93 * ex, 0), (3.93 * ex, -12 * ey), stroke: (paint: tenue, thickness: 0.8pt, dash: "dotted"))
  line((0, 0), (8 * ex + 0.3, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, -12.5 * ey), (0, 3.2 * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((0.15, 3.2 * ey), [$E$ (eV)], anchor: "west")
  content((8 * ex + 0.4, 0), $r_s$, anchor: "west")
  for y in (-10, -5) {
    line((-0.08, y * ey), (0.08, y * ey), stroke: 0.8pt + tinta)
    content((-0.18, y * ey), $-#calc.abs(y)$, anchor: "east")
  }
  for r in (2, 4, 6) {
    line((r * ex, -0.08), (r * ex, 0.08), stroke: 0.8pt + tinta)
    content((r * ex, 0.16), $#r$, anchor: "south")
  }
  line(..curva(0, 0.78), stroke: (paint: calido, thickness: 1.2pt, dash: "dashed"))
  line(..curva(1.67, 2.22), stroke: 1.4pt + acento)
  circle((3.96 * ex, energia(1.67, 3.96) * ey), radius: 0.06, fill: acento, stroke: none)
  content((2.5 * ex, -11.5 * ey), text(fill: calido)[$r_c = 0$], anchor: "west")
  content((5.0 * ex, -3.7 * ey), text(fill: acento)[sodio], anchor: "west")
})
