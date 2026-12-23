---
title: "Física Matemática II: práctica calificada 2, 2021-II"
layout: "exam"
exam: "Práctica calificada 2"
semester: "2021-II"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1HCBeWBAOhE1NTizoi0BurJieo1AVScz0/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada problema van entre paréntesis.

## Problema 1

(3-3-3 puntos) A través del método de Frobenius, resolver las siguientes
igualdades:

a) $5x^2y''+x(1+x)y'-y = 0$

b) $4xy''+2y'+y = 0$

c) $xy''+y'-y = 0$

{{< details "Solución" >}}

a) y b) están resueltos en el
[problema 1 de la práctica 3 de 2020-II](../practica-3-2020-ii/#problema-1).

c) Se propone $y = \sum_{n\ge0}a_nx^{n+r}$. La ecuación indicial es $r^2=0$, una
raíz doble. La recurrencia con $r=0$ es $n^2a_n = a_{n-1}$:

$$
y_1 = \sum_{n=0}^\infty\frac{x^n}{(n!)^2} = I_0(2\sqrt x)
$$

Con raíz doble, la segunda solución sale de derivar respecto de $r$ los
coeficientes $a_n(r) = 1/[(r+1)(r+2)\cdots(r+n)]^2$ y evaluar en $r=0$:

$$
y_2 = y_1\ln x-2\sum_{n=1}^\infty\frac{H_n}{(n!)^2}x^n, \qquad H_n = 1+\frac12+\cdots+\frac1n
$$

La solución general es $y = Ay_1+By_2$.

{{< /details >}}

## Problema 2

(5 puntos) Calcule la integral

$$
\oint_C\frac{z}{z^\ast}\,dz
$$

donde $z^\ast$ es el conjugado complejo de $z$ y $C$ es la frontera de la región
de la figura:

{{< svg src="../practica-2-2020-II/semianillo.typ" alt="Medio anillo en el semiplano superior, de radio interior 1 y exterior 2. C1 es el arco exterior antihorario, C2 va de −2 a −1 por el eje x, C3 es el arco interior horario y C4 va de 1 a 2" >}}

{{< details "Solución" >}}

Es el mismo
[problema 5 de la práctica 2 de 2020-II](../practica-2-2020-ii/#problema-5). El
resultado es $4/3$.

{{< /details >}}

## Problema 3

(2 puntos) Calcular la serie de Fourier para:

$$
f(x) = \begin{cases}L & \text{si } -L\le x\le0\\ 2x & \text{si } 0\le x\le L\end{cases}
$$

{{< details "Solución" >}}

El periodo es $2L$. El valor medio es

$$
\frac{a_0}{2} = \frac{1}{2L}\left(L^2+L^2\right) = L
$$

Los coeficientes del coseno y del seno son

$$
\begin{aligned} a_n &= \frac1L\left[\int_{-L}^0L\cos\frac{n\pi x}{L}\,dx+\int_0^L2x\cos\frac{n\pi x}{L}\,dx\right] = \frac{2L}{n^2\pi^2}\left[(-1)^n-1\right]\\ b_n &= \frac1L\left[\int_{-L}^0L\operatorname{sen}\frac{n\pi x}{L}\,dx+\int_0^L2x\operatorname{sen}\frac{n\pi x}{L}\,dx\right] = -\frac{L}{n\pi}\left[1+(-1)^n\right] \end{aligned}
$$

Los cosenos quedan solo con $n$ impar y los senos solo con $n=2m$ par:

$$
f(x) = L-\frac{4L}{\pi^2}\sum_{k=0}^\infty\frac{1}{(2k+1)^2}\cos\frac{(2k+1)\pi x}{L}-\frac L\pi\sum_{m=1}^\infty\frac1m\operatorname{sen}\frac{2m\pi x}{L}
$$

En $x=0$ la función salta de $L$ a $0$, y la serie da el promedio:
$L-\frac{4L}{\pi^2}\cdot\frac{\pi^2}{8} = \frac L2$.

{{< /details >}}

## Problema 4

(2-2 puntos) Calcular la forma compleja de la serie de Fourier de:

a) $f(x) = x^2$ definida en el intervalo $[-1,1]$.

b) $f(x) = \dfrac{a\operatorname{sen} x}{1-2a\cos x+a^2}$, $|a|<1$.

{{< details "Solución" >}}

Es el mismo
[problema 2 de la práctica 3 de 2020-II](../practica-3-2020-ii/#problema-2).

{{< /details >}}
