---
title: "Electromagnetismo I: examen parcial 2022-II"
layout: "exam"
exam: "Examen parcial"
semester: "2022-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1O2H3q8piQyr8CGkX8Trz22tjTUQjiElP/view"
date: 2026-12-22
draft: false
math: true
---

Tiempo de duración: 3 horas.

## Problema 1

Una superficie esférica de radio $a$, a la que le falta un casquete como se
indica en la figura, tiene una distribución superficial de carga $\sigma$.

{{< svg src="esfera-sin-casquete.typ" alt="Esfera de radio a con densidad de carga σ a la que le falta el casquete superior, de semiángulo θ medido desde el eje z" >}}

1. Halle el campo eléctrico en los puntos sobre el eje $z$. (2 puntos)
2. Halle el potencial eléctrico en los puntos del eje $z$. (1 punto)
3. Particularice para $\theta = 0^\circ$ y comente el resultado. (1 punto)

{{< details "Solución" >}}

El enunciado original llama $R$ al radio y la figura lo llama $a$. Aquí usamos
$a$. Llamamos $\theta'$ al ángulo de cada anillo de carga, que va de $\theta$ a
$\pi$, y suponemos $\sigma$ uniforme.

**2.** El anillo en $\theta'$ tiene carga $2\pi a^2 \sigma \sin\theta'\,
d\theta'$ y está a la distancia $\sqrt{z^2 + a^2 - 2az\cos\theta'}$ del punto
$z$:

