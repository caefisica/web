---
title: "Física Matemática I: práctica calificada 3, 2020-I (Arbañil)"
layout: "exam"
exam: "Práctica calificada 3 (Arbañil)"
semester: "2020-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1fP6DDO8su9gFMcAYiBfV8yEP7PrsGEwn/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

**Demostración de transformadas (2 puntos cada una).** Demuestre que:

- a) $\mathcal{L}[\cos at]=\dfrac{s}{a^2+s^2}$
- b) $\mathcal{L}[e^{at}\operatorname{sen} bt]=\dfrac{b}{(s-a)^2+b^2}$

{{< details "Solución" >}}

**a)** Se usa $\cos at=\frac12\left(e^{iat}+e^{-iat}\right)$ y $\mathcal
L[e^{ct}]=\dfrac1{s-c}$ para $s>\operatorname{Re}c$:

$$
\mathcal{L}[\cos at]=\frac12\left(\frac1{s-ia}+\frac1{s+ia}\right)=\frac{s}{s^2+a^2},\qquad s>0
$$

**b)** Del mismo modo, $\mathcal L[\operatorname{sen}
bt]=\dfrac{1}{2i}\left(\dfrac1{s-ib}-\dfrac1{s+ib}\right)=\dfrac{b}{s^2+b^2}$.
Al multiplicar por $e^{at}$, la variable $s$ se desplaza:

$$
\mathcal{L}[e^{at}\operatorname{sen} bt]=\int_0^\infty e^{-(s-a)t}\operatorname{sen} bt\,dt=\frac{b}{(s-a)^2+b^2},\qquad s>a
$$

{{< /details >}}

## Problema 2

**Cálculo de transformadas (1, 2 y 1 puntos).** Calcule la transformada de
Laplace de:

- a) $f(t)=e^{at}$
- b) $f(t)=\begin{cases}t,&0\le t\lt2\\2t-6,&2\le t\lt3\\0,&t\ge3\end{cases}$
- c) $f(t)=t^2\cos t$

{{< details "Solución" >}}

**a)** Para $s>a$:

$$
F(s)=\int_0^\infty e^{-(s-a)t}\,dt=\frac1{s-a}
$$

**b)** Se escribe $f$ con escalones $u(t-c)$. En $t=2$ se suma
$(2t-6)-t=t-6=(t-2)-4$. En $t=3$ se resta $2t-6=2(t-3)$:

$$
f(t)=t+\left[(t-2)-4\right]u(t-2)-2(t-3)\,u(t-3)
$$

Entonces:

$$
F(s)=\frac1{s^2}+e^{-2s}\left(\frac1{s^2}-\frac4s\right)-\frac{2e^{-3s}}{s^2}
$$

**c)** Multiplicar por $t^2$ equivale a derivar dos veces respecto de $s$:

$$
F(s)=\frac{d^2}{ds^2}\left(\frac{s}{s^2+1}\right)=\frac{d}{ds}\left(\frac{1-s^2}{(s^2+1)^2}\right)=\frac{2s(s^2-3)}{(s^2+1)^3}
$$

{{< /details >}}

## Problema 3

(4 puntos) Calcule la transformada de Laplace de la función $y$ que se muestra
en la figura.

{{< img src="funcion.png" alt="Gráfica de y contra t: vale 1 entre t = 0 y t = 1, baja en línea recta hasta 0 en t = 2, sube en línea recta hasta 1 en t = 3 y se mantiene en 1 después." >}}

{{< details "Solución" >}}

La función es continua. Se describe por los cambios de pendiente: pasa de 0 a −1
en $t=1$, de −1 a 1 en $t=2$, y de 1 a 0 en $t=3$:

$$
y(t)=1-(t-1)u(t-1)+2(t-2)u(t-2)-(t-3)u(t-3)
$$

Cada rampa $(t-c)\,u(t-c)$ tiene transformada $\dfrac{e^{-cs}}{s^2}$:

$$
Y(s)=\frac1s+\frac{-e^{-s}+2e^{-2s}-e^{-3s}}{s^2}=\frac1s-\frac{e^{-s}\left(1-e^{-s}\right)^2}{s^2}
$$

{{< /details >}}

## Problema 4

**Sistemas (2 puntos cada uno).** Encuentre las transformadas de las soluciones:

