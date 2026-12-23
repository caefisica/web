#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // Each zone covers the middle of the one drawn before it.
  let zona(ps, color) = {
    line(..ps, close: true, fill: fondo, stroke: none)
    line(..ps, close: true, fill: color, stroke: eje)
  }
  let l = 1.5
  let caja(a, b) = ((-a, -b), (a, -b), (a, b), (-a, b))
  zona(caja(l, 2 * l), tenue.transparentize(75%))
  zona(caja(2 * l, l), tenue.transparentize(75%))
  zona(((2 * l, 0), (0, 2 * l), (-2 * l, 0), (0, -2 * l)), calido.transparentize(65%))
  zona(caja(l, l), acento.transparentize(60%))
  let k = l * calc.sqrt(4 / calc.pi)
  circle((0, 0), radius: k, stroke: (paint: tinta, thickness: 1.8pt))
  flecha((0, 0), polar(k, 120deg), nombre: $k_F$, en: 0.6, ancla: "east")
  content((0.4, -0.3))[1]
  content((2.2, 0))[2]
  content((2.5, 1.1))[3]
})
