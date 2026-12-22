#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Potential energy of an electron near a charge +e in copper, bare and
// screened, with the Thomas-Fermi length 0.553 Å. Energies in eV, r in Å.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (longitud, coulomb) = (0.553, 14.4)
  let (ex, ey) = (2.6, 0.09)
  let curva(f, desde) = range(0, 101).map(i => {
    let r = desde + (3.2 - desde) * i / 100
    (r * ex, f(r) * ey)
  })
  line((0, 0), (3.4 * ex, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, -50 * ey), (0, 0.6), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((3.4 * ex + 0.1, 0), $r " (Å)"$, anchor: "west")
  content((0.15, 0.6), [energía (eV)], anchor: "west")
  for r in (1, 2, 3) {
    line((r * ex, 0), (r * ex, 0.1), stroke: 0.8pt + tinta)
    content((r * ex, 0.18), [#r], anchor: "south")
  }
  for u in (20, 40) {
    line((0, -u * ey), (-0.1, -u * ey), stroke: 0.8pt + tinta)
    content((-0.2, -u * ey), $-#u$, anchor: "east")
  }
  line(..curva(r => -coulomb / r, 0.288), stroke: (paint: tenue, thickness: 1.2pt, dash: "dashed"))
  line(..curva(r => -coulomb / r * calc.exp(-r / longitud), 0.194), stroke: 1.5pt + acento)
  line((longitud * ex, 0), (longitud * ex, -50 * ey), stroke: (paint: tenue, thickness: 0.5pt, dash: "dotted"))
  content((longitud * ex + 0.1, -47 * ey), text(fill: tenue)[$r = lambda$], anchor: "west")
  content((1.75 * ex, -11 * ey), text(fill: tenue)[carga sola], anchor: "north")
  content((1.75 * ex, -1.6 * ey), text(fill: acento)[en el cobre], anchor: "north")
})
