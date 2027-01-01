---
title: "Mecánica Cuántica I: problemas 5, 2022-II"
layout: "exam"
exam: "Problemas 5"
semester: "2022-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1H4pE7OTYfpz115O_d1zaKbYKoMbsR68d/view"
date: 2026-12-31
draft: false
math: true
---

Hoja del 10 de octubre de 2022.

## Problema 1

Un haz de partículas de espín 1/2 en el estado $|{+z}\rangle$ entra a un campo
magnético uniforme $B_0$ en el plano $xz$ a un ángulo $\theta$ respecto al eje
$z$. En un tiempo posterior $T$, las partículas entran a un aparato SG$_y$.
¿Cuál es la probabilidad de que las partículas se encuentren con $m = +\hbar/2$?
Verifique sus resultados para $\theta = 0$ y para $\theta = \pi/2$.

{{< details "Solución" >}}

Sea

$$
\hat n = \sin\theta\,\hat x + \cos\theta\,\hat z
$$

la dirección del campo. Escribimos la evolución como una precesión con
frecuencia $\omega_0$ alrededor de $\hat n$:

$$
\hat U(T) = \exp\left(-i\omega_0T\,\frac{\hat n\cdot\vec\sigma}{2}\right).
$$

El signo de $\omega_0$ depende de la carga y de la convención usada en el
hamiltoniano; aquí queda absorbido en la definición de la frecuencia de
precesión.

El estado inicial tiene vector de Bloch $\vec r(0) = \hat z$. Al rotarlo un
ángulo $\omega_0T$ alrededor de $\hat n$,

$$
\vec r(T) = \hat z\cos\omega_0T +
(\hat n\times\hat z)\sin\omega_0T +
\hat n(\hat n\cdot\hat z)(1-\cos\omega_0T).
$$

Como $\hat n\times\hat z = -\sin\theta\,\hat y$, su componente $y$ es

$$
r_y(T) = -\sin\theta\,\sin\omega_0T.
$$

Para espín 1/2, la probabilidad de salir por el canal $S_y = +\hbar/2$ es

$$
P_+(T) = \frac{1+r_y(T)}{2}
= \frac{1-\sin\theta\,\sin\omega_0T}{2}.
$$

Si el sentido de precesión se define con el signo opuesto, cambia el signo del
segundo término; es la misma física escrita con la convención contraria.

**Verificación.** Para $\theta = 0$ el campo es paralelo al estado inicial y
este solo acumula una fase. Una medición de $S_y$ tiene entonces dos salidas
igualmente probables:

$$
P_+ = \frac12.
$$

Para $\theta = \pi/2$ el campo está en $x$ y el espín rota en el plano $yz$:

$$
P_+(T) = \frac{1-\sin\omega_0T}{2}.
$$

En $T=0$ da $1/2$, porque el estado inicial no es autoestado de $S_y$. Después
de una precesión de un cuarto de vuelta, $\omega_0T=\pi/2$, el espín apunta a
$-y$ y la probabilidad del canal $+y$ se anula.

{{< /details >}}

## Problema 2

Si el hamiltoniano para partículas de espín 3/2 está dado por

$$
\hat H = \omega_0\hat S_x,
$$

y para el tiempo $t=0$ las partículas se encuentran en
$|\alpha(0)\rangle = |3/2,+3/2\rangle$, evaluar la probabilidad de encontrar las
partículas cuando $t = \pi/\omega_0$ y explique sus resultados.

{{< details "Solución" >}}

El enunciado no dice en qué estado final se mide. Calculamos entonces toda la
distribución en la base de $\hat S_z$.

La evolución es

$$
|\alpha(t)\rangle =
\exp\left(-i\omega_0t\,\frac{\hat S_x}{\hbar}\right)|\alpha(0)\rangle.
$$

En $t = \pi/\omega_0$ el exponente representa una rotación de ángulo $\pi$
alrededor del eje $x$. Una rotación de media vuelta invierte la componente $z$
del momento angular. La exponenciación directa de la matriz de espín 3/2 da

$$
|\alpha(\pi/\omega_0)\rangle
= i\left|\frac32,-\frac32\right\rangle.
$$

La fase $i$ no tiene consecuencia observable. Por tanto, en una medición de
$S_z$,

| Resultado de $S_z$ | Probabilidad |
| ------------------ | ------------ |
| $+3\hbar/2$        | $0$          |
| $+\hbar/2$         | $0$          |
| $-\hbar/2$         | $0$          |
| $-3\hbar/2$        | $1$          |

El resultado es determinista porque el tiempo elegido es justo el de una
precesión de media vuelta alrededor de $x$: el estado inicial $m_z=+3/2$ se
convierte, salvo una fase, en $m_z=-3/2$.

{{< /details >}}
