---
title: "Física Matemática II: práctica calificada 2, 2020-II"
layout: "exam"
exam: "Práctica calificada 2"
semester: "2020-II"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1AjSqRJkOAvLLWog5y0qHQOrXHv94FlTO/view"
date: 2026-12-22
draft: false
math: true
---

Cada problema vale 4 puntos.

## Problema 1

Siendo $u(x,y) = x^3+6x^2y-3xy^2-2y^3$:

a) Determine $v$ de tal modo que $f(z) = u(x,y)+iv(x,y)$ sea analítica.

b) Escriba $f$ como función de $z = x+iy$.

{{< details "Solución" >}}

a) Las ecuaciones de Cauchy-Riemann dan

$$
\begin{aligned} \frac{\partial v}{\partial y} &= \frac{\partial u}{\partial x} = 3x^2+12xy-3y^2\\ \frac{\partial v}{\partial x} &= -\frac{\partial u}{\partial y} = -6x^2+6xy+6y^2 \end{aligned}
$$

Al integrar la primera en $y$, $v = 3x^2y+6xy^2-y^3+g(x)$. La segunda exige
$g'(x) = -6x^2$. Por lo tanto

$$
v = -2x^3+3x^2y+6xy^2-y^3+C
$$

b) En el eje real, $y=0$, se tiene $f = x^3-2ix^3+iC$. Al reemplazar $x$ por
$z$:

$$
f(z) = (1-2i)z^3+iC
$$

{{< /details >}}

## Problema 2

Verifique que las ecuaciones de Cauchy son satisfechas para la función $f(z) =
z^3+iz$.

{{< details "Solución" >}}

Con $z = x+iy$ se separan las partes real e imaginaria:

$$
u = x^3-3xy^2-y, \qquad v = 3x^2y-y^3+x
$$

Sus derivadas son

$$
\begin{aligned} \frac{\partial u}{\partial x} &= 3x^2-3y^2 = \frac{\partial v}{\partial y}\\ \frac{\partial u}{\partial y} &= -6xy-1 = -\frac{\partial v}{\partial x} \end{aligned}
$$

Las dos ecuaciones se cumplen en todo el plano, así que $f$ es entera.

{{< /details >}}

## Problema 3

Determine los residuos en los puntos singulares de las siguientes funciones:

a) $f(z) = \dfrac{z}{z^2+1}$

b) $f(z) = \dfrac{z}{(z^2-1)^2}$

c) $f(z) = \dfrac{1}{z^4-1}$

d) $f(z) = \dfrac{1}{\operatorname{sen}(z)}$

{{< details "Solución" >}}

Si $f = p/q$ tiene un polo simple en $z_0$, el residuo es $p(z_0)/q'(z_0)$.

a) Polos simples en $z=\pm i$. El residuo es $z/(2z) = 1/2$ en los dos.

b) Polos dobles en $z=\pm1$:

$$
\begin{aligned} \operatorname*{Res}_{z=1} f &= \frac{d}{dz}\frac{z}{(z+1)^2}\bigg|_{1} = \frac{1-z}{(z+1)^3}\bigg|_{1} = 0\\ \operatorname*{Res}_{z=-1} f &= \frac{d}{dz}\frac{z}{(z-1)^2}\bigg|_{-1} = -\frac{z+1}{(z-1)^3}\bigg|_{-1} = 0 \end{aligned}
$$

c) Polos simples en $z_k = 1, -1, i, -i$. Como $z_k^4 = 1$, el residuo es
$1/(4z_k^3) = z_k/4$: vale $1/4$, $-1/4$, $i/4$ y $-i/4$.

d) Polos simples en $z = n\pi$, con $n$ entero. El residuo es $1/\cos(n\pi) =
(-1)^n$.

{{< /details >}}

## Problema 4

Calcule

$$
\oint_C\frac{z^2}{z^4-1}\,dz
$$

sabiendo que $C$ es una circunferencia orientada positivamente, descrita por
cada una de las siguientes ecuaciones:

a) $|z+i| = 1$

b) $|z-i| = 1/2$

c) $\left|z+\frac12+i\right| = 2$

d) $\left|z-\frac12+i\right| = 1$

{{< details "Solución" >}}

Los polos son $1$, $-1$, $i$ y $-i$. En cada uno el residuo es $z^2/(4z^3) =
1/(4z)$:

| Polo    | $1$   | $-1$   | $i$    | $-i$  |
| ------- | ----- | ------ | ------ | ----- |
| Residuo | $1/4$ | $-1/4$ | $-i/4$ | $i/4$ |

a) Solo $-i$ está dentro: $I = 2\pi i\,(i/4) = -\pi/2$.

b) Solo $i$ está dentro: $I = 2\pi i\,(-i/4) = \pi/2$.

c) El centro es $-\frac12-i$. Las distancias a los polos $1$, $-1$, $i$ y $-i$
son 1,80, 1,12, 2,06 y 0,5. Solo $i$ queda fuera. Los residuos de $1$ y $-1$ se
cancelan e $I = -\pi/2$.

d) El centro es $\frac12-i$. Las distancias a los mismos polos son 1,12, 1,80,
2,06 y 0,5. Solo $-i$ está dentro e $I = -\pi/2$.

{{< /details >}}

## Problema 5

Calcule la integral

$$
\oint_C\frac{z}{z^\ast}\,dz
$$

donde $z^\ast$ es el conjugado complejo de $z$ y $C$ es la frontera de la región
de la figura:

{{< img src="semianillo.png" alt="Medio anillo en el semiplano superior, de radio interior 1 y exterior 2. C1 es el arco exterior antihorario, C2 va de −2 a −1 por el eje x, C3 es el arco interior horario y C4 va de 1 a 2" >}}

{{< details "Solución" >}}

Con $z = re^{i\theta}$ se tiene $z/z^\ast = e^{2i\theta}$. La función no es
analítica, así que se integra tramo por tramo.

- $C_1$: $z = 2e^{i\theta}$, con $\theta$ de $0$ a $\pi$:

$$
\int_0^\pi e^{2i\theta}\,2ie^{i\theta}\,d\theta = \frac23\left(e^{3\pi i}-1\right) = -\frac43
$$

- $C_2$: en el eje real $z/z^\ast = 1$, y la integral es la longitud, 1.
- $C_3$: es el arco de radio 1 en sentido contrario: $-\frac13(e^{3\pi i}-1) =
  \frac23$.
- $C_4$: otra vez 1.

La suma es

$$
\oint_C\frac{z}{z^\ast}\,dz = -\frac43+1+\frac23+1 = \frac43
$$

{{< /details >}}
