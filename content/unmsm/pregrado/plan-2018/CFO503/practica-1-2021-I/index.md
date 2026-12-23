---
title: "Mecánica Clásica II: práctica calificada 1, 2021-I"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2021-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1S_N50mdoL_Ciqmpi1UpN4P4p3lOdt5mo/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 2 horas.

## Problema 1

Utilice el principio de D'Alembert para demostrar que el ángulo $\theta$, en la
posición de equilibrio, de una partícula de masa $m$ situada en el interior de
una semiesfera hueca de radio $R$ que gira con velocidad angular $\omega$
constante alrededor del eje vertical, mostrado en la figura, viene dado por
$\theta = \cos^{-1}\left(g/R\omega^2\right)$. Suponga que no existe fricción y
ubique el origen del sistema de coordenadas en el centro de la base de la
semiesfera.

{{< svg src="semiesfera.typ" alt="Semiesfera hueca de radio R, abierta hacia arriba, que gira alrededor de su eje vertical. La partícula de masa m está en la pared interior. El ángulo θ se mide en el centro, desde la vertical hacia abajo hasta la partícula." >}}

{{< details "Solución" >}}

En el plano vertical que gira con la semiesfera, la partícula está en $x =
R\sin\theta$, $z = -R\cos\theta$. En equilibrio su única aceleración es la
centrípeta, así que la fuerza de inercia es $m\omega^2 x$ hacia afuera. La
normal no hace trabajo virtual:

$$m\omega^2 x\,\delta x - mg\,\delta z = 0.$$

Con $\delta x = R\cos\theta\,\delta\theta$ y $\delta z =
R\sin\theta\,\delta\theta$,

$$mR\sin\theta\left(\omega^2 R\cos\theta - g\right)\delta\theta = 0.$$

Una solución es $\theta = 0$, el fondo de la semiesfera. La otra es

$$\theta = \cos^{-1}\left(\frac{g}{R\omega^2}\right),$$

que existe con $\theta \neq 0$ solo si $\omega^2 > g/R$.

{{< /details >}}

## Problema 2

Dos masas, $m_1$ y $m_2$, están conectadas por una cuerda de longitud $l$ a
través de un agujero en el vértice de un cono vertical con ángulo de vértice
$\alpha$, de manera que $m_1$ se mueve sobre la superficie interior del cono y
$m_2$ cuelga verticalmente. Desprecie la fricción.

a) Determine las ecuaciones de movimiento del sistema.

b) Calcule el radio de equilibrio de $m_1$.

{{< details "Solución" >}}

Medimos $\alpha$ desde el eje hasta la pared del cono. Si $\alpha$ es la
abertura completa, hay que cambiar $\alpha$ por $\alpha/2$ en los resultados.

**a)** Sea $s$ la distancia de $m_1$ al vértice y $\varphi$ su ángulo alrededor
del eje. La masa $m_2$ cuelga a una distancia $l - s$ debajo del vértice:

$$
L = \tfrac12(m_1 + m_2)\dot s^2 + \tfrac12 m_1 s^2\sin^2\alpha\,\dot\varphi^2
\;-\; m_1 gs\cos\alpha + m_2 g(l - s).
$$

Las ecuaciones de movimiento son

$$
(m_1 + m_2)\ddot s = m_1 s\sin^2\alpha\,\dot\varphi^2 - (m_1\cos\alpha +
m_2)\,g,
$$

$$m_1 s^2\sin^2\alpha\,\dot\varphi = L_z = \text{constante}.$$

**b)** En equilibrio $\ddot s = 0$, y $m_1$ describe un círculo de radio $r_0 =
s_0\sin\alpha$ con velocidad angular $\dot\varphi$:

$$r_0 = \frac{(m_1\cos\alpha + m_2)\,g}{m_1\dot\varphi^2\sin\alpha}.$$

En términos del momento angular,

$$r_0^3 = \frac{L_z^2\sin\alpha}{m_1 g\,(m_1\cos\alpha + m_2)}.$$

{{< /details >}}

## Problema 3

