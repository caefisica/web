---
title: "Física Matemática III: examen parcial 2022-I (Guzmán)"
layout: "exam"
exam: "Examen parcial (Guzmán)"
semester: "2022-I"
original: "https://drive.google.com/file/d/1085-NUKatcJFh9cCJvIUuwMHWEzFlzX3/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Muestre que, dependiendo de la técnica usada, la función de Green satisface la
siguiente ecuación diferencial en derivadas parciales:

$$
\frac{\partial^2 f}{\partial x^2}+\frac{\partial^2 f}{\partial y^2}=\delta(x-\mu)(y-\nu),\qquad 0\le x\lt\infty,\quad 0\le y\le b
$$

con las siguientes condiciones de frontera:

$$
G(0,y)=G(x,0)=G(x,b)=0,\qquad [\,f(\infty,y)\lt\infty\,]
$$

Se puede obtener de las siguientes tres formas diferentes.

Forma 1:

$$
f=\begin{cases}\displaystyle\sum_{n=1}^{\infty}\frac{2}{\pi n}\operatorname{sen}\frac{n\pi y}{b}\,\operatorname{sen}\frac{n\pi\nu}{b}\,e^{-n\pi\mu/b}\,\operatorname{senh}\frac{n\pi x}{b} & (x\lt\mu)\\[2ex]\displaystyle\sum_{n=1}^{\infty}\frac{2}{\pi n}\operatorname{sen}\frac{n\pi y}{b}\,\operatorname{sen}\frac{n\pi\nu}{b}\,e^{-n\pi x/b}\,\operatorname{senh}\frac{n\pi\mu}{b} & (x\lt\mu)\end{cases}
$$

Forma 2:

$$
f=\begin{cases}\displaystyle-\frac{2}{\pi}\int_0^\infty\frac{\operatorname{sen}(k\mu)\,\operatorname{sen}(kx)\,\operatorname{senh}(ky)\,\operatorname{senh}[k(b-\nu)]}{k\,\operatorname{senh}(kb)}\,dk & (y\lt\nu)\\[2ex]\displaystyle-\frac{2}{\pi}\int_0^\infty\frac{\operatorname{sen}(k\mu)\,\operatorname{sen}(kx)\,\operatorname{senh}(k\nu)\,\operatorname{senh}[k(b-y)]}{k\,\operatorname{senh}(kb)}\,dk & (y\gt\nu)\end{cases}
$$

Forma 3, para todo valor de $x$, $y$:

$$
f=-\frac{4}{\pi b}\sum_{n=1}^{\infty}\int_0^\infty\frac{\operatorname{sen}\frac{n\pi y}{b}\,\operatorname{sen}\frac{n\pi\nu}{b}\,\operatorname{sen}(kx)\,\operatorname{sen}(k\mu)}{k^2+n^2\pi^2/b^2}\,dk
$$

**Nota:** en el enunciado falta una delta: el segundo miembro es
$\delta(x-\mu)\,\delta(y-\nu)$. En la forma 1 falta un signo menos y la segunda
rama corresponde a $x\gt\mu$. La solución usa las expresiones corregidas.

{{< details "Solución" >}}

Las tres formas salen de elegir en qué variable se desarrolla primero la
función. Se escribe $x_\lt$ y $x_\gt$ para el menor y el mayor de $x$ y $\mu$, y
lo mismo con $y$ y $\nu$.

**Forma 1.** La función se anula en $y=0$ y en $y=b$, así que se desarrolla en
senos de $y$:

$$
f=\sum_{n=1}^\infty g_n(x)\,\operatorname{sen}\frac{n\pi y}{b},\qquad \delta(y-\nu)=\frac{2}{b}\sum_{n=1}^\infty\operatorname{sen}\frac{n\pi\nu}{b}\,\operatorname{sen}\frac{n\pi y}{b}
$$

Con $\kappa=n\pi/b$, cada coeficiente cumple

$$
g_n''-\kappa^2g_n=\frac{2}{b}\operatorname{sen}\frac{n\pi\nu}{b}\,\delta(x-\mu),\qquad g_n(0)=0,\quad g_n(\infty)\ \text{finito}
$$

Fuera de $x=\mu$ las soluciones son $\operatorname{senh}\kappa x$ a la izquierda
y $e^{-\kappa x}$ a la derecha. La continuidad en $x=\mu$ da
$g_n=A\,\operatorname{senh}(\kappa x_\lt)\,e^{-\kappa x_\gt}$. El salto de la
derivada es

$$
A\left[-\kappa\,\operatorname{senh}\kappa\mu-\kappa\cosh\kappa\mu\right]e^{-\kappa\mu}=-A\kappa=\frac{2}{b}\operatorname{sen}\frac{n\pi\nu}{b}
$$

Como $\frac{2}{b\kappa}=\frac{2}{n\pi}$, resulta

$$
f=-\sum_{n=1}^\infty\frac{2}{n\pi}\,\operatorname{sen}\frac{n\pi y}{b}\,\operatorname{sen}\frac{n\pi\nu}{b}\,e^{-n\pi x_\gt/b}\,\operatorname{senh}\frac{n\pi x_\lt}{b}
$$

**Forma 2.** La función se anula en $x=0$ y el dominio llega a infinito, así que
se usa la transformada seno en $x$:

