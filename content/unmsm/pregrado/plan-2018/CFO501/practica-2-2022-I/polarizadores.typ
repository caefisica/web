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
  for (i, giro) in (20deg, 40deg, 60deg).enumerate() {
    disco(3 * i, giro, [disco #(i + 1)])
    line((3 * i, 0), (3 * i, 1.6), stroke: guia)
    rotulo((3 * i + 0.15, 1.45), $theta_#(i + 1)$, ancla: "west")
  }
  line((-2.1, -0.75), (-2.1, 0.75), stroke: segundo, mark: (start: "stealth", end: "stealth", fill: calido))
  rotulo((-2.1, 0.75), text(calido, $E_0$), ancla: "south")
  rotulo((-1.2, 0), $I_i$, ancla: "south", sep: 0.15)
  rotulo((7.7, 0), $I_f$, ancla: "south", sep: 0.15)
})
