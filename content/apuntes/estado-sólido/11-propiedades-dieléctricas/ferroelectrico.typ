#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Landau theory of a continuous transition: P ∝ √(T_c − T), and 1/ε_st, which
// is proportional to ω_T², equals (T − T_c)/C above T_c and 2(T_c − T)/C below.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let tc = 4.2
  let alto = 3.4
  let ts = range(0, 101).map(i => tc * (1 - calc.pow(1 - i / 100, 2)))
  line((0, 0), (8.6, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, alto + 0.6), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line(..ts.map(t => (t, alto * 0.9 * calc.sqrt(1 - t / tc))), stroke: 1.6pt + calido)
  line((tc - 1.9, 3.04), (tc, 0), (tc + 3.8, 3.04), stroke: 1.6pt + acento)
  line((tc, 0), (tc, -0.12), stroke: 0.8pt + tinta)
  content((tc, -0.2), $T_c$, anchor: "north")
  content((8.7, 0), $T$, anchor: "west")
  content((0.4, 2.6), text(fill: calido)[$P$], anchor: "north")
  content((tc + 3.2, 3.2), text(fill: acento)[$1 \/ epsilon_"st" prop omega_T^2$], anchor: "south")
  content((1.6, -0.25), text(fill: tenue)[ferroeléctrico], anchor: "north")
  content((6.6, -0.25), text(fill: tenue)[paraeléctrico], anchor: "north")
})
