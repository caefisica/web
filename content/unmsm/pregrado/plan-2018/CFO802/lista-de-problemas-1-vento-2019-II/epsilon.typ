#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// eps(w) = 1 - wp^2 / (w (w - wc)), without damping, with wp = 1.5 wc.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let wp = 1.5
  let eps(w) = 1 - wp * wp / (w * (w - 1))
  let cero = 0.5 + calc.sqrt(0.25 + wp * wp)
  let (sx, sy, alto) = (1.7, 0.16, 16)
  let p(w, e) = (w * sx, e * sy)
  let curva(desde, hasta) = {
    let n = 160
    range(n + 1).map(i => desde + (hasta - desde) * i / n).map(w => (w, eps(w))).filter(q => calc.abs(q.at(1)) <= alto).map(q => p(..q))
  }

  rect(p(0, -alto), p(1, alto), fill: acento.transparentize(88%), stroke: none)
  rect(p(cero, -alto), p(4.5, alto), fill: acento.transparentize(88%), stroke: none)
  line(p(1, -alto), p(1, alto), stroke: (paint: tenue, thickness: 0.7pt, dash: "dashed"))
  line(p(0, 1), p(4.5, 1), stroke: (paint: tenue, thickness: 0.7pt, dash: "dotted"))

  line(p(0, 0), p(4.75, 0), stroke: 0.7pt + tinta, mark: (end: "stealth", fill: tinta))
  line(p(0, -alto), p(0, alto + 2), stroke: 0.7pt + tinta, mark: (end: "stealth", fill: tinta))
  line(..curva(0.02, 0.98), stroke: 1.4pt + acento)
  line(..curva(1.02, 4.5), stroke: 1.4pt + acento)

  circle(p(cero, 0), radius: 0.07, fill: calido, stroke: none)
  content(p(cero, -1), anchor: "north", $omega_+$)
  content((1.8, -0.12), anchor: "north-west", $omega_c$)
  content(p(4.8, 0), anchor: "west", $omega$)
  content(p(-0.1, alto + 1), anchor: "east", $epsilon$)
  content(p(-0.1, 0), anchor: "east", $0$)
})
