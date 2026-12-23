#import "/assets/typst/figura.typ": *
#import "/assets/typst/esfera.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (e, latitud) = (boveda(112deg), -35deg)
  celeste(e, latitud)
  astro(e, horizontal(75deg, 35deg), latitud)
})
