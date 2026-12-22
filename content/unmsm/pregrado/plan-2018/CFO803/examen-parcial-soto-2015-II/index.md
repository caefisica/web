---
title: "Física Nuclear I: examen parcial 2015-II (Soto)"
layout: "exam"
exam: "Examen parcial (Soto)"
semester: "2015-II"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(5 puntos) La interacción nuclear fuerte es una de las cuatro fuerzas o
interacciones fundamentales que el modelo estándar actual de la Física establece
para explicar las interacciones entre las partículas conocidas.

- A. Enumere y explique detalladamente tres de las características distintivas
  de la interacción mencionada.
- B. De considerar núcleos tales como ${}^4_2\text{He}$, ${}^8_4\text{Be}$ y
  ${}^{16}_8\text{O}$, ¿cómo explicaría usted el hecho de que las fuerzas
  nucleares no dependen de las cargas eléctricas?
- C. En la naturaleza no se encuentran estados ligados del deuterio
  caracterizados por un momento angular de spin dado por $\vec S = 0$, ¿qué
  conclusión puede extraer de este resultado?

{{< details "Solución" >}}

**A. Tres características.**

- **Es la más intensa.** A distancias de 1 a 2 fm supera unas cien veces a la
  repulsión eléctrica entre protones. Por eso existen núcleos con muchos
  protones, con energías de enlace de unos 8 MeV por nucleón.
- **Es de corto alcance.** Se vuelve despreciable más allá de unos 2 o 3 fm.
  Cada nucleón solo interactúa con sus vecinos, la fuerza se satura y la energía
  de enlace por nucleón es casi constante. A menos de unos 0,5 fm se vuelve
  repulsiva, y por eso la densidad nuclear no crece con $A$.
- **No depende de la carga.** A igual estado de espín y movimiento, las fuerzas
  $pp$, $nn$ y $np$ son casi iguales. Los niveles de energía de los núcleos
  espejo son por eso muy parecidos.

También depende del espín de los nucleones, como se ve en la parte C.

**B.** Los tres núcleos tienen igual número de protones y de neutrones. Si la
fuerza $nn$ fuera más atractiva que la $pp$ o la $np$, los núcleos ligeros más
ligados tendrían un exceso de neutrones, y si lo fuera la $pp$, un exceso de
protones. En cambio, en los núcleos ligeros, donde la repulsión eléctrica pesa
poco, los más ligados tienen $N = Z$. El protón y el neutrón llenan los mismos
niveles, dos de cada tipo por estado orbital, y esto da núcleos muy ligados
cuando $N = Z$ es par:

| Núcleo          | $B$ (MeV) | $B/A$ (MeV) |
| --------------- | --------- | ----------- |
| $^4\text{He}$   | $28{,}3$  | $7{,}07$    |
| $^8\text{Be}$   | $56{,}5$  | $7{,}06$    |
| $^{16}\text{O}$ | $127{,}6$ | $7{,}98$    |

Para la fuerza nuclear, el protón y el neutrón son la misma partícula. La carga
solo interviene por la repulsión eléctrica, que es mucho menor en estos núcleos.

**C.** La fuerza nuclear depende del espín. El deuterio solo existe con $S = 1$,
es decir, con los espines del protón y del neutrón paralelos, y energía de
enlace de $2{,}22\ \text{MeV}$. Con $S = 0$ la atracción es menor y no alcanza
para ligar el par. Si la fuerza no dependiera del espín, los dos estados
tendrían la misma energía.

De aquí se entiende también por qué no existen núcleos de dos neutrones o de dos
protones: en el estado de menor energía, el principio de Pauli los obliga a
tener $S = 0$.

{{< /details >}}

## Problema 2

(10 puntos) En 1935, Weizsäker, sobre la base de una analogía, sugerida por
Bohr, en la que establece que el comportamiento de la materia nuclear es similar
al de una gota de líquido, se da a conocer el modelo de la gota líquida del
núcleo.

- A. Analice detalladamente las hipótesis de partida de dicho modelo y
  justifique su validez para el núcleo atómico.
- B. Analice e interprete físicamente cada uno de los términos que aparecen en
  la fórmula semi-empírica de Weizsäker para la energía de enlace mostrada a
  continuación:

$$
B(A,Z) = \alpha A - \beta A^{2/3} - \gamma\frac{Z^2}{A^{1/3}} - \varepsilon\frac{\left(\frac{A}{2} - Z\right)^2}{A} \pm \delta
$$

- C. Si la fórmula semi-empírica de Weizsäker se expresa en términos de la masa
  del núcleo y de sus componentes, pueden deducirse las llamadas parábolas de
  estabilidad, cuyo mínimo se evalúa según:

$$
Z = \frac{92{,}78A}{184 + 1{,}44A^{2/3}}
$$

Utilice la expresión anterior para predecir el carácter beta-activo del núcleo
$^{103}\text{Ag}$.

{{< details "Solución" >}}

**A. Hipótesis.**

- **La materia nuclear es incompresible.** Todos los núcleos tienen casi la
  misma densidad, como las gotas de un mismo líquido. Lo confirma la dispersión
  de electrones: $R = r_0A^{1/3}$, así que el volumen es proporcional a $A$.
- **Las fuerzas son de corto alcance y se saturan.** Cada nucleón interactúa
  solo con sus vecinos, como las moléculas de un líquido. Lo confirma que $B/A$
  sea casi constante, unos 8 MeV. Si cada nucleón interactuara con todos los
  demás, $B$ crecería como $A^2$.
