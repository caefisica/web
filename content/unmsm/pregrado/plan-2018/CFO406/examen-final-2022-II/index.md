---
title: "Física Matemática II: examen final 2022-II"
layout: "exam"
exam: "Examen final"
semester: "2022-II"
original: "https://drive.google.com/file/d/1-uAloR826msnK5A7EwbRPUXfuNw-MQ87/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada parte van entre corchetes. En los problemas 2 y 3 la hoja
indica: "Exprese su respuesta en una forma compacta y muestre todos los
procedimientos para llegar a la respuesta correcta".

## Problema 1

Se corta una ranura de aire de ancho $b$ y profundidad $a$ de una barra
conductora uniforme. Un potencial de la forma:

$$
V_s(y) = V_0\operatorname{sen}\left(\frac{\pi y}{b}\right), \qquad \text{para } 0\le y\le b \text{ en } x=0
$$

se mantiene a lo largo de la boca de la ranura en $x=0$.

{{< svg src="ranura.typ" alt="Ranura rectangular de aire en un conductor, de profundidad a en el eje x, desde x = −a hasta la boca en x = 0, y de ancho b en el eje y. En la boca el potencial es Vs(y)" >}}

Suponiendo que este sistema es infinitamente largo en la dirección $z$,
determine dentro de la ranura de aire:

a) [2 puntos] Las condiciones de frontera.

b) [2 puntos] El potencial eléctrico.

c) [2 puntos] El campo eléctrico.

d) [4 puntos] Si ahora cambiamos el potencial
$V_s(y)=V_0\operatorname{sen}\left(\frac{\pi y}{b}\right)$ por $V_s(y)=V_0$ para
$0<y<b$ y $V_s=0$ en $y=0$ y $y=b$, calcule el campo eléctrico dentro de la
ranura de aire.

{{< details "Solución" >}}

a) El conductor está a potencial constante, que se toma como cero:

$$
V(x,0) = V(x,b) = V(-a,y) = 0, \qquad V(0,y) = V_s(y)
$$

b) Se resuelve $\nabla^2V=0$ por separación de variables. Las paredes $y=0$ e
$y=b$ dan $\operatorname{sen}(n\pi y/b)$, y el fondo $x=-a$ da
$\operatorname{senh}[n\pi(x+a)/b]$. En la boca solo hace falta $n=1$:

$$
V(x,y) = V_0\,\frac{\operatorname{senh}[\pi(x+a)/b]}{\operatorname{senh}(\pi a/b)}\operatorname{sen}\frac{\pi y}{b}
$$

c) Con $\vec E=-\nabla V$:

$$
\vec E = -\frac{\pi V_0}{b\operatorname{senh}(\pi a/b)}\left[\cosh\frac{\pi(x+a)}{b}\operatorname{sen}\frac{\pi y}{b}\,\hat x+\operatorname{senh}\frac{\pi(x+a)}{b}\cos\frac{\pi y}{b}\,\hat y\right]
$$

d) El potencial constante se desarrolla en senos. Sus coeficientes son
$4V_0/(n\pi)$ para $n$ impar y cero para $n$ par:

$$
V = \frac{4V_0}{\pi}\sum_{n\ \text{impar}}\frac1n\,\frac{\operatorname{senh}[n\pi(x+a)/b]}{\operatorname{senh}(n\pi a/b)}\operatorname{sen}\frac{n\pi y}{b}
$$

El campo es

$$
\vec E = -\frac{4V_0}{b}\sum_{n\ \text{impar}}\frac{\cosh\frac{n\pi(x+a)}{b}\operatorname{sen}\frac{n\pi y}{b}\,\hat x+\operatorname{senh}\frac{n\pi(x+a)}{b}\cos\frac{n\pi y}{b}\,\hat y}{\operatorname{senh}(n\pi a/b)}
$$

{{< /details >}}

## Problema 2

[4 puntos] Use el método de Frobenius para obtener la(s) solución(es) de la
ecuación diferencial en términos de $1/x$:

$$
x^3(x-1)\frac{d^2y}{dx^2}+\frac{x^2}{2}(3x+1)\frac{dy}{dx}-xy = 0
$$

{{< details "Solución" >}}

Con $t=1/x$ se tiene $y'=-t^2\dot y$ e $y''=t^4\ddot y+2t^3\dot y$, donde el
punto es la derivada en $t$. La ecuación queda

$$
t(1-t)\,\ddot y+\left(\frac12-\frac52t\right)\dot y-y = 0
$$

Se propone $y=\sum_{n\ge0}a_nt^{n+r}$. La ecuación indicial es
$r\left(r-\frac12\right)=0$, con $r=0$ y $r=\frac12$. Con $s=n+r$, la
recurrencia es

$$
a_{n+1} = \frac{s^2+\frac32s+1}{(s+1)\left(s+\frac12\right)}\,a_n
$$

Para $r=0$:

$$
y_1 = 1+\frac2x+\frac{7}{3x^2}+\cdots
$$

Para $r=\frac12$:

$$
y_2 = \frac{1}{\sqrt x}\left(1+\frac{4}{3x}+\frac{22}{15x^2}+\cdots\right)
$$

La forma compacta usa la función hipergeométrica, porque $s^2+\frac32s+1 =
(s+\lambda)(s+\bar\lambda)$ con $\lambda = \frac{3+i\sqrt7}{4}$:

$$
y = A\,{}_2F_1\left(\lambda,\bar\lambda;\tfrac12;\tfrac1x\right)+\frac{B}{\sqrt x}\,{}_2F_1\left(\lambda+\tfrac12,\bar\lambda+\tfrac12;\tfrac32;\tfrac1x\right)
$$

Las series convergen para $|x|>1$.

{{< /details >}}

## Problema 3

A. [3 puntos] Determine la transformada de Fourier de:

$$
f(x) = \begin{cases}1-x^2, & \text{si } |x|<1\\ 0, & \text{si } |x|>1\end{cases}
$$

B. [3 puntos] y use este resultado para evaluar:

$$
\int_0^\infty\left\{\frac{x\cos(x)-\operatorname{sen}(x)}{x^3}\right\}\cos\left(\frac x2\right)dx
$$

{{< details "Solución" >}}

A. Se usa la convención $F(k)=\int f(x)e^{-ikx}dx$. La función es par, y se
integra dos veces por partes:

$$
F(k) = 2\int_0^1(1-x^2)\cos kx\,dx = \frac{4(\operatorname{sen} k-k\cos k)}{k^3}
$$

B. La transformada inversa es

$$
f(x) = \frac1\pi\int_0^\infty F(k)\cos kx\,dk = \frac4\pi\int_0^\infty\frac{\operatorname{sen} k-k\cos k}{k^3}\cos kx\,dk
$$

En $x=\frac12$ la función vale $\frac34$. Con el signo cambiado y la variable
$k$ llamada $x$:

$$
\int_0^\infty\frac{x\cos x-\operatorname{sen} x}{x^3}\cos\frac x2\,dx = -\frac\pi4\cdot\frac34 = -\frac{3\pi}{16}
$$

{{< /details >}}
