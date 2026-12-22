#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The path difference is the piece of the lower ray up to the foot of the
// perpendicular from the upper slit.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let d = 1.8
  let l = 8
  let y = 2.6
  let s1 = (0, d / 2)
  let s2 = (0, -d / 2)
  let p = (l, y)
  let largo = calc.sqrt(l * l + (y + d / 2) * (y + d / 2))
  let u = (l / largo, (y + d / 2) / largo)
  let t = d * u.at(1)
  let pie = (u.at(0) * t, -d / 2 + u.at(1) * t)

  for (a, b) in ((-1.9, -d / 2 - 0.12), (-d / 2 + 0.12, d / 2 - 0.12), (d / 2 + 0.12, 2.9)) {
    line((0, a), (0, b), stroke: 2.5pt + tinta)
  }
  line((l, -1.9), (l, 2.9), stroke: 1.5pt + tinta)
  line((0, 0), (l, 0), stroke: (paint: tenue, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), p, stroke: (paint: tenue, thickness: 0.6pt, dash: "dashed"))

  line(s1, p, stroke: 1.1pt + acento)
  line(s2, p, stroke: 1.1pt + acento)
  line(s1, pie, stroke: 0.8pt + tinta)
  line(s2, pie, stroke: 2.4pt + calido)
  content((0.55, -1.25), text(fill: calido)[$d "sen" theta$], anchor: "west")

  let ang = calc.atan(y / l)
  arc((2.4, 0), start: 0deg, delta: ang, radius: 2.4, stroke: 0.8pt + tinta)
  content((2.75, 0.4), $theta$)

  line((-0.45, -d / 2), (-0.45, d / 2), stroke: 0.8pt + tinta, mark: (start: "stealth", end: "stealth", fill: tinta))
  content((-0.75, 0), $d$)
  line((l + 0.4, 0), (l + 0.4, y), stroke: 0.8pt + tinta, mark: (start: "stealth", end: "stealth", fill: tinta))
  content((l + 0.7, y / 2), $y$)
  line((0, -2.2), (l, -2.2), stroke: 0.8pt + tinta, mark: (start: "stealth", end: "stealth", fill: tinta))
  content((l / 2, -2.5), $L$)
  circle(p, radius: 0.08, fill: tinta, stroke: none)
  content((l + 0.3, y + 0.25), $P$)
})
