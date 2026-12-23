#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let h = calc.sqrt(3) / 2
  let disco(p) = circle(p, radius: 0.5, fill: relleno, stroke: borde)
  for i in range(-2, 3) { for j in range(-2, 3) { disco((i, j)) } }
  rect((-0.5, -0.5), (0.5, 0.5), stroke: segundo)
  punto((0, 0))
  let c = 6
  for j in range(-2, 3) {
    let corre = if calc.odd(j) { 0.5 } else { 0 }
    for i in range(-2, if calc.odd(j) { 2 } else { 3 }) { disco((c + i + corre, j * h)) }
  }
  line(..range(6).map(k => polar(1 / calc.sqrt(3), 30deg + 60deg * k, desde: (c, 0))), close: true, stroke: segundo)
  punto((c, 0))
})
