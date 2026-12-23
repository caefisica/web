---
title: "Física Molecular: práctica dirigida 4, 2021-I"
layout: "exam"
exam: "Práctica dirigida 4"
semester: "2021-I"
date: 2026-12-22
draft: false
math: true
---

Discusión de problemas n.º 4, sobre dinámica de fluidos. En las soluciones se
usa $g = 9{,}8\ \text{m/s}^2$.

## Problema 1

Un tubo horizontal de $H = 10{,}0\ \text{cm}$ de diámetro tiene una reducción
uniforme que lo conecta con un tubo de $h = 5{,}0\ \text{cm}$ de diámetro. Si la
presión en el agua en el tubo más grande es de $8{,}0\times10^{4}\ \text{Pa}$ y
en el tubo más chico es de $6{,}0\times10^{4}\ \text{Pa}$, ¿a qué tasa circula
el agua a través de los tubos?

{{< svg src="reduccion.typ" alt="Tubo horizontal de diámetro H que se estrecha de forma simétrica hasta el diámetro h" >}}

{{< details "Solución" >}}

Por la continuidad, $v_1 = v_2(h/H)^2 = v_2/4$. La ecuación de Bernoulli a la
misma altura da

$$
p_1 - p_2 = \frac{1}{2}\rho v_2^2\left(1 - \frac{1}{16}\right)
$$

$$
v_2 = \sqrt{\frac{2(2{,}0\times10^{4})}{(1000)(0{,}9375)}} = 6{,}53\ \text{m/s}
$$

El caudal es

$$
Q = \frac{\pi h^2}{4}v_2 = \frac{\pi(0{,}050)^2}{4}(6{,}53) = 0{,}0128\ \text{m}^3/\text{s}
$$

Son unos $12{,}8$ litros por segundo.

{{< /details >}}

## Problema 2

Un tanque de agua tiene una válvula a una profundidad $h$. ¿Cuál es la máxima
altura que alcanza la corriente de agua al salir del lado derecho del tanque? El
área de la sección transversal en $A$ es mucho mayor que en $B$. Considere $h =
10\ \text{m}$, $L = 2{,}0\ \text{m}$ y $\theta = 30°$.

{{< svg src="tanque.typ" alt="Tanque abierto con agua hasta la altura h sobre la válvula; de la válvula sale un tubo de longitud L inclinado un ángulo θ sobre la horizontal, con el extremo B arriba" >}}

{{< details "Solución" >}}

La salida $B$ está $L\operatorname{sen}\theta = 1{,}0\ \text{m}$ por encima de
la válvula. Entre la superficie del agua y $B$ hay un desnivel de $10 - 1{,}0 =
9{,}0\ \text{m}$, y la presión es la atmosférica en los dos puntos:

$$
v_B^2 = 2g(h - L\operatorname{sen}\theta) = 2(9{,}8)(9{,}0) = 176\ \text{m}^2/\text{s}^2
$$

El chorro sale con el ángulo $\theta$ y sube, sobre $B$:

$$
y = \frac{(v_B\operatorname{sen}\theta)^2}{2g} = (9{,}0)\operatorname{sen}^2 30° = 2{,}25\ \text{m}
$$

La altura máxima es $2{,}25\ \text{m}$ sobre la salida, es decir,
$3{,}25\ \text{m}$ sobre la válvula.

{{< /details >}}

## Problema 3

El cañón de Cotahuasi, denominado "El Cañón de las maravillas" o Subcuenca del
Cotahuasi, se ubica aproximadamente a $400\ \text{km}$ al noroeste de la ciudad
de Arequipa. Tiene una profundidad de $3\,535\ \text{m}$ y es uno de los cañones
más profundos del mundo, superado solo por algunos como el cañón de Yarlung
Tsangpo con $5\,590\ \text{m}$, el cañón de Apurímac con $4\,691\ \text{m}$ y el
cañón de Kali Gandaki con $4\,375\ \text{m}$ de profundidad.

Se quiere llevar agua desde el río Cotahuasi hasta un distrito cercano ubicado a
$1{,}5\ \text{km}$ y se requiere bombear desde la base del río hasta una altura
de $490\ \text{m}$, donde está la población. (Considere que en este estrato la
densidad del aire y la intensidad de campo gravitatorio son constantes).

