#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 1.2), (0, 6), ancho: 8, alto: 4.4)
  marco(p, xs: (0, 0.2, 0.4, 0.6, 0.8, 1, 1.2), ys: (0, 1, 2, 3, 4, 5), nombres: ($t thick "(s)"$, $I thick "(A)"$))
  line(en(p, 0, 5), en(p, 1.2, 5), stroke: guia)
  traza(p, t => 5 * (1 - calc.exp(-5 * t)), 0, 1.2)
  rotulo(en(p, 0.25, 5), $5 "A"$, ancla: "south")
})
