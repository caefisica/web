---
title: "Física Matemática III: primera práctica 2021-I"
layout: "exam"
exam: "Primera práctica calificada"
semester: "2021-I"
author: "juan-carlos-gonzalez-gonzalez"
original: "https://drive.google.com/file/d/1r7Li6yqHOj92gyVr9oslgiXe_vH5TnPH/view"
date: 2026-12-22
draft: false
math: true
---

Práctica de julio de 2021.

## Problema 1

**Transformadas de Laplace.** Determine la corriente en cada circuito de la red
proporcionada en la siguiente figura, si se sabe que al inicio ambas corrientes
son iguales a 0, $L_1 = 5$ henrios, $L_2 = 10$ henrios, $R_1 = 30$ ohmios,
$R_2 = 100$ ohmios y $E(t) = 2H(t-4)$ voltios.

{{< img src="circuito.png" alt="Red de dos mallas: a la izquierda la fuente E y la bobina L1, en la rama central la resistencia R1 con la corriente I hacia abajo, y a la derecha la resistencia R2 y la bobina L2; las corrientes de malla I1 e I2 giran en sentido horario" >}}

{{< details "Solución" >}}

Por la resistencia $R_1$ pasa $I = I_1 - I_2$. Las ecuaciones de las mallas son

$$
5I_1' + 30(I_1 - I_2) = 2H(t-4)
$$

$$
10I_2' + 100I_2 - 30(I_1 - I_2) = 0
$$

Aplicamos la transformada de Laplace con corrientes iniciales nulas:

$$
(s+6)\hat I_1 - 6\hat I_2 = \frac{2}{5}\frac{e^{-4s}}{s}, \qquad
-3\hat I_1 + (s+13)\hat I_2 = 0
$$

El determinante es $s^2 + 19s + 60 = (s+4)(s+15)$. Entonces

$$
\hat I_1 = \frac{2(s+13)}{5s(s+4)(s+15)}e^{-4s}, \qquad
\hat I_2 = \frac{6}{5s(s+4)(s+15)}e^{-4s}
$$

Separamos en fracciones parciales. Con $\tau = t-4$, para $t > 4$ resulta, en
amperios,

$$
I_1(t) = \frac{13}{150} - \frac{9}{110}e^{-4\tau} - \frac{4}{825}e^{-15\tau}
$$

$$
I_2(t) = \frac{1}{50} - \frac{3}{110}e^{-4\tau} + \frac{2}{275}e^{-15\tau}
$$

Para $t < 4$ ambas corrientes son nulas.

{{< /details >}}

## Problema 2

**Transformadas de Laplace.** Una viga tiene empotrados sus extremos en $x = 0$
y $x = L$, como se muestra en la figura. En el punto $x = L/3$ actúa,
verticalmente hacia abajo, una carga concentrada $P_0$. Encuentre la deflexión
resultante.

{{< img src="viga-empotrada.png" alt="Viga horizontal de longitud L empotrada en dos paredes, con una carga P0 hacia abajo a una distancia L/3 del extremo izquierdo; el eje y apunta hacia abajo" >}}

{{< details "Solución" >}}

Con $y$ positiva hacia abajo, la ecuación de la viga es

$$
EI\,\frac{d^4y}{dx^4} = P_0\,\delta\!\left(x - \frac{L}{3}\right), \qquad
y(0) = y'(0) = y(L) = y'(L) = 0
$$

