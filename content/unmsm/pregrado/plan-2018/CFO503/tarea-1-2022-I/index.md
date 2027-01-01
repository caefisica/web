---
title: "Mecánica Clásica II: tarea 1, 2022-I"
layout: "exam"
exam: "Tarea 1"
semester: "2022-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1J5L4__TYb_6HSGVebk7hw3b-RaefxCdG/view"
date: 2027-01-01
draft: false
math: true
---

Coordenadas generalizadas y las ecuaciones de Lagrange. Asignada con diez días
de plazo.

## Problema 1

En un sistema dinámico con dos grados de libertad, la energía cinética es

$$
T=\frac{\dot q_1^2}{2(a+bq_2)}+\frac12q_2^2\dot q_2^2
$$

y la energía potencial es $V=c+q_2d$, donde $a,b,c,d$ son constantes. Demostrar
que el valor de $q_2$ como función del tiempo está dado por una ecuación de la
forma $(q_2-k)(q_2+2k)^2=h(t-t_0)^2$ donde $h,k,t_0$ son constantes.

{{< details "Solución" >}}

La coordenada $q_1$ es cíclica, así que su momento se conserva:

$$
p_1=\frac{\partial L}{\partial\dot q_1}=\frac{\dot q_1}{a+bq_2}=\alpha
\quad\Rightarrow\quad
\dot q_1=\alpha(a+bq_2)
$$

Como el lagrangiano no depende del tiempo, la energía también se conserva.
Sustituyendo $\dot q_1$:

$$
E=\frac{\alpha^2}{2}(a+bq_2)+\frac12q_2^2\dot q_2^2+c+q_2d
$$

de donde

$$
q_2^2\dot q_2^2=C-\beta q_2,
\qquad
\beta=2d+\alpha^2b,
\qquad
C=2(E-c)-\alpha^2a
$$

Separando variables e integrando con la sustitución $u=C-\beta q_2$:

$$
t-t_0=\int\frac{q_2\,dq_2}{\sqrt{C-\beta q_2}}
=-\frac{2}{3\beta^2}\sqrt{C-\beta q_2}\,\left(\beta q_2+2C\right)
$$

Al elevar al cuadrado y factorizar $\beta$ de cada paréntesis:

$$
(t-t_0)^2=-\frac{4}{9\beta}\left(q_2-\frac C\beta\right)\left(q_2+\frac{2C}{\beta}\right)^2
$$

que es la forma pedida, con $k=C/\beta$ y $h=-9\beta/4$.

{{< /details >}}

## Problema 2

La masa $m_1=20$ kg está obligada a moverse verticalmente según el eje $y$,
mientras que $m_2=1$ kg está obligada a moverse según el eje $x$, ambas bajo la
acción de dos resortes de constantes elásticas $k_1=4$ N/m y $k_2=16$ N/m,
además de la gravedad. El resorte $k_1$ une $m_1$ con el cruce de los ejes y el
resorte $k_2$ une las dos masas, y la longitud en reposo de ambos es nula.

**(a)** Calcule la lagrangiana del sistema.

**(b)** Obtenga las ecuaciones del movimiento para las masas.

**(c)** Obtenga la solución general de las mismas y la posición de equilibrio.

{{< details "Solución" >}}

Con $y$ medida hacia abajo desde el cruce, el resorte vertical tiene longitud
$y$ y el diagonal $\sqrt{x^2+y^2}$, así que

$$
L=\frac12m_1\dot y^2+\frac12m_2\dot x^2-\frac12k_1y^2-\frac12k_2\left(x^2+y^2\right)+m_1gy
$$

donde el último término es $-V_{\text{grav}}$ porque la masa baja cuando $y$
crece. La gracia del sistema es que la energía del resorte diagonal se separa
exactamente: no hay ningún término cruzado $xy$.

Las ecuaciones de movimiento son independientes:

$$
m_1\ddot y=-(k_1+k_2)y+m_1g,
\qquad
m_2\ddot x=-k_2x
$$

El equilibrio está en $x_0=0$ e $y_0=m_1g/(k_1+k_2)=9.8$ m, y cada coordenada
oscila alrededor de él con su propia frecuencia:

$$
y=9.8+A\cos(t+\varphi),
\qquad
x=B\cos(4t+\psi)
$$

