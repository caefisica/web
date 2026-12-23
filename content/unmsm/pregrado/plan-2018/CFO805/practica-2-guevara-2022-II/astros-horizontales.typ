#import "/assets/typst/figura.typ": *
#import "/assets/typst/esfera.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let casos = (
    ([a) $A = 160 degree$, $h = -10 degree$, $phi = -30 degree$], -30deg, 115deg, horizontal(160deg, -10deg)),
    ([b) $A = 90 degree$, $h = 20 degree$, $phi = 60 degree$], 60deg, 115deg, horizontal(90deg, 20deg)),
    ([c) $A = 210 degree$, $h = 60 degree$, $phi = -45 degree$], -45deg, 245deg, horizontal(210deg, 60deg)),
    ([d) $A = 315 degree$, $h = 0 degree$, $phi = -10 degree$], -10deg, 290deg, horizontal(315deg, 0deg)),
  )
  for (i, (titulo, latitud, desde, v)) in casos.enumerate() {
    let c = (6.6 * calc.rem(i, 2), -5.6 * calc.quo(i, 2))
    let e = boveda(desde, radio: 1.8, centro: c)
    celeste(e, latitud)
    astro(e, v, latitud)
    content(suma(c, (0, 2.7)), titulo)
  }
})
