---
title: "Física Matemática I: examen final 2020-I (Arbañil)"
layout: "exam"
exam: "Examen final (Arbañil)"
semester: "2020-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1pwbWTAxA6eIkcp4dch3y616ge_b-Y4aN/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(6 puntos) Resuelva con la transformada de Laplace:

- a) $y'''+2y''-y'-2y=\operatorname{sen}(3t)$, con $y(0)=y'(0)=0$, $y''(0)=1$
- b) $y''-6y'+9y=t^2e^{3t}$, con $y(0)=2$, $y'(0)=6$
- c) $y''+3y'+2y=f(t)$, con $f(t)=1$ si $0\le t\lt10$ y $f(t)=0$ si $t\ge10$,
  $y(0)=y'(0)=0$

{{< details "Solución" >}}

**a)** El polinomio se factoriza: $s^3+2s^2-s-2=(s-1)(s+1)(s+2)$. Con
$y''(0)=1$:

$$
Y=\frac{1}{(s-1)(s+1)(s+2)}\left(1+\frac3{s^2+9}\right)=\frac{s^2+12}{(s-1)(s+1)(s+2)(s^2+9)}
$$

Las fracciones parciales dan:

$$
Y=\frac{13}{60}\frac1{s-1}-\frac{13}{20}\frac1{s+1}+\frac{16}{39}\frac1{s+2}+\frac{3s-6}{130(s^2+9)}
$$

$$
y=\frac{13}{60}e^t-\frac{13}{20}e^{-t}+\frac{16}{39}e^{-2t}+\frac{3\cos3t-2\operatorname{sen}3t}{130}
$$

**b)** El lado izquierdo da $(s-3)^2Y-2(s-3)$:

$$
Y=\frac2{s-3}+\frac2{(s-3)^5}\quad\Rightarrow\quad y=2e^{3t}+\frac{t^4}{12}e^{3t}
$$

**c)** Se escribe $f(t)=1-u(t-10)$, donde $u$ es el escalón unitario:

$$
Y=\frac{1-e^{-10s}}{s(s+1)(s+2)}
$$

Sea $g(t)$ la inversa de
$\dfrac1{s(s+1)(s+2)}=\dfrac1{2s}-\dfrac1{s+1}+\dfrac1{2(s+2)}$:

$$
g(t)=\frac12-e^{-t}+\frac12e^{-2t}
$$

$$
y(t)=g(t)-g(t-10)\,u(t-10)
$$

{{< /details >}}

## Problema 2

(4 puntos) Resuelva $xy''+x^2y'-2y=0$, con $y(1)=1$ e $y'(1)=-2$, por una serie
de la forma $y=\sum_{n=0}^\infty a_n(x-1)^n$.

{{< details "Solución" >}}

Sea $u=x-1$. El punto $u=0$ es ordinario, y la ecuación es:

$$
(1+u)y''+(1+2u+u^2)y'-2y=0
$$

El coeficiente de $u^n$ da la recurrencia, con $a_{-1}=0$:

$$
(n+2)(n+1)a_{n+2}=-(n+1)^2a_{n+1}-2(n-1)a_n-(n-1)a_{n-1}
$$

Las condiciones iniciales dan $a_0=1$ y $a_1=-2$. Los siguientes son:

- $n=0$: $2a_2=-a_1+2a_0=4$, y $a_2=2$.
- $n=1$: $6a_3=-4a_2=-8$, y $a_3=-\frac43$.
- $n=2$: $12a_4=-9a_3-2a_2-a_1=10$, y $a_4=\frac56$.
- $n=3$: $20a_5=-16a_4-4a_3-2a_2=-12$, y $a_5=-\frac35$.

$$
y=1-2(x-1)+2(x-1)^2-\frac43(x-1)^3+\frac56(x-1)^4-\frac35(x-1)^5+\cdots
$$

La serie converge al menos para $|x-1|\lt1$, porque $x=0$ es el punto singular
más cercano.

{{< /details >}}

## Problema 3

(6 puntos) Resuelva $2y''+xy'+y=0$ por series de potencias y por transformadas
de Laplace, con $y=\sum_{n=0}^\infty a_nx^n$.

{{< details "Solución" >}}

**Por series.** El coeficiente de $x^n$ da $2(n+2)(n+1)a_{n+2}+(n+1)a_n=0$:

$$
a_{n+2}=-\frac{a_n}{2(n+2)}
$$

Los pares forman una exponencial, porque $a_{2k}=\dfrac{(-1)^ka_0}{4^kk!}$:

$$
y_1=1-\frac{x^2}4+\frac{x^4}{32}-\cdots=e^{-x^2/4}
$$

Los impares dan la segunda solución:

$$
y_2=x-\frac{x^3}{6}+\frac{x^5}{60}-\frac{x^7}{840}+\cdots=\sum_{k=0}^\infty\frac{(-1)^kk!}{(2k+1)!}x^{2k+1}
$$

La solución general es $y=a_0y_1+a_1y_2$.

**Por Laplace.** Se usa $\mathcal
L[xy']=-\dfrac{d}{ds}\left(sY-a_0\right)=-Y-sY'$, con $a_0=y(0)$ y $a_1=y'(0)$:

$$
2s^2Y-2a_0s-2a_1-Y-sY'+Y=0\quad\Rightarrow\quad Y'-2sY=-2a_0-\frac{2a_1}{s}
$$

Es lineal de primer orden. La solución que tiende a cero cuando $s\to\infty$ es:

$$
Y=e^{s^2}\int_s^\infty e^{-\sigma^2}\left(2a_0+\frac{2a_1}\sigma\right)d\sigma
$$

En el término con $a_0$ se cambia $\sigma=s+\frac x2$:

$$
a_0\int_0^\infty e^{-x^2/4}e^{-sx}\,dx=a_0\,\mathcal L\left[e^{-x^2/4}\right]
$$

En el término con $a_1$ se cambia $\sigma^2=s^2+w$ y se desarrolla en potencias
de $1/s$:

$$
a_1\int_0^\infty\frac{e^{-w}}{s^2+w}\,dw\;\to\;a_1\sum_{k=0}^\infty\frac{(-1)^kk!}{s^{2k+2}}
$$

La inversa de cada término es $\dfrac{(-1)^kk!\,x^{2k+1}}{(2k+1)!}$. Es la serie
de $y_2$. Los dos métodos coinciden.

{{< /details >}}

## Problema 4

(4 puntos) Resuelva $y''+(\cos x)y=0$. **Nota:** puede expandir la función
trigonométrica alrededor de un punto ordinario $x=0$.

{{< details "Solución" >}}

Se reemplaza $y=\sum a_nx^n$ y $\cos x=1-\frac{x^2}2+\frac{x^4}{24}-\cdots$. Se
multiplican las series y se iguala cada coeficiente a cero:

- $x^0$: $2a_2+a_0=0$, y $a_2=-\frac{a_0}2$.
- $x^1$: $6a_3+a_1=0$, y $a_3=-\frac{a_1}6$.
- $x^2$: $12a_4+a_2-\frac{a_0}2=0$, y $a_4=\frac{a_0}{12}$.
- $x^3$: $20a_5+a_3-\frac{a_1}2=0$, y $a_5=\frac{a_1}{30}$.
- $x^4$: $30a_6+a_4-\frac{a_2}2+\frac{a_0}{24}=0$, y $a_6=-\frac{a_0}{80}$.

$$
y=a_0\left(1-\frac{x^2}2+\frac{x^4}{12}-\frac{x^6}{80}+\cdots\right)+a_1\left(x-\frac{x^3}6+\frac{x^5}{30}-\cdots\right)
$$

Como $\cos x$ es analítica en todo punto, las series convergen para todo $x$.

{{< /details >}}
