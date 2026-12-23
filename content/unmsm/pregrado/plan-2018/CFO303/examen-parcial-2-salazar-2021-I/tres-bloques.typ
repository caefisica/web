#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  recipiente((0, 0), 7, 4.6, 4.1)
  for (p, n) in (((1.3, 3.2), $A$), ((3.5, 2.1), $B$), ((5.7, 1), $C$)) {
    bloque(p, 0.95, 0.95, nombre: n, color: calido.transparentize(65%))
  }
})
