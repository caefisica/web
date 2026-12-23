#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-1.3, 1.3), (-1.2, 1.5), ancho: 5.2, alto: 5.4)
  let x0 = calc.sqrt((calc.sqrt(5) - 1) / 2)
  area(p, x => x * x, x => calc.sqrt(1 - x * x), -x0, x0)
  marco(p, xs: (-1, 1), ys: (-1, 1))
  line(..puntos(a => en(p, calc.cos(a), calc.sin(a)), 0deg, 360deg), stroke: objeto)
  traza(p, x => x * x, -1.2, 1.2, trazo: segundo)
  rotulo(en(p, 0, 0.62), $R inter S$, ancla: "west", sep: 0.1)
  rotulo(en(p, 1.22, 1.45), $y = x^2$, ancla: "west", sep: 0.05)
  rotulo(en(p, 0.72, -0.72), $x^2 + y^2 = 1$, ancla: "north-west", sep: 0.05)
})
