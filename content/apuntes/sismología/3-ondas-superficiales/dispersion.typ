#import "/assets/typst/figura.typ": *
#show: figura

#let (b1, b2, r1, r2, h) = (3.9, 4.6, 2.8, 3.3, 40)
#let mu = (r2 * b2 * b2) / (r1 * b1 * b1)
// The root of the Love equation for the fundamental mode, by bisection.
#let fase(T) = {
  let w = 2 * calc.pi / T
  let (lo, hi) = (b1 + 1e-7, b2)
  for _ in range(45) {
    let c = (lo + hi) / 2
    let izq = w * h * calc.sqrt(1 / (b1 * b1) - 1 / (c * c))
    let der = calc.atan(mu * calc.sqrt(1 - c * c / (b2 * b2)) / calc.sqrt(c * c / (b1 * b1) - 1)).rad()
    if izq < der { lo = c } else { hi = c }
  }
  (lo + hi) / 2
}
#let grupo(T) = {
  let (a, b) = (T * 0.99, T * 1.01)
  (1 / a - 1 / b) / (1 / (a * fase(a)) - 1 / (b * fase(b)))
}
#lienzo({
  import cetz.draw: *
  let p = plano((0, 80), (3.7, 4.7), ancho: 8, alto: 4.8)
  marco(p, xs: (0, 20, 40, 60, 80), ys: (3.8, 4.0, 4.2, 4.4, 4.6), nombres: ($T$ + [ (s)], [km/s]))
  traza(p, fase, 3, 80, n: 80)
  traza(p, grupo, 3, 80, n: 80, trazo: segundo)
  rotulo(en(p, 28, 4.28), text(fill: acento, $c$), ancla: "south-east")
  rotulo(en(p, 42, 4.12), text(fill: calido, $U$), ancla: "north-west")
})
