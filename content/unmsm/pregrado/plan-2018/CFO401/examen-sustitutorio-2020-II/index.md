---
title: "Electricidad y Magnetismo: examen sustitutorio 2020-II"
layout: "exam"
exam: "Examen sustitutorio"
semester: "2020-II"
original: "https://drive.google.com/file/d/1iIkOjuLFLd8AvBhR8pN_ENfu7LVMmx0m/view"
date: 2026-12-22
draft: false
math: true
---

En las soluciones, $k = 1/(4\pi\varepsilon_0)$.

## Problema 1

Responder cada una de las siguientes preguntas.

a) La definición de resistividad ($\rho = E/J$) implica que existe un campo
eléctrico dentro de un conductor. Pero en el capítulo de electrostática se vio
que en el interior de un conductor no puede haber ningún campo eléctrico. ¿Hay
alguna contradicción entre ambas afirmaciones?

- i) Sí
- ii) No
- iii) No se puede determinar
- iv) Depende del tipo de conductor

b) Una varilla cilíndrica tiene resistencia $R$. Si se triplica su longitud y
diámetro, ¿cuál será su resistencia $R_F$ en términos de $R$?

- i) $R$
- ii) $3R$
- iii) $12\rho L/(3\pi)$
- iv) Ninguna

c) Una bombilla brilla porque tiene resistencia; su brillo aumenta con la
potencia eléctrica que disipa. ¿En la figura en cuál de los casos brillará más
la bombilla? A es un amperímetro ideal y V es un voltímetro ideal.

{{< img src="bombillas.png" alt="Cuatro circuitos en serie con una batería, una bombilla y un medidor: en (a) y (d) el medidor es un voltímetro, y en (b) y (c) un amperímetro" >}}

{{< details "Solución" >}}

**a) ii) No.** En electrostática las cargas están en equilibrio: si hubiera
campo en el conductor, se moverían hasta anularlo. Cuando circula una corriente
no hay equilibrio. La batería mantiene una diferencia de potencial, y con ella
un campo $E = \rho J$ que empuja a las cargas.

**b) iv) Ninguna.** El área crece con el cuadrado del diámetro, así que se
multiplica por 9:

$$
R_F = \rho\,\frac{3L}{9A} = \frac{R}{3}
$$

**c) En (b) y en (c), con el mismo brillo.** El amperímetro ideal no tiene
resistencia y la bombilla recibe toda la fem, a un lado o al otro del
amperímetro. El voltímetro ideal tiene resistencia infinita: en (a) y en (d) no
circula corriente y la bombilla no enciende.

{{< /details >}}

## Problema 2

Los puntos $a$ y $b$ se encuentran conectados a una batería de 12 V. Si todas
las capacidades están expresadas en µF, encontrar la capacitancia equivalente
del circuito entre $a$ y $b$ y la carga en el capacitor de 5 µF.

{{< img src="red.png" alt="Red de condensadores entre a y b con capacidades de 2, 6, 1, 4, 1, 2, 6, 2 y 5 microfaradios" >}}

{{< details "Solución" >}}

La red se reduce desde la derecha hacia los terminales.

1. Los dos condensadores de 2 µF del extremo derecho están en serie: 1 µF. En
   paralelo con el de 1 µF de la rama vertical: 2 µF.
2. En serie con el de 2 µF de arriba: 1 µF.
3. En paralelo con el de 1 µF de la diagonal: 2 µF.
4. Los de 4 µF y 6 µF de abajo están en paralelo: 10 µF. En serie con lo
   anterior: $\dfrac{2\cdot10}{2+10} = \dfrac53$ µF.
5. En paralelo con el de 6 µF de la izquierda: $\dfrac{23}{3}$ µF.
6. En serie con el de 5 µF:

$$
C_{ab} = \frac{\frac{23}{3}\cdot5}{\frac{23}{3}+5} = \frac{115}{38} = 3{,}03\ \text{μF}
$$

El condensador de 5 µF está en serie con todo el resto y lleva toda la carga de
la batería:

$$
Q_5 = C_{ab}V = (3{,}03\ \text{μF})(12\ \text{V}) = 36{,}3\ \text{μC}
$$

