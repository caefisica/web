---
title: "Física Matemática I: práctica calificada 2, 2021-I (Toribio)"
layout: "exam"
exam: "Práctica calificada 2 (Toribio)"
semester: "2021-I"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/1qWo5m-i1D_67SXOY3-r8URR5GLYIJ1iu/view"
date: 2026-12-22
draft: false
math: true
---

Práctica del 12 de agosto de 2021. Duración: 2 horas. Resuelva detalladamente
los siguientes problemas.

## Problema 1

Una masa que pesa 64 libras estira un resorte 0,32 pies. Se libera desde un
punto que está 8 pulgadas por encima de la posición de equilibrio, con una
velocidad descendente de 5 pies/s.

- a) Encuentre la ecuación de movimiento.
- b) ¿En qué momento alcanza la masa su desplazamiento extremo en cualquier lado
  de la posición de equilibrio?

{{< details "Solución" >}}

**a)** Con $g=32\ \text{pies/s}^2$, la masa es
$m=\dfrac{64}{32}=2\ \text{slug}$. La constante del resorte es
$k=\dfrac{64}{0{,}32}=200\ \text{lb/pie}$. Con $x$ positivo hacia abajo:

$$
x''+100x=0,\qquad x(0)=-\frac23\ \text{pie},\quad x'(0)=5\ \text{pies/s}
$$

$$
x(t)=-\frac23\cos10t+\frac12\operatorname{sen}10t
$$

La amplitud es $\sqrt{\frac49+\frac14}=\frac56\ \text{pie}$. En forma de una
sola oscilación:

$$
x(t)=\frac56\operatorname{sen}(10t-\phi),\qquad\phi=\arctan\frac43\approx0{,}927\ \text{rad}
$$

**b)** El desplazamiento es extremo cuando $\operatorname{sen}(10t-\phi)=\pm1$,
es decir, $10t-\phi=\dfrac\pi2+n\pi$:

$$
t_n=\frac1{10}\left(\phi+\frac\pi2+n\pi\right)\approx0{,}250+0{,}314\,n\ \text{s},\qquad n=0,1,2,\ldots
$$

Los valores pares de $n$ corresponden al extremo inferior y los impares al
superior.

{{< /details >}}

## Problema 2

Use la función de Green para resolver $y''-2y'+2y=e^x$, con $y(0)=0$ e
$y\left(\dfrac\pi2\right)=0$.

{{< details "Solución" >}}

Se buscan soluciones de la homogénea que cumplan una condición cada una. Las
raíces son $1\pm i$:

- $y_1=e^x\operatorname{sen} x$ cumple $y_1(0)=0$.
- $y_2=e^x\cos x$ cumple $y_2\left(\frac\pi2\right)=0$.

Su wronskiano es $W=y_1y_2'-y_1'y_2=-e^{2x}$. La función de Green es:

$$
G(x,t)=\begin{cases}\dfrac{y_1(t)\,y_2(x)}{W(t)}=-e^{x-t}\operatorname{sen} t\cos x,&0\le t\le x\\[2ex]\dfrac{y_1(x)\,y_2(t)}{W(t)}=-e^{x-t}\operatorname{sen} x\cos t,&x\le t\le\dfrac\pi2\end{cases}
$$

La solución es la integral con $f(t)=e^t$:

$$
y=\int_0^{\pi/2}G(x,t)\,e^t\,dt=-e^x\left[\cos x\int_0^x\operatorname{sen} t\,dt+\operatorname{sen} x\int_x^{\pi/2}\cos t\,dt\right]
$$

$$
y=-e^x\left[\cos x\,(1-\cos x)+\operatorname{sen} x\,(1-\operatorname{sen} x)\right]=e^x\left(1-\cos x-\operatorname{sen} x\right)
$$

{{< /details >}}

## Problema 3

La ecuación $x^4y''+\lambda y=0$ tiene un punto singular irregular en $x=0$. La
sustitución $t=\dfrac1x$ la convierte en

$$
\frac{d^2y}{dt^2}+\frac2t\frac{dy}{dt}+\lambda y=0\qquad(1)
$$

que tiene un punto singular regular en $t=0$.

- a) Encuentre dos soluciones en serie de la ecuación (1) alrededor de $t=0$.
- b) Exprese cada solución en serie de la ecuación original en términos de
  funciones elementales.

{{< details "Solución" >}}

**a)** Con $y=\sum a_nt^{n+r}$, la ecuación indicial es $r(r+1)=0$. La raíz
$r=-1$ deja libres $a_0$ y $a_1$, y la recurrencia es $n(n-1)a_n=-\lambda
a_{n-2}$. Las dos soluciones son:

$$
y_1=\frac1t\sum_{k=0}^\infty\frac{(-1)^k\left(\sqrt\lambda\,t\right)^{2k}}{(2k)!}
$$

$$
y_2=\frac1{\sqrt\lambda\,t}\sum_{k=0}^\infty\frac{(-1)^k\left(\sqrt\lambda\,t\right)^{2k+1}}{(2k+1)!}
$$

**b)** Para $\lambda>0$ son el coseno y el seno divididos entre $t$. Se
reemplaza $t=\dfrac1x$:

$$
y_1=x\cos\frac{\sqrt\lambda}x,\qquad y_2=\frac{x}{\sqrt\lambda}\operatorname{sen}\frac{\sqrt\lambda}x
$$

La solución general de la ecuación original es:

$$
y=x\left(C_1\cos\frac{\sqrt\lambda}x+C_2\operatorname{sen}\frac{\sqrt\lambda}x\right)
$$

{{< /details >}}

## Problema 4

Muestre que el cambio de variable

$$
s=\frac2\alpha\sqrt{\frac km}\,e^{-\alpha t/2}
$$

convierte la ecuación del resorte que se degrada, $mx''+ke^{-\alpha t}x=0$ con
$\alpha>0$, en

$$
s^2\frac{d^2x}{ds^2}+s\frac{dx}{ds}+s^2x=0
$$

A simple vista, ¿qué representa dicha ecuación diferencial?

{{< details "Solución" >}}

La derivada del cambio es $\dfrac{ds}{dt}=-\dfrac\alpha2s$. Por la regla de la
cadena:

$$
\frac{dx}{dt}=-\frac\alpha2\,s\frac{dx}{ds}
$$

$$
\frac{d^2x}{dt^2}=\frac{\alpha^2}4\,s\frac{d}{ds}\left(s\frac{dx}{ds}\right)=\frac{\alpha^2}4\left(s^2\frac{d^2x}{ds^2}+s\frac{dx}{ds}\right)
$$

Al elevar $s$ al cuadrado se obtiene $\dfrac kme^{-\alpha
t}=\dfrac{\alpha^2}4s^2$. Se reemplaza en $x''+\dfrac kme^{-\alpha t}x=0$ y se
divide entre $\dfrac{\alpha^2}4$:

$$
s^2\frac{d^2x}{ds^2}+s\frac{dx}{ds}+s^2x=0
$$

Es la **ecuación de Bessel de orden cero**. Su solución general es:

$$
x(t)=C_1J_0(s)+C_2Y_0(s),\qquad s=\frac2\alpha\sqrt{\frac km}\,e^{-\alpha t/2}
$$

{{< /details >}}
