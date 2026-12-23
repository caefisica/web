// What a figure in content/ starts with:
//   #import "/assets/typst/figura.typ": *
//   #show: figura
// It sets the page and brings the colours, the shared parts and cetz.

#import "@preview/cetz:0.5.3"
#import "colores.typ": *
#import "dibujo.typ": *
#import "graficas.typ": *

#let figura(body) = {
  set page(width: auto, height: auto, margin: 2pt, fill: none)
  // 12pt prints at 16px, the size of the page's text.
  set text(font: "New Computer Modern", size: 12pt, fill: tinta, lang: "es")
  body
}

/// The canvas of a figure. One unit is 1 cm unless `escala` changes it.
#let lienzo(escala: 1, body) = cetz.canvas(length: escala * 1cm, body)
