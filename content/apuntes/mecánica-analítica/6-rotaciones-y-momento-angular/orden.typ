#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Two rotations by a right angle, in both orders, applied to a vector along z.
#let p(x, y, z) = (y - 0.55 * x, z - 0.42 * x)
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let cuadro(ox, oy, v, nombre) = {
    let q(x, y, z) = { let (a, b) = p(x, y, z); (a + ox, b + oy) }
    line(q(0, 0, 0), q(2.3, 0, 0), stroke: eje, mark: punta)
    line(q(0, 0, 0), q(0, 2, 0), stroke: eje, mark: punta)
    line(q(0, 0, 0), q(0, 0, 2), stroke: eje, mark: punta)
    content(q(2.6, 0, 0), $x$)
    content(q(0, 2.25, 0), $y$)
    content(q(0, 0, 2.25), $z$)
    line(q(0, 0, 0), q(..v), ..vec(acento))
    content((ox + 0.3, oy - 1.65), nombre)
  }
  let paso(x, y, t) = {
    line((x, y), (x + 1.3, y), stroke: (paint: calido, thickness: 1pt), mark: (end: "stealth", fill: calido))
    content((x + 0.65, y + 0.15), t, anchor: "south")
  }
  cuadro(0, 0, (0, 0, 1.5), $arrow(r)$)
  paso(2.7, 0.7, $R_y$)
  cuadro(5.8, 0, (1.7, 0, 0), $R_y arrow(r)$)
  paso(8.5, 0.7, $R_z$)
  cuadro(11.6, 0, (0, 1.5, 0), $R_z R_y arrow(r)$)
  cuadro(0, -5, (0, 0, 1.5), $arrow(r)$)
  paso(2.7, -4.3, $R_z$)
  cuadro(5.8, -5, (0, 0, 1.5), $R_z arrow(r)$)
  paso(8.5, -4.3, $R_y$)
  cuadro(11.6, -5, (1.7, 0, 0), $R_y R_z arrow(r)$)
})
