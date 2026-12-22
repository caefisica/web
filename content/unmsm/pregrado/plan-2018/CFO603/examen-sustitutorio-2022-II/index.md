---
title: "Mecánica Cuántica I: examen sustitutorio 2022-II"
layout: "exam"
exam: "Examen sustitutorio"
semester: "2022-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1_jEM9B_u5DIGd9iia7Ijx8gqKBjsZjzz/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Considerar un pozo de potencial 2D dado por

$$
V(x, y) = \begin{cases}
0 & \text{para } y < 0 \\
V_0 > 0 & \text{para } y > 0
\end{cases}
$$

el cual es un potencial escalera 2D.

{{< img src="escalon.png" alt="Plano dividido por una línea horizontal, y = 0. Desde abajo a la izquierda llega el vector k1, que forma el ángulo θ1 con la normal. Desde el punto de llegada salen el vector reflejado k1 prima, hacia abajo a la derecha con ángulo θ1 prima, y el transmitido k2, hacia arriba a la derecha con ángulo θ2." >}}

Un flujo de partículas incide de la forma que se muestra en la figura. Analice
el problema estableciendo las ecuaciones de Schrödinger en los medios donde las
masas efectivas de las partículas son $m_1^\ast$ y $m_2^\ast$, resuélvalas para
determinar las autofunciones de energía. Establezca las condiciones de Dirichlet
y von Neumann. Determinando las corrientes de probabilidad, calcule los
coeficientes de reflexión y transmisión.

{{< details "Solución" >}}

**Ecuaciones.** En cada medio, con la misma energía $E$,

$$
-\frac{\hbar^2}{2m_1^\ast}\nabla^2\psi_1 = E\psi_1 \quad (y < 0),
$$

$$
-\frac{\hbar^2}{2m_2^\ast}\nabla^2\psi_2 + V_0\psi_2 = E\psi_2 \quad (y > 0).
$$

Las soluciones son ondas planas con

$$
k_1 = \frac{\sqrt{2m_1^\ast E}}{\hbar}, \qquad
k_2 = \frac{\sqrt{2m_2^\ast(E - V_0)}}{\hbar}.
$$

El potencial no depende de $x$, así que la componente $k_x$ se conserva. Con los
ángulos medidos desde la normal,

$$
k_1\sin\theta_1 = k_1\sin\theta_1' = k_2\sin\theta_2.
$$

De ahí salen la ley de reflexión, $\theta_1' = \theta_1$, y una ley de
refracción como la de Snell.

**Autofunciones.** Con las componentes normales $q_1 = k_1\cos\theta_1$ y $q_2 =
k_2\cos\theta_2$, y con amplitud incidente 1,

$$
\psi_1 = e^{ik_xx}\left(e^{iq_1y} + r\,e^{-iq_1y}\right), \qquad
\psi_2 = t\,e^{ik_xx}e^{iq_2y}.
$$

**Condiciones en la frontera.** La de Dirichlet es la continuidad de la función
en $y = 0$. La de von Neumann es la continuidad de la derivada normal dividida
entre la masa efectiva, que asegura que la corriente se conserve:

$$
\psi_1 = \psi_2, \qquad
\frac{1}{m_1^\ast}\frac{\partial\psi_1}{\partial y} =
\frac{1}{m_2^\ast}\frac{\partial\psi_2}{\partial y}.
$$

Llamamos $v_1 = \hbar q_1/m_1^\ast$ y $v_2 = \hbar q_2/m_2^\ast$ a las
velocidades normales. Las condiciones quedan

$$
1 + r = t, \qquad v_1(1 - r) = v_2t,
$$

y su solución es

$$
r = \frac{v_1 - v_2}{v_1 + v_2}, \qquad t = \frac{2v_1}{v_1 + v_2}.
$$

**Corrientes.** La componente normal de la corriente es