- **a)** ¿Cuál será la presión mínima con que se debe bombear el agua?
- **b)** El agua se bombea a razón de $3\,500\ \text{m}^3/\text{día}$. ¿Cuál es
  la rapidez que se alcanza en la tubería?
- **c)** ¿Cuál sería la presión adicional necesaria para entregar este flujo?

**Nota:** el enunciado no da el diámetro $d$ de la tubería. Los resultados de b)
y c) quedan en función de $d$.

{{< details "Solución" >}}

**a)** La presión manométrica mínima es la que sostiene la columna de agua:

$$
p = \rho g h = (1000)(9{,}8)(490) = 4{,}80\times10^{6}\ \text{Pa}
$$

**b)** El caudal es $Q = 3500/86\,400 = 0{,}0405\ \text{m}^3/\text{s}$, y la
rapidez

$$
v = \frac{4Q}{\pi d^2}
$$

Por ejemplo, con $d = 15\ \text{cm}$ sería $v = 2{,}29\ \text{m/s}$.

**c)** Sin contar la fricción, la presión adicional es la que da al agua su
energía cinética:

$$
\Delta p = \frac{1}{2}\rho v^2 = \frac{8\rho Q^2}{\pi^2d^4}
$$

Con $d = 15\ \text{cm}$ son $2{,}6\times10^{3}\ \text{Pa}$, muy poco frente a la
presión de a).

{{< /details >}}

## Problema 4

¿Qué volumen de helio ($\rho_{\text{He}} = 0{,}18\ \text{kg/m}^3$) será
necesario para elevar un globo con una carga de $400\ \text{kg}$ hasta una
altura de $8\,000\ \text{m}$? Considere que la densidad del aire disminuye con
la altura de acuerdo con la ecuación $\rho_{\text{aire}} = \rho_0e^{-z/8000}$,
donde $z$ está en metros y $\rho_0 = 1{,}0\ \text{kg/m}^3$.

{{< details "Solución" >}}

A $8000\ \text{m}$, $\rho_{\text{aire}} = (1{,}0)e^{-1} =
0{,}368\ \text{kg/m}^3$. Allí el empuje debe sostener la carga y el helio. Si la
densidad del helio es la que da el enunciado:

$$
V = \frac{400}{0{,}368 - 0{,}18} = 2{,}1\times10^{3}\ \text{m}^3
$$

{{< /details >}}

## Problema 5

Un avión tiene masa $1{,}6\times10^{4}\ \text{kg}$ y cada ala tiene un área de
$40{,}0\ \text{m}^2$. Durante un vuelo horizontal, la presión sobre la
superficie inferior del ala es $7{,}0\times10^{4}\ \text{Pa}$. Determine la
presión sobre la superficie superior del ala.

{{< details "Solución" >}}

En vuelo horizontal la fuerza neta sobre las dos alas, de $80{,}0\ \text{m}^2$
en total, es igual al peso:

$$
p_{\text{sup}} = p_{\text{inf}} - \frac{mg}{A} = 7{,}0\times10^{4} - \frac{(1{,}6\times10^{4})(9{,}8)}{80{,}0} = 6{,}8\times10^{4}\ \text{Pa}
$$

{{< /details >}}

## Problema 6

Sea un bastidor rectangular vertical (alambre en U y un alambre transversal de
cobre móvil que toca dos puntos del otro) sumergido en una solución jabonosa;
después de sacarlo presenta una película delgada de esta solución.

- **a)** ¿Qué diámetro debe tener el alambre móvil cuando alcance el equilibrio?
- **b)** ¿Qué longitud debe tener el travesaño si para desplazarlo hacia abajo
  $1\ \text{cm}$ se debe realizar un trabajo de $W =
  4{,}5\times10^{-5}\ \text{J}$?

{{< details "Solución" >}}

Es el
[problema 2 de la práctica dirigida 3](../practica-dirigida-3-2021-i/#problema-2):
el diámetro es $1{,}1\ \text{mm}$ y la longitud, $5{,}2\ \text{cm}$.

{{< /details >}}