El examen final trae la
[misma red con otros valores](../examen-final-2020-ii/#problema-3).

{{< /details >}}

## Problema 3

Un filamento con carga uniforme se encuentra a lo largo del eje $x$ entre $x =
a = 2{,}00$ m y $x = a+\ell = 4{,}00$ m como se muestra en la figura. La carga
total del filamento es de 10,00 nC. Calcule aproximaciones sucesivas para el
potencial eléctrico en el origen modelando el filamento como:

- (a) una sola partícula cargada.
- (b) dos partículas cargadas.
- (c) cuatro partículas cargadas.
- (d) Comparar los resultados con el potencial dado por la expresión exacta:

$$
V = \frac{kQ}{\ell}\ln\left(\frac{\ell+a}{a}\right)
$$

{{< img src="filamento.png" alt="Filamento sobre el eje x, de longitud l, que empieza a una distancia a del origen P" >}}

{{< details "Solución" >}}

El filamento se divide en partes iguales. Cada parte se reemplaza por una
partícula en su punto medio, con la carga que le toca. El producto $kQ$ es 89,9
V·m.

**(a)** Una partícula de 10 nC en $x = 3$ m:

$$
V_1 = \frac{89{,}9}{3} = 30{,}0\ \text{V}
$$

**(b)** Dos partículas de 5 nC en 2,5 m y 3,5 m:

$$
V_2 = \frac{89{,}9}{2}\left(\frac1{2{,}5}+\frac1{3{,}5}\right) = 30{,}8\ \text{V}
$$

**(c)** Cuatro partículas de 2,5 nC en 2,25 m, 2,75 m, 3,25 m y 3,75 m:

$$
V_4 = \frac{89{,}9}{4}\left(\frac1{2{,}25}+\frac1{2{,}75}+\frac1{3{,}25}+\frac1{3{,}75}\right) = 31{,}1\ \text{V}
$$

**(d)** El valor exacto es

$$
V = \frac{89{,}9}{2}\ln2 = 31{,}2\ \text{V}
$$

| Partículas | $V$ (V) | Error |
| ---------- | ------- | ----- |
| 1          | 29,96   | 3,8 % |
| 2          | 30,82   | 1,1 % |
| 4          | 31,06   | 0,3 % |
| Exacto     | 31,15   |       |

Cada vez que se duplica el número de partículas, el error se reduce a casi la
cuarta parte.

{{< /details >}}

## Problema 4

Un cilindro sólido cargado uniformemente tiene carga total $Q$, radio $R$ y
longitud $h$. Determine el potencial eléctrico en cualquier punto del espacio a
una distancia $r$ del extremo derecho del cilindro, como se muestra en la
figura.

{{< img src="cilindro.png" alt="Cilindro de radio R y longitud h. El punto está fuera del eje, a distancia r del centro de la cara derecha" >}}

{{< details "Solución" >}}

Sea $\theta$ el ángulo entre $r$ y el eje $x$. La distancia del punto al eje es
$\rho = r\,\operatorname{sen}\theta$, y su posición a lo largo del eje, desde la
cara derecha, es $\zeta = r\cos\theta$.

El cilindro se divide en anillos de radio $s$ situados a una distancia $z'$ de
la cara derecha. La suma está desarrollada en la
[práctica calificada 2, problema 7](../practica-2-2020-ii/#problema-7). Con la
longitud $h$ queda

$$
V(r,\theta) = \frac{4kQ}{\pi R^2h}\int_0^hdz'\int_0^R\frac{s\,K(m)\,ds}{\sqrt{(\rho+s)^2+(\zeta+z')^2}}
$$

donde

$$
m = \frac{4\rho s}{(\rho+s)^2+(\zeta+z')^2}, \qquad K(m) = \int_0^{\pi/2}\frac{d\phi}{\sqrt{1-m\,\operatorname{sen}^2\phi}}
$$

**En el eje**, $\theta = 0$ y la integral se resuelve:

$$
V = \frac{kQ}{R^2h}\left[u\sqrt{u^2+R^2}+R^2\ln\left(u+\sqrt{u^2+R^2}\right)-u^2\right]_r^{r+h}
$$

**Lejos del cilindro**, el centro de la carga está a $h/2$ a la izquierda de la
cara, y

$$
V \approx \frac{kQ}{r}\left(1-\frac{h\cos\theta}{2r}\right)
$$

{{< /details >}}

## Problema 5

Una clase de cuadripolo eléctrico está formado por cuatro cargas colocadas en
los vértices de un cuadrado de lado $a$. El punto $P$ se encuentra a una
distancia $x$ del centro del cuadripolo en una línea paralela a los dos lados
del cuadrado, como se muestra en la figura. Para $x\gg a$, calcular el campo
eléctrico en el punto $P$.

{{< img src="cuadripolo.png" alt="Cuadrado de lado 2a con cargas -q arriba a la izquierda, +q arriba a la derecha, +q abajo a la izquierda y -q abajo a la derecha. El punto P está a la derecha, a distancia x del centro" >}}

**Nota:** el texto dice que el lado mide $a$, pero la figura marca $2a$. Aquí se
usa la figura y al final se da el resultado para lado $a$.

{{< details "Solución" >}}

**Las dos cargas de la derecha** están en $(a,\ \pm a)$, con $+q$ arriba y $-q$
abajo. En $P$ sus componentes horizontales se cancelan y las verticales se suman
hacia abajo:

$$
E_y^{(1)} = -\frac{2kqa}{\left[(x-a)^2+a^2\right]^{3/2}}
$$

**Las dos de la izquierda** tienen los signos al revés y están en $x = -a$:

$$
E_y^{(2)} = +\frac{2kqa}{\left[(x+a)^2+a^2\right]^{3/2}}
$$

**Límite.** Para $x\gg a$ se desprecia $a^2$ frente a $x^2$ y se usa $(x\mp
a)^{-3} \approx x^{-3}(1\pm3a/x)$:

$$
E_y \approx -\frac{2kqa}{x^3}\left[\left(1+\frac{3a}{x}\right)-\left(1-\frac{3a}{x}\right)\right] = -\frac{12kqa^2}{x^4}
$$

El campo es

$$
\vec E \approx -\frac{12kqa^2}{x^4}\,\hat y = -\frac{3qa^2}{\pi\varepsilon_0x^4}\,\hat y
$$

Apunta hacia abajo y cae como $1/x^4$, más rápido que el de un dipolo.

Si el lado fuera $a$, se cambia $a$ por $a/2$ y queda $\vec E \approx
-3kqa^2/x^4\,\hat y$.

{{< /details >}}
