#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  esfera-de-aguja(100, 20, 4, 70, [mA])
})
