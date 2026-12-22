---
title: "Mecánica Clásica II: práctica dirigida 2, 2020-I"
layout: "exam"
exam: "Práctica dirigida 2"
semester: "2020-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1JxK6chFK8IgGg7i61VPnV9vKOWYi556Y/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Una pequeña esfera se desliza sin rozamiento en un alambre liso doblado en forma
de cicloide cuya ecuación es

$$
x=a(\theta-\operatorname{sen}\theta),\qquad y=a(1+\cos\theta),\qquad 0\le\theta\le2\pi
$$

- a) Encontrar la función lagrangiana.
- b) Encontrar la ecuación de movimiento.

{{< img src="cicloide.png" alt="Arco de cicloide con la concavidad hacia arriba, desde el eje y hasta tocar el eje x en el punto más bajo y volver a subir; la masa m está en la rama izquierda" >}}

{{< details "Solución" >}}

**a)** Las velocidades son $\dot x=a(1-\cos\theta)\dot\theta$ y $\dot
y=-a\dot\theta\operatorname{sen}\theta$, así que

$$
T=\frac{ma^2}2\left[(1-\cos\theta)^2+\operatorname{sen}^2\theta\right]\dot\theta^2=ma^2(1-\cos\theta)\dot\theta^2
$$

$$
V=mgy=mga(1+\cos\theta)
$$

$$
L=ma^2(1-\cos\theta)\dot\theta^2-mga(1+\cos\theta)
$$

**b)** La ecuación de Lagrange es

$$
\frac{d}{dt}\left[2ma^2(1-\cos\theta)\dot\theta\right]-\left[ma^2\dot\theta^2\operatorname{sen}\theta+mga\operatorname{sen}\theta\right]=0
$$

Al derivar y dividir entre $2ma^2$ queda

$$
(1-\cos\theta)\ddot\theta+\frac12\dot\theta^2\operatorname{sen}\theta-\frac g{2a}\operatorname{sen}\theta=0
$$

{{< /details >}}

## Problema 2

Determinar las ecuaciones de movimiento de un péndulo elástico de constante $k$,
el mismo que tiene un extremo suspendido de un techo y que en el extremo
inferior se encuentra una esfera de masa $m$. Al péndulo se lo hace oscilar
desde la posición inicial $r_0$, con una velocidad inicial $\dot r_0$, con
desplazamiento angular inicial $\theta_0$ y con velocidad angular inicial
$\dot\theta_0$.

{{< img src="pendulo-elastico.png" alt="Resorte de longitud r suspendido del origen, desviado un ángulo θ de la vertical, con una esfera de masa m en su extremo" >}}

{{< details "Solución" >}}

Tomamos $r_0$ también como la longitud natural del resorte. La posición y la
velocidad de la esfera son

$$
x=r\operatorname{sen}\theta,\qquad\dot x=\dot r\operatorname{sen}\theta+r\dot\theta\cos\theta
$$

$$
y=-r\cos\theta,\qquad\dot y=-\dot r\cos\theta+r\dot\theta\operatorname{sen}\theta
$$

Las energías son

$$
T=\frac12m\left(\dot r^2+r^2\dot\theta^2\right),\qquad V=-mgr\cos\theta+\frac12k(r-r_0)^2
$$

$$
L=\frac12m\left(\dot r^2+r^2\dot\theta^2\right)+mgr\cos\theta-\frac12k(r-r_0)^2
$$

La ecuación de Lagrange para $r$ da

$$
m\ddot r-mr\dot\theta^2-mg\cos\theta+k(r-r_0)=0
$$

y la ecuación para $\theta$ da

$$
mr^2\ddot\theta+2mr\dot r\dot\theta+mgr\operatorname{sen}\theta=0
$$

Los datos iniciales $r_0$, $\dot r_0$, $\theta_0$ y $\dot\theta_0$ fijan la
solución de estas dos ecuaciones.

{{< /details >}}

## Problema 3

La figura muestra un péndulo de longitud $L$ y peso $W_2$ que está fijo al peso
$W_1$, sobre el cual actúa la fuerza $F\cos\omega t$. El movimiento de $W_1$
está restringido por el resorte de módulo $k$. Calcular las ecuaciones de
movimiento del sistema.

{{< img src="carro-pendulo.png" alt="Bloque de peso W₁ sobre un suelo horizontal, unido a la pared izquierda por un resorte k y empujado hacia la derecha por F cos ωt; del bloque cuelga un péndulo de longitud L y peso W₂, desviado un ángulo θ" >}}

{{< details "Solución" >}}

El peso $W_1$ solo se mueve en una dirección y $W_2$ se comporta como un péndulo
simple: hay dos grados de libertad. Las coordenadas son $x$, medida desde la
posición de equilibrio del resorte, y $\theta$.

La velocidad de $W_2$ es

$$
\vec v_2=(\dot x+L\dot\theta\cos\theta)\,\hat x+L\dot\theta\operatorname{sen}\theta\,\hat y
$$

$$
v_2^2=\dot x^2+L^2\dot\theta^2+2L\dot x\dot\theta\cos\theta
$$

Las energías son

$$
T=\frac12\frac{W_1}g\dot x^2+\frac12\frac{W_2}g\left(\dot x^2+L^2\dot\theta^2+2L\dot x\dot\theta\cos\theta\right)
$$

$$
V=\frac12kx^2+W_2L(1-\cos\theta)
$$

La fuerza $F\cos\omega t$ no está en $V$: entra como fuerza generalizada de la
coordenada $x$. Las ecuaciones de movimiento son

$$
\frac{d}{dt}\left(\frac{W_1+W_2}g\dot x+\frac{W_2}gL\dot\theta\cos\theta\right)+kx=F\cos\omega t
$$

$$
\frac{d}{dt}\left(\frac{W_2}gL^2\dot\theta+\frac{W_2}gL\dot x\cos\theta\right)+\frac{W_2}gL\dot x\dot\theta\operatorname{sen}\theta+W_2L\operatorname{sen}\theta=0
$$

Al derivar:

$$
\frac{W_1+W_2}g\ddot x+\frac{W_2L}g\left(\ddot\theta\cos\theta-\dot\theta^2\operatorname{sen}\theta\right)+kx=F\cos\omega t
$$

$$
L\ddot\theta+\ddot x\cos\theta+g\operatorname{sen}\theta=0
$$

{{< /details >}}
