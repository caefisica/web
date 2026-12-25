---
title: "Física Matemática I: práctica calificada 1, 2021-I (Toribio)"
layout: "exam"
exam: "Práctica calificada 1 (Toribio)"
semester: "2021-I"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/1sZllEDdnvazPG3hc22PDaduLYFFUnVQM/view"
date: 2026-12-22
draft: false
math: true
---

Práctica del 24 de junio de 2021. Duración: 2 horas. Resuelva detalladamente los
siguientes problemas.

## Problema 1

En un decaimiento radiactivo en cadena, las cantidades $x(t)$ e $y(t)$
satisfacen

$$
\frac{dx}{dt}=-\kappa x,\qquad\frac{dy}{dt}=\kappa x-\lambda y
$$

con $x(0)=x_0$ e $y(0)=y_0$. Analice cómo resolver el sistema.

{{< details "Solución" >}}

La primera ecuación no depende de $y$, así que se resuelve sola:

$$
x(t)=x_0e^{-\kappa t}
$$

Se reemplaza en la segunda, que es lineal con factor integrante $e^{\lambda t}$:

$$
\left(ye^{\lambda t}\right)'=\kappa x_0e^{(\lambda-\kappa)t}
$$

Si $\lambda\neq\kappa$:

$$
y(t)=y_0e^{-\lambda t}+\frac{\kappa x_0}{\lambda-\kappa}\left(e^{-\kappa t}-e^{-\lambda t}\right)
$$

Si $\lambda=\kappa$, el lado derecho es constante:

$$
y(t)=(y_0+\kappa x_0t)e^{-\kappa t}
$$

{{< /details >}}

## Problema 2

Encuentre una familia de soluciones de un parámetro de la ecuación

$$
\frac{dy}{dx}=-\frac4{x^2}-\frac yx+y^2
$$

si $y_1=\dfrac2x$ es una solución.

{{< details "Solución" >}}

Es una ecuación de Riccati. Se toma $y=\dfrac2x+\dfrac1u$:

$$
{-\frac{u'}{u^2}}=\frac{3}{xu}+\frac1{u^2}\quad\Rightarrow\quad u'+\frac3xu=-1\quad\Rightarrow\quad\left(x^3u\right)'=-x^3
$$

Entonces $u=\dfrac{K-x^4}{4x^3}$:

$$
y=\frac2x+\frac{4x^3}{K-x^4}
$$

{{< /details >}}

## Problema 3

Un cuerpo se mueve en línea recta en un campo que varía con el inverso del
cuadrado de la distancia:

$$
\frac{d^2x}{dx^2}=\frac{k^2}{x^2}
$$

El cuerpo parte del reposo en $x=x_0>0$. Encuentre su velocidad en el tiempo $t$
y haga un diagrama esquemático de $v(x)$.

**Nota:** el denominador está impreso como $dx^2$. Debe ser $dt^2$.

{{< details "Solución" >}}

Se usa $\dfrac{d^2x}{dt^2}=v\dfrac{dv}{dx}$ y se integra desde el reposo:

$$
\int_0^vv\,dv=\int_{x_0}^x\frac{k^2}{x^2}\,dx\quad\Rightarrow\quad\frac{v^2}2=k^2\left(\frac1{x_0}-\frac1x\right)
$$

El campo es repulsivo y el cuerpo se aleja, así que $v\ge0$:

$$
v=k\sqrt{2\left(\frac1{x_0}-\frac1x\right)}
$$

Para relacionar la velocidad con el tiempo se integra $dt=\dfrac{dx}v$:

$$
t=\frac1k\sqrt{\frac{x_0}2}\left[\sqrt{x(x-x_0)}+x_0\ln\frac{\sqrt x+\sqrt{x-x_0}}{\sqrt{x_0}}\right]
$$

Esta ecuación da $x(t)$ en forma implícita, y con ella $v(t)$. No se puede
despejar $x$ con funciones elementales.

La velocidad crece desde cero, con tangente vertical en $x_0$, y tiende a
$v_\infty=k\sqrt{2/x_0}$.

{{< svg src="velocidad.typ" alt="Gráfica de v contra x: parte de 0 en x0 con tangente vertical, crece y se acerca a la recta horizontal v infinito." >}}

{{< /details >}}

## Problema 4

Encuentre las soluciones del oscilador amortiguado $mx''=-kx-\alpha x'$, con
$\alpha>0$, y del oscilador forzado $mx''+\alpha
x'+kx=f_0\operatorname{sen}\omega_0t$.

{{< details "Solución" >}}

**Oscilador amortiguado.** Sean $\beta=\dfrac\alpha{2m}$ y
$\omega_1=\sqrt{\left|\dfrac km-\beta^2\right|}$:

- Subamortiguado, $\alpha^2\lt4mk$: $x_h=e^{-\beta
  t}\left(C_1\cos\omega_1t+C_2\operatorname{sen}\omega_1t\right)$.
- Crítico, $\alpha^2=4mk$: $x_h=(C_1+C_2t)e^{-\beta t}$.
- Sobreamortiguado, $\alpha^2>4mk$: $x_h=e^{-\beta
  t}\left(C_1e^{\omega_1t}+C_2e^{-\omega_1t}\right)$.

**Oscilador forzado.** Se prueba
$x_p=A\cos\omega_0t+B\operatorname{sen}\omega_0t$ y se resuelve el sistema para
$A$ y $B$:

$$
x_p=f_0\,\frac{(k-m\omega_0^2)\operatorname{sen}\omega_0t-\alpha\omega_0\cos\omega_0t}{(k-m\omega_0^2)^2+\alpha^2\omega_0^2}
$$

La solución general es $x=x_h+x_p$. La parte $x_h$ se extingue y queda la
oscilación con la frecuencia de la fuerza.

{{< /details >}}

## Problema 5

Una cuerda de densidad $\rho$ y tensión $T$ gira con velocidad angular $\omega$.
Su deflexión satisface

$$
T\frac{d^2y}{dx^2}+\rho\omega^2y=0,\qquad y(0)=0,\quad y(L)=0
$$

Encuentre las velocidades críticas $\omega_n$ y las deflexiones $y_n(x)$.

{{< details "Solución" >}}

Sea $q^2=\dfrac{\rho\omega^2}T$. La solución general es $y=C_1\cos
qx+C_2\operatorname{sen} qx$.

De $y(0)=0$ sale $C_1=0$. De $y(L)=0$ sale $C_2\operatorname{sen} qL=0$. Para
que la cuerda se deforme hace falta $C_2\neq0$, y entonces $qL=n\pi$ con
$n=1,2,3,\ldots$:

$$
\omega_n=\frac{n\pi}L\sqrt{\frac T\rho}
$$

$$
y_n(x)=A_n\operatorname{sen}\frac{n\pi x}L
$$

La amplitud $A_n$ queda indeterminada. Para otras velocidades la única solución
es $y=0$: la cuerda gira recta.

{{< /details >}}
