#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let alto = 1.7
  let paso = 4.6
  // A photon: a short sine wave that ends in an arrow.
  let foton(x, y) = {
    line(..range(41).map(i => (x + i * 0.022, y + 0.11 * calc.sin(i * 27deg))), stroke: 1pt + calido)
    line((x + 0.88, y), (x + 1.08, y), stroke: 1pt + calido, mark: (end: "stealth", fill: calido))
  }
  let niveles(x, nombre) = {
    line((x - 0.7, 0), (x + 0.7, 0), stroke: 1.3pt + tinta)
    line((x - 0.7, alto), (x + 0.7, alto), stroke: 1.3pt + tinta)
    content((x, -0.75), nombre)
  }
  let salto(x, desde, hasta) = {
    line((x, desde), (x, hasta), stroke: 1.1pt + acento, mark: (end: "stealth", fill: acento))
    circle((x, desde), radius: 0.12, fill: fondo, stroke: 1pt + acento)
    circle((x, hasta), radius: 0.12, fill: acento, stroke: none)
  }

  niveles(0, [absorción])
  salto(0, 0, alto)
  foton(-1.6, alto / 2)

  niveles(paso, [emisión espontánea])
  salto(paso, alto, 0)
  foton(paso + 0.4, alto / 2)

  niveles(2 * paso, [emisión estimulada])
  salto(2 * paso, alto, 0)
  foton(2 * paso - 1.6, alto / 2)
  foton(2 * paso + 0.4, alto / 2 + 0.2)
  foton(2 * paso + 0.4, alto / 2 - 0.2)

  content((-1, 0), $E_1$, anchor: "east")
  content((-1, alto), $E_2$, anchor: "east")
})
