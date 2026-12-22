#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let ejes(ox, g, color) = {
    let u(t, r) = (ox + r * calc.cos(t), r * calc.sin(t))
    line((ox, 0), u(0deg, 4), stroke: eje, mark: punta)
    line((ox, 0), u(90deg, 4), stroke: eje, mark: punta)
    content(u(0deg, 4.3), $x$)
    content(u(90deg, 4.3), $y$)
    let otro = (paint: calido, thickness: 0.8pt)
    let pc = (end: "stealth", fill: calido)
    line((ox, 0), u(g, 4), stroke: otro, mark: pc)
    line((ox, 0), u(90deg + g, 4), stroke: otro, mark: pc)
    content(u(g, 4.35), $x'$)
    content(u(90deg + g, 4.35), $y'$)
    arc(u(0deg, 1.9), start: 0deg, stop: g, radius: 1.9, stroke: eje, mark: punta)
    content(u(g / 2, 2.3), $theta$)
    line((ox, 0), u(50deg, 3.4), ..vec(acento))
    content(u(50deg, 3.75), $arrow(r)$)
  }
  ejes(0, 25deg, calido)
  ejes(7.5, -25deg, calido)
  content((1.6, -2.4), [antihorario])
  content((9.1, -2.4), [horario])
})
