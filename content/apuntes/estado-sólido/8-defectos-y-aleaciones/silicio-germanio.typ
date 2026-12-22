#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Ge/Si phase diagram of two ideal solutions. At each temperature the
// chemical potentials of the solid and the liquid are equal, so
// xs / xl = a and (1 - xs) / (1 - xl) = b, with the heats of fusion below.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ancho, alto) = (8, 5.4)
  let (tmin, tmax) = (900, 1500)
  let p(x, t) = (x * ancho, (t - tmin) / (tmax - tmin) * alto)
  let r = 8.314
  let factor(h, fusion, t) = calc.exp(h / r * (1 / (t + 273.15) - 1 / (fusion + 273.15)))
  let par(t) = {
    let a = factor(50210, 1412, t)
    let b = factor(36940, 940, t)
    let l = (1 - b) / (a - b)
    (l, a * l)
  }

  for t in (900, 1100, 1300, 1500) {
    line(p(0, t), p(1, t), stroke: 0.4pt + tenue.transparentize(60%))
    content(p(0, t), text(fill: tenue)[#t], anchor: "east", padding: 0.15)
  }
  for x in (0, 20, 40, 60, 80, 100) {
    content(p(x / 100, tmin), text(fill: tenue)[#x], anchor: "north", padding: 0.15)
  }
  content((ancho / 2, -0.8), [silicio (% de los átomos)], anchor: "north")
  content((-1.35, alto / 2), angle: 90deg, [temperatura (°C)])

  let pares = range(60).map(i => { let t = 940 + 472 * i / 59; (t, ..par(t)) })
  line(..pares.map(((t, l, s)) => p(l, t)), ..pares.rev().map(((t, l, s)) => p(s, t)), close: true, fill: acento.transparentize(88%), stroke: none)
  line(..pares.map(((t, l, s)) => p(l, t)), stroke: 1.5pt + calido)
  line(..pares.map(((t, l, s)) => p(s, t)), stroke: 1.5pt + acento)

  // The tie line at the temperature where the liquid with 50 % Si freezes.
  let (lo, hi) = (1000, 1400)
  for _ in range(40) {
    let m = (lo + hi) / 2
    if par(m).at(0) < 0.5 { lo = m } else { hi = m }
  }
  let (l, s) = par(lo)
  line(p(l, lo), p(s, lo), stroke: (paint: tinta, thickness: 1pt, dash: "dashed"))
  circle(p(l, lo), radius: 0.08, fill: calido, stroke: none)
  circle(p(s, lo), radius: 0.08, fill: acento, stroke: none)

  content(p(0.2, 1350), [líquido])
  content(p(0.8, 1060), [sólido])
  content(p(0.43, 1130), [líquido + sólido], angle: 32deg)
})