- a) $\mathcal L[y_1]$ y $\mathcal L[y_2]$, si $y_1'=y_1+2y_2$,
  $\;y_2'=-2y_1+y_2$, con $y_1(0)=1$, $y_2(0)=0$.
- b) $\mathcal L[x]$ y $\mathcal L[y]$, si $x'+y''=-\operatorname{sen} t$,
  $\;x''-y'=\cos t$, con $x(0)=0$, $x'(0)=0$, $y(0)=0$, $y'(0)=1$.

{{< details "Solución" >}}

**a)** Se transforma el sistema:

$$
\begin{cases}(s-1)Y_1-2Y_2=1\\2Y_1+(s-1)Y_2=0\end{cases}
$$

El determinante es $(s-1)^2+4$:

$$
Y_1=\frac{s-1}{(s-1)^2+4},\qquad Y_2=\frac{-2}{(s-1)^2+4}
$$

Las funciones son $y_1=e^t\cos2t$, $y_2=-e^t\operatorname{sen}2t$.

**b)** Con las condiciones iniciales:

$$
\begin{cases}sX+s^2Y-1=-\dfrac{1}{s^2+1}\\[1{,}5ex]s^2X-sY=\dfrac{s}{s^2+1}\end{cases}
$$

La primera equivale a $sX+s^2Y=\dfrac{s^2}{s^2+1}$. La segunda, dividida entre
$s$, es $sX-Y=\dfrac1{s^2+1}$. Al restar:

$$
(s^2+1)Y=\frac{s^2-1}{s^2+1}\quad\Rightarrow\quad Y=\frac{s^2-1}{(s^2+1)^2}
$$

Se reemplaza en $sX=Y+\dfrac1{s^2+1}$:

$$
X=\frac{2s}{(s^2+1)^2}
$$

Las funciones son $x=t\operatorname{sen} t$, $y=t\cos t$.

{{< /details >}}

## Problema 5

(4 puntos) En una red de dos mallas, las corrientes satisfacen:

$$
\begin{cases}L\dfrac{dI_1}{dt}+R_1(I_1-I_2)=E\\[1{,}5ex]-R_1\dfrac{dI_1}{dt}+(R_2+R_1)\dfrac{dI_2}{dt}+\dfrac{I_2}{C}=0\end{cases}
$$

Encuentre la intensidad de la corriente en cada uno de los circuitos de la red,
si $L=2\ \text{H}$, $R_1=50\ \Omega$, $R_2=25\ \Omega$, $E=100\ \text{V}$,
$C=8\times10^{-3}\ \text{F}$ e $I_1(0)=I_2(0)=0$.

{{< details "Solución" >}}

Con los datos, $1/C=125\ \text{F}^{-1}$. Se transforma el sistema:

$$
\begin{cases}(2s+50)\,\hat I_1-50\,\hat I_2=\dfrac{100}{s}\\[1{,}5ex]-50s\,\hat I_1+(75s+125)\,\hat I_2=0\end{cases}
$$

De la segunda, $\hat I_2=\dfrac{2s}{3s+5}\hat I_1$. Se reemplaza en la primera:

$$
\hat I_1=\frac{50(3s+5)}{s(3s^2+30s+125)},\qquad\hat I_2=\frac{100}{3s^2+30s+125}
$$

Se completa cuadrados: $3s^2+30s+125=3\left[(s+5)^2+\omega^2\right]$, con
$\omega=\sqrt{50/3}\approx4{,}08\ \text{rad/s}$. La segunda corriente sale de
inmediato:

$$
I_2(t)=\frac{100}{3\omega}e^{-5t}\operatorname{sen}\omega t=\frac{10\sqrt6}{3}e^{-5t}\operatorname{sen}\omega t
$$

Para la primera se usan fracciones parciales:

$$
\hat I_1=\frac2s+\frac{-2(s+5)+40}{(s+5)^2+\omega^2}
$$

Como $\dfrac{40}\omega=4\sqrt6$, en amperes:

$$
I_1(t)=2-2e^{-5t}\cos\omega t+4\sqrt6\,e^{-5t}\operatorname{sen}\omega t
$$

Cuando $t\to\infty$, el condensador bloquea la segunda malla: $I_2\to0$ e
$I_1\to E/R_1=2\ \text{A}$.

{{< /details >}}
