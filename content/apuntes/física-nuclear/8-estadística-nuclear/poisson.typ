#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Poisson probabilities (dots) and the Gaussian of the same mean and deviation.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let p(n, y) = (n * 0.3, y * 16)
  let poisson(mu, n) = range(1, n + 1).fold(calc.exp(-mu), (y, k) => y * mu / k)
  let gauss(mu, x) = calc.exp(-calc.pow(x - mu, 2) / (2 * mu)) / calc.sqrt(2 * calc.pi * mu)

  line(p(-3, 0), p(37, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line(p(0, 0), p(0, 0.27), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  for n in (10, 20, 30) {
    line(p(n, 0), (n * 0.3, -0.1), stroke: 0.8pt + tinta)
    content((n * 0.3, -0.35), $#n$)
  }
  for (mu, desde, hasta, color) in ((3, -3, 11, calido), (20, 4, 35, acento)) {
    line(
      ..range(desde * 5, hasta * 5 + 1).map(i => p(i / 5, gauss(mu, i / 5))),
      stroke: 1.3pt + color,
    )
    for n in range(calc.max(desde, 0), hasta + 1) {
      circle(p(n, poisson(mu, n)), radius: 0.07, fill: color, stroke: none)
    }
  }
  content(p(7.5, 0.2), text(fill: calido)[$mu = 3$])
  content(p(20, 0.115), text(fill: acento)[$mu = 20$])
  content((11.1, -0.35), $n$)
  content(p(-2.4, 0.26), $P(n)$)
})
