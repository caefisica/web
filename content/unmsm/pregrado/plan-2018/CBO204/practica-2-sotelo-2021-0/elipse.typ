#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-2.5, 2.5), (-1.4, 1.4), ancho: 8, alto: 4.48)
  let x0 = calc.sqrt(8 / 3)
  let e(x) = calc.sqrt(calc.max(0, 1 - x * x / 4))
  let h(x) = calc.sqrt(calc.max(0, x * x / 2 - 1))
  area(p, e, x => -e(x), -2, 2, n: 200)
  // The side regions: from the hyperbola's vertex to the ellipse's.
  for s in (-1, 1) {
    let lado(x) = if x < x0 { h(x) } else { e(x) }
    let q(k) = t => en(p, s * (calc.sqrt(2) + (2 - calc.sqrt(2)) * t), k * lado(calc.sqrt(2) + (2 - calc.sqrt(2)) * t))
    line(..puntos(q(1), 0, 1), ..puntos(q(-1), 1, 0), close: true, fill: calido.transparentize(75%), stroke: none)
  }
  marco(p, xs: range(-2, 3), ys: (-1, 0, 1))
  line(..puntos(a => en(p, 2 * calc.cos(a), calc.sin(a)), 0deg, 360deg), stroke: objeto)
  for s in (-1, 1) {
    line(..puntos(t => en(p, s * calc.sqrt(2) * calc.cosh(t), calc.sinh(t)), -1.12, 1.12), stroke: segundo)
    rotulo(en(p, 1.72 * s, 0.17), $A_1$)
  }
  rotulo(en(p, 0.35, 0.4), $A_2$)
  rotulo(en(p, 0, 1.0), $x^2 / 4 + y^2 = 1$, ancla: "south-west", sep: 0.12)
  rotulo(en(p, 2.42, 1.2), $x^2 / 2 - y^2 = 1$, ancla: "west")
})
