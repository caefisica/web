---
title: "Física Matemática I: práctica calificada 2, 2020-I (Arbañil)"
layout: "exam"
exam: "Práctica calificada 2 (Arbañil)"
semester: "2020-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1YlHCJ3uINXU79jQpH2Xdnu8WtZfo4GkL/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

**Pozo potencial (7 puntos).** En el núcleo de la mecánica cuántica se encuentra
el dualismo entre partículas y ondas, mediante el cual una partícula (por
ejemplo, un electrón) mostrará su comportamiento como onda o partícula de
acuerdo con las características del sistema y las cantidades que queremos medir.
La ecuación de Schrödinger (ES) es la ecuación fundamental en la mecánica
cuántica; sus soluciones nos proporcionan la descripción de onda de las
partículas. En este experimento, consideraremos la ecuación de Schrödinger
independiente del tiempo, una ecuación diferencial de segundo orden (para una
sola partícula en una dimensión) en un potencial de confinamiento externo dado
por una caja cuadrada. El módulo cuadrado de la solución a esta ecuación, la
función de onda, dará la probabilidad de que la partícula se encuentre en cierto
punto $x$ en el espacio en una medición experimental. Esta ES viene dada por

$$
\frac{d^2\psi(x)}{dx^2}+\frac{2m}{\hbar^2}\left[E-V(x)\right]\psi(x)=0
$$

donde $\psi(x)$ es la ecuación de la onda del sistema cuántico, $m$ es la masa
de la partícula y $E$ su energía, $\hbar$ la constante de Planck normalizada, y
$V(x)$ es el potencial al cual la partícula se encuentra sometida. El potencial
para el sistema en estudio tiene la siguiente forma:

$$
V(x)=\begin{cases}0,&x\le-a\\V_0,&-a\lt x\lt a,\quad a>0\\0,&x\ge a\end{cases}
$$

Encuentre todas las soluciones posibles de la ES, $\psi(x)$, para los
potenciales propuestos.

{{< details "Solución" >}}

El potencial es constante en cada región, así que la ecuación tiene coeficientes
constantes en cada una. La forma de la solución depende del signo de $E-V$.

**Fuera de la caja** ($|x|\ge a$), donde $V=0$:

- Si $E>0$, con $k=\dfrac{\sqrt{2mE}}{\hbar}$, la solución es
  $\psi=Ae^{ikx}+Be^{-ikx}$.
- Si $E=0$, la solución es $\psi=A+Bx$.
- Si $E\lt0$, con $\kappa=\dfrac{\sqrt{-2mE}}{\hbar}$, la solución es
  $\psi=Ae^{\kappa x}+Be^{-\kappa x}$.

**Dentro de la caja** ($|x|\lt a$), donde $V=V_0$:

- Si $E>V_0$, con $q=\dfrac{\sqrt{2m(E-V_0)}}{\hbar}$, la solución es
  $\psi=C\cos qx+D\operatorname{sen} qx$.
- Si $E=V_0$, la solución es $\psi=C+Dx$.
- Si $E\lt V_0$, con $\eta=\dfrac{\sqrt{2m(V_0-E)}}{\hbar}$, la solución es
  $\psi=C\cosh\eta x+D\operatorname{senh}\eta x$.

Las constantes de las tres regiones se relacionan porque $\psi$ y $\psi'$ son
continuas en $x=-a$ y en $x=a$. Además, $\psi$ debe quedar acotada cuando
$x\to\pm\infty$.

**Estados libres, $E>0$.** Las dos exponenciales de afuera son acotadas. Hay
cuatro ecuaciones de empalme para seis constantes, y toda energía $E>0$ es
posible. Para una onda que llega desde la izquierda no hay onda de regreso en
$x>a$. La fracción transmitida $T$ cumple, si $E>V_0$:

$$
\frac1T=1+\frac{V_0^2\operatorname{sen}^2(2qa)}{4E(E-V_0)}
$$

Si $0\lt E\lt V_0$, la partícula atraviesa la barrera por efecto túnel:

$$
\frac1T=1+\frac{V_0^2\operatorname{senh}^2(2\eta a)}{4E(V_0-E)}
$$

**Estados ligados, $V_0\lt E\lt0$.** Solo existen si la caja es un pozo, con
$V_0\lt0$. Afuera solo queda la exponencial que decrece. Como $V(x)$ es par, las
soluciones son pares o impares.

- Pares: $\psi=C\cos qx$ dentro y $\psi=Ae^{-\kappa|x|}$ fuera. El empalme en
  $x=a$ da la condición:

$$
q\tan(qa)=\kappa
$$

- Impares: $\psi=D\operatorname{sen} qx$ dentro y $\psi=\pm Ae^{-\kappa|x|}$
  fuera, con signo $+$ en $x>a$ y $-$ en $x\lt-a$. La condición es:

$$
q\cot(qa)=-\kappa
$$

Además $q^2+\kappa^2=\dfrac{2m|V_0|}{\hbar^2}$. Estas ecuaciones solo se cumplen
para un número finito de energías. Siempre hay al menos un estado par.

