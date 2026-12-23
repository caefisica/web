#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let segunda = acento.transparentize(60%)
  rect((-1, -2.6), (0, 2.6), fill: relleno, stroke: none)
  rect((0, -2.6), (1, 2.6), fill: segunda, stroke: none)
  for i in range(4) {
    let y = 2 - 1.2 * i
    recorrido(((-1.2, y), (1.2, y - 0.25)), color: calido, mitad: 0.6)
    if i < 3 { line((1.2, y - 0.25), (-1.2, y - 1.2), stroke: (paint: calido, thickness: 0.7pt, dash: "dashed")) }
  }
  line((-1, -2.6), (-1, 2.6), stroke: borde)
  line((1, -2.6), (1, 2.6), stroke: borde)
  rotulo((0.2, 1.88), text(calido, $I$), ancla: "south", sep: 0.12)
  content((-0.5, -2.2), $mu_1$)
  content((0.5, -2.25), $mu_2$)
  cota((0, 2.85), (1, 2.85), $a$)
  content((0, -3.1))[vista frontal]
  circle((4.2, -1.2), radius: 1.2, fill: relleno, stroke: none)
  arc((3, -1.2), start: 180deg, stop: 360deg, radius: 1.2, mode: "CLOSE", fill: segunda, stroke: none)
  circle((4.2, -1.2), radius: 1.2, stroke: borde)
  line((3, -1.2), (5.4, -1.2), stroke: borde)
  flecha((4.2, -1.2), polar(1.2, 60deg, desde: (4.2, -1.2)), nombre: $a$, en: 0.6, ancla: "south-east", sep: 0.05)
  content((3.55, -0.85), $mu_1$)
  content((4.2, -1.75), $mu_2$)
  content((4.2, -3.1))[corte transversal]
})
