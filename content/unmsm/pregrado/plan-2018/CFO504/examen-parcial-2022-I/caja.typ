#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let D = (1.5, 1.5)
  let q = ((0, 0), (3, 0), (3, 3), (0, 3))
  let r = q.map(p => suma(p, D))
  let nivel = 1.6
  line((0, nivel), (3, nivel), suma((3, nivel), D), suma((0, nivel), D), close: true, fill: relleno, stroke: acento + 0.9pt)
  line(q.at(0), r.at(0), stroke: guia)
  line(r.at(1), r.at(0), r.at(3), stroke: guia)
  line(..q, close: true, stroke: borde)
  line(q.at(1), r.at(1), r.at(2), r.at(3), q.at(3), stroke: borde)
  line(q.at(2), r.at(2), stroke: borde)
  flecha((4.1, 1.1), (4.1, 2.7), nombre: text(acento, $z'$), en: 0.45, ancla: "east", color: acento, grosor: 1.2pt)
  rotulo((1.5, 0), $a$, ancla: "north")
  rotulo((3.75, 0.75), $b$, ancla: "north-west")
  rotulo((4.5, 3), $c$, ancla: "west")
  rotulo((0, 0.8), $R_1$, ancla: "west", sep: 0.2)
  rotulo((0, 2.3), $R_2$, ancla: "west", sep: 0.2)
})
