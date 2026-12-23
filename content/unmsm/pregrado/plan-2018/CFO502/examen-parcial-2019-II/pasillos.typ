#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let e = 0.25
  let s(p) = (e * p.at(0), e * p.at(1))
  let (alfa, gama, w1, w2, largo) = (125deg, 25.8516deg, 9, 7, 24)
  let abajo = 180deg - alfa - gama
  // The inner corner is the origin; the outer one is `C`.
  let k = (-w2 - w1 * calc.sin(alfa + 90deg)) / calc.sin(alfa)
  let C = suma(polar(w1, alfa + 90deg), polar(k, alfa))
  let fuera = polar(largo - k, alfa, desde: C)
  line(s((largo, 0)), (0, 0), s(polar(largo, alfa)), s(fuera), s(C), s((largo, -w2)), close: true, fill: relleno, stroke: none)
  line(s((largo, 0)), (0, 0), s(polar(largo, alfa)), stroke: borde)
  line(s((largo, -w2)), s(C), s(fuera), stroke: borde)
  let P1 = polar(w1 / calc.sin(abajo), 180deg - gama)
  let P2 = polar(w2 / calc.sin(gama), -gama)
  line(s(P1), s(P2), stroke: (paint: calido, thickness: 2.4pt))
  rotulo(s(entre((0, 0), P1, 0.5)), $l_1$, ancla: "south-west")
  rotulo(s(entre((0, 0), P2, 0.5)), $l_2$, ancla: "south-west")
  let q = polar(largo - k - 3, alfa, desde: C)
  cota(s(q), s(polar(-w1, alfa + 90deg, desde: q)), $w_1$, ancla: "south-east")
  cota(s((21, 0)), s((21, -w2)), $w_2$, ancla: "west")
  angulo((0, 0), 0deg, alfa, radio: 0.6, nombre: $alpha$)
  angulo(s(P2), 180deg - gama, 180deg, radio: 1.1, nombre: $gamma$, sep: 0.25)
  angulo(s(P1), alfa + 180deg, 360deg - gama, radio: 1, nombre: $beta$, sep: 0.28)
})
