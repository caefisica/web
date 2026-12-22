#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// D_s/D_n = E/√(E² − Δ²) for |E| > Δ and zero in the gap, cut at 4.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let eje = (end: "stealth", fill: tinta)
  let marcas-x(vs, f, y0: 0) = for v in vs {
    line((v * f, y0), (v * f, y0 - 0.1), stroke: 0.8pt + tinta)
    content((v * f, y0 - 0.2), [#v], anchor: "north")
  }
  let marcas-y(vs, f) = for v in vs {
    line((0, v * f), (-0.1, v * f), stroke: 0.8pt + tinta)
    content((-0.2, v * f), [#v], anchor: "east")
  }
  let (ex, ey) = (1, 1.2)
  let rama(s) = {
    let pts = range(0, 101).map(i => {
      let r = 4 - (4 - 1.0483) * i / 100
      // r = E/√(E²−1) inverted
      (s * r / calc.sqrt(r * r - 1) * ex, r * ey)
    })
    line((s * ex, 0), ..pts, (s * 3.332 * ex, 0), close: true, stroke: none, fill: if s < 0 { tenue.transparentize(75%) } else { none })
    line(..pts, stroke: 1.6pt + acento)
    line((s * ex, 0), (s * ex, 4 * ey), stroke: (paint: tenue, thickness: 0.8pt, dash: "dotted"))
  }
  rama(-1)
  rama(1)
  line((-3.6, 0), (3.9, 0), stroke: 0.8pt + tinta, mark: eje)
  line((-3.4, ey), (3.4, ey), stroke: (paint: calido, thickness: 1.2pt, dash: "dashed"))
  content((0, ey + 0.1), text(fill: calido)[normal], anchor: "south")
  content((-1, -0.15), $-Delta$, anchor: "north")
  content((0, -0.15), $0$, anchor: "north")
  content((1, -0.15), $Delta$, anchor: "north")
  content((3.8, -0.15), $E$, anchor: "north")
  content((-2, 0.3 * ey), [llenos])
  content((2.2, 0.3 * ey), [vacíos])
  content((0, 3.6 * ey), $D_s \/ D_n$)
})
