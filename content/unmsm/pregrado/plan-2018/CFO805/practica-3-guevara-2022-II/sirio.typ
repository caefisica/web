#import "/assets/typst/figura.typ": *
#import "/assets/typst/esfera.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (e, latitud) = (boveda(290deg), -34.9deg)
  celeste(e, latitud)
  astro(e, ecuatorial(47.858deg, -16.717deg, latitud), latitud)
})