porque $\omega_y=\sqrt{(k_1+k_2)/m_1}=\sqrt{20/20}=1$ rad/s y
$\omega_x=\sqrt{k_2/m_2}=\sqrt{16}=4$ rad/s, con g = 9.8 m/s². Las constantes
$A,B,\varphi,\psi$ quedan fijadas por las condiciones iniciales.

{{< /details >}}

## Problema 3

**(a)** Demostrar que

$$
\frac{d}{dt}\left(\frac{\partial r_\nu}{\partial q_\alpha}\right)=\frac{\partial\dot r_\nu}{\partial q_\alpha}
$$

**(b)** Demostrar que si las ecuaciones de transformación son
$r_\alpha=r_\alpha(q_1,\dots,q_n)$, entonces la energía cinética puede
escribirse como

$$
T=\sum_{\alpha,\beta=1}^{n}a_{\alpha\beta}\dot q_\alpha\dot q_\beta
$$

donde $a_{\alpha\beta}$ son funciones de las $q_\alpha$.

{{< details "Solución" >}}

**(a)** La derivada parcial $\partial r_\nu/\partial q_\alpha$ es una función de
las coordenadas, así que su derivada total es

$$
\frac{d}{dt}\frac{\partial r_\nu}{\partial q_\alpha}
=\sum_\beta\frac{\partial^2r_\nu}{\partial q_\beta\,\partial q_\alpha}\dot q_\beta+\frac{\partial^2r_\nu}{\partial t\,\partial q_\alpha}
$$

Por otro lado $\dot r_\nu=\sum_\beta(\partial r_\nu/\partial q_\beta)\dot
q_\beta+\partial r_\nu/\partial t$, y derivándolo respecto de $q_\alpha$ sale la
misma expresión, porque las derivadas parciales cruzadas coinciden.

**(b)** Con la regla de la cadena, $\dot{\vec r}_\nu=\sum_\alpha(\partial\vec
r_\nu/\partial q_\alpha)\dot q_\alpha$. Entonces

$$
T=\frac12\sum_\nu m_\nu\dot{\vec r}_\nu^2
=\sum_{\alpha,\beta}\left[\frac12\sum_\nu m_\nu\frac{\partial\vec r_\nu}{\partial q_\alpha}\cdot\frac{\partial\vec r_\nu}{\partial q_\beta}\right]\dot q_\alpha\dot q_\beta
$$

y el corchete es exactamente $a_{\alpha\beta}$: simétrico en sus índices y
función solo de las coordenadas. Es la matriz de masa del capítulo de
oscilaciones pequeñas.

{{< /details >}}

## Problema 4

Una partícula de masa $m$ en un plano horizontal está unida a un punto fijo $P$
por medio de una cuerda de longitud $l$. El plano rota con velocidad angular
constante $\omega$ alrededor de un eje vertical que pasa por un punto $O$ del
plano, donde $OP=a$.

**(a)** Establecer la lagrangiana del sistema.

**(b)** Escribir las ecuaciones del movimiento de la partícula.

{{< details "Solución" >}}

En el sistema que rota con el plano, sea $\theta$ el ángulo de la cuerda medido
desde la dirección $OP$. La posición de la partícula es $\vec
r=(a+l\cos\theta,\,l\sin\theta)$ y su velocidad en el sistema inercial es
$\dot{\vec r}+\vec\omega\times\vec r$:

$$
\dot{\vec r}+\omega\hat z\times\vec r
=\left(-l(\dot\theta+\omega)\sin\theta,\;l(\dot\theta+\omega)\cos\theta+\omega a\right)
$$

Su módulo al cuadrado da la energía cinética —el plano es horizontal y no hay
potencial—:

$$
L=\frac m2\left[l^2(\dot\theta+\omega)^2+\omega^2a^2+2\omega al(\dot\theta+\omega)\cos\theta\right]
$$

La ecuación de Lagrange para $\theta$:

$$
ml^2\ddot\theta-m\omega al\dot\theta\sin\theta=-m\omega al(\dot\theta+\omega)\sin\theta
$$

donde los términos con $\dot\theta$ se cancelan exactamente y queda

$$
\ddot\theta+\frac{\omega^2a}{l}\sin\theta=0
$$

la ecuación de un péndulo, donde la aceleración centrífuga $\omega^2a$ del punto
de amarre juega el papel de la gravedad. Para oscilaciones pequeñas el sistema
oscila con frecuencia $\omega\sqrt{a/l}$.

{{< /details >}}
