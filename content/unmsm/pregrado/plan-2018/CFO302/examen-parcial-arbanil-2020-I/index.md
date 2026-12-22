---
title: "Física Matemática I: examen parcial 2020-I (Arbañil)"
layout: "exam"
exam: "Examen parcial (Arbañil)"
semester: "2020-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1aAzeClh10cO5xEyuFywTCJysOniiT_jF/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(5 puntos) Un circuito en serie tiene una inductancia $L=1\ \text{H}$, un
condensador $C=10^{-6}\ \text{F}$, una resistencia $R=1000\ \Omega$ y una
batería $V_0=12\ \text{V}$. En el instante inicial $Q(0)=Q'(0)=0$. Halle la
carga $Q(t)$, que satisface:

$$
L\frac{d^2Q}{dt^2}+R\frac{dQ}{dt}+\frac{Q}{C}=V_0
$$

{{< details "Solución" >}}

Con los datos, la ecuación es:

$$
Q''+1000\,Q'+10^6\,Q=12
$$

La ecuación característica $r^2+1000r+10^6=0$ tiene raíces complejas:

$$
r=-500\pm500\sqrt3\,i
$$

La solución particular es constante,
$Q_p=\dfrac{12}{10^6}=1{,}2\times10^{-5}\ \text{C}$. Con
$\omega=500\sqrt3\approx866\ \text{rad/s}$:

$$
Q(t)=1{,}2\times10^{-5}+e^{-500t}\left(A\cos\omega t+B\operatorname{sen}\omega t\right)
$$

De $Q(0)=0$ sale $A=-1{,}2\times10^{-5}$. De $Q'(0)=0$ sale $-500A+\omega B=0$,
es decir, $B=\dfrac{A}{\sqrt3}$. Entonces, en coulombs:

$$
Q(t)=1{,}2\times10^{-5}\left[1-e^{-500t}\left(\cos\omega t+\frac{1}{\sqrt3}\operatorname{sen}\omega t\right)\right]
$$

El circuito es subamortiguado. La carga oscila alrededor de $V_0C=12\ \text{μC}$
y tiende a ese valor.

{{< /details >}}

## Problema 2

(2 puntos) Encuentre la solución general de la ecuación $y''+a^2y=0$, donde
$y=f(x)$ y $a$ es una constante.

{{< details "Solución" >}}

La ecuación característica es $r^2+a^2=0$, con raíces $r=\pm ai$. Para $a\neq0$:

$$
y=C_1\cos ax+C_2\operatorname{sen} ax
$$

Si $a=0$, la ecuación es $y''=0$ y la solución es $y=C_1+C_2x$.

{{< /details >}}

## Problema 3

(2 puntos) Resuelva el problema de valor inicial $u''+3u'+2u=0$, con $u(0)=1$ y
$u'(0)=0$.

{{< details "Solución" >}}

La ecuación característica es $r^2+3r+2=(r+1)(r+2)=0$. Entonces
$u=C_1e^{-t}+C_2e^{-2t}$.

Las condiciones dan $C_1+C_2=1$ y $-C_1-2C_2=0$. De ahí $C_1=2$ y $C_2=-1$:

$$
u(t)=2e^{-t}-e^{-2t}
$$

{{< /details >}}

## Problema 4

(5 puntos) Encuentre la solución general de las siguientes ecuaciones:

- a) $y''-3y'+2y=4$
- b) $y''+6y'=x$
- c) $y''-4y'+4y=e^x$
- d) $y''+y=\operatorname{sen}(2x)$
- e) $y''-5y'=e^{5x}$

{{< details "Solución" >}}

En cada caso se suma la solución de la homogénea y una particular, por
coeficientes indeterminados.

**a)** Las raíces son 1 y 2. Con $y_p=A$ resulta $2A=4$:

$$
y=C_1e^{x}+C_2e^{2x}+2
$$

**b)** Las raíces son 0 y −6. Como 0 es raíz, se prueba $y_p=Ax^2+Bx$. Resulta
$2A+6B+12Ax=x$, es decir, $A=\frac1{12}$ y $B=-\frac1{36}$:

$$
y=C_1+C_2e^{-6x}+\frac{x^2}{12}-\frac{x}{36}
$$

**c)** La raíz 2 es doble. Con $y_p=Ae^x$ resulta $A-4A+4A=1$, es decir, $A=1$:

$$
y=(C_1+C_2x)e^{2x}+e^x
$$

**d)** Las raíces son $\pm i$. Con $y_p=A\operatorname{sen}2x$ resulta
$-4A+A=1$:

$$
y=C_1\cos x+C_2\operatorname{sen} x-\frac13\operatorname{sen}2x
$$

**e)** Las raíces son 0 y 5. Como 5 es raíz, se prueba $y_p=Axe^{5x}$. Resulta
$10A-5A=1$:

$$
y=C_1+C_2e^{5x}+\frac{x}{5}e^{5x}
$$

{{< /details >}}

## Problema 5

(6 puntos) Use el operador diferencial $D$ para resolver las siguientes
ecuaciones:

- a) $y''-2y'+2y=0$
- b) $y^{(5)}-y^{(4)}+2y'''-2y''+y'-y=0$
- c) $y'''-2y''-4y'+8y=0$

{{< details "Solución" >}}

**a)** El operador es $D^2-2D+2=(D-1)^2+1$. Sus raíces son $1\pm i$:

$$
y=e^x\left(C_1\cos x+C_2\operatorname{sen} x\right)
$$

**b)** Se factoriza por agrupación:

$$
D^4(D-1)+2D^2(D-1)+(D-1)=(D-1)(D^2+1)^2
$$

Las raíces son 1, y $\pm i$ dobles:

$$
y=C_1e^x+(C_2+C_3x)\cos x+(C_4+C_5x)\operatorname{sen} x
$$

**c)** También por agrupación:

$$
D^2(D-2)-4(D-2)=(D-2)(D^2-4)=(D-2)^2(D+2)
$$

Las raíces son 2, doble, y −2:

$$
y=(C_1+C_2x)e^{2x}+C_3e^{-2x}
$$

{{< /details >}}
