#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let k = 0.75
  flecha((-3, 0), (1.8, 0))
  flecha((0, -6.2), (0, 1.3))
  let a = polar(k, 30deg)
  let b = polar(3 * k, -90deg, desde: a)
  let c = polar(6 * k, 240deg, desde: b)
  flecha((0, 0), a, nombre: text(acento, $E_1$), ancla: "south", sep: 0.08, color: acento, grosor: 1.3pt)
  flecha(a, b, nombre: text(acento, $E_2$), en: 0.5, ancla: "west", color: acento, grosor: 1.3pt)
  flecha(b, c, nombre: text(acento, $E_3$), en: 0.6, ancla: "north-west", sep: 0.05, color: acento, grosor: 1.3pt)
  flecha((0, 0), c, nombre: text(calido, $E$), en: 0.5, ancla: "east", sep: 0.15, color: calido, grosor: 1.5pt)
})
