---
title: "Física Matemática III: tercera práctica 2021-I"
layout: "exam"
exam: "Tercera práctica calificada"
semester: "2021-I"
author: "juan-carlos-gonzalez-gonzalez"
original: "https://drive.google.com/file/d/1yySPlRpdaJ7MB7nckyFsFJRb1wXvtEOt/view"
date: 2026-12-22
draft: false
math: true
---

Práctica de agosto de 2021.

## Problema 1

**Función de Green.** Considere el oscilador armónico amortiguado gobernado por
la ecuación

$$
\ddot x + 2\lambda\dot x + \omega_0^2x = \frac{f(t)}{m}
$$

donde $\lambda^2 > \omega_0^2$ (caso sobreamortiguado). Suponga que la fuerza
externa $f(t)$ es cero para $t < 0$. Encuentre la función de Green y escriba la
solución $x(t)$ que satisface las condiciones iniciales $x(0) = \dot x(0) = 0$.

{{< details "Solución" >}}

La función de Green es la respuesta a un impulso en $t'$:

$$
\ddot G + 2\lambda\dot G + \omega_0^2G = \frac{1}{m}\,\delta(t-t'), \qquad
G = 0 \ \text{ para } t < t'
$$

Para $t > t'$ la ecuación es homogénea y sus soluciones son $e^{-\lambda t \pm
\kappa t}$, con $\kappa = \sqrt{\lambda^2-\omega_0^2}$. En $t = t'$ la función
es continua y su derivada salta $1/m$. Con $\tau = t-t'$,

$$
G(t,t') = \frac{1}{m\kappa}\,e^{-\lambda\tau}\operatorname{senh}(\kappa\tau),
\qquad \tau > 0
$$

La solución que cumple las condiciones iniciales es

$$
x(t) = \frac{1}{m\kappa}\int_0^t e^{-\lambda(t-t')}
\operatorname{senh}[\kappa(t-t')]\,f(t')\,dt'
$$

{{< /details >}}

## Problema 2

**Función de Green.** Una cuerda tensa está sujeta a vibraciones forzadas por
una fuerza por unidad de longitud, $F(x,t)$, que varía armónicamente con el
tiempo. Resuelva la ecuación de la onda

$$
T\,\frac{\partial^2u}{\partial x^2} - \rho\,\frac{\partial^2u}{\partial t^2} = F(x,t)
$$

para encontrar la función $u(x,t)$ sujeta a las condiciones de contorno
$u(0,t) = u(L,t) = 0$.

{{< details "Solución" >}}

Escribimos $F(x,t) = F(x)e^{i\omega t}$ y buscamos la respuesta estacionaria
$u(x,t) = X(x)e^{i\omega t}$. Queda

$$
X'' + k^2X = \frac{F(x)}{T}, \qquad k^2 = \frac{\omega^2\rho}{T}, \qquad X(0) = X(L) = 0
$$

La función de Green cumple $G'' + k^2G = \delta(x-x')$ y se anula en los
extremos. La continuidad en $x'$ y el salto unitario de la derivada dan

$$
G(x,x') = \frac{\operatorname{sen}(kx_<)\,\operatorname{sen}[k(x_>-L)]}{k\operatorname{sen}kL}
$$

donde $x_<$ y $x_>$ son el menor y el mayor de $x$ y $x'$. Por lo tanto,

$$
u(x,t) = \frac{e^{i\omega t}}{T}\int_0^L G(x,x')\,F(x')\,dx'
$$

La fórmula vale si $\operatorname{sen}kL \neq 0$. Cuando $kL = n\pi$, la fuerza
tiene la frecuencia de un modo propio y hay resonancia. La solución general se
completa con los modos libres que fijan las condiciones iniciales.

{{< /details >}}

## Problema 3

**Métodos variacionales.** El principio de Fermat expresa que un rayo de luz en
un medio con índice de refracción variable seguirá el camino que requiera el
menor tiempo posible para recorrerlo. Para el caso bidimensional, muestre que
tal camino es obtenido al minimizar la integral

$$
\int_{x_0}^{x_1}\frac{\sqrt{1+y'^2}}{n(x,y)}\,dx
$$

donde $n(x,y)$ es el índice de refracción. Para el caso particular de $n = 1/y$,
muestre que el rayo de luz seguirá un camino semicircular.

**Nota:** la integral se transcribe como aparece en el original. El tiempo de
recorrido lleva $n$ en el numerador, y con esa forma el rayo es semicircular
para $n = 1/y$.

{{< details "Solución" >}}

La rapidez de la luz es $v = c/n$ y el elemento de arco es $ds =
\sqrt{1+y'^2}\,dx$. El tiempo de recorrido es

$$
t = \int\frac{ds}{v} = \frac{1}{c}\int_{x_0}^{x_1} n(x,y)\sqrt{1+y'^2}\,dx
$$

El camino real hace mínima esta integral. Con $n = 1/y$ el integrando es

$$
\mathcal F = \frac{\sqrt{1+y'^2}}{y}
$$

y no depende de $x$. La identidad de Beltrami da una cantidad constante:

$$
\mathcal F - y'\frac{\partial\mathcal F}{\partial y'} = \frac{1}{y\sqrt{1+y'^2}} = \frac{1}{R}
$$

Despejamos $y' = \pm\sqrt{R^2-y^2}/y$ e integramos:

$$
\int\frac{y\,dy}{\sqrt{R^2-y^2}} = \pm(x-x_c)
\quad\Longrightarrow\quad (x-x_c)^2 + y^2 = R^2
$$

Es una circunferencia con centro en el eje $x$. Como $y > 0$, el rayo sigue una
semicircunferencia.

Si se toma la integral tal como está impresa, con $n$ en el denominador, el
integrando es $y\sqrt{1+y'^2}$ y la curva extremal es una catenaria.

{{< /details >}}

## Problema 4

**Métodos variacionales.** Un observador inercial presencia el lanzamiento de un
cuerpo en el campo gravitatorio terrestre. Encuentre las ecuaciones de
movimiento de dicho cuerpo, e integre dichas ecuaciones para hallar las
soluciones $x(t)$ e $y(t)$.

{{< details "Solución" >}}

Tomamos $y$ vertical hacia arriba, $g$ constante y sin resistencia del aire. El
lagrangiano es

$$
\mathcal L = \frac{m}{2}\left(\dot x^2+\dot y^2\right) - mgy
$$

Las ecuaciones de Euler-Lagrange dan

$$
\ddot x = 0, \qquad \ddot y = -g
$$

Si el cuerpo sale de $(x_0,y_0)$ con rapidez $v_0$ y un ángulo $\alpha$ sobre la
horizontal,

$$
x(t) = x_0 + v_0t\cos\alpha, \qquad
y(t) = y_0 + v_0t\operatorname{sen}\alpha - \frac{1}{2}gt^2
$$

{{< /details >}}