**Sin solución física.** Si $E$ es menor que 0 y que $V_0$, la función crece sin
límite en al menos un extremo. No hay soluciones acotadas distintas de cero.

{{< /details >}}

## Problema 2

**Potencial generado por dos hilos (5 puntos).** Para determinar las líneas de
la fuerza del campo magnético generado por dos hilos, se utiliza el hecho de que
las líneas de fuerza son ortogonales. Determine las líneas de campo magnético
producidas por el hilo 2, si las líneas producidas por el hilo 1 están descritas
por la ecuación

$$
x^2+y^2=\frac{y}{c}
$$

donde $c$ es una constante.

{{< details "Solución" >}}

Se busca la familia de curvas ortogonales. Primero se elimina $c$ de la familia
dada:

$$
\frac{x^2+y^2}{y}=\frac1c
$$

Se deriva respecto de $x$:

$$
(2x+2yy')y-(x^2+y^2)y'=0\quad\Rightarrow\quad y'=\frac{2xy}{x^2-y^2}
$$

La pendiente de la familia ortogonal es la recíproca con signo contrario:

$$
y'=\frac{y^2-x^2}{2xy}
$$

Es una ecuación homogénea. Con $u=y^2$ se vuelve lineal, porque $u'=2yy'$:

$$
u'-\frac{u}{x}=-x\quad\Rightarrow\quad\left(\frac ux\right)'=-1\quad\Rightarrow\quad\frac{y^2}{x}=K-x
$$

Las líneas del hilo 2 son circunferencias con centro en el eje $X$ que pasan por
el origen:

$$
x^2+y^2=Kx
$$

{{< /details >}}

## Problema 3

**Estrella homogénea (4 y 4 puntos).** En astrofísica, la primera solución
interior exacta de las ecuaciones de campo de Einstein fue derivada por Karl
Schwarzschild en 1915. Esta solución puede ser encontrada utilizando las
ecuaciones de estructura estelar,

$$
\frac{dp}{dr}=-\frac{(p+\rho)\left[m+4\pi r^3p\right]}{r\left[r-2m\right]},\qquad\frac{dm}{dr}=4\pi r^2\rho
$$

con densidad constante $\rho=\rho_0$ y con las condiciones $p(0)=p_c$ y $m(0)=0$
en el centro, y $p(R)=0$ y $m(R)=M$ en la superficie.

- a) Demuestre que la presión central es

$$
p_c=\rho_0\,\frac{1-\left(1-\frac{2M}{R}\right)^{1/2}}{3\left(1-\frac{2M}{R}\right)^{1/2}-1}
$$

- b) ¿Qué condición debe cumplirse para que esta relación sea válida?

{{< details "Solución" >}}

**a)** La masa se integra directamente, y en la superficie da $M$:

$$
m(r)=\frac{4\pi}{3}\rho_0r^3,\qquad M=\frac{4\pi}{3}\rho_0R^3
$$

Se reemplaza $m$ en la ecuación de la presión:

$$
\frac{dp}{dr}=-\frac{4\pi r\,(p+\rho_0)\left(p+\frac{\rho_0}{3}\right)}{1-\frac{8\pi}{3}\rho_0r^2}
$$

Es separable:

$$
\int\frac{dp}{(p+\rho_0)\left(p+\frac{\rho_0}3\right)}=-\int\frac{4\pi r\,dr}{1-\frac{8\pi}3\rho_0r^2}
$$

Las dos integrales son logaritmos:

$$
\frac{3}{2\rho_0}\ln\frac{p+\rho_0/3}{p+\rho_0}=\frac{3}{4\rho_0}\ln\left(1-\frac{8\pi}{3}\rho_0r^2\right)+\text{cte.}
$$

Entonces, con una constante $K$:

$$
\frac{3p+\rho_0}{p+\rho_0}=K\left(1-\frac{8\pi}{3}\rho_0r^2\right)^{1/2}
$$

En $r=0$, $K=\dfrac{3p_c+\rho_0}{p_c+\rho_0}$. En $r=R$, $p=0$ y
$\dfrac{8\pi}3\rho_0R^2=\dfrac{2M}{R}$. Por lo tanto:

$$
1=\frac{3p_c+\rho_0}{p_c+\rho_0}\left(1-\frac{2M}{R}\right)^{1/2}
$$

Sea $\beta=\left(1-\frac{2M}R\right)^{1/2}$. Se despeja
$p_c+\rho_0=(3p_c+\rho_0)\beta$:

$$
p_c\,(3\beta-1)=\rho_0\,(1-\beta)\quad\Rightarrow\quad p_c=\rho_0\,\frac{1-\beta}{3\beta-1}
$$

**b)** La presión central debe ser finita y positiva. El numerador es positivo,
así que hace falta $3\beta-1>0$:

$$
\left(1-\frac{2M}{R}\right)^{1/2}>\frac13\quad\Rightarrow\quad\frac{M}{R}\lt\frac49\quad\Rightarrow\quad R>\frac94M
$$

Es el límite de Buchdahl, en unidades con $G=c=1$. También asegura que $R>2M$.

{{< /details >}}
