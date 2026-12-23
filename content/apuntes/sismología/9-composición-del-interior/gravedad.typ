#import "/assets/typst/figura.typ": *
#show: figura

// PREM: depth (km), gravity (m/s²), pressure (GPa).
#let prem = (
  (0, 9.82, 0), (200, 9.90, 6.5), (410, 9.98, 13.7), (670, 10.02, 23.8),
  (1500, 9.94, 62.2), (2500, 10.26, 113.5), (2891, 10.69, 135.8), (3500, 9.23, 198.8),
  (4500, 6.39, 287.2), (5150, 4.40, 329), (6000, 1.36, 360.8), (6371, 0, 364),
)
#lienzo({
  import cetz.draw: *
  let g = plano((0, 6371), (0, 12), ancho: 5, alto: 3.8)
  marco(g, xs: (0, 2000, 4000, 6000), ys: (0, 5, 10), nombres: ([km], $g$ + [ (m/s²)]))
  line(en(g, 2891, 0), en(g, 2891, 12), stroke: guia)
  line(..prem.map(f => en(g, f.at(0), f.at(1))), stroke: objeto)
  group({
    translate((7.6, 0))
    let p = plano((0, 6371), (0, 400), ancho: 5, alto: 3.8)
    marco(p, xs: (0, 2000, 4000, 6000), ys: (0, 100, 200, 300), nombres: ([km], $P$ + [ (GPa)]))
    line(en(p, 2891, 0), en(p, 2891, 400), stroke: guia)
    line(..prem.map(f => en(p, f.at(0), f.at(2))), stroke: segundo)
  })
})
