---
title: "Electromagnetismo II: examen parcial 2022-I"
layout: "exam"
exam: "Examen parcial"
semester: "2022-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1dZ-arPjyCT_UFTz90I7W1uGi_UKzoDHi/view"
date: 2026-12-22
draft: false
math: true
---

Solo se permite el uso de calculadora y tablas de integración.

## Problema 1

Una corriente $I$ circula por un conductor en forma de arco de circunferencia,
de radio $R$, que se encuentra en el plano $xy$ con centro de curvatura en el
origen, como se muestra en la figura. Encuentre el campo magnético $\vec{B}$ en
cualquier punto del eje $z$.

{{< img src="arco.png" alt="Arco de circunferencia centrado en el origen, simétrico respecto al eje x, que abarca un ángulo alfa a cada lado. La corriente I lo recorre en sentido antihorario." >}}

{{< details "Solución" >}}

Un punto del arco es $\vec{r}\,' = R(\cos\varphi, \sin\varphi, 0)$, con $-\alpha
\le \varphi \le \alpha$. El elemento de corriente y el vector hacia el punto
$(0,0,z)$ son

$$
d\vec{l} = R(-\sin\varphi, \cos\varphi, 0)\,d\varphi,
\qquad
\vec{r} - \vec{r}\,' = (-R\cos\varphi, -R\sin\varphi, z).
$$

Su producto vectorial es

