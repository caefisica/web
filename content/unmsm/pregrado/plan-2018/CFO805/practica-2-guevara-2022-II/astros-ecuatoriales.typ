#import "/assets/typst/figura.typ": *
#import "/assets/typst/esfera.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let casos = (
    ([a) $H = 6^h$, $delta = 60 degree$, $phi = 35 degree$], 35deg, 290deg, 90deg, 60deg),
    ([b) $H = 11^h$, $delta = -45 degree$, $phi = 35 degree$], 35deg, 245deg, 165deg, -45deg),
    ([c) $H = 20^h$, $delta = -10 degree$, $phi = -45 degree$], -45deg, 70deg, 300deg, -10deg),
    ([d) $H = 0^h$, $delta = 25 degree$, $phi = -10 degree$], -10deg, 70deg, 0deg, 25deg),
  )
  for (i, (titulo, latitud, desde, horario, declinacion)) in casos.enumerate() {
    let c = (6.6 * calc.rem(i, 2), -5.6 * calc.quo(i, 2))
    let e = boveda(desde, radio: 1.8, centro: c)
    celeste(e, latitud)
    astro(e, ecuatorial(horario, declinacion, latitud), latitud)
    content(suma(c, (0, 2.7)), titulo)
  }
})
