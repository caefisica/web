---
title: "Física Matemática I: examen sustitutorio 2021-I (Arbañil)"
layout: "exam"
exam: "Examen sustitutorio (Arbañil)"
semester: "2021-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/13EX_pMyklig-4b9Fo843Q0U7K5xj_RXR/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(6 puntos) Use el operador diferencial $D$ para resolver las siguientes
ecuaciones:

- a) $y''-2y'+2y=0$
- b) $y^{(5)}-y^{(4)}+2y'''-2y''+y'-y=0$
- c) $y'''-2y''-4y'+8y=0$

{{< details "Solución" >}}

**a)** El operador es $(D-1)^2+1$, con raíces $1\pm i$:

$$
y=e^x\left(C_1\cos x+C_2\operatorname{sen} x\right)
$$

**b)** El operador se factoriza como $(D-1)(D^2+1)^2$:

$$
y=C_1e^x+(C_2+C_3x)\cos x+(C_4+C_5x)\operatorname{sen} x
$$

**c)** El operador se factoriza como $(D-2)^2(D+2)$:

$$
y=(C_1+C_2x)e^{2x}+C_3e^{-2x}
$$

La factorización está paso a paso en el
[examen parcial 2020-I](../examen-parcial-arbanil-2020-i/#problema-5).

{{< /details >}}

## Problema 2

(1 punto) Muestre que $y_1=x^{-1}$ es solución de la siguiente ecuación de
Riccati y encuentre la solución general:

$$
x^2y'=-1-xy+x^2y^2
$$

{{< details "Solución" >}}

Se reemplaza $y_1=\dfrac1x$. El lado izquierdo es
$x^2\left(-\dfrac1{x^2}\right)=-1$. El derecho es $-1-1+1=-1$. Se cumple.

Para la solución general se toma $y=\dfrac1x+\dfrac1u$:

$$
{-\frac{u'}{u^2}}=\frac1{xu}+\frac1{u^2}\quad\Rightarrow\quad u'+\frac ux=-1\quad\Rightarrow\quad(xu)'=-x
$$

Entonces $u=\dfrac{K-x^2}{2x}$:

$$
y=\frac1x+\frac{2x}{K-x^2}
$$

{{< /details >}}

## Problema 3

(1 punto) Resuelva $y'=\dfrac{x^2}{y(1+x^3)}$, con $y(0)=1$.

{{< details "Solución" >}}

Es separable:

$$
\int y\,dy=\int\frac{x^2}{1+x^3}\,dx\quad\Rightarrow\quad\frac{y^2}2=\frac13\ln|1+x^3|+C
$$

La condición $y(0)=1$ da $C=\frac12$, y se elige la raíz positiva:

$$
y=\sqrt{1+\frac23\ln(1+x^3)}
$$

{{< /details >}}

## Problema 4

(1 punto) Encuentre la trayectoria ortogonal de la familia $(x-c)^2+y^2=c^2$.

{{< details "Solución" >}}

La familia es $x^2+y^2=2cx$. Se elimina $c$ y se obtiene la pendiente:

$$
2x+2yy'=\frac{x^2+y^2}x\quad\Rightarrow\quad y'=\frac{y^2-x^2}{2xy}
$$

La familia ortogonal cumple $y'=\dfrac{2xy}{x^2-y^2}$. Si se mira $x$ como
función de $y$:

$$
\frac{dx}{dy}=\frac{x^2-y^2}{2xy}
$$

Con $u=x^2$ es lineal: $\dfrac{du}{dy}-\dfrac uy=-y$, de donde $\dfrac uy=K-y$:

$$
x^2+y^2=Ky
$$

Son circunferencias con centro en el eje $Y$ que pasan por el origen.

{{< /details >}}

## Problema 5

(4 puntos) Un circuito en serie tiene $L=1\ \text{H}$, $C=10^{-6}\ \text{F}$,
$R=1000\ \Omega$ y una batería $V_0=12\ \text{V}$, con $Q(0)=Q'(0)=0$. Use la
transformada de Laplace para hallar $Q(t)$:

$$
L\frac{d^2Q}{dt^2}+R\frac{dQ}{dt}+\frac{Q}{C}=V_0
$$

{{< details "Solución" >}}

Sea $\hat Q(s)$ la transformada de la carga:

$$
\hat Q=\frac{12}{s\left(s^2+1000s+10^6\right)}
$$

Se separa en fracciones, con $V_0C=1{,}2\times10^{-5}\ \text{C}$:

$$
\hat Q=1{,}2\times10^{-5}\left[\frac1s-\frac{s+1000}{(s+500)^2+\omega^2}\right],\qquad\omega=500\sqrt3\ \text{rad/s}
$$

Se escribe $s+1000=(s+500)+500$, y $\dfrac{500}\omega=\dfrac1{\sqrt3}$. En
coulombs:

$$
Q(t)=1{,}2\times10^{-5}\left[1-e^{-500t}\left(\cos\omega t+\frac1{\sqrt3}\operatorname{sen}\omega t\right)\right]
$$

{{< /details >}}

## Problema 6

(4 puntos) Use la transformada de Laplace para encontrar la intensidad de la
corriente en cada uno de los circuitos de la red:

$$
\begin{cases}L\dfrac{dI_1}{dt}+R_1(I_1-I_2)=E\\[1{,}5ex]-R_1\dfrac{dI_1}{dt}+(R_2+R_1)\dfrac{dI_2}{dt}+\dfrac{I_2}{C}=0\end{cases}
$$

Los datos son $L=2\ \text{H}$, $R_1=50\ \Omega$, $R_2=25\ \Omega$,
$E=100\ \text{V}$, $C=8\times10^{-3}\ \text{F}$ e $I_1(0)=I_2(0)=0$.

{{< details "Solución" >}}

Se transforma el sistema y se despeja:

$$
\hat I_1=\frac{50(3s+5)}{s(3s^2+30s+125)},\qquad\hat I_2=\frac{100}{3s^2+30s+125}
$$

Con $\omega=\sqrt{50/3}\approx4{,}08\ \text{rad/s}$, en amperes:

$$
I_1(t)=2-2e^{-5t}\cos\omega t+4\sqrt6\,e^{-5t}\operatorname{sen}\omega t
$$

$$
I_2(t)=\frac{10\sqrt6}3e^{-5t}\operatorname{sen}\omega t
$$

El desarrollo está en la
[práctica calificada 3, 2020-I](../practica-3-arbanil-2020-i/#problema-5).

{{< /details >}}

## Problema 7

(3 puntos) Resuelva $u''+3u'+2u=0$, con $u(0)=1$ y $u'(0)=0$.

{{< details "Solución" >}}

Las raíces de $r^2+3r+2$ son −1 y −2. Las condiciones dan $C_1+C_2=1$ y
$C_1+2C_2=0$:

$$
u(t)=2e^{-t}-e^{-2t}
$$

{{< /details >}}
