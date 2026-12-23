#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 1.6), (0, 6), ancho: 8, alto: 4.8)
  let g = calc.ln(5 / (0.246 * 5 / 1.39)) / calc.ln(1.39 / 0.492)
  marco(p, xs: (0.246, 0.492, 1.39), ys: range(0, 6), nombres: ($V thick "(m"^3")"$, $p "(atm)"$))
  traza(p, v => 0.246 * 5 / v, 0.246, 1.39, trazo: segundo)
  traza(p, v => 5 * calc.pow(0.492 / v, g), 0.492, 1.39)
  line(en(p, 0.246, 5), en(p, 0.492, 5), stroke: tinta + 1.4pt)
  punto(en(p, 0.246, 5), nombre: $1$, ancla: "south-east", sep: 0)
  punto(en(p, 0.492, 5), nombre: $2$, ancla: "south-west", sep: 0)
  punto(en(p, 1.39, 0.885), nombre: $3$, ancla: "south-west", sep: 0)
  rotulo(en(p, 0.8, 2.45), text(fill: acento)[adiabática], ancla: "west")
  rotulo(en(p, 0.3, 0.6), text(fill: calido)[isoterma, $600 "K"$], ancla: "west", sep: 0)
})
