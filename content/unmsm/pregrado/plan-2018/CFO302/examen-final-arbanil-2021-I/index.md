---
title: "Física Matemática I: examen final 2021-I (Arbañil)"
layout: "exam"
exam: "Examen final (Arbañil)"
semester: "2021-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1LMgUm8IflhlYq4wIAGjOgqqK1FZOeiku/view"
date: 2026-12-22
draft: false
math: true
---

Use transformadas de Laplace y transformada inversa de Laplace (en caso se
requiera) en cada pregunta. Cada ítem vale 2 puntos.

## Problema 1

Resuelva el sistema

$$
\begin{cases}x'+y=e^{-t}\\y'-x=3e^{-t}\end{cases}\qquad x(0)=0,\quad y(0)=1
$$

{{< details "Solución" >}}

Se transforma el sistema:

$$
\begin{cases}sX+Y=\dfrac1{s+1}\\[1{,}5ex]sY-X=1+\dfrac3{s+1}\end{cases}
$$

Se multiplica la segunda por $s$ y se suma con la primera:

$$
(s^2+1)Y=s+\frac{3s+1}{s+1}\quad\Rightarrow\quad Y=\frac{s^2+4s+1}{(s+1)(s^2+1)}=-\frac1{s+1}+\frac{2s+2}{s^2+1}
$$

$$
y(t)=2\cos t+2\operatorname{sen} t-e^{-t}
$$

De la segunda ecuación, $x=y'-3e^{-t}$:

$$
x(t)=2\cos t-2\operatorname{sen} t-2e^{-t}
$$

{{< /details >}}

## Problema 2

