---
title: "Física Matemática II: práctica calificada 1, 2021-II"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2021-II"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1CW_5M5x9PNCjSI5YrirCr8Pd1g9C-C6z/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada problema van entre paréntesis.

## Problema 1

(4 puntos) Hallar la función potencial $\phi$, donde $\vec F = -\vec\nabla\phi$,
para el siguiente vector:

- $\vec F =
  (2xyz+\operatorname{sen}(x))\,\hat\imath+(x^2z)\,\hat\jmath+(x^2y)\,\hat k$

Calcular el rotacional del vector $\vec F$ que está representado por la
igualdad:

- $\vec F = \dfrac{-y\,\hat\imath+x\,\hat\jmath+0\,\hat k}{1+x^2+y^2+z^2}$

{{< details "Solución" >}}

**Potencial.** De $\partial\phi/\partial y = -x^2z$ sale $\phi = -x^2yz+g(x,z)$.
La componente $z$ exige que $g$ no dependa de $z$, y la componente $x$ da
$g'(x) = -\operatorname{sen} x$. Entonces

$$
\phi = -x^2yz+\cos x+C
$$

**Rotacional.** Sea $D = 1+x^2+y^2+z^2$. Las componentes son

$$
\begin{aligned} (\vec\nabla\times\vec F)_x &= -\frac{\partial}{\partial z}\frac xD = \frac{2xz}{D^2}\\ (\vec\nabla\times\vec F)_y &= \frac{\partial}{\partial z}\left(-\frac yD\right) = \frac{2yz}{D^2}\\ (\vec\nabla\times\vec F)_z &= \frac{\partial}{\partial x}\frac xD+\frac{\partial}{\partial y}\frac yD = \frac{2D-2x^2-2y^2}{D^2} = \frac{2(1+z^2)}{D^2} \end{aligned}
$$

En forma compacta:

$$
\vec\nabla\times\vec F = \frac{2xz\,\hat\imath+2yz\,\hat\jmath+2(1+z^2)\,\hat k}{(1+x^2+y^2+z^2)^2}
$$

{{< /details >}}

## Problema 2

(3 puntos) La ley de Gauss para el campo eléctrico tiene la forma:

$$
\oint\vec E\cdot d\vec S = \frac{q}{\epsilon_0}
$$

donde $q = \int\rho\,dV$ es la carga encerrada en la superficie, $\rho$ su
densidad volumétrica y $\epsilon_0$ es la constante eléctrica. Demuestre la ley
de Gauss en forma diferencial:

$$
\vec\nabla\cdot\vec E = \frac{\rho}{\epsilon_0}
$$

{{< details "Solución" >}}

Es el mismo
[problema 2 de la práctica 1 de 2020-II](../practica-1-2020-ii/#problema-2). Se
usa el teorema de la divergencia y el hecho de que el volumen es arbitrario.

{{< /details >}}

## Problema 3

(3 puntos) La ley de Ampère para el campo magnético $\vec B$ tiene la forma:

$$
\oint\vec B\cdot d\vec l = \mu_0I
$$

donde $I$ es la corriente eléctrica que atraviesa la trayectoria cerrada $c$, a
la que se conoce como amperiana, y $\mu_0$ es la constante de permeabilidad en
el vacío. Teniendo en cuenta que $I = \int\vec J\cdot d\vec S$, donde $\vec J$
es la densidad de corriente, obtenga la ley de Ampère en forma diferencial:

$$
\vec\nabla\times\vec B = \mu_0\vec J
$$

{{< details "Solución" >}}

Es el mismo
[problema 3 de la práctica 1 de 2020-II](../practica-1-2020-ii/#problema-3). Se
usa el teorema de Stokes y el hecho de que la superficie es arbitraria.

{{< /details >}}

## Problema 4

(5 puntos) Resolver la integral

$$
\oint_C(xy^2+x^2)\,dx+(4x-1)\,dy
$$

donde $C$ es dada por la curva

{{< img src="triangulo.png" alt="Triángulo recorrido en sentido antihorario, de (−3, 0) a (0, 0), de ahí a (0, 3) y de vuelta a (−3, 0)" >}}

a) por integración directa y b) usando el teorema de Green.

{{< details "Solución" >}}

a) Se integra cada lado:

- De $(-3,0)$ a $(0,0)$: $y=0$, y $\int_{-3}^0x^2\,dx = 9$.
- De $(0,0)$ a $(0,3)$: $x=0$, y $\int_0^3(-1)\,dy = -3$.
- De $(0,3)$ a $(-3,0)$: $y=x+3$ y $dy=dx$:

$$
\int_0^{-3}\left(x^3+7x^2+13x-1\right)dx = \frac{75}{4}
$$

La suma es $9-3+18{,}75 = 24{,}75$.

b) El integrando de área es $4-2xy$. El triángulo tiene área $9/2$:

$$
\iint(4-2xy)\,dA = 18-\int_{-3}^0x(x+3)^2\,dx = 18+\frac{27}{4} = \frac{99}{4} = 24{,}75
$$

{{< /details >}}

## Problema 5

(5 puntos) Comprobar el teorema de la divergencia para el campo $\vec F =
x^3\,\vec i+y^3\,\vec j+z^2\,\vec k$ sobre el volumen del cilindro
$x^2+y^2\le9$, $0\le z\le2$.

{{< details "Solución" >}}

**Volumen.** La divergencia es $3(x^2+y^2)+2z$. En coordenadas cilíndricas:

$$
\int_0^2\!\!\int_0^{2\pi}\!\!\int_0^3(3r^2+2z)\,r\,dr\,d\theta\,dz = 243\pi+36\pi = 279\pi
$$

**Superficie.** Se suman las tres caras:

- Cara lateral: $\vec F\cdot\hat n = (x^4+y^4)/3 =
  27(\cos^4\theta+\operatorname{sen}^4\theta)$, y $dS = 3\,d\theta\,dz$. El
  flujo es $27\cdot3\cdot2\cdot\frac{3\pi}{2} = 243\pi$.
- Tapa $z=2$: $\vec F\cdot\hat k = 4$, y el flujo es $4\cdot9\pi = 36\pi$.
- Base $z=0$: $\vec F\cdot(-\hat k) = 0$.

El total es $279\pi$, igual que la integral de volumen.

{{< /details >}}
