---
title: "Dispersión en ondas parciales"
description:
  "La expansión en ondas parciales de la amplitud de dispersión: la matriz S,
  los corrimientos de fase y la sección eficaz total, con la esfera dura como
  ejemplo."
lead:
  "La expansión en ondas parciales de la amplitud de dispersión: la matriz S,
  los corrimientos de fase y la sección eficaz total, con la esfera dura como
  ejemplo."
date: 2026-12-31T14:00:00-05:00
draft: false
weight: 30
contributors: ["andrea-palacios"]
types: ["física"]
---

Un experimento de dispersión envía un haz de partículas contra un blanco y
cuenta cuántas salen en cada dirección. Lejos del blanco, la función de onda de
una partícula que entra con momento $\hbar k$ en la dirección $z$ es la suma de
la onda plana incidente y una onda esférica saliente:

$$
\langle\mathbf r|\psi^{(+)}\rangle\longrightarrow\frac{1}{(2\pi)^{3/2}}\left[e^{ikz}+f(\theta)\,\frac{e^{ikr}}{r}\right],
\qquad r\rightarrow\infty. \tag{1}
$$

La amplitud de dispersión $f(\theta)$ contiene todo lo que el experimento mide:
la sección eficaz diferencial es

$$
\frac{\mathrm d\sigma}{\mathrm d\Omega}=|f(\theta)|^2. \tag{2}
$$

Para un potencial central no hay dependencia en el ángulo azimutal, y conviene
descomponer todo en momentos angulares definidos. Esa descomposición es la
expansión en ondas parciales.

## La onda plana en ondas esféricas

Una onda plana en la dirección $z$ se expande en funciones de Bessel esféricas:

$$
e^{ikz}=e^{ikr\cos\theta}=\sum_l\sqrt{4\pi(2l+1)}\,i^l j_l(kr)\,Y_{l,0}(\theta). \tag{3}
$$

Como $Y_{l,0}=\sqrt{(2l+1)/4\pi}\,P_l(\cos\theta)$, la expansión queda

$$
e^{ikz}=\sum_l(2l+1)i^lj_l(kr)P_l(\cos\theta). \tag{4}
$$

A grandes distancias la función de Bessel esférica oscila como un seno
amortiguado:

$$
j_l(kr)\longrightarrow\frac{\operatorname{sen}(kr-l\pi/2)}{kr}
=-\frac{1}{2ikr}\left[e^{-i(kr-l\pi/2)}-e^{i(kr-l\pi/2)}\right]. \tag{5}
$$

Con $i^l=e^{il\pi/2}$, cada término de la onda plana lejana se separa en una
onda esférica entrante y una saliente:

$$
e^{ikz}\longrightarrow-\sum_l(2l+1)\frac{1}{2ikr}\left[e^{-i(kr-l\pi)}-e^{ikr}\right]P_l(\cos\theta). \tag{6}
$$

## La matriz S y el corrimiento de fase

Sustituye la expansión de la amplitud,

$$
f(\theta)=\sum_l(2l+1)f_l(k)P_l(\cos\theta), \tag{7}
$$

y la de la onda plana (6) en la forma asintótica (1). Agrupando el factor común
$(2l+1)P_l(\cos\theta)/(2ik)$:

$$
\langle\mathbf r|\psi^{(+)}\rangle\longrightarrow\frac{1}{(2\pi)^{3/2}}\sum_l(2l+1)\frac{P_l(\cos\theta)}{2ik}
\left[\bigl(1+2ikf_l(k)\bigr)\frac{e^{ikr}}{r}-\frac{e^{-i(kr-l\pi)}}{r}\right]. \tag{8}
$$

En cada momento angular $l$ hay dos ondas esféricas: una que entra hacia el
blanco y una que sale de él. La dispersión elástica no crea ni destruye
partículas, así que las dos ondas solo pueden diferir en una fase. El
coeficiente que relaciona la onda saliente con la entrante es la matriz $S$ de
ese canal:

$$
S_l(k)=1+2ikf_l(k),\qquad |S_l(k)|=1. \tag{9}
$$

La condición de módulo uno permite escribirla con un número real, el
**corrimiento de fase** $\delta_l$:

$$
S_l(k)=e^{2i\delta_l}. \tag{10}
$$

Al igualar (9) y (10) se obtiene la primera forma de la amplitud parcial:

$$
f_l(k)=\frac{e^{2i\delta_l}-1}{2ik}. \tag{11}
$$

Factoriza $e^{i\delta_l}$ en el numerador:

$$
f_l(k)=e^{i\delta_l}\frac{e^{i\delta_l}-e^{-i\delta_l}}{2ik}
=\frac{e^{i\delta_l}\operatorname{sen}\delta_l}{k}. \tag{12}
$$

