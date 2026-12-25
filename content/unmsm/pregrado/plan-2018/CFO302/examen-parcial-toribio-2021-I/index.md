---
title: "Física Matemática I: examen parcial 2021-I (Toribio)"
layout: "exam"
exam: "Examen parcial (Toribio)"
semester: "2021-I"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/1gLEuHO2Ix1hF3PJEJqn89ALtwavAw7iz/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 15 de julio de 2021. Duración: 2 horas. Resuelva detalladamente los
siguientes problemas.

## Problema 1

Una partícula de masa unidad se mueve en un medio que ofrece una resistencia
igual a $k$ veces su velocidad, y actúa sobre ella una fuerza $b\cos pt$.
Demuestre que su velocidad cumple

$$
\frac{dV}{dt}+kV=b\cos pt
$$

y que, si parte del reposo:

$$
V=\frac{b}{k^2+p^2}\left[k\cos pt+p\operatorname{sen} pt-ke^{-kt}\right]
$$

{{< details "Solución" >}}

Por la segunda ley de Newton con $m=1$, la aceleración es la suma de la fuerza
aplicada y la resistencia, que se opone al movimiento:

$$
\frac{dV}{dt}=b\cos pt-kV
$$

Es la ecuación pedida. Es lineal, con factor integrante $e^{kt}$:

$$
\left(Ve^{kt}\right)'=be^{kt}\cos pt
$$

Se integra entre 0 y $t$, con $V(0)=0$:

$$
Ve^{kt}=b\left[\frac{e^{kt}(k\cos pt+p\operatorname{sen} pt)}{k^2+p^2}\right]_0^t=\frac b{k^2+p^2}\left[e^{kt}(k\cos pt+p\operatorname{sen} pt)-k\right]
$$

Al multiplicar por $e^{-kt}$ se obtiene el resultado.

{{< /details >}}

## Problema 2

La función $y=\dfrac1x$ es una solución de

$$
\frac{dy}{dx}+y^2+\frac yx-\frac1{x^2}=0
$$

Encuentre la solución general.

{{< details "Solución" >}}

Es una ecuación de Riccati. Se toma $y=\dfrac1x+\dfrac1u$:

$$
u'-\frac3xu=1\quad\Rightarrow\quad\left(\frac u{x^3}\right)'=\frac1{x^3}\quad\Rightarrow\quad u=Cx^3-\frac x2
$$

Se reemplaza y se escribe $K=2C$:

$$
y=\frac1x+\frac{2}{x(Kx^2-1)}=\frac{Kx^2+1}{x(Kx^2-1)}
$$

{{< /details >}}

## Problema 3

Resuelva $y''-2y'+2y=e^x$, con $y(0)=0$ e $y\left(\dfrac\pi2\right)=0$.

{{< details "Solución" >}}

Las raíces características son $1\pm i$. Con $y_p=Ae^x$ resulta $A-2A+2A=1$, es
decir, $A=1$:

$$
y=e^x\left(C_1\cos x+C_2\operatorname{sen} x+1\right)
$$

De $y(0)=0$ sale $C_1=-1$. De $y\left(\frac\pi2\right)=0$ sale $C_2=-1$:

$$
y=e^x\left(1-\cos x-\operatorname{sen} x\right)
$$

{{< /details >}}

## Problema 4

Sea el problema $x''+\omega^2x=F_0\operatorname{sen}\gamma t$, con
$x(0)=x'(0)=0$ y $\gamma\neq\omega$.

- a) Encuentre la solución.
- b) Calcule el límite de la solución cuando $\gamma\to\omega$.

{{< details "Solución" >}}

**a)** Con $x_p=A\operatorname{sen}\gamma t$ resulta
$A=\dfrac{F_0}{\omega^2-\gamma^2}$. La condición $x'(0)=0$ exige un término en
$\operatorname{sen}\omega t$:

$$
x(t)=\frac{F_0}{\omega^2-\gamma^2}\left(\operatorname{sen}\gamma t-\frac\gamma\omega\operatorname{sen}\omega t\right)
$$

**b)** El límite es de la forma $\frac00$. Se deriva respecto de $\gamma$ arriba
y abajo:

$$
\lim_{\gamma\to\omega}x(t)=\lim_{\gamma\to\omega}F_0\,\frac{t\cos\gamma t-\frac1\omega\operatorname{sen}\omega t}{-2\gamma}=\frac{F_0}{2\omega^2}\left(\operatorname{sen}\omega t-\omega t\cos\omega t\right)
$$

El término $t\cos\omega t$ crece sin límite: es la resonancia.

{{< /details >}}
