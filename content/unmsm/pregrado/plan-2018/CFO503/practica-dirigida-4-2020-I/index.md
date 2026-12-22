---
title: "Mecánica Clásica II: práctica dirigida 4, 2020-I"
layout: "exam"
exam: "Práctica dirigida 4"
semester: "2020-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1ePlgrMJP-1JciPPvJ-Dgj1lSaCVAomoF/view"
date: 2026-12-22
draft: false
math: true
---

Tema: ecuaciones de Hamilton.

## Problema 1

Una partícula de masa $m$ se mueve sobre la superficie de un cilindro definido
por $x^2+y^2=R^2$. La partícula está sujeta a una única fuerza dirigida hacia el
origen, $\vec F=-k\vec r$ ($k$ es constante, no existe fuerza de fricción y no
se considera campo gravitacional). Encuentre las ecuaciones de movimiento de
Hamilton y el movimiento a lo largo del eje $z$.

{{< img src="cilindro.png" alt="Cilindro de radio R con eje en z y centro en el origen; la partícula m está sobre la superficie, a una altura z, con vector posición r y ángulo φ" >}}

{{< details "Solución" >}}

En coordenadas cilíndricas $(\rho,\varphi,z)$ la ligadura es $\rho=R$. La
energía potencial de la fuerza es

$$
V=-\int_0^r\vec F\cdot d\vec r=\frac12kr^2=\frac12k(R^2+z^2)
$$

y la energía cinética, con $\dot\rho=0$, da la lagrangiana

$$
L=\frac12m\left(R^2\dot\varphi^2+\dot z^2\right)-\frac12k\left(R^2+z^2\right)
$$

La coordenada $\varphi$ es cíclica. Los momentos conjugados son

$$
p_\varphi=\frac{\partial L}{\partial\dot\varphi}=mR^2\dot\varphi,\qquad p_z=\frac{\partial L}{\partial\dot z}=m\dot z
$$

Despejamos las velocidades y construimos el hamiltoniano, que aquí es $H=T+V$:

$$
H=\frac1{2m}\left(\frac{p_\varphi^2}{R^2}+p_z^2\right)+\frac k2\left(R^2+z^2\right)
$$

Las ecuaciones de Hamilton son

$$
\dot p_\varphi=-\frac{\partial H}{\partial\varphi}=0,\qquad\dot p_z=-\frac{\partial H}{\partial z}=-kz
$$

$$
\dot\varphi=\frac{\partial H}{\partial p_\varphi}=\frac{p_\varphi}{mR^2},\qquad\dot z=\frac{\partial H}{\partial p_z}=\frac{p_z}m
$$

De la primera, $p_\varphi=C$ es constante y el giro es uniforme:

$$
\varphi=\varphi_0+\frac C{mR^2}\,t
$$

A lo largo del eje $z$, $m\ddot z=\dot p_z=-kz$. Con $\omega_0^2=k/m$:

$$
\ddot z+\omega_0^2z=0\quad\Rightarrow\quad z=A\cos(\omega_0t+\phi)
$$

Es un movimiento armónico simple.

{{< /details >}}

## Problema 2

Resolver la máquina de Atwood.

{{< img src="atwood.png" alt="Polea fija al techo; de un lado cuelga M₁ a una distancia y₁ y del otro M₂ a una distancia y₂" >}}

{{< details "Solución" >}}

Medimos $y_1$ y $y_2$ hacia abajo desde el centro de la polea, de masa
despreciable. La ligadura es $y_1+y_2=\ell$, con lo que $\dot y_2=-\dot y_1$.
Entonces

$$
L=\frac12M_1\dot y_1^2+\frac12M_2\dot y_2^2+M_1gy_1+M_2gy_2
$$

$$
L=\frac12(M_1+M_2)\dot y_1^2+(M_1-M_2)gy_1+M_2g\ell
$$

El momento conjugado de $y_1$, que llamamos $p$, es

$$
p=\frac{\partial L}{\partial\dot y_1}=(M_1+M_2)\dot y_1
$$

y el hamiltoniano es

$$
H=T+V=\frac{p^2}{2(M_1+M_2)}-(M_1-M_2)gy_1-M_2g\ell
$$

Las ecuaciones de Hamilton son

$$
\dot p=-\frac{\partial H}{\partial y_1}=(M_1-M_2)g,\qquad\dot y_1=\frac{\partial H}{\partial p}=\frac p{M_1+M_2}
$$

Al derivar la segunda y usar la primera:

$$
\ddot y_1=\frac{M_1-M_2}{M_1+M_2}\,g,\qquad\ddot y_2=-\frac{M_1-M_2}{M_1+M_2}\,g
$$

Si $M_1\gt M_2$, la masa $M_1$ baja.

{{< /details >}}

## Problema 3

Una partícula de masa $m$ está obligada a moverse sobre la superficie interna de
un cono liso, como se muestra en la figura, donde $\alpha$ es constante. La
partícula está sometida a la fuerza gravitacional. Encuentre las ecuaciones de
movimiento.

