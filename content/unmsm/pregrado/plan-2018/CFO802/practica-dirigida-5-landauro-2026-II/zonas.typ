#import "/assets/typst/figura.typ": *
#show: figura

// k in units of pi/a and E in units of the energy at k = pi/a.
#let escala(limite, ancho, origen) = plano((-limite, limite), (0, 9.4), ancho: ancho, alto: 4.6, origen: origen)
#let extendido = escala(3, 7.2, (0, 0))
#let reducido = escala(1, 3.6, (10.2, 0))
#let periodico = escala(3, 7.2, (3.3, -7.8))

#let ejes(p, titulo) = {
  let limite = p.x.at(1)
  marco(p, xs: range(-limite, limite + 1), ys: (1, 4, 9), nombres: ($k a \/ pi$, $E \/ E_1$))
  cetz.draw.content(suma(p.origen, (p.ancho / 2, -1.1)), titulo)
}
#let parabola(p, centro) = {
  let limite = p.x.at(1)
  let (a, b) = (calc.max(-limite, centro - 3), calc.min(limite, centro + 3))
  traza(p, k => calc.pow(k - centro, 2), a, b)
}
#let gaps(p, ks, energia) = for k in ks { punto(en(p, k, energia), color: calido) }

#lienzo({
  ejes(extendido, [extendido])
  parabola(extendido, 0)
  gaps(extendido, (-1, 1), 1)
  gaps(extendido, (-2, 2), 4)
  gaps(extendido, (-3, 3), 9)

  ejes(reducido, [reducido])
  for centro in (-2, 0, 2) { parabola(reducido, centro) }
  gaps(reducido, (-1, 1), 1)
  gaps(reducido, (0,), 4)
  gaps(reducido, (-1, 1), 9)

  ejes(periodico, [periódico])
  for centro in (-6, -4, -2, 0, 2, 4, 6) { parabola(periodico, centro) }
  gaps(periodico, (-3, -1, 1, 3), 1)
  gaps(periodico, (-2, 0, 2), 4)
  gaps(periodico, (-3, -1, 1, 3), 9)
})
