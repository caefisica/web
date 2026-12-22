#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Two rays reflect on neighbouring planes. The marked segments run from the
// foot of each perpendicular to the lower atom: both measure d sin(theta).
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let d = 1.8
  let t = 32deg
  let largo = 3.4
  let (c, s) = (calc.cos(t), calc.sin(t))

  for y in (0, -d) {
    line((-3.6, y), (3.6, y), stroke: (paint: tenue, thickness: 0.6pt, dash: "dashed"))
    for i in range(-2, 3) { circle((i * 1.6, y), radius: 0.09, fill: tinta, stroke: none) }
  }

  for y in (0, -d) {
    let extra = if y == 0 { 0 } else { d * s }
    let l = largo + extra
    line((-l * c, y + l * s), (0, y), stroke: 1pt + acento)
    line((0, y), (l * c, y + l * s), stroke: 1pt + acento, mark: (end: "stealth", fill: acento))
  }

  let tramo = d * s
  for lado in (-1, 1) {
    line((0, 0), (lado * tramo * c, -d + tramo * s), stroke: (paint: tenue, thickness: 0.8pt))
    line((lado * tramo * c, -d + tramo * s), (0, -d), stroke: 2.4pt + calido)
  }

  line((0, 0), (0, -d), stroke: (paint: tenue, thickness: 0.8pt))
  arc((-1, 0), start: 180deg, delta: -t, radius: 1, stroke: 0.8pt + tinta)
  content((-1.25, 0.34), $theta$)
  line((4, 0), (4, -d), stroke: 0.8pt + tinta, mark: (start: "stealth", end: "stealth", fill: tinta))
  content((4.15, -d / 2), $d$, anchor: "west")
})
