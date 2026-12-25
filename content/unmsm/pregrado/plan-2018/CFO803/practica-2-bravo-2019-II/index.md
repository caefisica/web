---
title: "Física Nuclear I: práctica calificada 2, 2019-II (Bravo)"
layout: "exam"
exam: "Práctica calificada 2 (Bravo)"
semester: "2019-II"
author: "jorge-aurelio-bravo-cabrejos"
date: 2026-12-22
draft: false
math: true
---

La práctica dura una hora y media. Datos:

| Nucleido | $M - A$ (μuma) |
| -------- | -------------- |
| Ca-39    | $-29309$       |
| Ca-40    | $-37411$       |
| Ca-41    | $-37725$       |

## Problema 1

Teniendo en cuenta que el alcance de una partícula de masa $M$ y carga $Z$ viene
dada por la siguiente expresión:

$$
R\left(\frac{E}{M}\right) = \frac{M}{Z^2}\,\rho\left(\frac{E}{M}\right),
$$

donde $E$ es la energía cinética de la partícula y $\rho(x)$ es una función
conocida, demuestre que el alcance de protones de 2 MeV es igual al alcance de
partículas alfa de 8 MeV.

{{< details "Solución" >}}

Medimos la masa en unidades de la masa del protón.

Para el protón, $M = 1$, $Z = 1$ y $E/M = 2\ \text{MeV}$:

$$
R_p = \frac{1}{1^2}\,\rho(2) = \rho(2).
$$

Para la partícula alfa, $M \approx 4$, $Z = 2$ y $E/M = 8/4 = 2\ \text{MeV}$:

$$
R_\alpha = \frac{4}{2^2}\,\rho(2) = \rho(2).
$$

Los dos alcances son iguales. Las partículas tienen la misma energía por unidad
de masa, es decir, la misma rapidez, y para ambas $M/Z^2 = 1$.

{{< /details >}}

## Problema 2

Considere partículas $\beta^-$ que son emitidos con una energía total igual a
$5mc^2$ y se propagan en un medio de índice de refracción igual a 1,5. Calcule
la pérdida de energía total que deben sufrir para que su velocidad sea igual o
menor que la velocidad de la luz en dicho medio.

{{< details "Solución" >}}

La velocidad de la luz en el medio es $c/n$, así que en el límite $\beta =
1/1{,}5 = 0{,}667$. La energía total con esa velocidad es

$$
E = \gamma mc^2 = \frac{mc^2}{\sqrt{1 - 1/n^2}} = \frac{mc^2}{\sqrt{1 - 0{,}444}} = 1{,}342\,mc^2.
$$

La pérdida de energía debe ser, como mínimo,

$$
\Delta E = (5 - 1{,}342)\,mc^2 = 3{,}66\,mc^2 = 3{,}66(0{,}511\ \text{MeV}) = 1{,}87\ \text{MeV}.
$$

Mientras su energía total supere $1{,}342\,mc^2$, es decir,
$0{,}686\ \text{MeV}$, la partícula emite radiación de Cherenkov.

{{< /details >}}

## Problema 3

- a) Calcule la energía de enlace del último neutrón en los nucleídos de Ca-41 y
  Ca-40.
- b) ¿Cómo explica la diferencia encontrada?

{{< details "Solución" >}}

**a)** La energía de enlace del último neutrón es la que se necesita para
sacarlo del núcleo:

$$
S_n(A) = \left[M(A-1) + m_n - M(A)\right]c^2.
$$

Los números enteros $A$ se cancelan, y para el neutrón $m_n - 1 =
8665\ \text{μuma}$. Con $1\ \text{μuma} = 9{,}315\times10^{-4}\ \text{MeV}$,

$$
S_n(^{41}\text{Ca}) = (-37411 + 8665 + 37725)\ \text{μuma} = 8979\ \text{μuma} = 8{,}36\ \text{MeV},
$$

$$
S_n(^{40}\text{Ca}) = (-29309 + 8665 + 37411)\ \text{μuma} = 16767\ \text{μuma} = 15{,}62\ \text{MeV}.
$$

**b)** El $^{40}\text{Ca}$ tiene 20 protones y 20 neutrones, y 20 es un número
mágico. Su último neutrón completa el nivel $1d_{3/2}$ y está apareado, así que
cuesta mucho sacarlo. El neutrón número 21 del $^{41}\text{Ca}$ está solo en el
nivel siguiente, $1f_{7/2}$, por encima del salto de energía entre capas. No
tiene pareja y está menos ligado. La diferencia, de unos $7{,}3\ \text{MeV}$,
reúne el salto entre capas y la energía de apareamiento.

{{< /details >}}

## Problema 4

- a) Calcule el parámetro de impacto mínimo de un planetoide que se acerca a la
  Tierra, con una rapidez de 40 km/s, para que no impacte nuestro planeta. La
  densidad del planetoide es igual a la de la Tierra.
- b) Calcule el ángulo de desviación, en grados y en el sistema de centro de
  masa, del planetoide como consecuencia de esta interacción.

Masa de la Tierra: $5{,}971\times10^{24}\ \text{kg}$. Radio de la Tierra:
$6{,}376\times10^5\ \text{km}$. Radio del planetoide:
$1{,}594\times10^3\ \text{km}$.

{{< details "Solución" >}}

**Nota:** el radio de la Tierra es $6{,}376\times10^3\ \text{km}$. La potencia
$10^5$ de la hoja es una errata, y usamos el valor correcto.

**Masa del planetoide.** Con la misma densidad, la masa es proporcional al cubo
del radio. Como $1594/6376 = 1/4$,

$$
m = \frac{M}{4^3} = \frac{5{,}971\times10^{24}}{64} = 9{,}33\times10^{22}\ \text{kg}.
$$

**a)** Tomamos los 40 km/s como la velocidad relativa lejos de la Tierra. El
movimiento relativo es el de una partícula en el campo de la masa total $M + m$.
En el caso límite, la distancia mínima entre los centros es la suma de los
radios, $s = 6376 + 1594 = 7970\ \text{km}$. En ese punto la velocidad $u$ es
perpendicular a la línea de los centros. Se conservan el momento angular y la
energía:

$$
bv = su, \qquad \frac{v^2}{2} = \frac{u^2}{2} - \frac{G(M+m)}{s}.
$$

Al eliminar $u$,

$$
b = s\sqrt{1 + \frac{2G(M+m)}{sv^2}}.
$$

Con $G(M+m)/v^2 = 2{,}53\times10^5\ \text{m} = 253\ \text{km}$,

$$
b = 7970\sqrt{1 + \frac{2(253)}{7970}} = 8{,}22\times10^3\ \text{km}.
$$

El planetoide no choca si su parámetro de impacto supera unos 8220 km.

**b)** La dispersión en un campo que varía como $1/r^2$ cumple la relación de
Rutherford:

$$
\tan\frac{\theta}{2} = \frac{G(M+m)}{bv^2} = \frac{253}{8220} = 0{,}0308.
$$

De aquí $\theta = 3{,}5^\circ$ en el sistema del centro de masa.

{{< /details >}}
