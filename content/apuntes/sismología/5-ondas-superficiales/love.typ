#import "/assets/typst/figura.typ": *
#show: figura

// Love's equation for a 40 km crust, solved by bisection for each period.
#let (b1, b2, h) = (3.9, 4.6, 40)
#let mu = 3.3 * b2 * b2 / (2.8 * b1 * b1)
#let nu(w, c) = w * calc.sqrt(1 / (b1 * b1) - 1 / (c * c))
#let gamma(w, c) = w * calc.sqrt(1 / (c * c) - 1 / (b2 * b2))
#let velocidad(w) = {
  let (lo, hi) = (b1 + 0.000001, b2 - 0.000001)
  for _ in range(45) {
    let c = (lo + hi) / 2
    if nu(w, c) * h < calc.atan(mu * gamma(w, c) / nu(w, c)).rad() { lo = c } else { hi = c }
  }
  lo
}
#let forma(T) = {
  let w = 2 * calc.pi / T
  let c = velocidad(w)
  z => if z < h { calc.cos(nu(w, c) * z) } else { calc.cos(nu(w, c) * h) * calc.exp(-gamma(w, c) * (z - h)) }
}

#lienzo({
  import cetz.draw: *
  let p = plano((0, 1), (160, 0), ancho: 6.5, alto: 5.5)
  marco(p, xs: (0, 0.5, 1), ys: (0, 40, 80, 120, 160), nombres: ([], []))
  let (corta, larga) = (forma(10), forma(60))
  line(en(p, 0, h), en(p, 1, h), stroke: borde)
  line(..puntos(z => en(p, corta(z), z), 0, 160, n: 160), stroke: objeto)
  line(..puntos(z => en(p, larga(z), z), 0, 160, n: 160), stroke: segundo)
  rotulo(en(p, corta(60), 60), text(fill: acento)[10 s], ancla: "west", sep: 0.25)
  rotulo(en(p, larga(80), 80), text(fill: calido)[60 s], ancla: "west", sep: 0.25)
  rotulo(en(p, 0, 80), [km], ancla: "east", sep: 0.9)
  rotulo(en(p, 0.5, 0), [amplitud], ancla: "south", sep: 0.45)
})
