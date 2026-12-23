#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // Light is drawn as it looks on the screen, so its grey does not follow the theme.
  let brillo(y) = {
    let s = if y == 0 { 1 } else { calc.sin(calc.pi * y) / (calc.pi * y) }
    calc.pow(calc.min(1, 14 * s * s), 0.7)
  }
  let tonos = range(181).map(i => (luma(brillo(-3.6 + 7.2 * i / 180) * 100%), i / 180 * 100%))
  rect((0, 0), (4, 5), fill: gradient.linear(..tonos, angle: 90deg), stroke: borde)
})
