---
title: "Óptica: primera práctica 2022-I"
layout: "exam"
exam: "Primera práctica calificada"
semester: "2022-I"
author: "moises-humberto-garcia-santivanez"
original: "https://drive.google.com/file/d/1aKCPzLiVwTkPMls-7wgxzvYaUHZi5fQP/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

**Onda viajera.** Para la onda viajera

$$
\psi(x,t) = 5\,e^{-ax^2-bt^2-2\sqrt{ab}\,xt}
$$

determine su dirección de propagación. Las unidades de $x$ y $t$ son metros y
segundos respectivamente. Cuando $a = 25$ y $b = 9$ (con sus respectivas
unidades) grafique la función para $t = 0$. Finalmente calcule la rapidez de la
onda.

{{< details "Solución" >}}

El exponente es un cuadrado perfecto:

$$
\psi(x,t) = 5\,e^{-(\sqrt{a}\,x+\sqrt{b}\,t)^2} = 5\,e^{-a\left(x+\sqrt{b/a}\,t\right)^2}
$$

Es una función de $x + vt$, así que la onda viaja en el sentido $-x$ sin cambiar
de forma. Su rapidez es

$$
v = \sqrt{\frac{b}{a}} = \frac{3}{5} = 0{,}6\ \text{m/s}
$$

En $t = 0$, $\psi(x,0) = 5e^{-25x^2}$, un pulso gaussiano de altura 5 centrado
en el origen. Cae a $5/e$ en $x = \pm0{,}2$ m.

{{< img src="pulso.png" alt="Pulso gaussiano de altura 5 centrado en x igual a cero" >}}

{{< /details >}}

## Problema 2

**Onda electromagnética plana.** Considere una onda electromagnética plana
linealmente polarizada que viaja en la dirección $+X$ en el espacio libre con el
plano $XY$ como su plano de vibración. Considerando una frecuencia de 10 MHz y
una amplitud de $E_0 = 0{,}08$ V/m, para esta onda determine:

a) El periodo y longitud de la onda.

b) $\vec{E}(t)$ y $\vec{B}(t)$.

c) El vector de Poynting.

{{< details "Solución" >}}

a)

$$
T = \frac{1}{\nu} = 10^{-7}\ \text{s}, \qquad \lambda = \frac{c}{\nu} = 30\ \text{m}
$$

b) El campo eléctrico vibra en el plano $XY$ y es perpendicular a $X$, así que
apunta en $\hat{y}$. Con $k = 2\pi/\lambda = 0{,}21$ rad/m y $\omega =
2\pi\times10^7$ rad/s,

$$
\vec{E} = 0{,}08\cos(0{,}21x - 2\pi\times10^7t)\,\hat{y}\ \text{V/m}
$$

La amplitud magnética es $B_0 = E_0/c = 2{,}7\times10^{-10}$ T, y $\vec{E}\times
\vec{B}$ debe apuntar en $+\hat{x}$:

$$
\vec{B} = 2{,}7\times10^{-10}\cos(0{,}21x - 2\pi\times10^7t)\,\hat{z}\ \text{T}
$$

c)

$$
\vec{S} = \frac{\vec{E}\times\vec{B}}{\mu_0} = 1{,}7\times10^{-5}\cos^2(0{,}21x - 2\pi\times10^7t)\,\hat{x}\ \text{W/m}^2
$$

Su promedio, la irradiancia, es $8{,}5\times10^{-6}$ W/m².

{{< /details >}}

## Problema 3

**Espejos esféricos.**

a) Un espejo cóncavo forma una imagen invertida cuatro veces más grande que el
objeto. Encuentre la distancia focal del espejo, suponiendo que la distancia
entre el objeto y la imagen es de $0{,}6$ m.

b) Un espejo convexo forma una imagen virtual de la mitad del tamaño del objeto.
Suponiendo que la distancia entre la imagen y el objeto mide 20 cm, determine el
radio de curvatura del espejo.

{{< details "Solución" >}}

a) La imagen invertida es real, con $s' = 4s$. Objeto e imagen están del mismo
lado: $s' - s = 3s = 0{,}6$ m. Entonces $s = 0{,}2$ m, $s' = 0{,}8$ m y

$$
f = \frac{ss'}{s+s'} = \frac{(0{,}2)(0{,}8)}{1{,}0} = 0{,}16\ \text{m}
$$

b) La imagen virtual está detrás del espejo, a $|s'| = s/2$. La distancia entre
ambos es $s + s/2 = 20$ cm, de donde $s = 13{,}3$ cm y $s' = -6{,}67$ cm:

$$
\frac{1}{f} = \frac{1}{13{,}3} - \frac{1}{6{,}67} \quad\Rightarrow\quad f = -13{,}3\ \text{cm}
$$

El radio de curvatura mide $|R| = 2|f| = 26{,}7$ cm.

{{< /details >}}

## Problema 4

**Cuarto de círculo.** Un material cuyo índice de refracción es $n$ está rodeado
por aire y tiene la forma de un cuarto de círculo de radio $R$. Un rayo de luz
paralelo a la base del material incide sobre este desde la izquierda a una
distancia $L$ por encima de la base y sale del material formando un ángulo
$\theta$. Determine una expresión para $\theta$ en función solo de $n$, $R$ y
$L$.

{{< img src="cuarto-de-circulo.png" alt="Rayo horizontal a la altura L que entra por la cara curva de un cuarto de círculo de radio R y sale por la cara vertical con un ángulo theta" >}}

{{< details "Solución" >}}

La normal en la cara curva es radial. El ángulo de incidencia $\alpha$ y el de
refracción $\beta$ cumplen

$$
\operatorname{sen}\alpha = \frac{L}{R}, \qquad \operatorname{sen}\beta = \frac{L}{nR}
$$

Dentro del material el rayo baja con un ángulo $\alpha - \beta$ respecto a la
horizontal, que es la normal de la cara vertical. Al salir,

$$
\operatorname{sen}\theta = n\operatorname{sen}(\alpha-\beta) = n\left(\operatorname{sen}\alpha\cos\beta - \cos\alpha\operatorname{sen}\beta\right)
$$

$$
\theta = \operatorname{arcsen}\left[\frac{L}{R^2}\left(\sqrt{n^2R^2-L^2} - \sqrt{R^2-L^2}\right)\right]
$$

La expresión vale mientras el corchete no pase de 1. Si pasa, hay reflexión
total en la cara vertical.

{{< /details >}}
