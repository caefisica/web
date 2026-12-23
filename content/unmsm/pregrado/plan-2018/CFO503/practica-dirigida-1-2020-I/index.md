---
title: "Mecánica Clásica II: práctica dirigida 1, 2020-I"
layout: "exam"
exam: "Práctica dirigida 1"
semester: "2020-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1tXvVTIsqwmnqrKcE8JRZihVXiVu6A7-J/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Un péndulo de masa $m$ y longitud $\ell$ se encuentra desviado un ángulo
$\theta$, como se indica. Hallar su ecuación de movimiento.

{{< svg src="pendulo.typ" alt="Péndulo de longitud ℓ y masa m que cuelga del techo, desviado un ángulo θ de la vertical, con velocidad v perpendicular al hilo" >}}

{{< details "Solución" >}}

La rapidez de la masa es $v=\ell\dot\theta$. Con el origen de alturas en el
punto de suspensión:

$$
T=\frac12 m\ell^2\dot\theta^2,\qquad V=-mg\ell\cos\theta
$$

$$
L=T-V=\frac12 m\ell^2\dot\theta^2+mg\ell\cos\theta
$$

La ecuación de Lagrange para $\theta$ es

$$
\frac{d}{dt}\left(\frac{\partial L}{\partial\dot\theta}\right)-\frac{\partial L}{\partial\theta}=\frac{d}{dt}\left(m\ell^2\dot\theta\right)+mg\ell\operatorname{sen}\theta=0
$$

y al dividir entre $m\ell^2$ queda

$$
\ddot\theta+\frac{g}{\ell}\operatorname{sen}\theta=0
$$

{{< /details >}}

## Problema 2

Del techo de un vagón que se mueve con aceleración constante $a$ cuelga un
péndulo de masa $m$ y longitud $\ell$. Determine las ecuaciones de movimiento
del péndulo.

{{< svg src="vagon.typ" alt="Vagón que acelera hacia la derecha con aceleración a; de su techo cuelga un péndulo de longitud ℓ y masa m, desviado un ángulo θ hacia adelante" >}}

{{< details "Solución" >}}

Tomamos un sistema fijo al suelo. Si el vagón parte del reposo, en el instante
$t$ la posición de $m$ es

$$
x=\frac12at^2+\ell\operatorname{sen}\theta,\qquad y=-\ell\cos\theta
$$

y su velocidad es

$$
\dot x=at+\ell\dot\theta\cos\theta,\qquad \dot y=\ell\dot\theta\operatorname{sen}\theta
$$

La lagrangiana es

$$
L=\frac12m\left(a^2t^2+\ell^2\dot\theta^2+2at\,\ell\dot\theta\cos\theta\right)+mg\ell\cos\theta
$$

Calculamos las dos partes de la ecuación de Lagrange:

$$
\frac{d}{dt}\left(\frac{\partial L}{\partial\dot\theta}\right)=m\ell^2\ddot\theta+ma\ell\cos\theta-mat\,\ell\dot\theta\operatorname{sen}\theta
$$

$$
\frac{\partial L}{\partial\theta}=-mat\,\ell\dot\theta\operatorname{sen}\theta-mg\ell\operatorname{sen}\theta
$$

Al restar, los términos con $t$ se cancelan:

$$
\ddot\theta+\frac g\ell\operatorname{sen}\theta+\frac a\ell\cos\theta=0
$$

El equilibrio está en $\tan\theta=-a/g$: el péndulo se inclina hacia atrás, como
se espera.

{{< /details >}}

## Problema 3

Supongamos que tenemos una barra de masa $m$ y longitud $b$ apoyada en el suelo
y en una pared vertical, sometida a la acción del peso (vertical y hacia abajo)
y a las fuerzas de reacción en los puntos de contacto. No hay rozamiento con las
superficies.

- Determine la lagrangiana del sistema.
- Halle la ecuación de movimiento para el ángulo $\theta$.

{{< svg src="barra.typ" alt="Barra de masa m y longitud b apoyada en una pared vertical a la izquierda y en el suelo; forma un ángulo θ con la vertical" >}}

{{< details "Solución" >}}

En un movimiento plano, la energía cinética es

$$
T=\frac12m\left(\dot x_G^2+\dot y_G^2\right)+\frac12I_{zz}\omega^2
$$

La posición del centro de masa y su velocidad son

$$
x_G=\frac b2\operatorname{sen}\theta,\qquad y_G=\frac b2\cos\theta
$$

$$
\dot x_G=\frac b2\dot\theta\cos\theta,\qquad \dot y_G=-\frac b2\dot\theta\operatorname{sen}\theta
$$

Con $I_{zz}=\frac1{12}mb^2$ y $\omega=\dot\theta$:

$$
T=\frac12m\frac{b^2}4\dot\theta^2+\frac12\left(\frac1{12}mb^2\right)\dot\theta^2=\frac{mb^2}6\dot\theta^2
$$

La energía potencial la da la altura del centro de masa:

$$
U=mgy_G=\frac{mgb}2\cos\theta
$$

La lagrangiana es

$$
L=\frac{mb^2}6\dot\theta^2-\frac{mgb}2\cos\theta
$$

De la ecuación de Lagrange,

$$
\frac{mb^2}3\ddot\theta-\frac{mgb}2\operatorname{sen}\theta=0\quad\Rightarrow\quad\ddot\theta=\frac{3g}{2b}\operatorname{sen}\theta
$$

Vale mientras la barra siga en contacto con la pared y con el suelo.

{{< /details >}}

## Problema 4

Tenemos dos masas $m_1$ y $m_2$, las cuales se mueven a lo largo del eje $OX$
unidas por un resorte de constante $k$ y longitud natural $\ell_0$. Inicialmente
las dos masas se encuentran en reposo en $x_{10}=0$ y $x_{20}=\ell_0$. Entonces
se le comunica a la masa $m_1$ una velocidad $v_0$ en el sentido positivo del
eje.

1. Determine la lagrangiana del sistema en función de las posiciones de las dos
   partículas.
2. Obtenga las ecuaciones de movimiento para $x_1$ y $x_2$.

{{< svg src="dos-masas.typ" alt="Dos masas m₁ y m₂ sobre un suelo horizontal, unidas por un resorte de constante k y longitud natural ℓ₀; x₁ y x₂ se miden desde la posición inicial de m₁" >}}

{{< details "Solución" >}}

**1.** Las dos partículas tienen movimiento rectilíneo, y la energía potencial
es la elástica debida a la elongación del resorte:

$$
T=\frac12m_1\dot x_1^2+\frac12m_2\dot x_2^2,\qquad U=\frac12k(x_2-x_1-\ell_0)^2
$$

$$
L=\frac12m_1\dot x_1^2+\frac12m_2\dot x_2^2-\frac12k(x_2-x_1-\ell_0)^2
$$

**2.** Para la coordenada $x_1$ tenemos

$$
\frac{\partial L}{\partial\dot x_1}=m_1\dot x_1,\qquad\frac{\partial L}{\partial x_1}=k(x_2-x_1-\ell_0)
$$

y para $x_2$, de la misma manera,

$$
\frac{\partial L}{\partial\dot x_2}=m_2\dot x_2,\qquad\frac{\partial L}{\partial x_2}=-k(x_2-x_1-\ell_0)
$$

Las ecuaciones de movimiento son

$$
m_1\ddot x_1=k(x_2-x_1-\ell_0)
$$

$$
m_2\ddot x_2=-k(x_2-x_1-\ell_0)
$$

Su suma es cero: el momento lineal total se conserva y vale $m_1v_0$.

{{< /details >}}
