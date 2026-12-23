#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 1), (0, 10), ancho: 8.5, alto: 5.5)
  let f(y) = 1 - calc.pow(y, 1.5)
  let euler(h, y) = y + h * f(y)
  let runge(h, y) = {
    let k1 = f(y)
    let k2 = f(y + h / 2 * k1)
    let k3 = f(y + h / 2 * k2)
    y + h / 6 * (k1 + 2 * k2 + 2 * k3 + f(y + h * k3))
  }
  let serie(paso, h) = {
    let ys = (10,)
    for i in range(int(calc.round(1 / h))) { ys.push(paso(h, ys.last())) }
    ys.enumerate().map(((i, y)) => en(p, i * h, y))
  }
  marco(p, xs: (0, 0.2, 0.4, 0.6, 0.8, 1), ys: (0, 2, 4, 6, 8, 10), nombres: ($t$, $y$))
  line(..serie(runge, 0.01), stroke: borde)
  for q in serie(euler, 0.025).slice(1) { circle(q, radius: 0.045, fill: calido, stroke: none) }
  for q in serie(euler, 0.1).slice(1) { circle(q, radius: 0.1, fill: calido, stroke: none) }
  let cuadro(q) = rect(suma(q, (-0.09, -0.09)), suma(q, (0.09, 0.09)), fill: acento, stroke: none)
  for q in serie(runge, 0.1).slice(1) { cuadro(q) }
  let clave(i, cuerpo) = rotulo((4.9, 5.2 - 0.55 * i), text(size: 0.85em, cuerpo), ancla: "west", sep: 0)
  line((4.3, 5.2), (4.7, 5.2), stroke: borde)
  clave(0)[solución analítica]
  circle((4.5, 4.65), radius: 0.1, fill: calido, stroke: none)
  clave(1)[Euler, $h = 0","1$]
  circle((4.5, 4.1), radius: 0.045, fill: calido, stroke: none)
  clave(2)[Euler, $h = 0","025$]
  cuadro((4.5, 3.55))
  clave(3)[Runge-Kutta, $h = 0","1$]
})
