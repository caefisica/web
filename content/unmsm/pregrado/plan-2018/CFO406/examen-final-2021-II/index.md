---
title: "Física Matemática II: examen final 2021-II"
layout: "exam"
exam: "Examen final"
semester: "2021-II"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1YAabmLG3rSG5BFUuPgyMzo0u_SbmCm_E/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada problema van entre paréntesis.

## Problema 1

(5-5 puntos) Utilizando el método de Frobenius, solucione las siguientes
ecuaciones diferenciales:

a) $x^2\dfrac{d^2y}{dx^2}+x\dfrac{dy}{dx}+\left(x^2-\dfrac14\right)y = 0$

b) $x\dfrac{d^2y}{dx^2}+y = 0$

{{< details "Solución" >}}

Se propone $y = \sum_{n\ge0}a_nx^{n+r}$.

a) La ecuación indicial es $r^2-\frac14=0$, con $r=\pm\frac12$. La recurrencia
es

$$
a_n = -\frac{a_{n-2}}{(n+r)^2-\frac14}
$$

Con $r=-\frac12$ el denominador es $n(n-1)$. El coeficiente $a_1$ queda libre, y
esta sola raíz da las dos soluciones:

$$
y = x^{-1/2}\left[a_0\left(1-\frac{x^2}{2!}+\frac{x^4}{4!}-\cdots\right)+a_1\left(x-\frac{x^3}{3!}+\cdots\right)\right]
$$

Las series son las del coseno y del seno:

$$
y = \frac{A\cos x+B\operatorname{sen} x}{\sqrt x}
$$

b) La ecuación indicial es $r(r-1)=0$, con $r=1$ y $r=0$. Para $r=1$ la
recurrencia es $a_n = -\dfrac{a_{n-1}}{n(n+1)}$:

$$
y_1 = \sum_{n=0}^\infty\frac{(-1)^nx^{n+1}}{n!\,(n+1)!} = x-\frac{x^2}{2}+\frac{x^3}{12}-\frac{x^4}{144}+\cdots
$$

Para $r=0$ la recurrencia pide $0\cdot a_1 = -a_0$, que es imposible. Las raíces
difieren en un entero y la segunda solución lleva un logaritmo, $y_2 = Ky_1\ln
x+1+\sum_{n\ge2}c_nx^n$. Al reemplazar en la ecuación se obtiene $K=-1$ y

$$
y_2 = -y_1\ln x+1-\frac34x^2+\frac{7}{36}x^3-\frac{35}{1728}x^4+\cdots
$$

La solución general es $y = Ay_1+By_2$. También se puede escribir con funciones
de Bessel: $y = \sqrt x\left[C_1J_1(2\sqrt x)+C_2Y_1(2\sqrt x)\right]$.

{{< /details >}}

## Problema 2

(5 puntos) Determine $u(x,t)$:

$$
\begin{aligned} &\frac{\partial u}{\partial t} = \frac{\partial^2u}{\partial z^2}\\ &u(0,t) = u(1,t) = 0, \quad t\ge0\\ &u(z,0) = z-z^2, \quad \text{si } z\in[0,1] \end{aligned}
$$

**Nota:** la hoja pide $u(x,t)$, pero la variable espacial de la ecuación es
$z$.

{{< details "Solución" >}}

Es el [problema 2 del final 2020-II](../examen-final-2020-ii/#problema-2) con
$z$ en lugar de $y$:

$$
u(z,t) = \frac{8}{\pi^3}\sum_{k=0}^\infty\frac{e^{-(2k+1)^2\pi^2t}}{(2k+1)^3}\operatorname{sen}\left[(2k+1)\pi z\right]
$$

{{< /details >}}

## Problema 3

(5 puntos) Utilizando el método de separación de variables, encuentre $u(x,t) =
X(x)T(t)$:

$$
\begin{aligned} \frac{\partial^2u(x,t)}{\partial t^2} &= X(x)\frac{\partial^2T(t)}{\partial t^2}\\ \frac{\partial^2u(x,t)}{\partial x^2} &= \frac{d^2X(x)}{dx^2}T(t) \end{aligned}
$$

**Nota:** la hoja no escribe la ecuación que se debe resolver. Con esas dos
derivadas, la ecuación natural es la de onda, $\partial^2u/\partial t^2 =
\partial^2u/\partial x^2$, y es la que se resuelve aquí.

{{< details "Solución" >}}

Al reemplazar las derivadas y dividir entre $XT$:

$$
\frac{1}{T}\frac{d^2T}{dt^2} = \frac1X\frac{d^2X}{dx^2} = \sigma
$$

Cada lado depende de una sola variable, así que $\sigma$ es constante. Hay tres
casos:

- $\sigma=-k^2$: $u = (A\cos kx+B\operatorname{sen} kx)(C\cos
  kt+D\operatorname{sen} kt)$
- $\sigma=0$: $u = (A+Bx)(C+Dt)$
- $\sigma=k^2$: $u = (Ae^{kx}+Be^{-kx})(Ce^{kt}+De^{-kt})$

El primer caso describe ondas estacionarias. Con extremos fijos en $x=0$ y
$x=L$, por ejemplo, queda $B\operatorname{sen} kx$ con $k=n\pi/L$. La hoja no da
condiciones de borde, así que las constantes quedan libres.

{{< /details >}}
