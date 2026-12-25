---
title: "Física Nuclear I: práctica calificada 2018-II (Bravo)"
layout: "exam"
exam: "Práctica calificada (Bravo)"
semester: "2018-II"
author: "jorge-aurelio-bravo-cabrejos"
original: "https://drive.google.com/file/d/1Kyf2D4V7VgUSsk5JH6IfuYhif7Du3uAU/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Calcule la energía potencial eléctrica de una partícula $\alpha$ en la
superficie de un núcleo de Au. Exprese su resultado en MeV.

{{< details "Solución" >}}

El radio del núcleo de $^{197}\text{Au}$ es

$$
R = 1{,}2(197)^{1/3} = 6{,}98\ \text{fm}.
$$

Con $Z = 79$ y $ke^2 = 1{,}44\ \text{MeV·fm}$, la energía de la partícula alfa,
tomada como puntual, es

$$
U = \frac{(2)(79)ke^2}{R} = \frac{(158)(1{,}44)}{6{,}98} = 32{,}6\ \text{MeV}.
$$

Si se toma en cuenta el radio de la partícula alfa, $1{,}9\ \text{fm}$, los
centros están a $8{,}89\ \text{fm}$ cuando las superficies se tocan, y $U =
25{,}6\ \text{MeV}$.

{{< /details >}}

## Problema 2

Describa la configuración nucleónica de $^{123}\text{Sb}$ en las siguientes
condiciones:

- a) Estado fundamental. Calcule $I$.
- b) Del primer estado excitado.

{{< details "Solución" >}}

El $^{123}\text{Sb}$ tiene 51 protones y 72 neutrones.

**a) Estado fundamental.** Los primeros 50 protones llenan las capas hasta el
número mágico 50:

$$
\begin{aligned}
& (1s_{1/2})^2(1p_{3/2})^4(1p_{1/2})^2(1d_{5/2})^6 \\
& (2s_{1/2})^2(1d_{3/2})^4(1f_{7/2})^8 \\
& (2p_{3/2})^4(1f_{5/2})^6(2p_{1/2})^2(1g_{9/2})^{10}.
\end{aligned}
$$

El protón 51 queda solo en el nivel siguiente, $1g_{7/2}$.

Los neutrones llenan las mismas capas hasta 50. Los otros 22 se reparten por
pares entre los niveles $2d_{5/2}$, $1g_{7/2}$, $3s_{1/2}$, $1h_{11/2}$ y
$2d_{3/2}$. Como están apareados, su momento angular total es cero.

El espín del núcleo es el del protón impar: $I = 7/2$. Su paridad es $(-1)^4 =
+1$, así que $I^\pi = 7/2^+$, como se mide.

**b) Primer estado excitado.** El protón impar pasa al nivel vecino $2d_{5/2}$,
y el resto del núcleo no cambia. Entonces $I^\pi = 5/2^+$. Este estado se
observa a solo $0{,}16\ \text{MeV}$ del fundamental. Los dos niveles están tan
cerca que en el $^{121}\text{Sb}$ el orden es el contrario: allí el fundamental
es $5/2^+$.

{{< /details >}}

## Problema 3

Considere un haz de electrones que incide sobre una placa de Au con energía de
50 keV haciendo un ángulo de $45^\circ$.

- a) Calcule el alcance y profundidad que puede penetrar.
- b) La energía de un electrón de 36 keV que es liberado dentro de la placa a 2
  micrones de profundidad al salir de la placa a un ángulo de $90^\circ$.

{{< details "Solución" >}}

La hoja no indica qué fórmula de alcance usar. Tomamos la de Kanaya y Okayama,
válida para electrones de decenas de keV:

$$
R = \frac{0{,}0276\,A\,E^{1{,}67}}{Z^{0{,}889}\rho}\ \text{μm},
$$

con $E$ en keV y $\rho$ en $\text{g/cm}^3$. Para el oro, $A = 197$, $Z = 79$ y
$\rho = 19{,}3$, y resulta $R = 5{,}79\times10^{-3}\,E^{1{,}67}\ \text{μm}$.

**a)** Para 50 keV,

$$
R = 5{,}79\times10^{-3}(50)^{1{,}67} \approx 4{,}0\ \text{μm}.
$$

El haz entra a $45^\circ$ de la superficie, así que la profundidad es la
proyección del alcance sobre la normal:

$$
x = R\operatorname{sen}45^\circ \approx 2{,}8\ \text{μm}.
$$

**b)** El electrón sale perpendicular a la superficie y recorre $2\ \text{μm}$
de oro. El alcance de un electrón de 36 keV es

$$
R = 5{,}79\times10^{-3}(36)^{1{,}67} \approx 2{,}3\ \text{μm}.
$$

Al salir le queda un alcance de $2{,}3 - 2{,}0 = 0{,}3\ \text{μm}$. La energía
que corresponde a ese alcance es

$$
E' = 36\left(\frac{0{,}30}{2{,}30}\right)^{1/1{,}67} \approx 11\ \text{keV}.
$$

El resultado es una estimación. Los electrones se desvían mucho dentro del oro,
y otras fórmulas de alcance dan valores distintos.

{{< /details >}}

## Problema 4

Calcule los radios de las órbitas de las siguientes partículas cuando se mueven
con sentido perpendicular a un campo magnético:

- a) Electrones de 1 eV en un campo de $10^{-4}\ \text{T}$.
- b) Protones de 1 keV en un campo de 1 T.

Exprese sus resultados en cm.

{{< details "Solución" >}}

La fuerza magnética es la fuerza centrípeta, $evB = mv^2/r$. Las energías son
mucho menores que la energía en reposo, así que $p = \sqrt{2mK}$ y

$$
r = \frac{p}{eB} = \frac{\sqrt{2mK}}{eB}.
$$

**a)** Para el electrón, $p = 5{,}40\times10^{-25}\ \text{kg m/s}$ y

$$
r = \frac{5{,}40\times10^{-25}}{(1{,}602\times10^{-19})(10^{-4})} = 0{,}034\ \text{m} = 3{,}4\ \text{cm}.
$$

**b)** Para el protón, $p = 7{,}32\times10^{-22}\ \text{kg m/s}$ y

$$
r = \frac{7{,}32\times10^{-22}}{(1{,}602\times10^{-19})(1)} = 0{,}0046\ \text{m} = 0{,}46\ \text{cm}.
$$

{{< /details >}}

## Problema 5

Calcule la energía cinética de las siguientes partículas para que tengan una
longitud de onda de De Broglie de 10 nm:

- a) electrones
- b) neutrones
- c) fotones

{{< details "Solución" >}}

El momento es el mismo para las tres, $p = h/\lambda$. Con $hc =
1240\ \text{eV·nm}$,

$$
pc = \frac{hc}{\lambda} = \frac{1240}{10} = 124\ \text{eV}.
$$

Para las partículas con masa, $pc$ es mucho menor que $mc^2$, así que $K =
(pc)^2/(2mc^2)$.

**a)** Electrones: $K = \frac{(124)^2}{2(5{,}11\times10^5)} =
0{,}015\ \text{eV}$.

**b)** Neutrones: $K = \frac{(124)^2}{2(9{,}396\times10^8)} =
8{,}2\times10^{-6}\ \text{eV}$.

**c)** Fotones: no tienen masa, y toda su energía es $E = pc = 124\ \text{eV}$.

{{< /details >}}
