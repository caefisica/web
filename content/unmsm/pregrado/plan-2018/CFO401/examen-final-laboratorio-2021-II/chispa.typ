#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for s in (-1, 1) {
    line((s * 1.25, -0.6), (s * 1.9, -2.4), stroke: tenue + 4pt)
    circle((s * 1.05, 0), radius: 0.85, fill: fondo, stroke: none)
    circle((s * 1.05, 0), radius: 0.85, fill: relleno, stroke: borde)
    circle((s * 0.72, 1.05), radius: 0.42, fill: fondo, stroke: none)
    circle((s * 0.72, 1.05), radius: 0.42, fill: relleno, stroke: borde)
  }
  line((-0.3, 1.05), (-0.22, 1.15), (-0.14, 0.95), (-0.06, 1.17), (0.03, 0.96), (0.1, 1.14), (0.18, 0.95), (0.24, 1.1), (0.3, 1.05), stroke: calido + 1.6pt)
  content((0, 1.75), [chispa])
})
