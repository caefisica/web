#import "/assets/typst/figura.typ": *
#import "/assets/typst/esfera.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let casos = (
    ([estrella 1: $phi = 43 degree$], 43deg, 290deg, 67.5deg, 62.283deg),
    ([estrella 2: $phi = -15 degree$], -15deg, 70deg, 334deg, 11.15deg),
    ([estrella 3: $phi = -45 degree$], -45deg, 115deg, 233.5deg, -55deg),
  )
  for (i, (titulo, latitud, desde, horario, declinacion)) in casos.enumerate() {
    let c = (5.9 * calc.rem(i, 3), -5.6 * calc.quo(i, 3))
    let e = boveda(desde, radio: 1.8, centro: c)
    celeste(e, latitud)
    astro(e, ecuatorial(horario, declinacion, latitud), latitud)
    content(suma(c, (0, 2.7)), titulo)
  }
})