{{< img src="cono.png" alt="Cono con vértice en el origen, abierto hacia arriba, de semiángulo α; la partícula está sobre la superficie interna, a una altura z y a una distancia r del eje, con ángulo φ" >}}

{{< details "Solución" >}}

Sea $r$ la distancia de la partícula al eje. La ligadura es $r=z\tan\alpha$, es
decir, $z=r\cot\alpha$. Como $1+\cot^2\alpha=\csc^2\alpha$,

$$
T=\frac12m\left(\dot r^2+r^2\dot\varphi^2+\dot z^2\right)=\frac12m\left(\dot r^2\csc^2\alpha+r^2\dot\varphi^2\right)
$$

$$
L=\frac12m\left(\dot r^2\csc^2\alpha+r^2\dot\varphi^2\right)-mgr\cot\alpha
$$

Los momentos conjugados son

$$
p_r=m\dot r\csc^2\alpha,\qquad p_\varphi=mr^2\dot\varphi
$$

y el hamiltoniano, en función de ellos, es

$$
H=\frac1{2m}\left(p_r^2\operatorname{sen}^2\alpha+\frac{p_\varphi^2}{r^2}\right)+mgr\cot\alpha
$$

Las ecuaciones de Hamilton son

$$
\dot p_r=\frac{p_\varphi^2}{mr^3}-mg\cot\alpha,\qquad\dot p_\varphi=0
$$

$$
\dot r=\frac{p_r}m\operatorname{sen}^2\alpha,\qquad\dot\varphi=\frac{p_\varphi}{mr^2}
$$

De $\dot p_\varphi=0$ sale la conservación del momento angular alrededor del
eje:

$$
mr^2\dot\varphi=C
$$

De $\dot r$ se obtiene $\dot p_r=m\ddot r/\operatorname{sen}^2\alpha$. Al
reemplazar en la primera ecuación:

$$
\ddot r=r\dot\varphi^2\operatorname{sen}^2\alpha-g\operatorname{sen}\alpha\cos\alpha
$$

{{< /details >}}

## Problema 4

Si la hamiltoniana $H=\sum_{\alpha=1}^n p_\alpha\dot q_\alpha-L$ se expresa en
función de las coordenadas $q_\alpha$ y los momentos $p_\alpha$, comprobar las
ecuaciones de Hamilton

$$
\dot p_\alpha=-\frac{\partial H}{\partial q_\alpha},\qquad\dot q_\alpha=\frac{\partial H}{\partial p_\alpha}
$$

independientemente de si $H$ contiene o no al tiempo.

{{< details "Solución" >}}

**a) $H$ no contiene explícitamente a $t$.** Diferenciamos la definición de $H$:

$$
dH=\sum_\alpha\left(p_\alpha\,d\dot q_\alpha+\dot q_\alpha\,dp_\alpha-\frac{\partial L}{\partial q_\alpha}dq_\alpha-\frac{\partial L}{\partial\dot q_\alpha}d\dot q_\alpha\right)
$$

La definición del momento y la ecuación de Lagrange dan

$$
p_\alpha=\frac{\partial L}{\partial\dot q_\alpha},\qquad\dot p_\alpha=\frac{\partial L}{\partial q_\alpha}
$$

Los términos con $d\dot q_\alpha$ se cancelan y queda

$$
dH=\sum_\alpha\dot q_\alpha\,dp_\alpha-\sum_\alpha\dot p_\alpha\,dq_\alpha
$$

Por otro lado, como $H=H(q_\alpha,p_\alpha)$,

$$
dH=\sum_\alpha\frac{\partial H}{\partial q_\alpha}dq_\alpha+\sum_\alpha\frac{\partial H}{\partial p_\alpha}dp_\alpha
$$

Las diferenciales $dq_\alpha$ y $dp_\alpha$ son independientes. Al comparar las
dos expresiones:

$$
\dot q_\alpha=\frac{\partial H}{\partial p_\alpha},\qquad\dot p_\alpha=-\frac{\partial H}{\partial q_\alpha}
$$

**b) $H$ contiene explícitamente a $t$.** Ahora $L=L(q,\dot q,t)$ y aparece un
término más:

$$
dH=\sum_\alpha\dot q_\alpha\,dp_\alpha-\sum_\alpha\dot p_\alpha\,dq_\alpha-\frac{\partial L}{\partial t}dt
$$

Como $H=H(q_\alpha,p_\alpha,t)$,

$$
dH=\sum_\alpha\frac{\partial H}{\partial q_\alpha}dq_\alpha+\sum_\alpha\frac{\partial H}{\partial p_\alpha}dp_\alpha+\frac{\partial H}{\partial t}dt
$$

Al comparar salen las mismas dos ecuaciones y una tercera:

$$
\dot q_\alpha=\frac{\partial H}{\partial p_\alpha},\qquad\dot p_\alpha=-\frac{\partial H}{\partial q_\alpha},\qquad\frac{\partial H}{\partial t}=-\frac{\partial L}{\partial t}
$$

{{< /details >}}