Se tiene un péndulo simple plano acoplado a la parte inferior de un resorte de
longitud natural $y_0$ y constante elástica $K$. El resorte está obligado a
moverse en una recta vertical, como se muestra en la figura. Si el punto
superior de soporte del resorte se mueve verticalmente hacia arriba con
velocidad constante de magnitud $v$:

{{< svg src="../examen-parcial-2022-I/pendulo-resorte.typ" alt="Resorte de constante k que cuelga del techo. De su extremo inferior cuelga un péndulo de longitud l y masa m, que forma un ángulo θ con la vertical. Sobre la masa actúa el peso mg." >}}

a) Halle la lagrangiana del sistema.

b) Haciendo uso de las ecuaciones de Lagrange, determine las ecuaciones de
movimiento del sistema.

c) Determine las constantes de movimiento y las cantidades físicas conservadas.

{{< details "Solución" >}}

**a)** Sea $y$ la longitud del resorte. Con el eje $z$ hacia arriba y el soporte
en $z = vt$, la masa está en

$$x = l\sin\theta,\qquad z = vt - y - l\cos\theta.$$

La lagrangiana es

$$
\begin{aligned} L ={}& \tfrac12 m\left[l^2\dot\theta^2 + (v - \dot y)^2 +
2(v - \dot y)\,l\sin\theta\,\dot\theta\right] \\ & - mg\,(vt - y - l\cos\theta)
\;-\; \tfrac12 K(y - y_0)^2. \end{aligned}
$$

**b)** Para $y$ y para $\theta$ se obtiene

$$
m\left(\ddot y - l\sin\theta\,\ddot\theta - l\cos\theta\,\dot\theta^2\right) =
mg - K(y - y_0),
$$

$$l\ddot\theta - \ddot y\sin\theta + g\sin\theta = 0.$$

La velocidad $v$ no aparece: un soporte con velocidad constante es también un
sistema inercial.

**c)** En el sistema que se mueve con el soporte nada depende del tiempo. Se
conserva la energía medida en ese sistema:

$$
\begin{aligned} E' ={}& \tfrac12 m\left[l^2\dot\theta^2 + \dot y^2 -
2l\sin\theta\,\dot y\dot\theta\right] \\ & - mg\,(y + l\cos\theta) +
\tfrac12 K(y - y_0)^2. \end{aligned}
$$

La energía medida en el laboratorio no se conserva, porque el soporte hace
trabajo con potencia $K(y - y_0)\,v$. Ninguna de las dos coordenadas es cíclica:
tampoco se conservan el momento lineal ni el angular.

{{< /details >}}

## Problema 4

Un cuerpo se lanza verticalmente hacia arriba con una velocidad $v_0$. Demostrar
que caerá en un punto desplazado hacia el oeste a una distancia igual a

$$\frac43\,\omega\cos\lambda\sqrt{\frac{8h^3}{g}},$$

siendo $\omega$ la velocidad angular de la Tierra, $\lambda$ el ángulo de
latitud y $h = v_0^2/2g$.

{{< details "Solución" >}}

Tomamos $x$ hacia el este, $y$ hacia el norte y $z$ hacia arriba. En esos ejes
$\vec\omega = \omega\,(0, \cos\lambda, \sin\lambda)$. A primer orden en
$\omega$, la velocidad que entra en la fuerza de Coriolis es la vertical:

$$
\ddot x = -2\omega\cos\lambda\,\dot z,\qquad \dot x =
-2\omega\cos\lambda\, z,\qquad z = v_0 t - \tfrac12 gt^2.
$$

El cuerpo vuelve al suelo en $T = 2v_0/g$. Integramos hasta ese instante:

$$
x(T) = -2\omega\cos\lambda\left(\frac{v_0T^2}{2} - \frac{gT^3}{6}\right) =
-\frac43\,\omega\cos\lambda\,\frac{v_0^3}{g^2}.
$$

Con $v_0^2 = 2gh$ se tiene $v_0^3/g^2 = \sqrt{8h^3/g}$. El signo negativo indica
que el desplazamiento es hacia el oeste, y su magnitud es la pedida.

{{< /details >}}
