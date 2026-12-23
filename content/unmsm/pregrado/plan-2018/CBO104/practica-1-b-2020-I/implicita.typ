#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-1, 3.2), (-2.2, 3), ancho: 6.3, alto: 7.8)
  marco(p, xs: range(-1, 4), ys: range(-2, 4))
  // The curve solved for y: 2x²y² - y - (x³ + 5x - 5) = 0.
  let raiz(x) = calc.sqrt(calc.max(0, 1 + 8 * x * x * (x * x * x + 5 * x - 5)))
  let (a, b) = (0.5, 1)
  for _ in range(40) {
    let m = (a + b) / 2
    if 1 + 8 * m * m * (m * m * m + 5 * m - 5) > 0 { b = m } else { a = m }
  }
  // Squares crowd the points where the two branches meet and the curve is vertical.
  let rama(s) = puntos(t => { let x = b + (3.2 - b) * t * t; en(p, x, (1 + s * raiz(x)) / (4 * x * x)) }, 0, 1)
  line(..rama(1).rev(), ..rama(-1), stroke: objeto)
  let recta(m, y0) = x => y0 + m * (x - 1)
  let normal = (paint: tinta, thickness: 0.8pt, dash: "dashed")
  traza(p, recta(4 / 3, 1), -1, 3.2, trazo: calido + 1pt)
  traza(p, recta(-7 / 3, -0.5), -1, 3.2, trazo: calido + 1pt)
  traza(p, recta(-3 / 4, 1), -1, 3.2, trazo: normal)
  traza(p, recta(3 / 7, -0.5), -1, 3.2, trazo: normal)
  punto(en(p, 1, 1), color: acento)
  punto(en(p, 1, -0.5), color: acento)
  line((7, 7), (7.7, 7), stroke: calido + 1pt)
  rotulo((7.7, 7), [tangente], ancla: "west")
  line((7, 6.4), (7.7, 6.4), stroke: normal)
  rotulo((7.7, 6.4), [normal], ancla: "west")
})
