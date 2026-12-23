#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 24), (-2.4, 2.4), ancho: 9, alto: 3.4)
  marco(
    p,
    xs: range(1, 8).map(k => (k * calc.pi, if k == 1 { $pi$ } else { $#k pi$ })),
    ys: range(-2, 3),
    nombres: ($t "(s)"$, $f "(m)"$),
  )
  traza(p, t => 2 * calc.sin(t - calc.pi / 6), 0, 24, n: 300)
  punto(en(p, 0, -1), nombre: $(0; -1)$, ancla: "north-west", color: acento, sep: 0)
})
