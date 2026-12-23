#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let a = 30deg
  let (l, c) = (2.8, (0, 0.42))
  let cima = (0, 0)
  let (i, d) = (polar(2 * l, 180deg + a), polar(2 * l, -a))
  line(i, cima, d, close: true, fill: relleno, stroke: borde)
  let h = 0.42
  let (u, v) = (polar(h, 90deg + a), polar(h, 90deg - a))
  let (m1, m2) = (polar(2.4, 180deg + a), polar(2.4, -a))
  line(cima, c, stroke: borde)
  line(suma(m1, u), suma(cima, u), stroke: borde)
  line(suma(m2, v), suma(cima, v), stroke: borde)
  polea(c, 0.27)
  sobre(m1, a, 1.1, 0.84, nombre: $m_1$, color: calido.transparentize(80%))
  sobre(m2, -a, 1.1, 0.84, nombre: $m_2$, color: calido.transparentize(80%))
  angulo(i, 0deg, a, radio: 0.9, nombre: $alpha$)
  angulo(d, 180deg - a, 180deg, radio: 0.9, nombre: $beta$)
})
