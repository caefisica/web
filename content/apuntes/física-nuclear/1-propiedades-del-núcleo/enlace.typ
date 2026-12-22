#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Binding energy per nucleon in MeV, from the measured atomic masses.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let datos = (
    (2, 1.112), (3, 2.827), (4, 7.074), (6, 5.332), (7, 5.606), (9, 6.463),
    (12, 7.680), (16, 7.976), (20, 8.032), (28, 8.448), (40, 8.551), (56, 8.790),
    (90, 8.710), (120, 8.505), (150, 8.262), (184, 8.005), (208, 7.867), (238, 7.570),
  )
  let p(a, b) = (a * 0.042, b * 0.55)

  line((0, 0), (10.7, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 5.5), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  for b in (2, 4, 6, 8) {
    line(p(0, b), p(240, b), stroke: 0.5pt + tenue.transparentize(60%))
    content((-0.15, b * 0.55), $#b$, anchor: "east")
  }
  for a in (50, 100, 150, 200) {
    line((a * 0.042, 0), (a * 0.042, -0.1), stroke: 0.8pt + tinta)
    content((a * 0.042, -0.35), $#a$)
  }
  content((10.9, -0.35), $A$)
  content((0.15, 5.75), [$B\/A$ (MeV)], anchor: "west")

  line(..datos.map(((a, b)) => p(a, b)), stroke: 1.2pt + acento)
  for (a, b) in datos { circle(p(a, b), radius: 0.06, fill: acento, stroke: none) }

  let nombre(a, b, t, dx, dy) = {
    let (x, y) = p(a, b)
    content((x + dx, y + dy), t)
  }
  nombre(2, 1.112, $""^2 upright(H)$, 0.4, 0)
  nombre(4, 7.074, $""^4 upright(H e)$, 0.75, -0.3)
  nombre(56, 8.790, $""^56 upright(F e)$, 0, 0.35)
  nombre(238, 7.570, $""^238 upright(U)$, 0.05, 0.38)

  line((1.1, 2), (2.6, 2), stroke: 1.2pt + calido, mark: (end: "stealth", fill: calido))
  content((1.85, 1.65), text(fill: calido)[fusión])
  line((9.4, 3.4), (7.9, 3.4), stroke: 1.2pt + calido, mark: (end: "stealth", fill: calido))
  content((8.65, 3.05), text(fill: calido)[fisión])
})