$$
f=\frac{2}{\pi}\int_0^\infty h(k,y)\,\operatorname{sen}(k\mu)\,\operatorname{sen}(kx)\,dk,\qquad \delta(x-\mu)=\frac{2}{\pi}\int_0^\infty\operatorname{sen}(k\mu)\,\operatorname{sen}(kx)\,dk
$$

Entonces $h''-k^2h=\delta(y-\nu)$ con $h(0)=h(b)=0$. La solución continua es
$h=A\,\operatorname{senh}(ky_\lt)\,\operatorname{senh}[k(b-y_\gt)]$. El salto de
la derivada da

$$
-Ak\left\{\operatorname{senh}(k\nu)\cosh[k(b-\nu)]+\cosh(k\nu)\,\operatorname{senh}[k(b-\nu)]\right\}=-Ak\,\operatorname{senh}(kb)=1
$$

$$
h=-\frac{\operatorname{senh}(ky_\lt)\,\operatorname{senh}[k(b-y_\gt)]}{k\,\operatorname{senh}(kb)}
$$

Al reemplazar $h$ en la integral se obtiene la forma 2.

**Forma 3.** Se desarrolla en las dos variables a la vez:

$$
f=\sum_{n=1}^\infty\int_0^\infty c_n(k)\,\operatorname{sen}(kx)\,\operatorname{sen}\frac{n\pi y}{b}\,dk
$$

El laplaciano multiplica cada término por $-(k^2+n^2\pi^2/b^2)$. Al igualar con
el desarrollo de las dos deltas:

$$
-\left(k^2+\frac{n^2\pi^2}{b^2}\right)c_n(k)=\frac{2}{\pi}\cdot\frac{2}{b}\,\operatorname{sen}(k\mu)\,\operatorname{sen}\frac{n\pi\nu}{b}
$$

Al despejar $c_n(k)$ se obtiene la forma 3, que vale para todo $x$, $y$ sin
separar casos.

La solución de este problema es única, por lo que las tres expresiones
representan la misma función.

{{< /details >}}

## Problema 2

a) Determine la función de Green para la siguiente ecuación inhomogénea en el
dominio $0\le x\le1$:

$$
y''-y'-2y=f(x),\qquad y(0)=1,\quad y(1)=0
$$

b) Determine la función de Green para la siguiente ecuación diferencial:

$$
\frac{d^2y}{dx^2}+\frac{2}{x}\frac{df}{dx}-\frac{l(l+1)}{x^2}f=\delta(x-b)
$$

donde $b\gt0$, $l\ (\in\mathbb{Z})\ge0$, $0\lt x\lt\infty$, y las condiciones
son $f(0,x')=0$, $f(\infty,x')=0$.

**Nota:** en el inciso b) el enunciado mezcla $y$ con $f$. Las dos letras
representan la misma función.

{{< details "Solución" >}}

**a)** Las soluciones de la ecuación homogénea son $e^{2x}$ y $e^{-x}$. La
función de Green cumple las condiciones homogéneas $G(0,\xi)=G(1,\xi)=0$, por lo
que se toman

$$
u_1(x)=e^{2x}-e^{-x},\qquad u_2(x)=e^{2(x-1)}-e^{1-x}
$$

que se anulan en $x=0$ y en $x=1$. Su wronskiano es

$$
W(\xi)=u_1u_2'-u_1'u_2=3\left(e-e^{-2}\right)e^{\xi}
$$

El coeficiente de $y''$ es 1, así que $G=u_1(x_\lt)\,u_2(x_\gt)/W(\xi)$:

$$
G(x,\xi)=\frac{e^{-\xi}}{3(e-e^{-2})}\begin{cases}\left(e^{2x}-e^{-x}\right)\left(e^{2(\xi-1)}-e^{1-\xi}\right) & x\lt\xi\\[2ex]\left(e^{2\xi}-e^{-\xi}\right)\left(e^{2(x-1)}-e^{1-x}\right) & x\gt\xi\end{cases}
$$

La condición $y(0)=1$ se agrega con una solución de la homogénea que vale 1 en
$x=0$ y 0 en $x=1$:

$$
y(x)=\frac{e^{1-x}-e^{2x-2}}{e-e^{-2}}+\int_0^1G(x,\xi)\,f(\xi)\,d\xi
$$

**b)** Con $f=x^s$ la ecuación homogénea da $s(s+1)=l(l+1)$, es decir, $s=l$ o
$s=-l-1$. La primera es finita en el origen y la segunda se anula en el
infinito. El wronskiano es

$$
W(x)=x^l\left[-(l+1)x^{-l-2}\right]-l\,x^{l-1}x^{-l-1}=-\frac{2l+1}{x^2}
$$

Entonces $f=u_1(x_\lt)\,u_2(x_\gt)/W(b)$:

$$
f(x,b)=\begin{cases}\displaystyle-\frac{1}{2l+1}\,x^l\,b^{1-l} & x\lt b\\[2ex]\displaystyle-\frac{1}{2l+1}\,\frac{b^{l+2}}{x^{l+1}} & x\gt b\end{cases}
$$

La condición $f(0)=0$ se cumple para $l\ge1$. Para $l=0$ la función vale $-b$ en
el origen, y solo se puede pedir que sea finita.

{{< /details >}}
