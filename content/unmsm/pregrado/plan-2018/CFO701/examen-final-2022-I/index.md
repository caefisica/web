---
title: "Electromagnetismo II: examen final 2022-I"
layout: "exam"
exam: "Examen final"
semester: "2022-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1caKgAciMm8xy2vrOEdfafls2c_LTfY36/view"
date: 2026-12-22
draft: false
math: true
---

Solo se permite el uso de calculadora y tablas de integración.

## Problema 1

Un carrito de masa $m$ se desplaza con velocidad $v_0\,\hat{x}$ hasta llegar a
una región en que existe un campo magnético uniforme, que empieza en $x = 0$.

1. Si el carrito posee solamente una resistencia $R$ (figura a), encuentre la
   velocidad del carrito como función del tiempo.
2. Si el carrito posee una resistencia $R$ y un condensador $C$ inicialmente
   descargado (figura b), encuentre la velocidad del carrito como función del
   tiempo y la carga del condensador en el tiempo.

{{< img src="carrito-r.png" alt="Figura a: carrito con un circuito de altura a y resistencia R que entra a una región con campo magnético uniforme B0 en la dirección z." >}}

{{< img src="carrito-rc.png" alt="Figura b: el mismo carrito con una resistencia R en el lado superior y un condensador C en el lado izquierdo." >}}

En ninguno de los dos casos considere el campo magnético producido por la
corriente en el circuito, por ser mucho menor al campo externo constante.
Suponga que el carrito es muy largo, por lo que no debe preocuparse de lo que
ocurre una vez que entra entero al campo.

{{< details "Solución" >}}

Tomamos $t=0$ cuando el frente del carrito llega a $x=0$. Mientras entra, el
flujo es $\Phi = B_0 a x$ y la fem inducida tiene magnitud $B_0 a v$. La
corriente circula en sentido horario, porque se opone al aumento del flujo. La
fuerza sobre el lado delantero frena al carrito:

$$
m\frac{dv}{dt} = -B_0 a\,i.
$$

**1.** Solo con la resistencia, $i = B_0 a v/R$:

$$
\frac{dv}{dt} = -\frac{B_0^2a^2}{mR}\,v
\quad\Rightarrow\quad
v(t) = v_0\,e^{-B_0^2a^2t/(mR)}.
$$

**2.** Ahora $i = dq/dt$ y la ley de mallas da

$$
B_0 a v = R\frac{dq}{dt} + \frac{q}{C}.
$$

La ecuación de movimiento se integra directamente con $q(0)=0$:

$$
v = v_0 - \frac{B_0 a}{m}\,q.
$$

Al reemplazar queda una ecuación lineal para la carga:

$$
\frac{dq}{dt} + \frac{q}{\tau} = \frac{B_0 a v_0}{R},
\qquad
\frac{1}{\tau} = \frac{1}{R}\left(\frac{1}{C} + \frac{B_0^2a^2}{m}\right).
$$

La solución con el condensador descargado al inicio es

$$
q(t) = \frac{B_0 a v_0\,\tau}{R}\left(1-e^{-t/\tau}\right)
= \frac{m C B_0 a v_0}{m + C B_0^2 a^2}\left(1-e^{-t/\tau}\right),
$$

y la velocidad es

$$
v(t) = v_0\left[1 - \frac{C B_0^2a^2}{m + C B_0^2 a^2}\left(1-e^{-t/\tau}\right)\right].
$$

El carrito no se detiene. Su velocidad tiende a $m v_0/(m + C B_0^2 a^2)$,
cuando el condensador cargado equilibra la fem y ya no hay corriente.

{{< /details >}}

## Problema 2

En la figura se muestra un alambre muy largo y una espira conductora con forma
de triángulo equilátero.

{{< img src="triangulo.png" alt="Alambre recto vertical y un triángulo equilátero de lado b. El vértice más cercano al alambre está a una distancia d y el lado opuesto es paralelo al alambre." >}}

1. Por el alambre circula una corriente en función del tiempo dada por $I(t) =
   I_0 + t$ y la espira triangular se mueve alejándose perpendicularmente del
   alambre con una rapidez $v$. Determine la fuerza electromotriz (fem) inducida
   en la espira triangular.
2. Por el alambre circula una corriente $I_0$ y la espira triangular está
   detenida en la posición mostrada en la figura. Determine la inductancia mutua
   entre el alambre y la espira triangular.

{{< details "Solución" >}}

Sea $s$ la distancia del alambre al vértice y $h = \sqrt{3}\,b/2$ la altura del
triángulo. A una distancia $x$ del alambre, el ancho del triángulo es
$2(x-s)/\sqrt{3}$. El flujo es

$$
\Phi = \int_s^{s+h}\frac{\mu_0 I}{2\pi x}\,\frac{2(x-s)}{\sqrt{3}}\,dx
= \frac{\mu_0 I}{\sqrt{3}\,\pi}\left[h - s\ln\left(1+\frac{h}{s}\right)\right].
$$

**1.** Si la espira parte de la posición de la figura, $s(t) = d + vt$. La fem
es $\mathcal{E} = -d\Phi/dt$, con $dI/dt = 1$ (en las unidades del enunciado) y
$ds/dt = v$:

$$
\mathcal{E} = \frac{\mu_0}{\sqrt{3}\,\pi}\left\{(I_0+t)\,v\left[\ln\left(1+\frac{h}{s}\right) - \frac{h}{s+h}\right] - \left[h - s\ln\left(1+\frac{h}{s}\right)\right]\right\}.
$$

