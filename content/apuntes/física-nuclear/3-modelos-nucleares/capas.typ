#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Schematic order of the shell-model levels up to 50. Heights are not to scale:
// they only show which gaps are large.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let niveles = (
    (0, $1s_(1\/2)$, 2),
    (1.5, $1p_(3\/2)$, 4), (1.95, $1p_(1\/2)$, 2),
    (3.35, $1d_(5\/2)$, 6), (3.8, $2s_(1\/2)$, 2), (4.25, $1d_(3\/2)$, 4),
    (5.45, $1f_(7\/2)$, 8),
    (6.6, $2p_(3\/2)$, 4), (7.05, $1f_(5\/2)$, 6), (7.5, $2p_(1\/2)$, 2), (7.95, $1g_(9\/2)$, 10),
  )
  for (y, nombre, n) in niveles {
    line((0, y), (3, y), stroke: 1.3pt + acento)
    content((-0.2, y), nombre, anchor: "east")
    content((3.45, y), $#n$)
  }
  for (y, n) in ((0.75, 2), (2.65, 8), (4.85, 20), (6.02, 28), (8.6, 50)) {
    line((0, y), (4, y), stroke: (paint: calido, thickness: 0.8pt, dash: "dashed"))
    content((4.4, y), text(fill: calido)[*#n*])
  }
})
