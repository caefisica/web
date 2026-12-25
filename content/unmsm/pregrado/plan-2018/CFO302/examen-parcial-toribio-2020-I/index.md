---
title: "Física Matemática I: examen parcial 2020-I (Toribio)"
layout: "exam"
exam: "Examen parcial (Toribio)"
semester: "2020-I"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/11BYH86o90nwfKnOQXul8aiFsIXkEhZHJ/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 4 de agosto de 2020. Duración: 2 horas y 30 minutos. Resuelva
detalladamente los siguientes problemas.

## Problema 1

La velocidad de un cuerpo que cae con resistencia del aire satisface

$$
m\frac{dV}{dt}=mg-kV
$$

donde $k>0$ es el coeficiente de arrastre y el sentido positivo es hacia abajo.

- a) Resuelva la ecuación con $V(0)=V_0$.
- b) Encuentre la velocidad límite.
- c) Encuentre la distancia $s(t)$, si $\dfrac{ds}{dt}=V$ y $s(0)=0$.

{{< details "Solución" >}}

**a)** La ecuación equivale a $\dfrac{dV}{dt}=-\dfrac
km\left(V-\dfrac{mg}k\right)$:

$$
V(t)=\frac{mg}k+\left(V_0-\frac{mg}k\right)e^{-kt/m}
$$

**b)** Cuando $t\to\infty$ la exponencial se anula:

$$
V_\infty=\frac{mg}k
$$

**c)** Se integra $V(t)$ con $s(0)=0$:

$$
s(t)=\frac{mg}kt+\frac mk\left(V_0-\frac{mg}k\right)\left(1-e^{-kt/m}\right)
$$

{{< /details >}}

## Problema 2

Resuelva $3x^2\dfrac{dy}{dx}-6xy+2y^{5/2}=0$.

{{< details "Solución" >}}

Es una ecuación de Bernoulli con exponente $\frac52$. Se toma $w=y^{-3/2}$, con
$w'=-\frac32y^{-5/2}y'$:

$$
w'+\frac3xw=\frac1{x^2}\quad\Rightarrow\quad\left(x^3w\right)'=x
$$

Entonces $w=\dfrac{x^2+C}{2x^3}$:

$$
y=\left(\frac{2x^3}{x^2+C}\right)^{2/3}
$$

También es solución $y=0$.

{{< /details >}}

## Problema 3

Resuelva $p^2+4p\cosh2x+4=0$, donde $p=\dfrac{dy}{dx}$.

{{< details "Solución" >}}

Es una ecuación cuadrática en $p$. Como $\cosh^22x-1=\operatorname{senh}^22x$:

$$
p=-2\cosh2x\pm2\operatorname{senh}2x
$$

Las dos raíces son $p=-2e^{-2x}$ y $p=-2e^{2x}$. Se integra cada una:

$$
y=e^{-2x}+C,\qquad y=-e^{2x}+C
$$

Las dos familias se escriben juntas como
$\left(y-e^{-2x}-C\right)\left(y+e^{2x}-C\right)=0$.

{{< /details >}}

## Problema 4

Sea el problema $x''+\omega^2x=F_0\cos\gamma t$, con $x(0)=x'(0)=0$ y
$\gamma\neq\omega$.

- a) Encuentre la solución.
- b) Calcule el límite de la solución cuando $\gamma\to\omega$.

{{< details "Solución" >}}

**a)** Se prueba $x_p=A\cos\gamma t$, y resulta
$A=\dfrac{F_0}{\omega^2-\gamma^2}$. Las condiciones iniciales fijan la parte
homogénea:

$$
x(t)=\frac{F_0}{\omega^2-\gamma^2}\left(\cos\gamma t-\cos\omega t\right)
$$

**b)** El límite es de la forma $\frac00$. Se deriva respecto de $\gamma$ arriba
y abajo:

$$
\lim_{\gamma\to\omega}x(t)=\lim_{\gamma\to\omega}\frac{-F_0t\operatorname{sen}\gamma t}{-2\gamma}=\frac{F_0}{2\omega}t\operatorname{sen}\omega t
$$

Es la resonancia: la amplitud crece en proporción a $t$.

{{< /details >}}