$$
V(z) = \frac{\sigma a^2}{2\varepsilon_0} \int_{\theta}^{\pi}
\frac{\sin\theta'\, d\theta'}{\sqrt{z^2 + a^2 - 2az\cos\theta'}} =
\frac{\sigma a}{2\varepsilon_0 z}
\left[ |z + a| - \sqrt{z^2 + a^2 - 2az\cos\theta} \right]
$$

**1.** Por simetría el campo solo tiene componente $z$. Con $E_z = -dV/dz$,

$$
E_z(z) = \frac{\sigma a^2}{2\varepsilon_0 z^2} \left[
\operatorname{sgn}(z + a) -
\frac{a - z\cos\theta}{\sqrt{z^2 + a^2 - 2az\cos\theta}} \right]
$$

La función $\operatorname{sgn}(z + a)$ vale $1$ para $z > -a$ y $-1$ para $z <
-a$. En el centro el límite es

$$
E_z(0) = \frac{\sigma}{4\varepsilon_0} \sin^2\theta
$$

Si $\sigma > 0$, el campo en el centro apunta hacia el hueco.

**3.** Con $\theta = 0^\circ$ no falta ningún casquete y la raíz es $|z - a|$.
Para $|z| < a$,

$$
V = \frac{\sigma a}{\varepsilon_0}, \qquad E_z = 0
$$

Para $|z| > a$,

$$
V = \frac{\sigma a^2}{\varepsilon_0 |z|}, \qquad
E_z = \frac{\sigma a^2}{\varepsilon_0 z^2} \operatorname{sgn}(z)
$$

Es el resultado de una esfera completa con carga $Q = 4\pi a^2 \sigma$. Dentro
el campo es cero y el potencial es constante. Fuera la esfera actúa como una
carga puntual $Q$ en el centro.

{{< /details >}}

## Problema 2

La densidad volumétrica de carga de una distribución localizada de carga es

$$
\rho(r, \theta) = \frac{1}{64\pi}\, r^2 e^{-r} \sin^2\theta
$$

1. Haga una expansión multipolar del potencial debido a esta distribución de
   carga. (2 puntos)
2. Use los polinomios de Legendre para expresar el potencial a grandes
   distancias. (1 punto)
3. Demostrar que cerca del origen $\phi(\vec{r}) = \dfrac{1}{4} -
   \dfrac{r^2}{120} P_2(\cos\theta)$. (1 punto)

{{< details "Solución" >}}

El resultado que pide la parte 3 está en unidades gaussianas, así que usamos
$\phi = \int \rho\, dV'/|\vec{r} - \vec{r}\,'|$. En el SI hay que multiplicar
por $1/(4\pi\varepsilon_0)$.

**1.** Escribimos la densidad con polinomios de Legendre. Como $\sin^2\theta =
\frac{2}{3}(P_0 - P_2)$,

$$
\rho(r, \theta) = \frac{1}{96\pi}\, r^2 e^{-r}
\left[ P_0(\cos\theta) - P_2(\cos\theta) \right]
$$

Solo hay términos con $l = 0$ y $l = 2$. La carga total es

$$
q = 4\pi \int_0^{\infty} \frac{1}{96\pi}\, r^4 e^{-r}\, dr = \frac{4!}{24} = 1
$$

El dipolo es cero. La componente $zz$ del cuadrupolo es

$$
Q_{zz} = \int \rho\, (3z^2 - r^2)\, dV = 2\int \rho\, r^2 P_2\, dV =
-2 \cdot \frac{4\pi}{5} \cdot \frac{1}{96\pi} \int_0^{\infty} r^6 e^{-r}\, dr =
-12
$$

La traza es cero y hay simetría alrededor de $z$, así que $Q_{xx} = Q_{yy} = 6$.
Las componentes fuera de la diagonal son cero. No hay momentos de orden mayor.

**2.** A grandes distancias

$$
\phi(r, \theta) = \frac{q}{r} + \frac{Q_{zz}}{2r^3} P_2(\cos\theta) =
\frac{1}{r} - \frac{6}{r^3} P_2(\cos\theta)
$$

Lo que falta decae como $e^{-r}$, porque la densidad se extiende hasta el
infinito pero cae exponencialmente.

**3.** En un punto cualquiera cada término $\rho_l(r) P_l$ de la densidad aporta

$$
\phi_l(r) = \frac{4\pi}{2l + 1} \left[
\frac{1}{r^{l+1}} \int_0^r \rho_l(r')\, r'^{\,l+2}\, dr' +
r^l \int_r^{\infty} \rho_l(r')\, r'^{\,1-l}\, dr' \right]
$$

Cerca del origen la primera integral es de orden $r^4$. En la segunda podemos
poner el límite inferior en cero, con un error del mismo orden. Para $l = 0$,

$$
\phi_0 \approx \frac{4\pi}{96\pi} \int_0^{\infty} r'^3 e^{-r'}\, dr' =
\frac{3!}{24} = \frac{1}{4}
$$

Para $l = 2$,

$$
\phi_2 \approx -\frac{4\pi}{5} \cdot \frac{r^2}{96\pi}
\int_0^{\infty} r' e^{-r'}\, dr' = -\frac{r^2}{120}
$$

Al sumar los dos términos se obtiene lo pedido, salvo correcciones de orden
$r^4$:

$$
\phi(\vec{r}) = \frac{1}{4} - \frac{r^2}{120} P_2(\cos\theta)
$$

{{< /details >}}

## Problema 3

Una esfera de radio $b$ y constante dieléctrica $\varepsilon$ se coloca tal que
su centro está en el origen del sistema de coordenadas. Un potencial
electrostático externo es aplicado a la esfera, el cual está dado por
$\phi_{ap} = A r^2 P_2(\cos\theta)$, donde $A$ es una constante y $r$ un radio
genérico.

1. ¿Cuál es el campo eléctrico aplicado? (1 punto)
2. Usando la solución de la ecuación de Laplace en coordenadas esféricas para el
   caso de simetría azimutal, escriba la forma general del potencial para puntos
   dentro y fuera de la esfera. (1 punto)
3. Aplicando las condiciones de contorno apropiadas, derivar la forma del
   potencial en todas partes. (1 punto)
4. Para regiones fuera de la esfera, calcular las nueve componentes del tensor
   momento cuadrupolar. (1 punto)

{{< details "Solución" >}}

Tomamos $\varepsilon$ como la permitividad de la esfera y $\varepsilon_0$ como
la del exterior.

**1.** Como $r^2 P_2(\cos\theta) = z^2 - \frac{1}{2}(x^2 + y^2)$,

$$
\vec{E}_{ap} = -\nabla\phi_{ap} = A\, (x\,\hat{x} + y\,\hat{y} - 2z\,\hat{z})
$$

En coordenadas esféricas

$$
\vec{E}_{ap} = -2Ar P_2(\cos\theta)\, \hat{r} +
3Ar \sin\theta\cos\theta\, \hat{\theta}
$$

**2.** Dentro el potencial es finito en el origen. Fuera debe tender al
potencial aplicado cuando $r \to \infty$:

$$
\phi_{in} = \sum_{l} C_l r^l P_l(\cos\theta), \qquad
\phi_{out} = A r^2 P_2(\cos\theta) + \sum_{l} \frac{B_l}{r^{l+1}} P_l(\cos\theta)
$$

**3.** En $r = b$ son continuos $\phi$ y la componente normal $\varepsilon\,
\partial\phi/\partial r$. El potencial aplicado solo contiene $P_2$ y la esfera
no tiene carga libre, así que solo queda $l = 2$:

$$
\begin{aligned}
C_2 b^2 &= A b^2 + \frac{B_2}{b^3} \\
2\varepsilon C_2 b &= \varepsilon_0 \left( 2Ab - \frac{3B_2}{b^4} \right)
\end{aligned}
$$

La solución es

$$
C_2 = \frac{5\varepsilon_0}{2\varepsilon + 3\varepsilon_0} A, \qquad
B_2 = -\frac{2(\varepsilon - \varepsilon_0)}{2\varepsilon + 3\varepsilon_0} A b^5
$$

Los potenciales son

$$
\begin{aligned}
\phi_{in} &= \frac{5\varepsilon_0}{2\varepsilon + 3\varepsilon_0}
A r^2 P_2(\cos\theta) \\
\phi_{out} &= A \left[ r^2 -
\frac{2(\varepsilon - \varepsilon_0)}{2\varepsilon + 3\varepsilon_0}
\frac{b^5}{r^3} \right] P_2(\cos\theta)
\end{aligned}
$$

Si $\varepsilon = \varepsilon_0$, los dos se reducen al potencial aplicado.

**4.** El potencial de un cuadrupolo con simetría alrededor de $z$ es

$$
\phi = \frac{1}{4\pi\varepsilon_0} \frac{Q_{zz}}{2r^3} P_2(\cos\theta)
$$

Lo comparamos con el término $B_2/r^3$:

$$
Q_{zz} = 8\pi\varepsilon_0 B_2 = -16\pi\varepsilon_0\,
\frac{\varepsilon - \varepsilon_0}{2\varepsilon + 3\varepsilon_0}\, A b^5
$$

La traza del tensor es cero y los ejes $x$ e $y$ son equivalentes:

$$
Q_{xx} = Q_{yy} = -\frac{Q_{zz}}{2} = 8\pi\varepsilon_0\,
\frac{\varepsilon - \varepsilon_0}{2\varepsilon + 3\varepsilon_0}\, A b^5
$$

Las otras seis componentes, $Q_{xy}$, $Q_{yx}$, $Q_{xz}$, $Q_{zx}$, $Q_{yz}$ y
$Q_{zy}$, son cero.

{{< /details >}}

## Problema 4

Un cascarón cilíndrico infinito de radio $a$ es dividido longitudinalmente en
dos mitades que se fijan a potenciales $+\phi_0$ y $-\phi_0$.

{{< svg src="mitades.typ" alt="Sección del cilindro: la mitad superior, con y positivo, está a potencial +Φ0 y la inferior a −Φ0" >}}

1. Calcule la distribución de potencial para puntos dentro del cilindro. (2
   puntos)
2. Calcule la distribución de potencial para puntos fuera del cilindro. (1
   punto)
3. Halle el campo eléctrico en el centro del sistema. (1 punto)

{{< details "Solución" >}}

Medimos $\theta$ desde el eje $x$. El potencial en la superficie es una onda
cuadrada:

$$
\phi(a, \theta) =
\frac{4\phi_0}{\pi} \sum_{n\ \text{impar}} \frac{\sin n\theta}{n}
$$

**1.** Dentro solo sirven las soluciones de Laplace finitas en el origen, que
van como $r^n \sin n\theta$:

$$
\phi(r, \theta) = \frac{4\phi_0}{\pi} \sum_{n\ \text{impar}}
\frac{1}{n} \left( \frac{r}{a} \right)^n \sin n\theta =
\frac{2\phi_0}{\pi} \arctan\frac{2ar\sin\theta}{a^2 - r^2}, \qquad r < a
$$

**2.** Fuera el potencial queda acotado con $r^{-n} \sin n\theta$:

$$
\phi(r, \theta) = \frac{4\phi_0}{\pi} \sum_{n\ \text{impar}}
\frac{1}{n} \left( \frac{a}{r} \right)^n \sin n\theta =
\frac{2\phi_0}{\pi} \arctan\frac{2ar\sin\theta}{r^2 - a^2}, \qquad r > a
$$

**3.** Cerca del centro domina el término $n = 1$, que es $\phi \approx 4\phi_0
y/(\pi a)$. El campo es

$$
\vec{E}(0) = -\frac{4\phi_0}{\pi a}\, \hat{y}
$$

Apunta de la mitad positiva a la negativa.

{{< /details >}}

## Problema 5

Una esfera conductora de radio $a$ tiene cerca de ella dos cargas puntuales $Q$
y $-Q$ situadas sobre un diámetro extendido a una distancia $D$ de su centro, a
la derecha e izquierda, respectivamente ($D > a$). Encontrar la magnitud y la
posición de las cargas imagen dentro de la esfera. Aproxime luego $D$ y $Q$ a
infinito de tal manera que $Q/D^2$ permanezca constante. Encuentre el campo en
la vecindad de la esfera debido a las cargas $Q$, $-Q$ y sus imágenes. (4
puntos)

{{< details "Solución" >}}

Ponemos el origen en el centro de la esfera y las cargas sobre el eje $x$: $Q$
en $x = D$ y $-Q$ en $x = -D$.

**Cargas imagen.** Una carga $q$ a la distancia $D$ del centro tiene como imagen
una carga $-qa/D$ a la distancia $a^2/D$, sobre la misma recta. Las imágenes son

- $-\dfrac{Qa}{D}$ en $x = \dfrac{a^2}{D}$,
- $\dfrac{Qa}{D}$ en $x = -\dfrac{a^2}{D}$.

Las dos imágenes suman cero. La esfera queda a potencial cero y con carga neta
cero, de modo que la solución vale tanto si está conectada a tierra como si está
aislada y neutra.

**Límite.** Cuando $D \to \infty$ con $Q/D^2$ constante, las cargas lejanas
producen un campo uniforme cerca de la esfera. Las dos empujan en el sentido
$-x$:

$$
\vec{E}_{\infty} = -E_0\, \hat{x}, \qquad
E_0 = 2 \cdot \frac{1}{4\pi\varepsilon_0} \frac{Q}{D^2} =
\frac{Q}{2\pi\varepsilon_0 D^2}
$$

Las imágenes se acercan al centro y forman un dipolo puntual:

$$
\vec{p} = -\frac{Qa}{D} \cdot \frac{2a^2}{D}\, \hat{x} =
-\frac{2Qa^3}{D^2}\, \hat{x} = 4\pi\varepsilon_0 a^3\, \vec{E}_{\infty}
$$

**Campo.** Con $\theta$ medido desde el eje $x$, el potencial es la suma del
campo uniforme y el dipolo:

$$
V(r, \theta) = E_0 \left( r - \frac{a^3}{r^2} \right) \cos\theta
$$

De $\vec{E} = -\nabla V$ resulta

$$
\begin{aligned}
E_r &= -\frac{Q}{2\pi\varepsilon_0 D^2}
\left( 1 + \frac{2a^3}{r^3} \right) \cos\theta \\
E_\theta &= \frac{Q}{2\pi\varepsilon_0 D^2}
\left( 1 - \frac{a^3}{r^3} \right) \sin\theta
\end{aligned}
$$

En la superficie $E_\theta = 0$, como debe ser en un conductor. Es el problema
de una esfera conductora en un campo eléctrico uniforme.

{{< /details >}}
