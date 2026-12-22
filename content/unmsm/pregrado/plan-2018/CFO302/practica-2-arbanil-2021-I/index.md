---
title: "Física Matemática I: práctica calificada 2, 2021-I (Arbañil)"
layout: "exam"
exam: "Práctica calificada 2 (Arbañil)"
semester: "2021-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1NlfCMsXTq8dG-vwKinO8b5wEYO3H3ZeT/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(8 puntos) Encuentre la transformada de Laplace de:

- a) $f(t)=2e^{-4t}-\dfrac{3\operatorname{senh}(2t)}{2}$
- b) $f(t)=16t^2-5\cos(t\sqrt2)$
- c) $f(t)=-2e^{-2t}+\dfrac{4e^{-3t}}3+\dfrac23$
- d) $x''+4x=4\delta(t-1)$, con $x(0)=0$, $x'(0)=0$

{{< details "Solución" >}}

**a)** Con $\mathcal L[\operatorname{senh}2t]=\dfrac2{s^2-4}$:

$$
F(s)=\frac2{s+4}-\frac3{s^2-4}
$$

**b)** Con $\mathcal L[t^2]=\dfrac2{s^3}$:

$$
F(s)=\frac{32}{s^3}-\frac{5s}{s^2+2}
$$

**c)** Término a término:

$$
F(s)=-\frac2{s+2}+\frac4{3(s+3)}+\frac2{3s}
$$

**d)** Se usa $\mathcal L[\delta(t-1)]=e^{-s}$:

$$
(s^2+4)X=4e^{-s}\quad\Rightarrow\quad X=\frac{4e^{-s}}{s^2+4}
$$

La solución es $x(t)=2\operatorname{sen}\left(2(t-1)\right)u(t-1)$, donde $u$ es
el escalón unitario.

{{< /details >}}

## Problema 2

(6 puntos) Sea la función

$$
f(t)=\begin{cases}(t-1)^2,&1\le t\lt2\\3-t,&2\le t\lt3\\0,&\text{en otros casos}\end{cases}
$$

- a) Dibuje la gráfica.
- b) Reduzca la ecuación $x''+x=f(t)$, con $x(0)=x'(0)=0$, usando la
  transformada de Laplace.

{{< details "Solución" >}}

**a)** La función es continua: en $t=2$ las dos expresiones valen 1.

{{< img src="funcion.png" alt="Gráfica de f: vale 0 hasta t = 1, sube como una parábola hasta 1 en t = 2 y baja en línea recta hasta 0 en t = 3." >}}

**b)** Se escribe $f$ con escalones. En $t=2$ se suma $(3-t)-(t-1)^2$, que en
potencias de $t-2$ es $-3(t-2)-(t-2)^2$:

$$
f=(t-1)^2u(t-1)-\left[3(t-2)+(t-2)^2\right]u(t-2)+(t-3)u(t-3)
$$

$$
F(s)=\frac{2e^{-s}}{s^3}-e^{-2s}\left(\frac3{s^2}+\frac2{s^3}\right)+\frac{e^{-3s}}{s^2}
$$

La ecuación se reduce a una algebraica:

$$
X(s)=\frac{F(s)}{s^2+1}
$$

Para volver a $t$ hacen falta dos inversas:

$$
h(t)=\mathcal L^{-1}\left[\frac1{s^2(s^2+1)}\right]=t-\operatorname{sen} t
$$

$$
g(t)=\mathcal L^{-1}\left[\frac2{s^3(s^2+1)}\right]=t^2-2+2\cos t
$$

La solución es:

$$
\begin{aligned}x(t)={}&g(t-1)\,u(t-1)-\left[3h(t-2)+g(t-2)\right]u(t-2)\\&{}+h(t-3)\,u(t-3)\end{aligned}
$$

{{< /details >}}

## Problema 3

(6 puntos) Resuelva con la transformada de Laplace:

- a) $x''+x=\cos2t$, con $x(0)=x'(0)=0$
- b) $y''+3y'+2y=e^{-t}$, con $y(0)=y'(0)=0$

{{< details "Solución" >}}

**a)** Se transforma y se separa en fracciones:

$$
X=\frac{s}{(s^2+1)(s^2+4)}=\frac13\left(\frac{s}{s^2+1}-\frac{s}{s^2+4}\right)
$$

$$
x(t)=\frac{\cos t-\cos2t}3
$$

**b)** El denominador tiene la raíz −1 repetida:

$$
Y=\frac1{(s+1)^2(s+2)}=\frac1{(s+1)^2}-\frac1{s+1}+\frac1{s+2}
$$

$$
y(t)=(t-1)e^{-t}+e^{-2t}
$$

{{< /details >}}
