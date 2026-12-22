---
title: "Física Matemática II: práctica calificada 1, 2020-II"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2020-II"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1t_Dumm-eR0qcYE2m8hWNxNfSph31RSqi/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada problema van entre paréntesis.

## Problema 1

(2-2-2 puntos) Demostrar las siguientes igualdades:

- $(\vec A\times\vec B)\cdot(\vec A\times\vec B) = A^2B^2-(\vec A\cdot\vec B)^2$
- $\vec A\cdot(\vec B\times\vec C) = \vec B(\vec A\cdot\vec C)-\vec C(\vec
  A\cdot\vec B)$
- $\vec\nabla\cdot(\phi\vec A) = \phi\vec\nabla\cdot\vec A+\vec
  A\cdot\vec\nabla\phi$

**Nota:** en la segunda igualdad el lado izquierdo impreso es un escalar y el
derecho es un vector. La identidad correcta es $\vec A\times(\vec B\times\vec
C) = \vec B(\vec A\cdot\vec C)-\vec C(\vec A\cdot\vec B)$, y es la que se
demuestra aquí.

{{< details "Solución" >}}

**Primera igualdad.** Si $\theta$ es el ángulo entre los vectores, $|\vec
A\times\vec B| = AB\operatorname{sen}\theta$ y $\vec A\cdot\vec B =
AB\cos\theta$. Entonces

$$
|\vec A\times\vec B|^2 = A^2B^2(1-\cos^2\theta) = A^2B^2-(\vec A\cdot\vec B)^2
$$

**Segunda igualdad.** La componente $x$ de $\vec A\times(\vec B\times\vec C)$ es

$$
\begin{aligned} &A_y(B_xC_y-B_yC_x)-A_z(B_zC_x-B_xC_z)\\ &\quad= B_x(A_yC_y+A_zC_z)-C_x(A_yB_y+A_zB_z) \end{aligned}
$$

Se suma y se resta $A_xB_xC_x$, y los paréntesis se completan:

$$
B_x(\vec A\cdot\vec C)-C_x(\vec A\cdot\vec B)
$$

Las componentes $y$ y $z$ salen igual, con las letras en orden cíclico.

**Tercera igualdad.** Se deriva cada producto:

$$
\begin{aligned} \vec\nabla\cdot(\phi\vec A) &= \frac{\partial(\phi A_x)}{\partial x}+\frac{\partial(\phi A_y)}{\partial y}+\frac{\partial(\phi A_z)}{\partial z}\\ &= \phi\,\vec\nabla\cdot\vec A+\vec A\cdot\vec\nabla\phi \end{aligned}
$$

{{< /details >}}

## Problema 2

(4 puntos) La ley de Gauss para el campo eléctrico tiene la forma:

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

El teorema de la divergencia convierte la integral de superficie en una de
volumen:

$$
\oint\vec E\cdot d\vec S = \int_V\vec\nabla\cdot\vec E\,dV
$$

Al igualarla con la carga encerrada queda

$$
\int_V\left(\vec\nabla\cdot\vec E-\frac{\rho}{\epsilon_0}\right)dV = 0
$$

Esto vale para cualquier volumen $V$. Si el integrando fuera distinto de cero en
un punto, bastaría tomar un volumen pequeño alrededor de él para que la integral
no se anulara. Por eso el integrando es cero en todo punto y
$\vec\nabla\cdot\vec E = \rho/\epsilon_0$.

{{< /details >}}

## Problema 3

(4 puntos) La ley de Ampère para el campo magnético $\vec B$ tiene la forma:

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

El teorema de Stokes convierte la circulación en el flujo del rotacional a
través de cualquier superficie $S$ que tenga a $c$ como borde:

$$
\oint_c\vec B\cdot d\vec l = \int_S(\vec\nabla\times\vec B)\cdot d\vec S
$$

Con $I = \int_S\vec J\cdot d\vec S$ se obtiene

$$
\int_S\left(\vec\nabla\times\vec B-\mu_0\vec J\right)\cdot d\vec S = 0
$$

La superficie es arbitraria en posición y orientación, así que el integrando se
anula en todo punto: $\vec\nabla\times\vec B = \mu_0\vec J$.

{{< /details >}}

## Problema 4

(2 puntos) Encuentre el flujo de $\vec F = xy\,\vec i+yz\,\vec j+xz\,\vec k$
hacia afuera a través de la superficie del cubo cortando el primer octante por
los planos $x=1$, $y=1$, $z=1$.

{{< details "Solución" >}}

La divergencia es $\vec\nabla\cdot\vec F = y+z+x$. Por el teorema de la
divergencia,

$$
\Phi = \int_0^1\!\!\int_0^1\!\!\int_0^1(x+y+z)\,dx\,dy\,dz = 3\cdot\frac12 = \frac32
$$

{{< /details >}}

## Problema 5

(4 puntos) Comprobar el teorema de la divergencia para el campo $\vec F =
x\,\vec i+y\,\vec j+z\,\vec k$ sobre la esfera $x^2+y^2+z^2 = a^2$.

{{< details "Solución" >}}

**Flujo.** La normal exterior es $\hat n = \vec r/a$, así que $\vec F\cdot\hat
n = a$ en toda la esfera:

$$
\oint\vec F\cdot\hat n\,dS = a\,(4\pi a^2) = 4\pi a^3
$$

**Volumen.** La divergencia es 3:

$$
\int_V\vec\nabla\cdot\vec F\,dV = 3\cdot\frac43\pi a^3 = 4\pi a^3
$$

Los dos resultados coinciden.

{{< /details >}}
