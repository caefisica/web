---
title: "Física Computacional I: práctica calificada 2, 2021-I (Arbañil)"
layout: "exam"
exam: "Práctica calificada 2 (Arbañil)"
semester: "2021-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/14o34UXm8qiWRzO417NUkUrhRpnrE5hL8/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(4 puntos) Use la regla del trapecio para estimar el número de metros de tierra
del lote, si $x$ e $y$ se miden en metros:

| $x$  | $y$ |
| ---- | --- |
| 0    | 125 |
| 100  | 125 |
| 200  | 120 |
| 300  | 112 |
| 400  | 90  |
| 500  | 90  |
| 600  | 95  |
| 700  | 88  |
| 800  | 75  |
| 900  | 35  |
| 1000 | 0   |

{{< details "Solución" >}}

Se pide el área del lote, en metros cuadrados. Los puntos están separados
$h=100$ m y hay 10 intervalos:

$$
A\approx h\left[\frac{y_0+y_{10}}2+\sum_{i=1}^{9}y_i\right]
$$

La suma de los nueve valores interiores es $125+120+112+90+90+95+88+75+35=830$.
Entonces:

$$
A\approx100\left(\frac{125+0}2+830\right)=89\,250\ \text{m}^2
$$

El lote tiene unos $89\,250\ \text{m}^2$, casi 9 hectáreas.

{{< /details >}}

## Problema 2

Para $n=6$, encuentre el área debajo de la curva mediante los métodos de Simpson
1/3 y 3/8 de las siguientes funciones (5-5 puntos):

$$
\int_1^7\frac{1}{x^3+1}\,dx,\qquad \int_{-1}^2\sqrt{e^{-x^2}+1}\,dx
$$

{{< details "Solución" >}}

Con $n=6$ hay siete puntos y las dos reglas son:

$$
S_{1/3}=\frac h3\left[f_0+4(f_1+f_3+f_5)+2(f_2+f_4)+f_6\right]
$$

$$
S_{3/8}=\frac{3h}8\left[f_0+3(f_1+f_2+f_4+f_5)+2f_3+f_6\right]
$$

**Primera integral.** El paso es $h=(7-1)/6=1$:

| $x$ | $f(x)$   |
| --- | -------- |
| 1   | 0,500000 |
| 2   | 0,111111 |
| 3   | 0,035714 |
| 4   | 0,015385 |
| 5   | 0,007937 |
| 6   | 0,004608 |
| 7   | 0,002907 |

$$
S_{1/3}=0{,}37154,\qquad S_{3/8}=0{,}37942
$$

El valor de referencia es 0,36336. Los errores, de 2,3 % y 4,4 %, se deben a que
la función cae muy rápido entre $x=1$ y $x=2$ y el paso es grande.

**Segunda integral.** El paso es $h=(2+1)/6=0{,}5$:

| $x$      | $f(x)$   |
| -------- | -------- |
| $-1$     | 1,169564 |
| $-0{,}5$ | 1,333717 |
| $0$      | 1,414214 |
| $0{,}5$  | 1,333717 |
| $1$      | 1,169564 |
| $1{,}5$  | 1,051380 |
| $2$      | 1,009116 |

$$
S_{1/3}=3{,}70358,\qquad S_{3/8}=3{,}70364
$$

El valor de referencia es 3,70332. Aquí el error es cercano a 0,01 %, porque la
función es suave a la escala del paso.

{{< /details >}}

## Problema 3

(6 puntos) Utilizando el método de Euler hacia adelante, calcule la solución
aproximada de las siguientes ecuaciones diferenciales:

- a) $y'-2y=\dfrac{1}{1+x^2}$, $y(2)=2$, con $h=0{,}1$; $0{,}05$ y $0{,}025$ en
  $[2,\ 3]$.

- b) $xy'+(x+1)y=e^{x^2}$, $y(1)=2$, con $h=0{,}05$; $0{,}025$ y $0{,}0125$ en
  $[1,\ 1{,}5]$.

{{< details "Solución" >}}

El método de Euler hacia adelante usa la pendiente al inicio de cada paso:

$$
y_{n+1}=y_n+h\,f(x_n,y_n)
$$

La columna de referencia de cada tabla se calculó con un método de orden alto y
tolerancia de $10^{-11}$.

**a)** Se despeja $f(x,y)=2y+\dfrac1{1+x^2}$. El primer paso con $h=0{,}1$ es:

$$
y_1=2+0{,}1\left(4+\frac15\right)=2{,}42
$$

| $x$ | $h=0{,}1$ | $h=0{,}05$ | $h=0{,}025$ | Referencia |
| --- | --------- | ---------- | ----------- | ---------- |
| 2,0 | 2,0000    | 2,0000     | 2,0000      | 2,0000     |
| 2,2 | 2,9225    | 2,9722     | 2,9998      | 3,0294     |
| 2,4 | 4,2448    | 4,3894     | 4,4705      | 4,5587     |
| 2,6 | 6,1441    | 6,4592     | 6,6384      | 6,8349     |
| 2,8 | 8,8750    | 9,4855     | 9,8371      | 10,2262    |
| 3,0 | 12,8042   | 13,9129    | 14,5596     | 15,2820    |

**b)** Se despeja $f(x,y)=\dfrac{e^{x^2}-(x+1)y}x$. El primer paso con
$h=0{,}05$ es:

$$
y_1=2+0{,}05(e-4)=1{,}9359
$$

| $x$ | $h=0{,}05$ | $h=0{,}025$ | $h=0{,}0125$ | Referencia |
| --- | ---------- | ----------- | ------------ | ---------- |
| 1,0 | 2,0000     | 2,0000      | 2,0000       | 2,0000     |
| 1,1 | 1,8903     | 1,8988      | 1,9029       | 1,9069     |
| 1,2 | 1,8514     | 1,8664      | 1,8736       | 1,8807     |
| 1,3 | 1,8812     | 1,9019      | 1,9120       | 1,9220     |
| 1,4 | 1,9850     | 2,0118      | 2,0250       | 2,0380     |
| 1,5 | 2,1760     | 2,2103      | 2,2272       | 2,2440     |

En los dos casos, al reducir $h$ a la mitad el error baja aproximadamente a la
mitad: el método es de primer orden.

{{< /details >}}
