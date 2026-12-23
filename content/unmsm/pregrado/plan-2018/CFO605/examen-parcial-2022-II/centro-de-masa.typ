#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for r in (3, 0.8) { circle((0, 0), radius: r, stroke: guia) }
  line((-0.8, 0), (3, 0), stroke: eje)
  circle((-0.8, 0), radius: 0.24, fill: calido, stroke: none)
  circle((3, 0), radius: 0.14, fill: acento, stroke: none)
  line((-0.12, 0), (0.12, 0), stroke: borde)
  line((0, -0.12), (0, 0.12), stroke: borde)
  rotulo((0, -0.1), [CM], ancla: "north")
  rotulo((3.1, 0), $m, med -e$, ancla: "west")
  rotulo((-1, 0.1), $M, med +e$, ancla: "south-east")
  rotulo((1.6, 0), $r_e$, ancla: "south")
  rotulo((-0.32, 0), $r_p$, ancla: "south", sep: 0.08)
  flecha((3, 0.2), (3, 1.2), nombre: $v_e$, color: acento, grosor: 1pt)
  flecha((-0.8, -0.3), (-0.8, -1.3), nombre: $v_p$, ancla: "east", color: calido, grosor: 1pt)
})
