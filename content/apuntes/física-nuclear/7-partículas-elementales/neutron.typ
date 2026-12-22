#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let quark(a, b, color) = line(a, b, stroke: 1.3pt + color, mark: (end: "stealth", fill: color))
  let v = (3, 1.1)
  let w = (4.9, 2.5)

  for (y, t) in ((0, $u$), (0.55, $d$)) {
    quark((0, y), (6.6, y), tinta)
    content((-0.25, y), t)
    content((6.85, y), t)
  }
  quark((0, 1.1), v, acento)
  quark(v, (6.6, 1.1), acento)
  content((-0.25, 1.1), text(fill: acento)[$d$])
  content((6.85, 1.1), text(fill: acento)[$u$])

  // The W, drawn as a wave between the two vertices.
  let n = 60
  let (dx, dy) = (w.at(0) - v.at(0), w.at(1) - v.at(1))
  let l = calc.sqrt(dx * dx + dy * dy)
  line(..range(n + 1).map(i => {
    let s = i / n
    let a = 0.1 * calc.sin(s * 6 * 360deg)
    (v.at(0) + dx * s - dy / l * a, v.at(1) + dy * s + dx / l * a)
  }), stroke: 1.2pt + calido)
  content((3.45, 2.05), text(fill: calido)[$W^-$])

  quark(w, (6.6, 3.2), tinta)
  quark((6.6, 2.1), w, tinta)
  content((6.95, 3.2), $e^-$)
  content((6.95, 2.1), $overline(nu)_e$)

  content((-0.9, 0.55), $n$)
  content((7.6, 0.55), $p$)
  for (x, s) in ((-0.55, 1), (7.15, -1)) {
    line((x + 0.1 * s, -0.15), (x, -0.15), (x, 1.25), (x + 0.1 * s, 1.25), stroke: 0.8pt + tenue)
  }
})
