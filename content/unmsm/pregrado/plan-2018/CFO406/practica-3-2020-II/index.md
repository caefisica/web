---
title: "Física Matemática II: práctica calificada 3, 2020-II"
layout: "exam"
exam: "Práctica calificada 3"
semester: "2020-II"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1ByE125pUFQhcZRxuaNzCkTIH6FQcAeCk/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada problema van entre paréntesis.

## Problema 1

(4-4-4 puntos) A través del método de Frobenius, resolver las siguientes
igualdades:

a) $5x^2y''+x(1+x)y'-y = 0$

b) $4xy''+2y'+y = 0$

c) $x^2y''+xy'+(x^2-n^2)y = 0$

{{< details "Solución" >}}

En los tres casos se propone $y = \sum_{k\ge0}a_kx^{k+r}$ con $a_0\ne0$.

a) El término de menor potencia da la ecuación indicial:

$$
5r(r-1)+r-1 = (r-1)(5r+1) = 0 \quad\Rightarrow\quad r = 1,\ -\tfrac15
$$

Con $s = k+r$, la recurrencia es $(s-1)(5s+1)a_k = -(s-1)a_{k-1}$, es decir,
$a_k = -a_{k-1}/(5s+1)$.

- Para $r=1$: $a_k = -\dfrac{a_{k-1}}{5k+6}$, y

$$
y_1 = x\left(1-\frac{x}{11}+\frac{x^2}{11\cdot16}-\frac{x^3}{11\cdot16\cdot21}+\cdots\right)
$$

- Para $r=-\frac15$: $a_k = -\dfrac{a_{k-1}}{5k}$, y la serie se suma:

$$
y_2 = x^{-1/5}\sum_{k=0}^\infty\frac{1}{k!}\left(-\frac{x}{5}\right)^k = x^{-1/5}e^{-x/5}
$$

La solución general es $y = Ay_1+By_2$.

b) La ecuación indicial es $4r(r-1)+2r = 2r(2r-1) = 0$, con $r=0$ y $r=\frac12$.
La recurrencia es $a_k = -\dfrac{a_{k-1}}{2s(2s-1)}$.

- Para $r=0$: $a_k = \dfrac{(-1)^k}{(2k)!}$, que da $\cos\sqrt x$.
- Para $r=\frac12$: $a_k = \dfrac{(-1)^k}{(2k+1)!}$, que da
  $\operatorname{sen}\sqrt x$.

$$
y = A\cos\sqrt x+B\operatorname{sen}\sqrt x
$$

c) Es la ecuación de Bessel de orden $n$. La serie está desarrollada en el
[problema 2 del sustitutorio 2020-II](../examen-sustitutorio-2020-ii/#problema-2).
Para $n$ entero la solución es

$$
y = AJ_n(x)+BY_n(x), \qquad J_n(x) = \sum_{k=0}^\infty\frac{(-1)^k}{k!\,(k+n)!}\left(\frac x2\right)^{2k+n}
$$

{{< /details >}}

## Problema 2

(4 puntos) Calcular la forma compleja de la serie de Fourier de:

a) $f(x) = x^2$ definida en el intervalo $[-1,1]$.

b) $f(x) = \dfrac{a\operatorname{sen} x}{1-2a\cos x+a^2}$, $|a|<1$.

{{< details "Solución" >}}

a) El periodo es 2 y los coeficientes son $c_n = \frac12\int_{-1}^1x^2e^{-in\pi
x}dx$. Para $n=0$, $c_0 = \frac13$. Para $n\ne0$ se integra dos veces por
partes:

$$
c_n = \int_0^1x^2\cos(n\pi x)\,dx = \frac{2(-1)^n}{n^2\pi^2}
$$

La serie es

$$
x^2 = \frac13+\frac{2}{\pi^2}\sum_{n\ne0}\frac{(-1)^n}{n^2}\,e^{in\pi x}, \qquad -1\le x\le1
$$

b) No hace falta integrar. Como $|ae^{ix}|<1$, la serie geométrica converge:

$$
\sum_{n=1}^\infty a^ne^{inx} = \frac{ae^{ix}}{1-ae^{ix}} = \frac{ae^{ix}-a^2}{1-2a\cos x+a^2}
$$

La parte imaginaria es justamente $f(x)$:

$$
f(x) = \sum_{n=1}^\infty a^n\operatorname{sen} nx = \frac{1}{2i}\sum_{n=1}^\infty a^n\left(e^{inx}-e^{-inx}\right)
$$

Los coeficientes complejos son $c_0=0$, $c_n = -\frac i2a^n$ y $c_{-n} = \frac
i2a^n$ para $n\ge1$.

{{< /details >}}
