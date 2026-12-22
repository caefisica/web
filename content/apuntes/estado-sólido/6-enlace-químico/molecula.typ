#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The H2+ molecule with 1s orbitals. Energies in eV from a hydrogen atom and a
// distant proton, against the distance between the protons in angstroms.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ex, ey) = (1.9, 0.55)
  let energia(signo, x) = {
    let r = x / 0.5292
    let s = calc.exp(-r) * (1 + r + r * r / 3)
    let directa = -1 / r + (1 + 1 / r) * calc.exp(-2 * r)
    let cruzada = -(1 + r) * calc.exp(-r)
    27.211 * (1 / r + (directa + signo * cruzada) / (1 + signo * s))
  }
  let curva(signo, desde) = range(0, 121).map(i => {
    let x = desde + (4 - desde) * i / 120
    (x * ex, energia(signo, x) * ey)
  })

  line((0, 0), (4 * ex + 0.3, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, -2.6 * ey), (0, 6.6 * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((0.15, 6.6 * ey), [$E$ (eV)], anchor: "west")
  content((4 * ex + 0.4, 0), [$R$ (Å)], anchor: "west")
  for y in (-2, 2, 4, 6) {
    line((-0.08, y * ey), (0.08, y * ey), stroke: 0.8pt + tinta)
    content((-0.18, y * ey), if y < 0 { $-#calc.abs(y)$ } else { $#y$ }, anchor: "east")
  }
  for x in (1, 2, 3) {
    line((x * ex, -0.08), (x * ex, 0.08), stroke: 0.8pt + tinta)
    if x < 3 { content((x * ex, 0.18), $#x$, anchor: "south") } else { content((x * ex, -0.3), $#x$, anchor: "north") }
  }
  line(..curva(1, 0.62), stroke: 1.4pt + acento)
  line(..curva(-1, 1.18), stroke: 1.4pt + calido)
  circle((1.32 * ex, energia(1, 1.32) * ey), radius: 0.06, fill: acento, stroke: none)
  content((2.2 * ex, -1.75 * ey), text(fill: acento)[enlazante, $E_+$], anchor: "west")
  content((1.85 * ex, 3.4 * ey), text(fill: calido)[antienlazante, $E_-$], anchor: "west")
})
