#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// An electron crossing the surface keeps the component of k along it. The
// lengths are those of question 6: 1.96 outside at 30 degrees, and 2.53 for
// the normal component inside, in 1/Å.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let s = 1.25
  let (par, fuera, dentro) = (0.978, 1.694, 2.532)
  let p = par * s
  rect((-3.4, -4), (3.4, 0), fill: acento.transparentize(85%), stroke: none)
  line((-3.4, 0), (3.4, 0), stroke: 1.2pt + tinta)
  line((0, -3.9), (0, 3.1), stroke: (paint: tenue, thickness: 0.8pt, dash: "dashed"))
  content((-3.3, 0.12), [vacío], anchor: "south-west")
  content((-3.3, -0.12), [cristal], anchor: "north-west")
  line((-p, -dentro * s), (0, 0), stroke: 1.6pt + acento, mark: (end: "stealth", fill: acento))
  content((-p - 0.1, -dentro * s + 0.4), text(fill: acento)[$bold(k)_"dentro"$], anchor: "east")
  line((0, 0), (p, fuera * s), stroke: 1.6pt + calido, mark: (end: "stealth", fill: calido))
  content((p + 0.1, fuera * s), text(fill: calido)[$bold(k)_"fuera"$], anchor: "west")
  line((-p, -dentro * s), (0, -dentro * s), stroke: 0.9pt + tinta, mark: (end: "stealth", fill: tinta, scale: 0.7))
  content((-p / 2, -dentro * s - 0.1), $k_parallel$, anchor: "north")
  line((0, fuera * s), (p, fuera * s), stroke: 0.9pt + tinta, mark: (end: "stealth", fill: tinta, scale: 0.7))
  content((p / 2, fuera * s + 0.1), $k_parallel$, anchor: "south")
  arc((0, 1.1), start: 90deg, stop: 60deg, radius: 1.1, stroke: 0.8pt + tinta)
  content((0.38, 1.33), $theta$)
  line((-2.6, 2.6), (-0.12, 0.12), stroke: (paint: tenue, thickness: 1.1pt, dash: "dotted"), mark: (end: "stealth", fill: tenue))
  content((-2.0, 2.3), text(fill: tenue)[$h nu$], anchor: "south-west")
})