- **La fuerza es la misma entre todos los nucleones.** No depende de la carga, y
  el núcleo es una esfera con la carga $Ze$ repartida de modo uniforme.

La analogía tiene límites. Los nucleones cumplen el principio de Pauli y forman
capas. Por eso hacen falta los términos de asimetría y de apareamiento, que no
existen en una gota, y el modelo no explica los números mágicos.

**B. Términos.**

- **Volumen, $\alpha A$.** Cada nucleón aporta la misma energía al unirse con
  sus vecinos. Es el término principal, con $\alpha \approx 15{,}6\ \text{MeV}$.
- **Superficie, $-\beta A^{2/3}$.** Los nucleones de la superficie tienen menos
  vecinos y están menos ligados. La superficie es proporcional a $R^2$, es
  decir, a $A^{2/3}$. Pesa más en los núcleos ligeros.
- **Coulomb, $-\gamma Z^2/A^{1/3}$.** Los protones se repelen. La energía de una
  esfera con carga uniforme es $\frac35ke^2Z^2/R$, y $R$ es proporcional a
  $A^{1/3}$. Crece con $Z$ y limita el tamaño de los núcleos.
- **Asimetría, $-\varepsilon(A/2 - Z)^2/A$.** Es un efecto del principio de
  Pauli. Con $N \neq Z$, los nucleones en exceso deben ocupar niveles más altos.
  El término se anula cuando $Z = A/2$.
- **Apareamiento, $\pm\delta$.** Los nucleones iguales forman pares de espín
  total cero. Es $+\delta$ si $Z$ y $N$ son pares, $-\delta$ si ambos son
  impares y $0$ si $A$ es impar.

**C.** Para $A = 103$, $A^{2/3} = 21{,}97$ y

$$
Z = \frac{92{,}78(103)}{184 + 1{,}44(21{,}97)} = \frac{9556}{215{,}6} = 44{,}3.
$$

La plata tiene $Z = 47$, mayor que el valor del mínimo: el $^{103}\text{Ag}$
está en la rama de la parábola con exceso de protones. Es, entonces,
beta-activo, y para acercarse al mínimo debe convertir protones en neutrones. Lo
hace por emisión de positrones o por captura electrónica:

$$
\,{}^{103}_{47}\text{Ag} \rightarrow {}^{103}_{46}\text{Pd} + e^+ + \nu_e.
$$

El paladio 103 todavía tiene $Z$ mayor que el mínimo y decae por captura
electrónica al ${}^{103}_{45}\text{Rh}$, el único isóbaro estable con $A = 103$.
Los datos lo confirman: la semivida del $^{103}\text{Ag}$ es de unos 66 min y la
del $^{103}\text{Pd}$, de 17 días.

{{< /details >}}

## Problema 3

(5 puntos) El núcleo de ${}^{27}_{14}\text{Si}$ decae a su núcleo espejo
${}^{27}_{13}\text{Al}$ mediante emisión positrónica. La energía máxima del
positrón, (energía cinética + $m_ec^2$), vale 3,48 MeV. Suponga que:

- La diferencia de masa entre los núcleos se debe exclusivamente a la energía
  coulombiana.
- Los núcleos tienen forma esférica con carga $Ze$ y radio $R$.
- El radio del núcleo se expresa como $r_0A^{1/3}$.

Estime el valor de $r_0$ y discuta la validez del mismo.

{{< details "Solución" >}}

**Diferencia de energía eléctrica.** Una esfera con carga uniforme $Ze$ y radio
$R$ tiene energía $\frac35Z^2ke^2/R$. Al pasar de $Z = 14$ a $Z = 13$, con el
mismo $R$,

$$
\Delta E_C = \frac35\,\frac{ke^2}{R}\left(14^2 - 13^2\right) = \frac{(0{,}6)(1{,}44)(27)}{3\,r_0} = \frac{7{,}78\ \text{MeV·fm}}{r_0},
$$

porque $27^{1/3} = 3$.

**Balance de energía.** Cuando el positrón tiene su energía máxima, el neutrino
casi no lleva energía. El retroceso del núcleo es despreciable, así que la
diferencia de masa entre los núcleos es

$$
\left[M(\text{Si}) - M(\text{Al})\right]c^2 = 3{,}48\ \text{MeV}.
$$

**Lectura literal.** Si toda esta diferencia es eléctrica, $r_0 =
7{,}78/3{,}48 = 2{,}2\ \text{fm}$.

**Con la masa de los nucleones.** El silicio tiene un protón más y un neutrón
menos que el aluminio, y el neutrón pesa $1{,}29\ \text{MeV}$ más que el protón.
La energía eléctrica debe cubrir también esa diferencia:

$$
\Delta E_C = 3{,}48 + 1{,}29 = 4{,}77\ \text{MeV}, \qquad r_0 = \frac{7{,}78}{4{,}77} = 1{,}63\ \text{fm}.
$$

**Validez.** La dispersión de electrones da $r_0 \approx 1{,}2\ \text{fm}$. El
resultado tiene el orden correcto, pero es alto. Influyen tres causas:

- La energía del enunciado es menor que la medida. Las masas atómicas dan una
  energía total máxima de $4{,}30\ \text{MeV}$, y con ella $r_0 =
  7{,}78/5{,}59 = 1{,}39\ \text{fm}$.
- Un protón no se repele a sí mismo. Con $Z(Z-1)$ en lugar de $Z^2$, el factor
  27 baja a 26.
- El protón que se transforma está en un nivel exterior y su carga no se reparte
  de modo uniforme en el núcleo.

{{< /details >}}