Y divide numerador y denominador entre $e^{i\delta_l}-e^{-i\delta_l}$, usando
$\cos\delta_l=\frac12(e^{i\delta_l}+e^{-i\delta_l})$ y
$\operatorname{sen}\delta_l=\frac{1}{2i}(e^{i\delta_l}-e^{-i\delta_l})$:

$$
f_l(k)=\frac{1}{ik}\,\frac{1}{\dfrac{e^{i\delta_l}+e^{-i\delta_l}}{e^{i\delta_l}-e^{-i\delta_l}}-1}
=\frac{1}{ik}\,\frac{1}{\dfrac{\cot\delta_l}{i}-1}
=\frac{1}{k\cot\delta_l-ik}. \tag{13}
$$

Las tres formas de la amplitud parcial son entonces

$$
\boxed{f_l(k)=\frac{e^{2i\delta_l}-1}{2ik}
=\frac{e^{i\delta_l}\operatorname{sen}\delta_l}{k}
=\frac{1}{k\cot\delta_l-ik}.} \tag{14}
$$

## La sección eficaz total

La sección eficaz total integra la diferencial sobre todas las direcciones:

$$
\sigma=\int|f(\theta)|^2\mathrm d\Omega
=\sum_{l,l'}(2l+1)(2l'+1)f_lf_{l'}^*\int P_lP_{l'}\mathrm d\Omega. \tag{15}
$$

La ortogonalidad de los polinomios de Legendre,

$$
\int P_l(\cos\theta)P_{l'}(\cos\theta)\mathrm d\Omega=\frac{4\pi}{2l+1}\delta_{ll'}, \tag{16}
$$

elimina la suma doble y deja

$$
\sigma=4\pi\sum_l(2l+1)|f_l|^2. \tag{17}
$$

De la forma (12), $|f_l|^2=\operatorname{sen}^2\delta_l/k^2$, de modo que

$$
\boxed{\sigma=\frac{4\pi}{k^2}\sum_l(2l+1)\operatorname{sen}^2\delta_l.} \tag{18}
$$

Cada momento angular aporta como mucho $4\pi(2l+1)/k^2$: es la **cota de
unitariedad** del canal, el máximo que la conservación de la probabilidad
permite dispersar en ese momento angular.

La forma (14) también muestra que $\operatorname{Im}f_l=k|f_l|^2$: la parte
imaginaria de la amplitud hacia adelante reproduce la sección eficaz total.
Sumando sobre $l$,

$$
\sigma=\frac{4\pi}{k}\operatorname{Im}f(0), \tag{19}
$$

que es el **teorema óptico**: la dispersión total se paga con la interferencia
entre la onda incidente y la dispersada en la dirección del haz.

## Ejemplo: la esfera dura

Una esfera impenetrable de radio $R$ es el potencial

$$
V(r)=\begin{cases}+\infty, & r<R,\\ 0, & r>R.\end{cases}
$$

Afuera, la función de onda radial de momento angular $l$ es combinación de las
funciones de Bessel y de Neumann esféricas, $j_l$ y $n_l$; la condición
$\psi(R)=0$ fija la mezcla y de ella el corrimiento de fase:

$$
\tan\delta_l=\frac{j_l(kR)}{n_l(kR)}. \tag{20}
$$

A bajas energías, $kR\ll1$, solo importa la onda $s$: para argumentos pequeños
$j_0(x)=\operatorname{sen}x/x\approx1$ y $n_0(x)=-\cos x/x\approx-1/x$, de modo
que $\tan\delta_0\approx-x$ y

$$
\delta_0\approx-kR,\qquad
\sigma\approx\frac{4\pi}{k^2}\operatorname{sen}^2(kR)\approx4\pi R^2. \tag{21}
$$

La sección eficaz de baja energía es **cuatro veces** la sección geométrica $\pi
R^2$: la onda no ve un disco, ve un obstáculo que la distorsiona en todas las
direcciones, y el límite clásico de billar solo se recupera a energías altas,
cuando muchos canales $l$ contribuyen.

## Qué queda por fuera

La expansión en ondas parciales es exacta para potenciales centrales, pero la
suma sobre $l$ solo es práctica cuando el potencial tiene alcance finito:
partículas de momento $\hbar k$ con momento angular $\hbar l$ pasan a distancia
$l/k$, y los canales con $l\gtrsim kR$ no alcanzan el blanco. Para potenciales
de largo alcance, como el de Coulomb, la serie converge mal y se usan métodos
propios. La aproximación de Born, útil a altas energías, es materia de otra
nota.

## Problemas de práctica

Los exámenes del curso aplican estas ideas:

- [Examen final
  2015-II]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-final-2015-II" >}}):
  problemas 4, 5 y 6.
- [Examen final
  2023-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-final-2023-I" >}}):
  problema 1.
