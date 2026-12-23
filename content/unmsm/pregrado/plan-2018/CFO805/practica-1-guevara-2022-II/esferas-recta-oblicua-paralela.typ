#import "/assets/typst/figura.typ": *
#import "/assets/typst/esfera.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let casos = (([recta: $phi = 0 degree$], 0deg, (-50, -25, 25, 50)), ([oblicua: $phi = -34 degree 54'$], -34.9deg, (-70, -25, 25)), ([paralela: $phi = -90 degree$], -90deg, (-50, -25)))
  for (i, (titulo, latitud, declinaciones)) in casos.enumerate() {
    let c = (5.9 * i, 0)
    let e = boveda(112deg, radio: 1.8, centro: c)
    let polo = latitud == -90deg
    celeste(e, latitud, cardinales: not polo, polos: not polo)
    for d in declinaciones { paralelo(e, d * 1deg, latitud) }
    if polo {
      rotulo(suma(sitio(e, (0, 0, 1)), (0.2, 0.3)), text(size: 0.9em, calido)[$=$ PSC], ancla: "west", sep: 0)
      rotulo(suma(sitio(e, (0, 0, -1)), (0.28, -0.32)), text(size: 0.9em, calido)[$=$ PNC], ancla: "west", sep: 0)
    }
    content(suma(c, (0, 2.7)), titulo)
  }
})
