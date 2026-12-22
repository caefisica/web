---
title: "Física Matemática I: práctica calificada 1, 2021-I (Arbañil)"
layout: "exam"
exam: "Práctica calificada 1 (Arbañil)"
semester: "2021-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1Uj_oL__dffDPxqU0GU25qsoS7q4DI4dP/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(16 puntos) Resuelva las siguientes ecuaciones diferenciales:

1. $xy'=y+2xe^{-y/x}$

2. $x^2y'=4x^2+7xy+2y^2$

3. $x^2y'-y^2+xy=x^2$

4. $(2x-4y)dx+(x+y-3)dy=0$

5. $(1-x^2y)\dfrac{dy}{dx}+2xy^2=0$

6. $\dfrac{dy}{dx}=\dfrac{\sqrt{x+y}+\sqrt{x-y}}{\sqrt{x+y}-\sqrt{x-y}}$

7. $(9x^2+y-1)-(4y-1)y'=0$

8. $e^{2x}(dy+2y\,dx)=x^2dx$

**Nota:** la ecuación 7 no es exacta como está impresa. Lo es con $(4y-x)y'$, y
así se resuelve.

{{< details "Solución" >}}

En las ecuaciones homogéneas se usa $y=xv$, con $y'=v+xv'$.

**1.** Queda $xv'=2e^{-v}$, es decir, $e^v\,dv=\dfrac{2\,dx}x$. Entonces
$e^v=2\ln|x|+C$:

$$
y=x\ln\left(2\ln|x|+C\right)
$$

**2.** Queda $xv'=2v^2+6v+4=2(v+1)(v+2)$. Por fracciones parciales,
$\ln\left|\dfrac{v+1}{v+2}\right|=2\ln|x|+c$:

$$
\frac{y+x}{y+2x}=Kx^2
$$

También es solución $y=-2x$.

**3.** Queda $xv'=v^2-2v+1=(v-1)^2$. Entonces $-\dfrac1{v-1}=\ln|x|+C$:

$$
y=x-\frac{x}{\ln|x|+C}
$$

También es solución $y=x$.

**4.** Las rectas $2x-4y=0$ y $x+y-3=0$ se cortan en $(2,1)$. Con $X=x-2$,
$Y=y-1$ la ecuación es homogénea, y con $Y=Xv$:

$$
X\frac{dv}{dX}=\frac{4v-2}{1+v}-v=-\frac{(v-1)(v-2)}{v+1}
$$

Se separan las variables:

$$
\left(\frac{3}{v-2}-\frac{2}{v-1}\right)dv=-\frac{dX}{X}\quad\Rightarrow\quad\frac{(v-2)^3}{(v-1)^2}X=K
$$

En las variables originales:

$$
(y-2x+3)^3=K\,(y-x+1)^2
$$

También es solución $y=x-1$.

**5.** Con $M=2xy^2$ y $N=1-x^2y$, $\dfrac{N_x-M_y}{M}=-\dfrac3y$. El factor
integrante es $y^{-3}$:

$$
\frac{2x}{y}dx+\left(\frac1{y^3}-\frac{x^2}{y^2}\right)dy=0\quad\Rightarrow\quad\frac{x^2}y-\frac1{2y^2}=C
$$

También es solución $y=0$.

**6.** Se racionaliza multiplicando por $\sqrt{x+y}+\sqrt{x-y}$:

$$
\frac{dy}{dx}=\frac{x+\sqrt{x^2-y^2}}{y}\quad\Rightarrow\quad x\,dx-y\,dy=-\sqrt{x^2-y^2}\,dx
$$

El lado izquierdo es $\frac12d(x^2-y^2)$. Al dividir entre la raíz queda
$d\sqrt{x^2-y^2}=-dx$:

$$
x+\sqrt{x^2-y^2}=C
$$

**7.** Con la corrección, $M=9x^2+y-1$, $N=x-4y$ y $M_y=N_x=1$. La función
potencial es:

$$
3x^3+xy-x-2y^2=C
$$

**8.** El lado izquierdo es $d\left(ye^{2x}\right)$. Entonces
$ye^{2x}=\dfrac{x^3}3+C$:

$$
y=\left(\frac{x^3}3+C\right)e^{-2x}
$$

{{< /details >}}

## Problema 2

(4 puntos) Demuestre en qué situaciones las siguientes ecuaciones son exactas:

1. $(Ax+By)dy+(Cx+Dy)dy=0$
2. $(Ax^2+Bxy+Cy^2)dx+(Dx^2+Exy+Fy^2)dy=0$

**Nota:** la ecuación 1 está impresa con $dy$ en los dos términos. El primero
debe ser $dx$.

{{< details "Solución" >}}

La ecuación $M\,dx+N\,dy=0$ es exacta si y solo si $M_y=N_x$.

**1.** Con $M=Ax+By$ y $N=Cx+Dy$, la condición es $B=C$. En ese caso la solución
es:

$$
\frac A2x^2+Bxy+\frac D2y^2=K
$$

**2.** Se calculan $M_y=Bx+2Cy$ y $N_x=2Dx+Ey$. Son iguales para todo $x$, $y$
solo si:

$$
B=2D,\qquad E=2C
$$

En ese caso la solución es:

$$
\frac A3x^3+Dx^2y+Cxy^2+\frac F3y^3=K
$$

{{< /details >}}
