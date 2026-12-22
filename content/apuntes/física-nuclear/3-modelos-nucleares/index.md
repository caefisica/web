---
title: "Modelos nucleares"
description:
  "La gota líquida explica la energía de los núcleos y el modelo de capas, sus
  números mágicos y sus espines."
lead:
  "La gota líquida explica la energía de los núcleos y el modelo de capas, sus
  números mágicos y sus espines."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 30
types: ["física"]
---

Ningún modelo simple describe todo el núcleo. La gota líquida trata a los
nucleones en conjunto y da bien la energía. El modelo de capas sigue a cada
nucleón y da bien el espín.

## La gota líquida

Un líquido tiene densidad constante, y cada molécula solo atrae a sus vecinas.
Un núcleo cumple las dos cosas. De esa analogía sale la **fórmula semiempírica**
de Weizsäcker:

$$
B = a_vA - a_sA^{2/3} - a_c\frac{Z(Z - 1)}{A^{1/3}} - a_a\frac{(N - Z)^2}{A} + \delta. \tag{1}
$$

| Término      | Qué representa                                                                         |
| ------------ | -------------------------------------------------------------------------------------- |
| Volumen      | Cada nucleón se liga a sus vecinos. Crece con $A$ porque la fuerza se satura.          |
| Superficie   | Los nucleones de afuera tienen menos vecinos. El área crece como $A^{2/3}$.            |
| Coulomb      | Los protones se repelen. Es la energía de una esfera cargada de radio $R\sim A^{1/3}$. |
| Asimetría    | Por el principio de Pauli, un exceso de neutrones ocupa niveles más altos.             |
| Apareamiento | Los nucleones iguales ganan energía de a dos.                                          |

Los coeficientes se ajustan a las masas medidas. Los de estas notas, en MeV, son
$a_v = 15.56$, $a_s = 17.23$, $a_c = 0.697$ y $a_a = 23.29$. El último término
es

$$
\delta = \begin{cases}
+12/\sqrt{A} & Z \text{ y } N \text{ pares},\\
0 & A \text{ impar},\\
-12/\sqrt{A} & Z \text{ y } N \text{ impares}.
\end{cases}
$$

Cada libro usa un juego distinto. No mezcles coeficientes de dos tablas.

**Ejemplo.** Para $^{238}\text{U}$, en MeV:

$$
B = 3703 - 662 - 942 - 285 + 1 = 1815.
$$

Son 7.63 MeV por nucleón. El valor medido es 7.57.

### El isóbaro más estable

Con $A$ fijo, la masa es una parábola en $Z$. Cambia $Z(Z - 1)$ por $Z^2$, que
es casi igual, y busca el mínimo de $M(Z)c^2 = Zm_{\text{H}}c^2 + (A -
Z)m_nc^2 - B$:

$$
Z_{\min} = \frac{A}{2}\,\frac{1 + \dfrac{(m_n - m_{\text{H}})c^2}{4a_a}}{1 + \dfrac{a_c}{4a_a}A^{2/3}} = \frac{A}{2}\,\frac{1.008}{1 + 0.0075A^{2/3}}. \tag{2}
$$

En los núcleos ligeros, $Z\approx A/2$. En los pesados, la repulsión eléctrica
favorece a los neutrones. Los núcleos a un lado del mínimo decaen hacia él:

- Con menos protones que $Z_{\min}$, decaen por $\beta^-$.
- Con más protones, por $\beta^+$ o por captura de un electrón.

**Ejemplo.** Para $A = 101$, $Z_{\min} = 43.8$. El único núcleo estable con ese
$A$ es $^{101}\text{Ru}$, con $Z = 44$.

Con $A$ impar hay una sola parábola y casi siempre un solo núcleo estable. Con
$A$ par, el apareamiento da dos parábolas: la de los núcleos impar-impar está
más arriba. Por eso puede haber dos o tres isóbaros estables.

## El modelo de capas

La gota líquida no explica por qué los núcleos con ciertos números de protones o
de neutrones están más ligados que sus vecinos. Son los **números mágicos**:

$$
2,\ 8,\ 20,\ 28,\ 50,\ 82,\ 126. \tag{3}
$$

Recuerdan a los gases nobles, y la explicación es parecida. Cada nucleón se
mueve en el potencial promedio de los demás. Los protones y los neutrones llenan
sus propios niveles, dos por estado orbital.

Un pozo solo da los tres primeros números. En 1949, Mayer, y por su lado Haxel,
Jensen y Suess, agregaron una energía que depende de cómo se orienta el espín
respecto de $\vec{\ell}$. Cada nivel con $\ell\geq1$ se parte en dos, y

$$
j = \ell + \tfrac{1}{2}\ \text{queda abajo de}\ j = \ell - \tfrac{1}{2}. \tag{4}
$$

