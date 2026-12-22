---
title: "Física Matemática III: tercera práctica 2022-II"
layout: "exam"
exam: "Tercera práctica calificada"
semester: "2022-II"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/1J3gYlfG4z13ZkKy8FcLkmMjLtAR_Soj5/view"
date: 2026-12-22
draft: false
math: true
---

El original lleva el título «Examen Parcial» y trae al final las respuestas del
profesor. Aquí van dentro de cada solución.

## Problema 1

**Función de Green en el círculo.**

$$
\begin{cases}
\nabla^2u = \dfrac{\partial^2u}{\partial x_1^2} + \dfrac{\partial^2u}{\partial x_2^2} = 0, & |x-x^0| < R; \\[8pt]
u(x_1,x_2) = \varphi(x_1,x_2), & |x-x^0| = R
\end{cases}
$$

{{< details "Solución" >}}

La función de Green cumple $\nabla^2G = \delta(x-\xi)$ dentro del círculo y $G =
0$ en el borde. Sin borde, sería $\frac{1}{2\pi}\ln|x-\xi|$. El borde se tiene
en cuenta con una imagen en el punto inverso

$$
\xi^\ast = x^0 + \frac{R^2}{|\xi-x^0|^2}\,(\xi-x^0)
$$

Para todo $x$ en el borde se cumple $|x-\xi| =
\dfrac{|\xi-x^0|}{R}\,|x-\xi^\ast|$. Entonces

$$
G(x,\xi) = \frac{1}{2\pi}\ln\frac{R\,|\xi-x|}{|\xi-x^0|\,|x-\xi^\ast|}
$$

Es la misma respuesta que da el profesor:

$$
G(x,\xi) = \frac{1}{2\pi}\ln\frac{|\xi-x|}{R\,|\xi-x^0|\cdot\left|\dfrac{x-x^0}{R^2} - \dfrac{\xi-x^0}{|\xi-x^0|^2}\right|}
$$

La solución del problema es $u(x) = \oint\varphi\,\partial G/\partial n\,ds$,
que resulta en la fórmula de Poisson

$$
u(x) = \frac{R^2-|x-x^0|^2}{2\pi R}\oint_{|\xi-x^0|=R}\frac{\varphi(\xi)}{|\xi-x|^2}\,ds_\xi
$$

{{< /details >}}

## Problema 2

**Función de Green en la esfera.**

$$
\begin{cases}
\nabla^2u = \dfrac{\partial^2u}{\partial x_1^2} + \dfrac{\partial^2u}{\partial x_2^2} + \dfrac{\partial^2u}{\partial x_3^2} = 0, & |x-x^0| < R; \\[8pt]
u(x_1,x_2,x_3) = \varphi(x_1,x_2,x_3), & |x-x^0| = R
\end{cases}
$$

{{< details "Solución" >}}

En tres dimensiones la solución fundamental de $\nabla^2G = \delta(x-\xi)$ es
$-1/(4\pi|x-\xi|)$. Con el mismo punto inverso $\xi^\ast$ del problema 1,

$$
G(x,\xi) = \frac{1}{4\pi}\left[\frac{R}{|\xi-x^0|\,|x-\xi^\ast|} - \frac{1}{|\xi-x|}\right]
$$

La respuesta del profesor es la misma, escrita sin $\xi^\ast$:

$$
G(x,\xi) = \frac{1}{4\pi}\left[\frac{1}{R\,|\xi-x^0|\cdot\left|\dfrac{x-x^0}{R^2} - \dfrac{\xi-x^0}{|\xi-x^0|^2}\right|} - \frac{1}{|\xi-x|}\right]
$$

La solución del problema es

$$
u(x) = \frac{R^2-|x-x^0|^2}{4\pi R}\oint_{|\xi-x^0|=R}\frac{\varphi(\xi)}{|\xi-x|^3}\,dS_\xi
$$

{{< /details >}}

## Problema 3

**Función de Green en el cuadrante.**

$$
\begin{cases}
\nabla^2u = \dfrac{\partial^2u}{\partial x_1^2} + \dfrac{\partial^2u}{\partial x_2^2} = 0, & x_1 > 0,\ x_2 > 0; \\[8pt]
u(x_1,x_2) = \varphi(x_1,x_2), & x_1 = 0,\ x_2 > 0 \ \text{y}\ x_1 > 0,\ x_2 = 0
\end{cases}
$$

{{< details "Solución" >}}

Se usan tres imágenes de $\xi = (\xi_1,\xi_2)$. Las reflexiones en cada eje,
$\xi_1^\ast = (-\xi_1,\xi_2)$ y $\xi_2^\ast = (\xi_1,-\xi_2)$, llevan signo
negativo. La reflexión en el origen, $\xi^{++} = (-\xi_1,-\xi_2)$, lleva signo
positivo. Resulta la respuesta del profesor:

$$
G(x,\xi) = \frac{1}{2\pi}\ln\frac{|\xi^{++}-x|\cdot|\xi-x|}{|\xi_1^\ast-x|\cdot|\xi_2^\ast-x|}
$$

En $x_1 = 0$ se tiene $|\xi-x| = |\xi_1^\ast-x|$ y
$|\xi^{++}-x| = |\xi_2^\ast-x|$, así que $G = 0$. En $x_2 = 0$ ocurre lo mismo
con los pares cambiados.

Al derivar $G$ en la normal de cada semieje se obtiene

$$
\begin{aligned}
u(x_1,x_2) = {}& \frac{x_1}{\pi}\int_0^\infty\varphi(0,s)\left[\frac{1}{x_1^2+(s-x_2)^2} - \frac{1}{x_1^2+(s+x_2)^2}\right]ds \\
& + \frac{x_2}{\pi}\int_0^\infty\varphi(s,0)\left[\frac{1}{x_2^2+(s-x_1)^2} - \frac{1}{x_2^2+(s+x_1)^2}\right]ds
\end{aligned}
$$

{{< /details >}}
