---
title: "Física Nuclear I: examen parcial 2019-II (Bravo)"
layout: "exam"
exam: "Examen parcial (Bravo)"
semester: "2019-II"
author: "jorge-aurelio-bravo-cabrejos"
date: 2026-12-22
draft: false
math: true
---

El examen dura dos horas.

## Problema 1

(5 puntos) Defina los siguientes conceptos:

- a) Hadrones
- b) Espín nuclear
- c) Espín intrínseco de los nucleones
- d) Isospín de los nucleones
- e) Nucleídos imagen

{{< details "Solución" >}}

- a) **Hadrones.** Partículas compuestas de quarks que sienten la interacción
  fuerte. Los bariones, como el protón ($uud$) y el neutrón ($udd$), tienen tres
  quarks y espín semientero. Los mesones, como el pion, tienen un quark y un
  antiquark y espín entero.
- b) **Espín nuclear.** Es el momento angular total $I$ del núcleo en reposo: la
  suma de los momentos angulares orbitales y de los espines de todos sus
  nucleones. Es entero si $A$ es par y semientero si $A$ es impar. En el estado
  fundamental de los núcleos par-par vale $I = 0$.
- c) **Espín intrínseco de los nucleones.** Es el momento angular propio del
  protón y del neutrón, que no depende de su movimiento. Ambos tienen $s = 1/2$,
  con proyecciones $m_s = \pm 1/2$, así que son fermiones y cumplen el principio
  de exclusión de Pauli.
- d) **Isospín de los nucleones.** La interacción fuerte casi no distingue al
  protón del neutrón. Por eso se los trata como dos estados de una sola
  partícula, el nucleón, con isospín $T = 1/2$. En la convención de física de
  partículas, el protón tiene $T_3 = +1/2$ y el neutrón $T_3 = -1/2$. En un
  núcleo, $T_3 = (Z-N)/2$.
- e) **Nucleídos imagen.** También llamados núcleos espejo: dos núcleos con el
  mismo $A$ en los que se intercambian los números de protones y de neutrones,
  como $^3\text{H}$ y $^3\text{He}$, o $^{27}\text{Si}$ y $^{27}\text{Al}$. Sus
  niveles de energía son muy parecidos. La diferencia se debe sobre todo a la
  energía eléctrica, y esto muestra que la fuerza nuclear es simétrica respecto
  de la carga.

{{< /details >}}

## Problema 2

(5 puntos)

- a) Calcule la energía de enlace por nucleón de $^{40}\text{Ca}$ usando datos
  de la Tabla y del modelo de la gota líquida.
- b) Calcule la energía de enlace por nucleón de $^{54}\text{Ca}$ usando el
  modelo de la gota líquida.

{{< details "Solución" >}}

**a) Con las masas de la tabla.** La copia no incluye la tabla. Usamos las masas
atómicas $M(^1\text{H}) = 1{,}007825\ \text{u}$, $m_n = 1{,}008665\ \text{u}$ y
$M(^{40}\text{Ca}) = 39{,}962591\ \text{u}$:

$$
B = \left[20(1{,}007825) + 20(1{,}008665) - 39{,}962591\right](931{,}494\ \text{MeV}) = 342{,}1\ \text{MeV}.
$$

Entonces $B/A = 342{,}1/40 = 8{,}55\ \text{MeV}$ por nucleón.

**Con la gota líquida.** La fórmula semiempírica es

$$
B = a_vA - a_sA^{2/3} - a_c\frac{Z(Z-1)}{A^{1/3}} - a_a\frac{(N-Z)^2}{A} + \frac{a_p}{\sqrt{A}},
$$

con el último término positivo porque los dos núcleos son par-par. Tomamos
$a_v = 15{,}56$, $a_s = 17{,}23$, $a_c = 0{,}697$, $a_a = 23{,}29$ y $a_p = 12$,
en MeV. Los términos, en MeV, son:

| Término      | $^{40}\text{Ca}$ | $^{54}\text{Ca}$ |
| ------------ | ---------------- | ---------------- |
| Volumen      | $622{,}4$        | $840{,}2$        |
| Superficie   | $-201{,}5$       | $-246{,}2$       |
| Coulomb      | $-77{,}4$        | $-70{,}1$        |
| Asimetría    | $0$              | $-84{,}5$        |
| Apareamiento | $1{,}9$          | $1{,}6$          |
| Total        | $345{,}3$        | $441{,}1$        |

Para el $^{40}\text{Ca}$ resulta $B/A = 8{,}63\ \text{MeV}$, a menos de 1 % del
valor de la tabla.

**b)** Para el $^{54}\text{Ca}$, con $N = 34$, resulta $B/A = 441{,}1/54 =
8{,}17\ \text{MeV}$. Es menor que en el $^{40}\text{Ca}$ por el término de
asimetría: el núcleo tiene 14 neutrones más que protones.

{{< /details >}}

## Problema 3

(3 puntos) Utilizando la propiedad de intercambio de bosones en el caso de la
interacción fuerte deduzca la masa de los gluones que intercambian los quarks
dentro de los nucleones.