El primer término viene del movimiento, que reduce el flujo. El segundo viene
del aumento de la corriente, que lo hace crecer. Por eso tienen signos opuestos.

**2.** Con $s=d$ y $M = \Phi/I_0$:

$$
M = \frac{\mu_0}{\sqrt{3}\,\pi}\left[\frac{\sqrt{3}\,b}{2} - d\ln\left(1+\frac{\sqrt{3}\,b}{2d}\right)\right].
$$

{{< /details >}}

## Problema 3

Considere dos espiras de radios $a$ y $b$ ($a \gg b$) dispuestas de forma que
sus centros se ubican en el eje $z$, separados por una distancia $d$, como se
muestra en la figura. Encuentre el coeficiente de inducción mutua del sistema.

{{< img src="espiras.png" alt="Dos espiras circulares horizontales con centro en el eje z: la grande de radio a abajo y la pequeña de radio b arriba, a una distancia d." >}}

{{< details "Solución" >}}

Hacemos circular una corriente $I$ por la espira grande. Su campo en el eje, a
una distancia $d$, es

$$
B_z = \frac{\mu_0 I a^2}{2(a^2+d^2)^{3/2}}.
$$

Como $b \ll a$, el campo es casi uniforme en la espira pequeña y el flujo es
$\Phi = \pi b^2 B_z$. Entonces

$$
M = \frac{\Phi}{I} = \frac{\mu_0\pi a^2b^2}{2(a^2+d^2)^{3/2}}.
$$

Por la simetría $M_{12}=M_{21}$, este valor también sirve cuando la corriente
circula por la espira pequeña.

{{< /details >}}

## Problema 4

Un cable coaxial, como se muestra en la figura, está formado por un núcleo
conductor macizo de radio $a$ y una cubierta metálica de radio $b$ ($a < b$).
Por el cilindro interno circula una corriente total $I$ distribuida
uniformemente por todo el volumen, en tanto que por la cubierta externa circula
una corriente $-I$. El dieléctrico entre los metales es ideal.

{{< img src="coaxial.png" alt="Cable coaxial de longitud h: el núcleo lleva una densidad de corriente J y la cubierta una corriente superficial K en sentido opuesto." >}}

1. Determine la energía magnética almacenada por unidad de longitud.
2. Determine el coeficiente de autoinducción por unidad de longitud del cable
   coaxial.

{{< details "Solución" >}}

**1.** De la ley de Ampère, con el núcleo y el dieléctrico de permeabilidad
$\mu_0$:

$$
B_\varphi = \begin{cases}
\dfrac{\mu_0 I r}{2\pi a^2} & r<a \\[2ex]
\dfrac{\mu_0 I}{2\pi r} & a<r<b \\[2ex]
0 & r>b
\end{cases}
$$

La energía por unidad de longitud es la integral de $B^2/2\mu_0$ en la sección:

$$
\frac{W}{\ell} = \int_0^a\frac{\mu_0I^2r^2}{8\pi^2a^4}\,2\pi r\,dr
\;{+}\int_a^b\frac{\mu_0I^2}{8\pi^2r^2}\,2\pi r\,dr
= \frac{\mu_0I^2}{4\pi}\left[\frac14 + \ln\left(\frac{b}{a}\right)\right].
$$

**2.** Como $W = \frac12LI^2$,

$$
\frac{L}{\ell} = \frac{\mu_0}{2\pi}\left[\frac14 + \ln\left(\frac{b}{a}\right)\right].
$$

El término $\mu_0/8\pi$ es la autoinducción interna del núcleo.

{{< /details >}}

## Problema 5

Considere un sistema cuyos vectores campo eléctrico y magnético son dados por

$$
\vec{E} = (hx + pxyt,\; 0,\; 0),
\qquad
\vec{B} = (ay,\; 0,\; bxt^2),
$$

donde $h$, $p$, $a$, $b$ son constantes y $(x,y,z)$ denotan coordenadas
cartesianas. Usando las ecuaciones de Maxwell, determine:

1. La densidad de carga del sistema.
2. El vector densidad de corriente $\vec{J}$ del sistema.

{{< details "Solución" >}}

**1.** De la ley de Gauss,

$$
\rho = \epsilon_0\nabla\cdot\vec{E} = \epsilon_0(h + pyt).
$$

**2.** De la ley de Ampère-Maxwell, $\vec{J} = \nabla\times\vec{B}/\mu_0 -
\epsilon_0\,\partial\vec{E}/\partial t$. Los dos términos son

$$
\nabla\times\vec{B} = (0,\; -bt^2,\; -a),
\qquad
\frac{\partial\vec{E}}{\partial t} = (pxy,\; 0,\; 0).
$$

Por lo tanto

$$
\vec{J} = \left(-\epsilon_0pxy,\; -\frac{bt^2}{\mu_0},\; -\frac{a}{\mu_0}\right).
$$

Se cumple la ecuación de continuidad: $\nabla\cdot\vec{J} = -\epsilon_0py =
-\partial\rho/\partial t$.

Las constantes no son del todo libres. La ley de Faraday, $\nabla\times\vec{E} =
-\partial\vec{B}/\partial t$, da $-pxt = -2bxt$, así que los campos solo son
posibles si $p = 2b$.

{{< /details >}}