Resuelva $y'''+2y''-y'-2y=\operatorname{sen}(3t)$, con $y(0)=y'(0)=0$,
$y''(0)=1$.

{{< details "Solución" >}}

Con $s^3+2s^2-s-2=(s-1)(s+1)(s+2)$:

$$
Y=\frac{s^2+12}{(s-1)(s+1)(s+2)(s^2+9)}
$$

Las fracciones parciales dan:

$$
y=\frac{13}{60}e^t-\frac{13}{20}e^{-t}+\frac{16}{39}e^{-2t}+\frac{3\cos3t-2\operatorname{sen}3t}{130}
$$

{{< /details >}}

## Problema 3

Resuelva $y''-6y'+9y=t^2e^{3t}$, con $y(0)=2$, $y'(0)=6$.

{{< details "Solución" >}}

El lado izquierdo da $(s-3)^2Y-2(s-3)$, y el derecho $\dfrac2{(s-3)^3}$:

$$
Y=\frac2{s-3}+\frac2{(s-3)^5}\quad\Rightarrow\quad y=2e^{3t}+\frac{t^4}{12}e^{3t}
$$

{{< /details >}}

## Problema 4

Resuelva $y''+3y'+2y=f(t)$, con $f(t)=1$ si $0\le t\lt10$ y $f(t)=0$ si
$t\ge10$, $y(0)=y'(0)=0$.

{{< details "Solución" >}}

Con el escalón unitario, $f(t)=1-u(t-10)$:

$$
Y=\frac{1-e^{-10s}}{s(s+1)(s+2)}
$$

Sea $g(t)$ la inversa de $\dfrac1{s(s+1)(s+2)}$:

$$
g(t)=\frac12-e^{-t}+\frac12e^{-2t}
$$

$$
y(t)=g(t)-g(t-10)\,u(t-10)
$$

{{< /details >}}

## Problema 5

Encuentre la transformada de Laplace de la función del gráfico.

{{< img src="escalones.png" alt="Función escalonada: vale 2 entre 0 y 1, 1 entre 1 y 3, 0 entre 3 y 4, 2 entre 4 y 5, 1 entre 5 y 7, y 0 entre 7 y 8." >}}

{{< details "Solución" >}}

Cada salto de altura $h$ en $t=c$ aporta $\dfrac{h\,e^{-cs}}s$. Los saltos son
−1 en 1, −1 en 3, 2 en 4, −1 en 5 y −1 en 7. Si la función vale 0 después de
$t=7$:

$$
F(s)=\frac{2-e^{-s}-e^{-3s}+2e^{-4s}-e^{-5s}-e^{-7s}}{s}
$$

El gráfico muestra dos ciclos iguales de duración 4. Si la función sigue
repitiéndose, tiene periodo $T=4$ y su transformada es:

$$
F(s)=\frac1{1-e^{-4s}}\int_0^4f(t)e^{-st}\,dt=\frac{2-e^{-s}-e^{-3s}}{s\left(1-e^{-4s}\right)}
$$

{{< /details >}}

## Problema 6

Sea la ecuación $ay''+by'+cy=f(t)$, con $y(0)=y'(0)=0$ y $t>0$. Se sabe que

$$
\Phi(s)=\frac{\mathcal L\{y\}}{\mathcal L\{f\}}=\frac1{2s^2+5s+2}
$$

- a) Determine las constantes $a$, $b$ y $c$.
- b) Si $f(t)=e^{-t}$, determine $\mathcal L\{f\}$, $\mathcal L\{y\}$ e $y(t)$.

{{< details "Solución" >}}

**a)** Con condiciones iniciales nulas, $(as^2+bs+c)\,\mathcal L\{y\}=\mathcal
L\{f\}$. Se comparan los denominadores:

$$
a=2,\qquad b=5,\qquad c=2
$$

**b)** La transformada de $f$ es $\mathcal L\{f\}=\dfrac1{s+1}$. Como
$2s^2+5s+2=(2s+1)(s+2)$:

$$
\mathcal L\{y\}=\frac1{(s+1)(2s+1)(s+2)}=-\frac1{s+1}+\frac{2}{3\left(s+\frac12\right)}+\frac1{3(s+2)}
$$

$$
y(t)=-e^{-t}+\frac23e^{-t/2}+\frac13e^{-2t}
$$

{{< /details >}}

## Problema 7

Sea la ecuación $y''+by'+cy=h(t)$, con $y(0)=y_0$, $y'(0)=y_0'$ y $t>0$. La
transformada de la solución es

$$
Y(s)=\frac{s^2+2s+1}{s^3+3s^2+2s}
$$

Determine $b$, $c$, $y_0$ e $y_0'$.

{{< details "Solución" >}}

El enunciado no define $h(t)$. Se toma como el escalón unitario, $h(t)=1$ para
$t>0$, que explica el factor $s$ del denominador. La ecuación transformada es:

$$
(s^2+bs+c)\,Y=y_0s+y_0'+by_0+\frac1s
$$

El denominador dado es $s(s^2+3s+2)$, y el dato equivale a:

$$
(s^2+3s+2)\,Y=\frac{s^2+2s+1}{s}=s+2+\frac1s
$$

Se comparan las dos expresiones: $b=3$, $c=2$, $y_0=1$ e $y_0'+3y_0=2$.
Entonces:

$$
b=3,\qquad c=2,\qquad y_0=1,\qquad y_0'=-1
$$

Se puede comprobar con la solución, $y(t)=\frac12\left(1+e^{-2t}\right)$.

{{< /details >}}

## Problema 8

La corriente de un circuito R-L satisface

$$
\frac{di}{dt}+5i=\frac E2,\qquad i(0)=0
$$

Encuentre $i(t)$ si:

- a) $E=40e^{-3t}$
- b) $E=50\operatorname{sen}(5t)$

{{< details "Solución" >}}

**a)** El lado derecho es $20e^{-3t}$:

$$
I=\frac{20}{(s+3)(s+5)}=\frac{10}{s+3}-\frac{10}{s+5}\quad\Rightarrow\quad i(t)=10\left(e^{-3t}-e^{-5t}\right)
$$

**b)** El lado derecho es $25\operatorname{sen}5t$:

$$
I=\frac{125}{(s+5)(s^2+25)}=\frac52\left(\frac1{s+5}+\frac{5-s}{s^2+25}\right)
$$

$$
i(t)=\frac52\left(e^{-5t}-\cos5t+\operatorname{sen}5t\right)
$$

{{< /details >}}