{{< details "Solución" >}}

**Relación entre masa y alcance.** Crear un bosón de masa $m$ exige una energía
$\Delta E \approx mc^2$. El principio de incertidumbre la permite durante un
tiempo $\Delta t \approx \hbar/\Delta E$. En ese tiempo el bosón recorre como
máximo

$$
R \approx c\,\Delta t = \frac{\hbar}{mc}, \qquad mc^2 \approx \frac{\hbar c}{R}.
$$

**Estimación.** Los quarks están dentro del nucleón, cuyo radio es de unos
$0{,}85\ \text{fm}$. Con $\hbar c = 197{,}3\ \text{MeV·fm}$,

$$
mc^2 \approx \frac{197{,}3}{0{,}85} \approx 230\ \text{MeV}.
$$

**Límite del argumento.** Este valor es la energía típica de un gluon encerrado
en el nucleón, no su masa en reposo. En la cromodinámica cuántica el gluon tiene
masa nula. La interacción entre quarks no pasa del tamaño del nucleón porque los
gluones llevan color e interactúan entre sí, lo que produce el confinamiento. La
relación $R \approx \hbar/(mc)$ sí funciona para la fuerza entre nucleones,
transmitida por piones: con $R \approx 1{,}4\ \text{fm}$ da unos
$140\ \text{MeV}$, la masa del pion.

{{< /details >}}

## Problema 4

(7 puntos) Considere la interacción de partículas alfa de 6 MeV con
$^9\text{Be}$ que da lugar a la formación de neutrones.

- a) Escriba la reacción nuclear de interés.
- b) Calcule el Q de esta reacción nuclear.
- c) Calcule la distancia de máximo acercamiento y compárelo con el radio del
  núcleo de $^9\text{Be}$.
- d) Calcule la rapidez con que se mueve el centro de masa.
- e) Después de la reacción, calcule la energía de los neutrones que son
  emitidos con sentido perpendicular a la velocidad de las partículas alfa
  incidentes.

{{< details "Solución" >}}

**a)** La reacción es la que usó Chadwick para descubrir el neutrón:

$$
\,{}^4_2\text{He} + {}^9_4\text{Be} \rightarrow {}^{12}_6\text{C} + {}^1_0n.
$$

**b)** Con las masas atómicas $4{,}002603$, $9{,}012183$, $12$ y
$1{,}008665\ \text{u}$,

$$
Q = (4{,}002603 + 9{,}012183 - 12 - 1{,}008665)(931{,}494\ \text{MeV}) = 5{,}70\ \text{MeV}.
$$

La reacción libera energía.

**c)** En un choque frontal, en el máximo acercamiento toda la energía cinética
relativa es energía eléctrica. La energía disponible en el sistema del centro de
masa es

$$
E_{\text{cm}} = E\,\frac{m_{\text{Be}}}{m_\alpha + m_{\text{Be}}} = 6\left(\frac{9{,}012}{13{,}015}\right) = 4{,}15\ \text{MeV}.
$$

La distancia es

$$
d = \frac{Z_1Z_2ke^2}{E_{\text{cm}}} = \frac{(2)(4)(1{,}44\ \text{MeV·fm})}{4{,}15\ \text{MeV}} = 2{,}77\ \text{fm}.
$$

El radio del $^9\text{Be}$ es $R = 1{,}2(9)^{1/3} = 2{,}50\ \text{fm}$, y la
suma de los radios de los dos núcleos es $2{,}50 + 1{,}90 = 4{,}40\ \text{fm}$.
Como $d$ es menor que esta suma, los núcleos llegan a tocarse y la reacción
puede ocurrir.

**d)** La rapidez de la partícula alfa es

$$
v_\alpha = c\sqrt{\frac{2E}{m_\alpha c^2}} = c\sqrt{\frac{12}{3728}} = 1{,}70\times10^7\ \text{m/s}.
$$

El berilio está en reposo, así que

$$
v_{\text{cm}} = \frac{m_\alpha v_\alpha}{m_\alpha + m_{\text{Be}}} = \frac{4{,}003}{13{,}015}(1{,}70\times10^7) = 5{,}2\times10^6\ \text{m/s}.
$$

**e)** El neutrón sale perpendicular al haz, así que el carbono se lleva todo el
momento inicial y el opuesto al del neutrón:

$$
p_{\text{C}}^2 = p_\alpha^2 + p_n^2 \quad\Rightarrow\quad m_{\text{C}}E_{\text{C}} = m_\alpha E_\alpha + m_nE_n.
$$

Por conservación de la energía, $E_\alpha + Q = E_n + E_{\text{C}}$. Al eliminar
$E_{\text{C}}$,

$$
E_n = \frac{Q + E_\alpha\left(1 - m_\alpha/m_{\text{C}}\right)}{1 + m_n/m_{\text{C}}} = \frac{5{,}70 + 6(1 - 0{,}3336)}{1{,}0841} = 8{,}95\ \text{MeV}.
$$

Este valor supone que el $^{12}\text{C}$ queda en su estado fundamental.

{{< /details >}}
