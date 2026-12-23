#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (h, l) = (2.3, 4.3)
  let a = calc.atan(h / l)
  suelo((-0.8, 0), 6.4)
  line((0, 0), (l, 0), (0, h), close: true, fill: relleno, stroke: borde)
  content((1.1, 0.7), $M$)
  angulo((l, 0), 180deg - a, 180deg, radio: 0.9, nombre: $alpha$)
  sobre(entre((0, h), (l, 0), 0.36), -a, 0.85, 0.7, nombre: $m$, color: calido.transparentize(80%))
})