La separación crece con $\ell$ y abre los huecos en 28, 50, 82 y 126. En cada
nivel caben $2j + 1$ nucleones iguales.

{{< svg src="capas.typ" alt="Niveles del modelo de capas de abajo hacia arriba, desde 1s un medio hasta 1g nueve medios, con cuántos nucleones caben en cada uno. Los huecos grandes están en 2, 8, 20, 28 y 50." caption="Los primeros niveles del modelo de capas. A la derecha, los nucleones que caben en cada nivel y, en color, los números mágicos. El esquema no está a escala." >}}

### Hallar el espín y la paridad

1. Si $Z$ y $N$ son pares, el estado fundamental es $0^+$.
2. Si $A$ es impar, toma el número impar, sea $Z$ o $N$.
3. Llena los niveles en orden. El último nucleón da $I = j$ y la paridad
   $(-1)^\ell$.

| Núcleo           | Nucleón solo | Nivel      | $I^\pi$         |
| ---------------- | ------------ | ---------- | --------------- |
| $^{17}\text{O}$  | Neutrón 9    | $1d_{5/2}$ | $\frac{5}{2}^+$ |
| $^{39}\text{K}$  | Protón 19    | $1d_{3/2}$ | $\frac{3}{2}^+$ |
| $^{41}\text{Ca}$ | Neutrón 21   | $1f_{7/2}$ | $\frac{7}{2}^-$ |

Los tres coinciden con lo medido. Los primeros estados excitados suelen salir al
subir ese nucleón al nivel siguiente. El orden de los niveles muy cercanos puede
cambiar de un núcleo a otro, sobre todo lejos de los números mágicos.

## Otros dos modelos

**Gas de Fermi.** Los nucleones llenan los niveles de una caja del tamaño del
núcleo. Con $N = Z$ y $r_0 = 1.2$ fm, el momento del más rápido es

$$
p_Fc = \frac{\hbar c}{r_0}\left(\frac{9\pi}{8}\right)^{1/3} = 250\ \text{MeV}, \qquad E_F = \frac{p_F^2}{2m} = 33\ \text{MeV}. \tag{5}
$$

El último nucleón está ligado con unos 8 MeV, así que el pozo mide unos 40 MeV
de profundidad. Este modelo explica el término de asimetría.

**Modelo colectivo.** Lejos de los números mágicos, muchos núcleos no son
esféricos y giran como un cuerpo. Si $Z$ y $N$ son pares, sus niveles son

$$
E_I = \frac{\hbar^2}{2\mathcal{J}}I(I + 1), \qquad I = 0, 2, 4, \dots \tag{6}
$$

con $\mathcal{J}$ el momento de inercia. En $^{238}\text{U}$, los dos primeros
niveles excitados están a 44.9 y 148 keV. El cociente medido es 3.30 y (6) da
$20/6 = 3.33$.

## Preguntas

**1.** El $^{238}\text{U}$ se parte en dos núcleos iguales de $^{119}\text{Pd}$,
con $Z = 46$. Halla la energía que se libera con (1). ¿Qué término la da y cuál
se opone?

{{< details "Solución" >}}

Para $^{119}\text{Pd}$, en MeV, $B = 1852 - 417 - 293 - 143 = 999$. Se liberan
$2(998.8) - 1815.4 = 182$ MeV.

El volumen y la asimetría casi no cambian. La energía de Coulomb baja de 942 a
587 MeV y da 355 MeV. La superficie crece y cuesta 172 MeV. La fisión ocurre
porque los protones se alejan.

{{< /details >}}

**2.** Halla el espín y la paridad de $^{15}\text{N}$, $^{27}\text{Al}$ y
$^{43}\text{Ca}$.

{{< details "Solución" >}}

- $^{15}\text{N}$ tiene 7 protones. El séptimo está en $1p_{1/2}$:
  $\frac{1}{2}^-$.
- $^{27}\text{Al}$ tiene 13 protones. El 13 está en $1d_{5/2}$, que va del 9 al
  14: $\frac{5}{2}^+$.
- $^{43}\text{Ca}$ tiene 23 neutrones. El 23 está en $1f_{7/2}$:
  $\frac{7}{2}^-$.

Los tres coinciden con lo medido.

{{< /details >}}

**3.** ¿Por qué hay muchos más núcleos estables con $Z$ y $N$ pares que con los
dos impares?

{{< details "Solución" >}}

El apareamiento baja la masa de los primeros y sube la de los segundos. Un
núcleo impar-impar casi siempre tiene al lado un isóbaro par-par más ligero, y
decae hacia él por $\beta$. Solo cuatro impar-impar tienen un estado fundamental
estable, todos ligeros: $^2\text{H}$, $^6\text{Li}$, $^{10}\text{B}$ y
$^{14}\text{N}$.

{{< /details >}}
