#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // A on the odd sites; B and C alternate on the even ones.
  let atomo(p, tipo) = {
    if tipo == "A" { circle(p, radius: 0.17, fill: acento, stroke: none) }
    if tipo == "B" { rect(suma(p, (-0.16, -0.16)), suma(p, (0.16, 0.16)), fill: calido, stroke: none) }
    if tipo == "C" { polygon(p, 6, radius: 0.21, angle: 30deg, fill: tinta, stroke: none) }
  }
  let tipo(i, j) = if calc.odd(i + j) { "A" } else if calc.even(i) { "B" } else { "C" }
  let red(n) = {
    for i in range(n) {
      line((i, -0.4), (i, n - 0.6), stroke: guia)
      line((-0.4, i), (n - 0.6, i), stroke: guia)
    }
    for i in range(n) { for j in range(n) { atomo((i, j), tipo(i, j)) } }
  }
  let leyenda(x, y) = for (i, t) in ("A", "B", "C").enumerate() {
    atomo((x, y - 0.7 * i), t)
    rotulo((x + 0.2, y - 0.7 * i), t, ancla: "west")
  }
  red(6)
  leyenda(6.1, 4)
  cota((0, -0.65), (1, -0.65), $a$, ancla: "north")
  cota((-0.65, 0), (-0.65, 1), $a$, ancla: "east")
})
