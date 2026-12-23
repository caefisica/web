#import "/assets/typst/figura.typ": *
#import "/assets/typst/esfera.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (e, latitud) = (boveda(245deg), 25deg)
  celeste(e, latitud)
  astro(e, horizontal(230deg, 33deg), latitud)
})
