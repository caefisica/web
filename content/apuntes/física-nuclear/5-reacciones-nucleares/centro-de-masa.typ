#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let bola(x, y, r, color, t) = {
    circle((x, y), radius: r, fill: color.transparentize(75%), stroke: 1pt + color)
    content((x, y), t)
  }
  let flecha(x1, x2, y, color, t) = {
    line((x1, y), (x2, y), stroke: 1.2pt + color, mark: (end: "stealth", fill: color))
    content(((x1 + x2) / 2, y + 0.32), text(fill: color)[#t])
  }

  content((-0.2, 2.2), [laboratorio], anchor: "east")
  bola(0.8, 2.2, 0.32, acento, $a$)
  flecha(1.25, 3.05, 2.2, acento, $arrow(p)$)
  bola(6, 2.2, 0.48, calido, $X$)
  content((6, 1.45), [en reposo])

  content((-0.2, 0), [centro de masa], anchor: "east")
  bola(0.8, 0, 0.32, acento, $a$)
  flecha(1.25, 2.45, 0, acento, $arrow(p)^*$)
  bola(6, 0, 0.48, calido, $X$)
  flecha(5.4, 4.2, 0, calido, $-arrow(p)^*$)
})
