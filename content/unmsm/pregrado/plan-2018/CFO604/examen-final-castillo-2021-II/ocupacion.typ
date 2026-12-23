#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let m = -0.5
  let p = plano((-1, 3), (0, 6), ancho: 7.5, alto: 4.6)
  let n(e) = 1 / (calc.exp(e - m) - 1)
  marco(p, xs: ((m, $mu$), (0, $0$)), nombres: ($epsilon$, $chevron.l n_epsilon chevron.r$), rejilla: false)
  line(en(p, m, 0), en(p, m, 6), stroke: guia)
  traza(p, n, m + 0.12, 0, trazo: objeto + (dash: "dotted"))
  traza(p, n, 0, 3)
})
