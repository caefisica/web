#import "/assets/typst/figura.typ": *
#import "/assets/typst/esfera.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let casos = (
    ([estrella 1: $phi = -52 degree$], -52deg, 70deg, horizontal(44.383deg, 35.467deg)),
    ([estrella 2: $phi = 15 degree$], 15deg, 115deg, horizontal(133.467deg, 59.417deg)),
    ([estrella 3: $phi = -25 degree$], -25deg, 245deg, horizontal(220.167deg, 53.7deg)),
  )
  for (i, (titulo, latitud, desde, v)) in casos.enumerate() {
    let c = (5.9 * calc.rem(i, 3), -5.6 * calc.quo(i, 3))
    let e = boveda(desde, radio: 1.8, centro: c)
    celeste(e, latitud)
    astro(e, v, latitud)
    content(suma(c, (0, 2.7)), titulo)
  }
})
