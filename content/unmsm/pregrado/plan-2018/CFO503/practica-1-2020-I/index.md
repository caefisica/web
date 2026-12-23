---
title: "Mecánica Clásica II: práctica calificada 1, 2020-I"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2020-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1f7kIWdYx0AAQ3-L9OoWugYTFkjABIeUV/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 2 horas.

## Problema 1

En la figura se muestran dos bloques de masas $m_1$ y $m_2$ sobre la superficie
de un plano inclinado liso. Haciendo uso del método del trabajo virtual,
determine la aceleración del sistema.

{{< svg src="bloques.typ" alt="Dos planos inclinados unidos en la cima, donde hay una polea. El bloque m1 está en el plano izquierdo, de ángulo α en la base. El bloque m2 está en el plano derecho, de ángulo β en la base. Una cuerda que pasa por la polea une los bloques." >}}

{{< details "Solución" >}}

Sea $s$ la distancia que baja $m_1$ por su plano. La cuerda no se estira, así
que $m_2$ sube la misma distancia por el suyo. Las normales y la tensión no
hacen trabajo virtual. El principio de D'Alembert da

$$
\left(m_1 g\sin\alpha - m_1\ddot s\right)\delta s -
\left(m_2 g\sin\beta + m_2\ddot s\right)\delta s = 0.
$$

Como $\delta s$ es arbitrario,

$$\ddot s = \frac{m_1\sin\alpha - m_2\sin\beta}{m_1 + m_2}\,g.$$

Si el resultado es positivo, $m_1$ acelera hacia abajo. Si es negativo, lo hace
$m_2$.

{{< /details >}}

## Problema 2

Una partícula se desliza sin fricción sobre un cable rígido vertical, ubicado en
el plano $x$-$z$, doblado formando una curva descrita por $z = \lambda x^4 -
x^2$. Haciendo uso del método de Euler-Lagrange:

a) Halle las ecuaciones de movimiento.

b) Encuentre una constante de movimiento.

{{< details "Solución" >}}

**a)** La única coordenada libre es $x$. Con $\dot z = (4\lambda x^3 - 2x)\,\dot
x$, el lagrangiano es

$$
L = \tfrac12 m\dot x^2\left[1 + (4\lambda x^3 - 2x)^2\right] -
mg\left(\lambda x^4 - x^2\right).
$$

La ecuación de Euler-Lagrange queda

$$
\left[1 + (4\lambda x^3 - 2x)^2\right]\ddot x + (4\lambda x^3 - 2x)
(12\lambda x^2 - 2)\,\dot x^2 + g\,(4\lambda x^3 - 2x) = 0.
$$

**b)** El lagrangiano no depende del tiempo de forma explícita y la energía
cinética es cuadrática en $\dot x$. Por eso se conserva la energía:

$$
E = \tfrac12 m\dot x^2\left[1 + (4\lambda x^3 - 2x)^2\right] +
mg\left(\lambda x^4 - x^2\right).
$$

{{< /details >}}

## Problema 3

Una partícula se desliza sin fricción sobre un cable rígido en forma de aro
circular que se encuentra en un plano vertical. El aro gira sobre el diámetro
vertical, como se muestra en la figura, con velocidad angular constante
$\omega$.

{{< svg src="aro.typ" alt="Aro circular en un plano vertical con una partícula sobre él. El aro gira con velocidad angular ω alrededor de su diámetro vertical." >}}

a) Exprese el lagrangiano de la partícula en las coordenadas apropiadas.

b) Encuentre las ecuaciones de movimiento de la partícula.

{{< details "Solución" >}}

**a)** Sea $r$ el radio del aro y $\theta$ el ángulo medido desde el punto más
bajo. La partícula tiene velocidad $r\dot\theta$ a lo largo del aro y $\omega
r\sin\theta$ por la rotación, y las dos son perpendiculares:

$$
L = \tfrac12 mr^2\left(\dot\theta^2 + \omega^2\sin^2\theta\right) +
mgr\cos\theta.
$$

**b)** La ecuación de Euler-Lagrange da

$$\ddot\theta = \omega^2\sin\theta\cos\theta - \frac{g}{r}\sin\theta.$$

Hay equilibrio en $\theta = 0$ y $\theta = \pi$. Si $\omega^2 > g/r$ aparece
además el equilibrio $\cos\theta = g/(\omega^2 r)$.

{{< /details >}}

## Problema 4

Una partícula es registrada por dos observadores $O$ y $O'$ que se mueven con
velocidad angular relativa no constante $\vec\omega$. Obtenga la expresión de la
aceleración para los casos:

a) Cuando los orígenes coinciden.

b) Cuando los orígenes no coinciden.

{{< details "Solución" >}}

**a)** Sea $O$ el sistema inercial y $O'$ el que gira. Para cualquier vector
$\vec A$, las derivadas vistas en cada sistema cumplen

$$
\left(\frac{d\vec A}{dt}\right)_O = \left(\frac{d\vec A}{dt}\right)_{O'} +
\vec\omega\times\vec A.
$$

Aplicada a la posición, da $\vec v = \vec v\,' + \vec\omega\times\vec r\,'$.
Aplicada otra vez a $\vec v$, da

$$
\vec a = \vec a\,' + 2\vec\omega\times\vec v\,' +
\dot{\vec\omega}\times\vec r\,' + \vec\omega\times\left(\vec\omega\times
\vec r\,'\right).
$$

Los tres últimos términos son la aceleración de Coriolis, la de Euler y la
centrípeta.

**b)** Si $\vec R$ es la posición del origen $O'$ vista desde $O$, entonces
$\vec r = \vec R + \vec r\,'$. Se suma la aceleración del origen:

$$
\vec a = \ddot{\vec R} + \vec a\,' + 2\vec\omega\times\vec v\,' +
\dot{\vec\omega}\times\vec r\,' + \vec\omega\times\left(\vec\omega\times
\vec r\,'\right).
$$

{{< /details >}}
