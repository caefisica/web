#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let rayo(a, b, mitad: 0.5) = recorrido((a, b), color: calido, mitad: mitad)
  let disco(x, giro, nombre) = {
    circle((x, 0), radius: (0.65, 1.2), fill: relleno, stroke: borde)
    let v = (0.65 * calc.sin(giro), 1.2 * calc.cos(giro))
    line((x - v.at(0), -v.at(1)), (x + v.at(0), v.at(1)), stroke: objeto, mark: (start: "stealth", end: "stealth", fill: acento))
    rotulo((x, -1.2), nombre, ancla: "north")
  }
  for (a, b) in ((-2.4, -0.65), (0.65, 2.35), (3.65, 5.35), (6.65, 8.3)) { rayo((a, 0), (b, 0)) }
  line((3, 0), (3, 1.6), stroke: guia)
  disco(0, 0deg, [fijo])
  disco(3, 35deg, [giratorio])
  disco(6, 90deg, [fijo])
  rotulo((3.15, 1.45), $theta = omega t$, ancla: "west")
  rotulo((-1.8, 0), $I_"max"$, ancla: "south")
  rotulo((7.7, 0), $I$, ancla: "south")
})
