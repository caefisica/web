#import "/assets/typst/figura.typ": *
#show: figura

// Form factor of a uniform sphere of radius R with Z electrons, over Z.
#let esfera(x) = if x < 0.05 { 1 } else { 3 * (calc.sin(x) - x * calc.cos(x)) / calc.pow(x, 3) }

#let p = plano((0, 9), (-0.15, 1), ancho: 8, alto: 4.6)

#lienzo({
  marco(p, xs: (0, 2, 4, 6, 8), ys: ((0, $0$), (0.5, $0.5$), (1, $1$)), nombres: ($G R$, $f\/Z$))
  traza(p, esfera, 0, 9)
})