$$
j_y = \frac{\hbar}{m^\ast}\,\text{Im}\left(\psi^\ast
\frac{\partial\psi}{\partial y}\right).
$$

Para la onda incidente vale $v_1$, para la reflejada $-v_1|r|^2$ y para la
transmitida $v_2|t|^2$, si $q_2$ es real. Los coeficientes son

$$
R = |r|^2 = \left(\frac{v_1 - v_2}{v_1 + v_2}\right)^2, \qquad
T = \frac{v_2}{v_1}|t|^2 = \frac{4v_1v_2}{(v_1 + v_2)^2}.
$$

Se cumple $R + T = 1$. En función de los ángulos,

$$
\frac{v_2}{v_1} =
\frac{m_1^\ast\,k_2\cos\theta_2}{m_2^\ast\,k_1\cos\theta_1}.
$$

**Reflexión total.** La componente normal en el segundo medio cumple

$$
q_2^2 = \frac{2m_2^\ast(E - V_0)}{\hbar^2} -
\frac{2m_1^\ast E}{\hbar^2}\sin^2\theta_1.
$$

Si es negativa, $q_2 = i\kappa$ y la onda decae como $e^{-\kappa y}$. Entonces
$|r| = 1$, de modo que $R = 1$ y $T = 0$. Esto ocurre siempre que $E < V_0$, y
también para $E > V_0$ cuando

$$
\sin^2\theta_1 > \frac{m_2^\ast(E - V_0)}{m_1^\ast E}.
$$

{{< /details >}}

## Problema 2

Encontrar la representación matricial de $\hat{J}_z$, $\hat{J}_x$ y $\hat{J}_y$
en la base de $\hat{S}_y$ usando la identidad

$$
\begin{pmatrix} \langle{+z}|\alpha\rangle \\ \langle{-z}|\alpha\rangle \end{pmatrix}
= \begin{pmatrix}
\langle{+z}|{+y}\rangle & \langle{+z}|{-y}\rangle \\
\langle{-z}|{+y}\rangle & \langle{-z}|{-y}\rangle
\end{pmatrix}
\begin{pmatrix} \langle{+y}|\alpha\rangle \\ \langle{-y}|\alpha\rangle \end{pmatrix}.
$$

Este problema es igual al 3 del
[examen parcial 2022-II](../examen-parcial-2022-ii/), donde está su solución.

## Problema 3

Átomos de arsenio en el estado fundamental son partículas de espín 3/2. Un haz
de átomos de arsenio entra en un equipo Stern-Gerlach orientado en la dirección
$x$, es decir, el campo magnético no homogéneo está orientado en la dirección
$x$. Átomos que salen con autovalor $S_x = +\hbar/2$ entran en un Stern-Gerlach
orientado en la dirección $z$. Determine qué fracción de los átomos que salen
del equipo Stern-Gerlach SG$_z$ salen con los autovalores $S_z = +3\hbar/2$,
$S_z = +\hbar/2$, $S_z = -\hbar/2$ y $S_z = -3\hbar/2$.

Este problema es igual al 4 del
[examen parcial 2022-II](../examen-parcial-2022-ii/), donde está su solución.

## Problema 4

Los elementos de la tabla periódica denominados Tierras Raras como Ce, Pr, Nd,
Pm, Sm, Eu, Gd, Tb, Dy, Ho, Er, Tm, Yb y Lu, tienen como capa electrónica más
externa los orbitales $4f$. Esto significa que su momento angular orbital es
$l = 3$ y su espín $s = 1/2$, resultando un $j = l + s = 7/2$. Determine los
operadores $\hat{\mathbf{J}}^2$, $\hat{J}_z$, $\hat{J}_\pm$, $\hat{J}_x$ y
$\hat{J}_y$ para dichos orbitales en la base $|j, m\rangle$.

Este problema es igual al 5 del
[examen parcial 2022-II](../examen-parcial-2022-ii/), donde está su solución.
