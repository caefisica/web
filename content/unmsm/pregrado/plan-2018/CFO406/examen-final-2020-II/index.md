---
title: "Física Matemática II: examen final 2020-II"
layout: "exam"
exam: "Examen final"
semester: "2020-II"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1pLEGPTokXfrl1hCmNYtMr3nK67d5e53a/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada problema van entre paréntesis.

## Problema 1

(5-5 puntos) Utilizando el método de Frobenius, solucione las siguientes
ecuaciones diferenciales:

a) $2y^2\dfrac{d^2z}{dy^2}-y\dfrac{dz}{dy}+(1+y)z = 0$

b) $4z\dfrac{d^2x}{dz^2}+2\dfrac{dx}{dz}+x = 0$

{{< details "Solución" >}}

a) Se propone $z = \sum_{n\ge0}a_ny^{n+r}$. La ecuación indicial es

$$
2r(r-1)-r+1 = (2r-1)(r-1) = 0 \quad\Rightarrow\quad r = 1,\ \tfrac12
$$

Con $s=n+r$, la recurrencia es $(2s-1)(s-1)a_n = -a_{n-1}$.

- Para $r=1$: $a_n = -\dfrac{a_{n-1}}{n(2n+1)}$, de donde $a_n =
  \dfrac{(-2)^n}{(2n+1)!}$. La serie es
  $\sqrt{y/2}\,\operatorname{sen}\sqrt{2y}$.
- Para $r=\frac12$: $a_n = -\dfrac{a_{n-1}}{n(2n-1)}$, de donde $a_n =
  \dfrac{(-2)^n}{(2n)!}$. La serie es $\sqrt y\cos\sqrt{2y}$.

La solución general es

$$
z(y) = \sqrt y\left[A\cos\sqrt{2y}+B\operatorname{sen}\sqrt{2y}\right]
$$

b) Se propone $x = \sum_{n\ge0}a_nz^{n+r}$. La ecuación indicial es
$2r(2r-1)=0$, con $r=0$ y $r=\frac12$, y la recurrencia es

$$
a_n = -\frac{a_{n-1}}{2s(2s-1)}, \qquad s=n+r
$$

Para $r=0$ sale $a_n = (-1)^n/(2n)!$. Para $r=\frac12$ sale $a_n =
(-1)^n/(2n+1)!$. Son las series del coseno y del seno:

$$
x(z) = A\cos\sqrt z+B\operatorname{sen}\sqrt z
$$

{{< /details >}}

## Problema 2

(5 puntos) Determine $u(x,t)$:

$$
\begin{aligned} &\frac{\partial u}{\partial t} = \frac{\partial^2u}{\partial y^2}\\ &u(0,t) = u(1,t) = 0, \quad t\ge0\\ &u(y,0) = y-y^2, \quad \text{si } y\in[0,1] \end{aligned}
$$

**Nota:** la hoja pide $u(x,t)$, pero la variable espacial de la ecuación es
$y$.

{{< details "Solución" >}}

Con $u = Y(y)T(t)$ la ecuación se separa en $T'/T = Y''/Y = -\lambda$. Los
bordes dan $Y_n = \operatorname{sen}(n\pi y)$ y $\lambda_n = n^2\pi^2$:

$$
u(y,t) = \sum_{n=1}^\infty b_ne^{-n^2\pi^2t}\operatorname{sen}(n\pi y)
$$

Los coeficientes salen de la condición inicial. Se integra por partes:

$$
b_n = 2\int_0^1(y-y^2)\operatorname{sen}(n\pi y)\,dy = \frac{4\left[1-(-1)^n\right]}{n^3\pi^3}
$$

Solo quedan los impares, $n=2k+1$:

$$
u(y,t) = \frac{8}{\pi^3}\sum_{k=0}^\infty\frac{e^{-(2k+1)^2\pi^2t}}{(2k+1)^3}\operatorname{sen}\left[(2k+1)\pi y\right]
$$

{{< /details >}}

## Problema 3

(5 puntos) Utilizando el método de separación de variables, encuentre $u(x,y) =
X(x)T(y)$:

$$
\begin{aligned} \frac{\partial u(x,y)}{\partial y} &= X(x)\frac{dT(y)}{dy}\\ \frac{\partial^2u(x,y)}{\partial y^2} &= \frac{d^2X(x)}{dx^2}T(y) \end{aligned}
$$

**Nota:** la segunda derivada debe ser respecto de $x$, y la hoja no escribe la
ecuación que se debe resolver. Con esas dos derivadas, la ecuación natural es la
de difusión, $\partial u/\partial y = \partial^2u/\partial x^2$, y es la que se
resuelve aquí.

{{< details "Solución" >}}

Al reemplazar las derivadas y dividir entre $XT$:

$$
\frac{1}{T}\frac{dT}{dy} = \frac1X\frac{d^2X}{dx^2} = \sigma
$$

El lado izquierdo depende solo de $y$ y el derecho solo de $x$, así que $\sigma$
es constante. Entonces $T = e^{\sigma y}$, y hay tres casos:

- $\sigma = -k^2$: $u = e^{-k^2y}(A\cos kx+B\operatorname{sen} kx)$
- $\sigma = 0$: $u = A+Bx$
- $\sigma = k^2$: $u = e^{k^2y}(Ae^{kx}+Be^{-kx})$

La hoja no da condiciones de borde, que son las que eligen el caso y los valores
de $k$. Como la ecuación es lineal, también es solución cualquier suma de estas
funciones.

{{< /details >}}
