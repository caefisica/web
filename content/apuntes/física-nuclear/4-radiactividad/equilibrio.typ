#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Activities over the parent's initial one. Time is in half-lives of the
// daughter; the parent's half-life is infinite on the left and 8 on the right.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let ancho = 5
  let alto = 3
  let tmax = 12
  let hijo = calc.ln(2)
  for (i, padre) in (0, hijo / 8).enumerate() {
    let ox = i * 6.6
    let p(t, a) = (ox + ancho * t / tmax, alto * a)
    let ts = range(121).map(n => n / 10)
    line((ox, 0), (ox + ancho + 0.4, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
    line((ox, 0), (ox, alto + 0.6), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
    for t in (4, 8, 12) {
      line(p(t, 0), (ox + ancho * t / tmax, -0.1), stroke: 0.8pt + tinta)
      content((ox + ancho * t / tmax, -0.35), $#t$)
    }
    line(..ts.map(t => p(t, calc.exp(-padre * t))), stroke: 1.3pt + acento)
    line(
      ..ts.map(t => p(t, hijo / (hijo - padre) * (calc.exp(-padre * t) - calc.exp(-hijo * t)))),
      stroke: 1.3pt + calido,
    )
    content((ox + ancho / 2, -0.9), ([secular], [transitorio]).at(i))
    content((ox + 0.65, alto + 0.28), text(fill: acento)[padre])
    content((ox + 1.15, alto * 0.42), text(fill: calido)[hijo])
  }
  content((-0.35, alto + 0.5), $A$)
})
