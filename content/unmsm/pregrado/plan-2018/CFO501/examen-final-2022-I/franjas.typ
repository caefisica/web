#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // Light is drawn as it looks on the screen, so its grey does not follow the theme.
  let brillo(x) = calc.pow(calc.cos(calc.pi * x), 2)
  let tonos = range(121).map(i => (luma(brillo(-3 + 6 * i / 120) * 100%), i / 120 * 100%))
  rect((0, 0), (6, 3.4), fill: gradient.linear(..tonos), stroke: borde)
})
