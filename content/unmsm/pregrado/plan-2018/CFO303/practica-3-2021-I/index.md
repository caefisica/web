---
title: "Física Molecular: práctica 3, 2021-I"
layout: "exam"
exam: "Práctica 3"
semester: "2021-I"
author: "garin-fedor-janampa-ananos"
original: "https://drive.google.com/file/d/1RLAgEl8Ge7RMzOSsZz7RsFN0NrWqmt-1/view"
date: 2026-12-22
draft: false
math: true
---

Práctica calificada del 23 de julio de 2021.

## Problema 1

En la figura se muestra un bosquejo de un aspirador: un dispositivo simple que
se puede usar para lograr un vacío parcial en un depósito conectado al tubo
vertical en $B$. Se sabe que el diámetro en $A$ es de $2{,}00\ \text{cm}$ y en
$C$, donde el agua sale a la atmósfera, es de $1{,}00\ \text{cm}$. Si el caudal
es $0{,}500$ litros por segundo y la presión manométrica en $A$ es
$0{,}187\ \text{atm}$, ¿qué diámetro de la constricción en $B$ alcanzará una
presión de $0{,}100\ \text{atm}$ en el recipiente? Suponga un flujo laminar no
viscoso.

{{< svg src="aspirador.typ" alt="Tubo horizontal ancho en A, angosto en B y de ancho intermedio en C; de B baja un tubo vertical hasta un recipiente" >}}

{{< details "Solución" >}}

La presión de $0{,}100\ \text{atm}$ en el recipiente es absoluta, porque se
busca un vacío parcial. La presión absoluta en $A$ es $1{,}187\ \text{atm}$.

La rapidez en $A$ sale del caudal:

$$
v_A = \frac{Q}{\pi r_A^2} = \frac{5{,}00\times 10^{-4}}{\pi(0{,}0100)^2} = 1{,}59\ \text{m/s}
$$

Se aplica la ecuación de Bernoulli entre $A$ y $B$, a la misma altura:

$$
v_B = \sqrt{v_A^2 + \frac{2(p_A - p_B)}{\rho}} = \sqrt{1{,}59^2 + \frac{2(1{,}087)(1{,}013\times 10^5)}{1000}} = 14{,}9\ \text{m/s}
$$

El área en $B$ es $Q/v_B = 3{,}35\times 10^{-5}\ \text{m}^2$, y el diámetro es

$$
d_B = \sqrt{\frac{4Q}{\pi v_B}} = 6{,}53\ \text{mm}
$$

{{< /details >}}

## Problema 2

Un globo de helio puede levantar una carga de $750\ \text{N}$. La envoltura del
globo tiene una masa de $30{,}0\ \text{kg}$.

- **a)** ¿Cuál es el volumen del globo?
- **b)** Si el volumen del globo fuera el doble del encontrado en el ítem (a),
  ¿cuál sería la aceleración inicial del globo si este llevara una carga de
  $900\ \text{N}$?

Considere $\rho_{\text{aire}} = 1{,}29\ \text{kg/m}^3$, $\rho_{\text{He}} =
0{,}179\ \text{kg/m}^3$ y $g = 9{,}81\ \text{m/s}^2$.

{{< details "Solución" >}}

**a)** El empuje equilibra los pesos del helio, de la envoltura y de la carga:

$$
(\rho_{\text{aire}} - \rho_{\text{He}})gV = 750 + (30{,}0)(9{,}81)
$$

$$
V = \frac{1044{,}3}{(1{,}111)(9{,}81)} = 95{,}8\ \text{m}^3
$$

**b)** Con $V' = 191{,}6\ \text{m}^3$, el empuje es $\rho_{\text{aire}}gV' =
2425\ \text{N}$. La masa total es

$$
M = \frac{900}{9{,}81} + 30{,}0 + (0{,}179)(191{,}6) = 156\ \text{kg}
$$

$$
a = \frac{2425 - (156)(9{,}81)}{156} = 5{,}73\ \text{m/s}^2
$$

El globo acelera hacia arriba.

{{< /details >}}

## Problema 3

Una esfera hueca con un radio interior $R$ y un radio exterior $2R$ está hecha
de un material de densidad $\rho_0$ y flota en un líquido de densidad $2\rho_0$.
El interior ahora está lleno de una sustancia de densidad $\rho$, de modo que la
esfera flota a ras del líquido pero completamente sumergida. Encuentre $\rho$.

{{< svg src="esfera-hueca.typ" alt="Esfera hueca sumergida en un líquido, con su punto más alto justo en la superficie" >}}

{{< details "Solución" >}}

La esfera completa desplaza un volumen de radio $2R$. Su peso es igual al
empuje:

$$
\tfrac{4}{3}\pi\left[(2R)^3 - R^3\right]\rho_0 + \tfrac{4}{3}\pi R^3\rho = \tfrac{4}{3}\pi(2R)^3(2\rho_0)
$$

$$
7\rho_0 + \rho = 16\rho_0, \qquad \rho = 9\rho_0
$$

{{< /details >}}

## Problema 4

Para un tanque grande de agua con un orificio de salida:

- **a)** Encuentre la distancia $x$ a la que el agua golpea el suelo en función
  de $h$ y $H$.
- **b)** Encuentre el valor dado de $H$, para el cual hay dos valores de $h$
  (cuyo valor promedio es $H$) que dan la misma distancia $x$.
- **c)** Se sabe que existe un valor máximo de $x$. ¿Cuál es el valor de esta
  distancia máxima $x$? Suponga un flujo laminar no viscoso.

{{< svg src="tanque.typ" alt="Tanque con agua hasta una altura H; el agua sale por un orificio a una profundidad h y cae a una distancia x" >}}

**Nota:** en la parte (b), el promedio de los dos valores de $h$ es $H/2$, no
$H$.

{{< details "Solución" >}}

**a)** Por el teorema de Torricelli, $v = \sqrt{2gh}$. El agua cae desde la
altura $H - h$ en un tiempo $t = \sqrt{2(H - h)/g}$:

$$
x = vt = 2\sqrt{h(H - h)}
$$

**b)** Dos profundidades $h_1$ y $h_2$ dan la misma distancia si $h_1(H - h_1) =
h_2(H - h_2)$. Si son distintas,

$$
h_1 + h_2 = H, \qquad \frac{h_1 + h_2}{2} = \frac{H}{2}
$$

Esto ocurre para cualquier valor de $H$: el orificio a profundidad $h$ y el
orificio a altura $h$ sobre el suelo dan el mismo alcance.

**c)** El producto $h(H - h)$ es máximo en $h = H/2$. La distancia máxima es
$x_{\text{máx}} = H$.

{{< /details >}}
