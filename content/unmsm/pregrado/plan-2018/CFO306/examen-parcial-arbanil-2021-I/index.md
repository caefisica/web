---
title: "Física Computacional I: examen parcial 2021-I (Arbañil)"
layout: "exam"
exam: "Examen parcial (Arbañil)"
semester: "2021-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1BoqPANJZB__-U445VjjMsswKf6vO5lFq/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

**Interpolaciones.** (5-5 puntos)

- a) Utilizar el método de Lagrange para hallar el término faltante en la
  siguiente tabla.
- b) Encontrar y graficar el polinomio de la tabla completa.

| $x$ | $y$         |
| --- | ----------- |
| 1,0 | 0,1411      |
| 1,3 | $-0{,}6878$ |
| 1,6 | $-0{,}9962$ |
| 1,9 | ?           |
| 2,2 | 0,3115      |

{{< details "Solución" >}}

**a)** Se usan los cuatro puntos conocidos. En $x=1{,}9$ los polinomios de
Lagrange son:

$$
L_0=\frac{(0{,}6)(0{,}3)(-0{,}3)}{(-0{,}3)(-0{,}6)(-1{,}2)}=\frac14,\qquad L_1=\frac{(0{,}9)(0{,}3)(-0{,}3)}{(0{,}3)(-0{,}3)(-0{,}9)}=-1
$$

$$
L_2=\frac{(0{,}9)(0{,}6)(-0{,}3)}{(0{,}6)(0{,}3)(-0{,}6)}=\frac32,\qquad L_3=\frac{(0{,}9)(0{,}6)(0{,}3)}{(1{,}2)(0{,}9)(0{,}6)}=\frac14
$$

Por tanto:

$$
y(1{,}9)=\frac{0{,}1411}4+0{,}6878-\frac32(0{,}9962)+\frac{0{,}3115}4\approx-0{,}6934
$$

**b)** El término faltante se obtuvo del polinomio cúbico que pasa por los otros
cuatro puntos, así que la tabla completa tiene ese mismo polinomio. Con
diferencias divididas:

$$
\begin{aligned}P(x)={}&0{,}1411-2{,}7630(x-1)+2{,}8917(x-1)(x-1{,}3)\\&+0{,}5602(x-1)(x-1{,}3)(x-1{,}6)\end{aligned}
$$

Al desarrollar:

$$
P(x)=0{,}5602x^3+0{,}7069x^2-6{,}6241x+5{,}4981
$$

{{< svg src="polinomio.typ" alt="Polinomio cúbico entre x igual a 1 y 2,2 que pasa por los cinco puntos, con un mínimo cerca de x igual a 1,6" >}}

Los datos conocidos coinciden con $y=\operatorname{sen}(3x)$ redondeado a cuatro
decimales. Esa función da $-0{,}5507$ en $x=1{,}9$, así que la interpolación con
cuatro puntos tan separados comete aquí un error de 0,14.

{{< /details >}}

## Problema 2

**Raíces de polinomio.** Dado el siguiente polinomio (2-4-4 puntos):

$$
f(x)=e^{-x}(3{,}2\operatorname{sen}x-0{,}5\cos x),\qquad x\gt0
$$

- a) Muestre que $f(x)$ tiene una raíz entre 3 y 4.
- b) Comenzando desde el intervalo $[3,\ 4]$, use el método de la bisección para
  encontrar un intervalo de ancho 0,001 que contenga la raíz.
- c) Comenzando desde el intervalo $[3,\ 4]$, use el proceso de Newton-Raphson
  para encontrar la raíz de $f(x)$.

**Nota:** $f$ no es un polinomio, sino una función con exponencial y funciones
trigonométricas. Los métodos se aplican igual.

{{< details "Solución" >}}

**a)** En los extremos:

$$
f(3)=0{,}04713,\qquad f(4)=-0{,}03837
$$

La función es continua y cambia de signo, así que tiene una raíz entre 3 y 4.

**b)** Después de $n$ bisecciones el ancho es $1/2^n$. Para que no pase de 0,001
se necesitan $n=10$, porque $1/2^{10}=0{,}000977$:

| $n$ | $a$     | $b$     | Punto medio | $f$ en el punto medio  |
| --- | ------- | ------- | ----------- | ---------------------- |
| 1   | 3       | 4       | 3,5         | $-1{,}98\times10^{-2}$ |
| 2   | 3       | 3,5     | 3,25        | $5{,}85\times10^{-3}$  |
| 3   | 3,25    | 3,5     | 3,375       | $-8{,}68\times10^{-3}$ |
| 4   | 3,25    | 3,375   | 3,3125      | $-1{,}88\times10^{-3}$ |
| 5   | 3,25    | 3,3125  | 3,28125     | $1{,}87\times10^{-3}$  |
| 6   | 3,28125 | 3,3125  | 3,29688     | $-3{,}42\times10^{-5}$ |
| 7   | 3,28125 | 3,29688 | 3,28906     | $9{,}09\times10^{-4}$  |
| 8   | 3,28906 | 3,29688 | 3,29297     | $4{,}36\times10^{-4}$  |
| 9   | 3,29297 | 3,29688 | 3,29492     | $2{,}00\times10^{-4}$  |
| 10  | 3,29492 | 3,29688 | 3,29590     | $8{,}29\times10^{-5}$  |

El intervalo final es $[3{,}29590,\ 3{,}29688]$.

**c)** La derivada es:

$$
f'(x)=e^{-x}(3{,}7\cos x-2{,}7\operatorname{sen}x)
$$

Se toma como inicio el punto medio, $x_0=3{,}5$, y se repite
$x_{n+1}=x_n-f(x_n)/f'(x_n)$:

| $n$ | $x_n$    |
| --- | -------- |
| 0   | 3,500000 |
| 1   | 3,240136 |
| 2   | 3,293627 |
| 3   | 3,296581 |
| 4   | 3,296589 |

La raíz exacta cumple $\tan x=0{,}5/3{,}2$, de donde
$x=\pi+\arctan(0{,}15625)=3{,}296589$. Desde $x_0=3$ el método llega a la misma
raíz. Desde $x_0=4$ no: el primer paso salta a $-1{,}58$ y termina en otra raíz,
$x=0{,}15500$.

{{< /details >}}
