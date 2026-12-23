#import "/assets/typst/figura.typ": *
#import "/assets/typst/esfera.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (e, latitud) = (boveda(112deg), -34.9deg)
  celeste(e, latitud)
  paralelo(e, -70deg, latitud, trazo: (paint: calido, thickness: 1.6pt))
  punto-esfera(e, horizontal(180deg, 54.9deg), nombre: [CS], sep: 0.5)
  punto-esfera(e, horizontal(180deg, 14.9deg), nombre: [CI], sep: 0.5)
})