$$
d\vec{l}\times(\vec{r}-\vec{r}\,') = (Rz\cos\varphi,\; Rz\sin\varphi,\; R^2)\,d\varphi.
$$

La distancia $\sqrt{R^2+z^2}$ es la misma para todo el arco. La ley de
Biot-Savart queda

$$
\vec{B} = \frac{\mu_0 I}{4\pi (R^2+z^2)^{3/2}}
\int_{-\alpha}^{\alpha} (Rz\cos\varphi,\; Rz\sin\varphi,\; R^2)\,d\varphi.
$$

La componente $y$ se anula por simetría. El resultado es

$$
\vec{B}(z) = \frac{\mu_0 I R}{2\pi (R^2+z^2)^{3/2}}
\left(z\sin\alpha\,\hat{x} + \alpha R\,\hat{z}\right).
$$

Con $\alpha = \pi$ se recupera el campo de una espira completa, $\mu_0 I
R^2/[2(R^2+z^2)^{3/2}]\,\hat{z}$.

{{< /details >}}

## Problema 2

Considere una cinta de ancho $2a$ por la cual circula una corriente $I$
homogéneamente distribuida. A una distancia $a$ de ella se encuentra un cable
por el cual circula una corriente $I'$, como se muestra en la figura.

{{< img src="cinta.png" alt="Cinta de ancho 2a en el plano xy, centrada en el eje y, con corriente I en la dirección y. Un cable paralelo con corriente I prima está a una distancia a del borde de la cinta." >}}

1. Encuentre el campo magnético en todo el plano $x > a$.
2. Determine la fuerza por unidad de longitud sobre la cinta debido al cable.

{{< details "Solución" >}}

La cinta ocupa $-a < x < a$ en el plano $z = 0$ y el cable está en $x = 2a$.
Ambas corrientes van en la dirección $+\hat{y}$.

**1.** Dividimos la cinta en hilos de ancho $dx'$ con corriente $I\,dx'/2a$. En
un punto del plano $z=0$ con $x>a$, el campo de cada hilo apunta en la dirección
$\hat{y}\times\hat{x} = -\hat{z}$:

$$
\vec{B}_\text{cinta} = -\hat{z}\,\frac{\mu_0 I}{4\pi a}\int_{-a}^{a}\frac{dx'}{x-x'}
= -\hat{z}\,\frac{\mu_0 I}{4\pi a}\ln\left(\frac{x+a}{x-a}\right).
$$

El cable aporta $-\hat{z}\,\mu_0 I'/[2\pi(x-2a)]$. El campo total, para $x \ne
2a$, es

$$
\vec{B} = -\hat{z}\left[\frac{\mu_0 I}{4\pi a}\ln\left(\frac{x+a}{x-a}\right) + \frac{\mu_0 I'}{2\pi (x-2a)}\right].
$$

**2.** Sobre la cinta, el campo del cable es $\vec{B}' = \hat{z}\,\mu_0
I'/[2\pi(2a-x)]$. La fuerza por unidad de longitud sobre un hilo es
$(I\,dx/2a)\,\hat{y}\times\vec{B}'$, en la dirección $+\hat{x}$:

$$
\frac{\vec{F}}{L} = \hat{x}\,\frac{\mu_0 I I'}{4\pi a}\int_{-a}^{a}\frac{dx}{2a-x}
= \frac{\mu_0 I I'}{4\pi a}\ln 3\;\hat{x}.
$$

La cinta es atraída hacia el cable, como corresponde a corrientes paralelas.

{{< /details >}}

## Problema 3

Dentro de una tubería metálica cilíndrica de radio $a$ circula un fluido viscoso
con una cierta densidad de carga. En los puntos al interior de la tubería se ha
determinado que el campo magnético vale

$$
\vec{B} = \frac{\mu_0 J_0 r}{2}\left(1 - \frac{r^2}{2a^2}\right)\hat{\theta},
$$

donde $J_0$ es una constante y $r$ es la distancia al eje del cilindro.
Determine:

{{< img src="tuberia.png" alt="Tubería cilíndrica de radio a con densidad de corriente J paralela a su eje." >}}

1. El vector densidad de corriente y la intensidad de corriente eléctrica dentro
   de la tubería.
2. El campo magnético fuera de la tubería.
3. El valor de la densidad superficial de corriente $\vec{K}$ que debe circular
   por el borde de la tubería para que el campo magnético en el exterior sea
   nulo (considere que $\vec{K}$ se distribuye uniformemente por la superficie).

{{< details "Solución" >}}

**1.** De la ley de Ampère, $\vec{J} = \nabla\times\vec{B}/\mu_0$. En
coordenadas cilíndricas

$$
\vec{J} = \frac{1}{\mu_0 r}\frac{d}{dr}(rB_\theta)\,\hat{z}
= \frac{J_0}{2r}\frac{d}{dr}\left(r^2 - \frac{r^4}{2a^2}\right)\hat{z}
= J_0\left(1-\frac{r^2}{a^2}\right)\hat{z}.
$$

La corriente total es

$$
I = \int_0^a J_0\left(1-\frac{r^2}{a^2}\right)2\pi r\,dr = \frac{\pi a^2 J_0}{2}.
$$

**2.** Para $r>a$, una circunferencia de radio $r$ encierra toda la corriente:

$$
\vec{B} = \frac{\mu_0 I}{2\pi r}\,\hat{\theta} = \frac{\mu_0 J_0 a^2}{4r}\,\hat{\theta}.
$$

En $r=a$ coincide con el campo interior, $\mu_0 J_0 a/4$.

**3.** El campo exterior es nulo si la corriente total encerrada es cero, es
decir, $I + 2\pi a K = 0$:

$$
\vec{K} = -\frac{I}{2\pi a}\,\hat{z} = -\frac{J_0 a}{4}\,\hat{z}.
$$

{{< /details >}}

## Problema 4

Una densidad de corriente determinada por $\vec{J} = J_0\,\hat{z}$ origina un
potencial magnético vectorial

$$
\vec{A} = -\frac{\mu_0 J_0}{4}(x^2+y^2)\,\hat{z}.
$$

{{< img src="potencial.png" alt="Figura del enunciado que representa el potencial vectorial." >}}

1. Aplique la ecuación vectorial de Poisson ($\nabla^2\vec{A} = -\mu_0\vec{J}$)
   para confirmar el enunciado anterior.
2. Utilice la expresión de $\vec{A}$ para determinar $\vec{B}$.
3. Utilice la expresión para $\vec{J}$ junto a la ley de Ampère y determine
   $\vec{B}$. Compare su respuesta con la obtenida en la parte anterior.

{{< details "Solución" >}}

**1.** Solo hay componente $z$, y en coordenadas cartesianas

$$
\nabla^2 A_z = -\frac{\mu_0 J_0}{4}(2+2) = -\mu_0 J_0.
$$

Por lo tanto $\nabla^2\vec{A} = -\mu_0 J_0\,\hat{z} = -\mu_0\vec{J}$.

**2.** El campo es el rotacional del potencial:

$$
\vec{B} = \frac{\partial A_z}{\partial y}\,\hat{x} - \frac{\partial A_z}{\partial x}\,\hat{y}
= \frac{\mu_0 J_0}{2}\left(-y\,\hat{x} + x\,\hat{y}\right).
$$

En coordenadas cilíndricas, $-y\,\hat{x}+x\,\hat{y} = r\,\hat{\varphi}$, así que
$\vec{B} = (\mu_0 J_0 r/2)\,\hat{\varphi}$.

**3.** Por simetría alrededor del eje $z$, una circunferencia de radio $r$
encierra la corriente $J_0\pi r^2$:

$$
B\,2\pi r = \mu_0 J_0 \pi r^2
\quad\Rightarrow\quad
\vec{B} = \frac{\mu_0 J_0 r}{2}\,\hat{\varphi}.
$$

Es el mismo resultado de la parte 2.

{{< /details >}}

## Problema 5

Un solenoide infinito de radio $a$ que tiene $m$ espiras por unidad de largo
lleva una corriente $I$. La permeabilidad magnética del material al interior del
solenoide es

$$
\mu = \begin{cases}
\mu_1 & \text{si } 0 < \theta \le \pi \\
\mu_2 & \text{si } \pi < \theta \le 2\pi
\end{cases}
$$

{{< img src="solenoide.png" alt="Vista frontal y corte transversal de un solenoide de radio a. La mitad superior del corte tiene permeabilidad mu 1 y la mitad inferior mu 2." >}}

Encuentre:

1. El campo magnético $\vec{B}$ en todo el espacio.
2. La intensidad magnética $\vec{H}$ en todo el espacio.
3. La magnetización de los materiales.
4. Las densidades de corriente.

{{< details "Solución" >}}

Conviene empezar por $\vec{H}$. Tomamos $\hat{z}$ a lo largo del eje, en el
sentido que da la regla de la mano derecha con la corriente.

**2.** El campo es axial. La componente tangencial de $\vec{H}$ es continua en
el plano que separa los materiales, porque allí no hay corriente libre. Entonces
$\vec{H}$ es igual en ambos. La ley de Ampère para $\vec{H}$ da

$$
\vec{H} = \begin{cases}
mI\,\hat{z} & r<a \\
0 & r>a
\end{cases}
$$

**1.** Con $\vec{B} = \mu\vec{H}$:

$$
\vec{B} = \begin{cases}
\mu_1 mI\,\hat{z} & r<a,\; 0<\theta\le\pi \\
\mu_2 mI\,\hat{z} & r<a,\; \pi<\theta\le 2\pi \\
0 & r>a
\end{cases}
$$

Como $\vec{B}$ es paralelo a la frontera entre los materiales, su componente
normal es cero en ambos lados y la condición de frontera se cumple.

**3.** De $\vec{M} = \vec{B}/\mu_0 - \vec{H}$ se obtiene, para $i=1,2$,

$$
\vec{M}_i = \left(\frac{\mu_i}{\mu_0}-1\right)mI\,\hat{z}.
$$

**4.** La corriente libre es la del bobinado, $\vec{K} = mI\,\hat{\theta}$ en
$r=a$. La magnetización es uniforme en cada material, así que $\vec{J}_M =
\nabla\times\vec{M} = 0$. Las corrientes superficiales de magnetización son
$\vec{K}_M = \vec{M}\times\hat{n}$:

- En $r=a$: $\vec{K}_M = M_i\,\hat{\theta}$, con $M_1$ en la mitad superior y
  $M_2$ en la inferior.
- En el plano que separa los materiales: $\vec{K}_M =
  M_1\,\hat{z}\times(-\hat{y}) \,{+}\, M_2\,\hat{z}\times\hat{y} =
  (M_1-M_2)\,\hat{x}$, es decir, $\vec{K}_M =
  \dfrac{\mu_1-\mu_2}{\mu_0}\,mI\,\hat{x}$.

{{< /details >}}
