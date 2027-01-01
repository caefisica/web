#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Hydrogen energies are negative. The vertical coordinate is proportional to
// the energy above the ground state, so the continuum is at the top.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let y(e) = (e + 13.6) * 0.4
  let fin = 5.0
  let nivel(energia, cuantico, etiqueta) = {
    line((0, y(energia)), (fin, y(energia)), stroke: 1pt + tinta)
    content((-0.15, y(energia)), cuantico, anchor: "east")
    content((fin + 0.15, y(energia)), etiqueta, anchor: "west")
  }

  nivel(-13.6, $n=1$, [-13,6])
  nivel(-3.4, $n=2$, [-3,40])
  nivel(-1.51, $n=3$, [-1,51])
  line((0, y(0)), (fin, y(0)), stroke: (paint: tenue, thickness: 1pt, dash: "dashed"))
  content((-0.15, y(0)), $n=infinity$, anchor: "east")
  content((fin + 0.15, y(0)), [0], anchor: "west")
  content((fin + 0.15, y(0) + 0.35), [$E$ (eV)], anchor: "west")

  let transicion(x, desde, hasta, nombre, color, lado) = {
    line((x, y(desde)), (x, y(hasta)), stroke: 1.3pt + color, mark: (end: "stealth", fill: color))
    content((x + lado.at(0), (y(desde) + y(hasta)) / 2 + lado.at(1)), text(fill: color)[#nombre], anchor: lado.at(2))
  }

  transicion(1.0, -3.4, -13.6, [Lyα], acento, (-0.15, 0, "east"))
  transicion(2.0, -1.51, -3.4, [Hα], calido, (0.15, 0, "west"))
  transicion(3.5, -13.6, 0, [ionización], tenue, (0.15, 0, "west"))
})
