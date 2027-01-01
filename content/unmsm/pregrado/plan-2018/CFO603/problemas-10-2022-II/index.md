---
title: "Mecánica Cuántica I: problemas 10, 2022-II"
layout: "exam"
exam: "Problemas 10"
semester: "2022-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1rv_gXxZJDXL5czjJpG9Jx_Q2EtpCxUgg/view"
date: 2026-12-31
draft: false
math: true
---

Hoja del 25 de noviembre de 2022.

## Problema 1

Considerar un pozo de potencial 2D dado por

$$
V(x, y) = \begin{cases}
0 & \text{para } y < 0 \\
V_0 > 0 & \text{para } y > 0
\end{cases}
$$

el cual es un potencial escalera 2D.

{{< svg src="escalon.typ" alt="Plano dividido por una línea horizontal, y = 0. Desde abajo a la izquierda llega el vector k1, que forma el ángulo θ1 con la normal. Desde el punto de llegada salen el vector reflejado k1 prima, hacia abajo a la derecha con ángulo θ1 prima, y el transmitido k2, hacia arriba a la derecha con ángulo θ2." >}}

a) Examine el scattering de ondas planas para tal escalera y considere la
solución de la forma

$$
\phi(\vec r,t) = \begin{cases}
I e^{i(\vec k_1\cdot\vec r-\omega t)} +
R e^{i(\vec k'_1\cdot\vec r-\omega t)} & \text{para }y<0 \\
T e^{i(\vec k_2\cdot\vec r-\omega t)} & \text{para }y>0
\end{cases}
$$

donde los vectores de onda $\vec k_1$, $\vec k'_1$ y $\vec k_2$ están definidos
en la figura. Empalme las autofunciones de energía a lo largo de la frontera
$y=0$ para encontrar la relación entre $\theta_1$, $\theta'_1$ y $\theta_2$, y
compárela con la ley de Snell de la refracción.

b) Empalme las derivadas de las autofunciones de energía en la frontera —la
condición de von Neumann— considerando masas efectivas diferentes en cada lado
de la escalera para determinar $|R/I|^2$ y $|T/I|^2$. Discuta el límite de
incidencia normal, $\theta_1=0$.

c) Para un ángulo de incidencia $\theta_1$, ¿cuál es el mínimo de la energía
incidente debajo del cual todas las partículas incidentes serán reflejadas?

d) Analice el flujo de la corriente de probabilidad. Discuta si el caso
analizado en una dimensión puede generalizarse a dos dimensiones.

{{< details "Solución" >}}

Es el mismo problema que el primero del
[examen sustitutorio 2022-II](../examen-sustitutorio-2022-ii/). Allí están las
dos ecuaciones de Schrödinger con masas efectivas, las condiciones de Dirichlet
y von Neumann, la ley de tipo Snell, los coeficientes

$$
R = \left(\frac{v_1-v_2}{v_1+v_2}\right)^2,
\qquad
T = \frac{4v_1v_2}{(v_1+v_2)^2},
$$

la condición de reflexión total y la conservación de la corriente de
probabilidad.

{{< /details >}}
