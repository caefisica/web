// Flowcharts. A figure imports this file after figura.typ.

#import "@preview/cetz:0.5.3"
#import "colores.typ": *
#import "dibujo.typ": *

#let alto = 0.8
#let ancho = 4.4

/// One box centred on `p`. `forma` is "extremo" (start and end), "paso" (a
/// calculation), "dato" (input and output) or "condicion".
#let caja(p, forma, cuerpo) = {
  import cetz.draw: *
  let (w, h) = (ancho / 2, alto / 2)
  let q(x, y) = suma(p, (x, y))
  let trazo = acento + 0.9pt
  if forma == "extremo" {
    rect(q(-1.1, -h), q(1.1, h), radius: h, stroke: trazo)
  } else if forma == "dato" {
    line(q(-w - 0.25, -h), q(w - 0.25, -h), q(w + 0.25, h), q(-w + 0.25, h), close: true, stroke: trazo)
  } else if forma == "condicion" {
    line(q(-w * 0.8, 0), q(0, -0.6), q(w * 0.8, 0), q(0, 0.6), close: true, fill: relleno, stroke: trazo)
  } else {
    rect(q(-w, -h), q(w, h), stroke: trazo)
  }
  content(p, text(size: 0.85em, cuerpo))
}

/// A counting loop: the boxes before it, its condition, the boxes it repeats
/// and the boxes that follow when the condition fails. A box is a pair
/// `(forma, cuerpo)`.
#let lazo(antes, condicion, cuerpo, despues) = {
  let paso = 1.35
  let y(i) = -i * paso
  let baja(x, i, j, desde: alto / 2, hasta: alto / 2) = flecha((x, y(i) - desde), (x, y(j) + hasta))
  for (i, c) in antes.enumerate() {
    caja((0, y(i)), ..c)
    baja(0, i, i + 1, hasta: if i == antes.len() - 1 { 0.6 } else { alto / 2 })
  }
  let k = antes.len()
  caja((0, y(k)), "condicion", condicion)
  baja(0, k, k + 1, desde: 0.6)
  rotulo((0, y(k) - 0.78), text(size: 0.85em)[sí], ancla: "west")
  for (i, c) in cuerpo.enumerate() {
    caja((0, y(k + 1 + i)), ..c)
    if i > 0 { baja(0, k + i, k + 1 + i) }
  }
  let u = k + cuerpo.len()
  let (izq, der) = (-ancho / 2 - 1.1, ancho + 1.2)
  cetz.draw.line((-ancho / 2, y(u)), (izq, y(u)), (izq, y(k)), stroke: eje)
  flecha((izq, y(k)), (-ancho * 0.4, y(k)))
  cetz.draw.line((ancho * 0.4, y(k)), (der, y(k)), stroke: eje)
  rotulo((ancho * 0.4 + 0.1, y(k)), text(size: 0.85em)[no], ancla: "south-west", sep: 0.08)
  for (i, c) in despues.enumerate() {
    caja((der, y(k + 1 + i)), ..c)
    baja(der, k + i, k + 1 + i, desde: if i == 0 { 0 } else { alto / 2 })
  }
}
