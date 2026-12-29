#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Mean field of spin 1/2, m = tanh(m/t), against nickel. The nickel curve is the
// fit of Kuz'min (2005) to the measurements: [1 − s t^(3/2) − (1−s) t^(5/2)]^(1/3)
// with s = 0.15.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ex, ey) = (7.5, 5)
  let campo = range(1, 200).map(i => {
    let m = i / 200
    (m / calc.ln((1 + m) / (1 - m)) * 2 * ex, m * ey)
  })
  let niquel = range(0, 201).map(i => {
    let t = 1 - calc.pow(1 - i / 200, 3)
    let c = calc.max(0, 1 - 0.15 * calc.pow(t, 1.5) - 0.85 * calc.pow(t, 2.5))
    (t * ex, calc.pow(c, 1 / 3) * ey)
  })
  line((0, 0), (ex + 0.7, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, ey + 0.7), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  for v in (0.2, 0.4, 0.6, 0.8, 1.0) {
    line((v * ex, 0), (v * ex, -0.1), stroke: 0.8pt + tinta)
    content((v * ex, -0.2), [#v], anchor: "north")
    line((0, v * ey), (-0.1, v * ey), stroke: 0.8pt + tinta)
    content((-0.2, v * ey), [#v], anchor: "east")
  }
  line((ex, 0), ..campo, (0, ey), stroke: (paint: acento, thickness: 1.6pt, dash: "dashed"))
  line(..niquel, stroke: 1.6pt + calido)
  content((0.55 * ex, 0.8 * ey), text(fill: acento)[campo medio], anchor: "north-east")
  content((0.86 * ex, 0.84 * ey), text(fill: calido)[níquel], anchor: "west")
  content((ex / 2, -0.8), $T \/ T_c$, anchor: "north")
  content((0.15, ey + 0.65), $M(T) \/ M(0)$, anchor: "west")
})