Llamamos $A = y''(0)$ y $B = y'''(0)$. La transformada de Laplace da

$$
\hat y(s) = \frac{A}{s^3} + \frac{B}{s^4} + \frac{P_0}{EI}\frac{e^{-Ls/3}}{s^4}
$$

y la antitransformada es

$$
y(x) = \frac{Ax^2}{2} + \frac{Bx^3}{6} + \frac{P_0}{6EI}\left(x-\frac{L}{3}\right)^3 H\!\left(x-\frac{L}{3}\right)
$$

Las condiciones $y(L) = 0$ y $y'(L) = 0$ determinan las constantes:

$$
A = \frac{4P_0L}{27EI}, \qquad B = -\frac{20P_0}{27EI}
$$

La deflexión resulta

$$
y(x) = \frac{P_0}{EI}\left[\frac{2x^2(3L-5x)}{81} + \frac{1}{6}\left(x-\frac{L}{3}\right)^3 H\!\left(x-\frac{L}{3}\right)\right]
$$

{{< /details >}}

## Problema 3

**Transformadas de Fourier.** Una viga sobre una base elástica. Considere una
viga de longitud $L$ reposando sobre una base elástica como se muestra en la
figura.

{{< img src="viga-elastica.png" alt="Viga recta apoyada en toda su longitud sobre una base elástica, con una carga P hacia abajo en el centro, a L/2 de cada extremo" >}}

Eso significa que la base es capaz de realizar una fuerza de reacción (por
unidad de longitud) que es proporcional al desplazamiento $y(x)$, como se
muestra en la figura a continuación.

{{< img src="viga-deflexion.png" alt="La misma viga deformada bajo la carga P: se hunde una distancia y(x) en la base elástica, más en el centro que en los extremos" >}}

La ecuación diferencial que satisface la función es

$$
EI\,\frac{d^4y}{dx^4} = q(x) - Cy(x)
$$

donde $C$ es una constante, $EI$ la rigidez de la viga, y $q(x)$ es una fuerza
externa por unidad de longitud. Encuentre la función $y(x)$ de la ecuación
diferencial utilizando la transformada de Fourier.

{{< details "Solución" >}}

Suponemos que la viga es larga comparada con la zona deformada, de modo que $y$
y sus derivadas se anulan lejos de la carga y podemos integrar en toda la recta.
Con

$$
\hat y(k) = \int_{-\infty}^{\infty} y(x)\,e^{-ikx}\,dx
$$

la ecuación se vuelve algebraica:

$$
\hat y(k) = \frac{\hat q(k)}{EIk^4 + C}
$$

Por el teorema de convolución,

$$
y(x) = \int_{-\infty}^{\infty} G(x-x')\,q(x')\,dx', \qquad
G(x) = \frac{1}{2\pi}\int_{-\infty}^{\infty}\frac{e^{ikx}}{EIk^4+C}\,dk
$$

Definimos $b$ por $C = 4b^4EI$. Los polos están en $k = b(\pm 1 \pm i)$. Al
cerrar el contorno por el semiplano superior para $x > 0$ y usar que $G$ es par,
obtenemos

$$
G(x) = \frac{b}{2C}\,e^{-b|x|}\left(\cos bx + \operatorname{sen} b|x|\right)
$$

Para la carga concentrada de la figura, $q(x) = P\,\delta(x)$ con el origen en
el centro de la viga, y la deflexión es

$$
y(x) = \frac{Pb}{2C}\,e^{-b|x|}\left(\cos bx + \operatorname{sen} b|x|\right)
$$

El resultado es válido si $bL \gg 1$. En una viga corta hay que añadir las
soluciones homogéneas que cumplen las condiciones de los extremos.

{{< /details >}}

## Problema 4

**Transformadas de Fourier.** Un oscilador armónico amortiguado cuya ecuación de
movimiento es

$$
\ddot x(t) + 2\beta\dot x(t) + \omega_0^2x(t) = f(t)
$$

está sujeto a una fuerza

$$
f(t) = \left(\frac{1}{m}\right)g(t), \qquad \text{donde} \quad
g(t) = \frac{\operatorname{sen}\lambda t}{t}
$$

Encuentre la solución de la ecuación diferencial utilizando la transformada de
Fourier, considerando que el desplazamiento del oscilador se anula para $t =
\pm\infty$.

{{< details "Solución" >}}

La transformada de $g$ es un pulso rectangular:

$$
\hat g(\omega) = \int_{-\infty}^{\infty}\frac{\operatorname{sen}\lambda t}{t}\,
e^{-i\omega t}\,dt =
\begin{cases}
\pi, & |\omega| < \lambda \\
0, & |\omega| > \lambda
\end{cases}
$$

La ecuación transformada da

$$
\hat x(\omega) = \frac{\hat g(\omega)/m}{\omega_0^2 - \omega^2 + 2i\beta\omega}
$$

Al antitransformar solo contribuyen las frecuencias entre $-\lambda$ y
$\lambda$:

$$
x(t) = \frac{1}{2m}\int_{-\lambda}^{\lambda}
\frac{e^{i\omega t}}{\omega_0^2-\omega^2+2i\beta\omega}\,d\omega
$$

Las partes de $\omega$ y $-\omega$ son conjugadas, así que

$$
x(t) = \frac{1}{m}\int_0^{\lambda}
\frac{(\omega_0^2-\omega^2)\cos\omega t + 2\beta\omega\operatorname{sen}\omega t}
{(\omega_0^2-\omega^2)^2 + 4\beta^2\omega^2}\,d\omega
$$

Esta función tiende a cero cuando $t \to \pm\infty$, como se pide.

{{< /details >}}
