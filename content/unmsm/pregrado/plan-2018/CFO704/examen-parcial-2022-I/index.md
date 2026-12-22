---
title: "Física Estadística: examen parcial 2022-I"
layout: "exam"
exam: "Examen parcial"
semester: "2022-I"
author: "jaime-francisco-vento-flores"
original: "https://drive.google.com/file/d/1hhDuhXGLzaPk1xck0WRK4kEkomXpTUGD/view"
date: 2026-12-22
draft: false
math: true
---

Primer examen, 5 de julio de 2022.

## Problema 1

Sean las cantidades

$$
K_1 = \frac{S^2}{V} + \frac{S^5}{V N^3} + \frac{S^7}{V N^5}, \qquad
K_2 = \frac{S^5}{V^3}, \qquad K_3 = \frac{S^4}{V^4}
$$

1. ¿Cuáles son extensivas y cuáles intensivas?
2. ¿Son extensivas o intensivas $\partial K_i/\partial S$ y $\partial^2
   K_i/\partial S^2$, para $i = 1, 2, 3$?

{{< details "Solución" >}}

Multiplicamos $S$, $V$ y $N$ por un mismo factor $\lambda$. Una cantidad es
extensiva si queda multiplicada por $\lambda$ (grado 1) e intensiva si no cambia
(grado 0). Con cualquier otro grado no es ni una ni otra.

**1.** Los tres términos de $K_1$ tienen grado $2-1 = 1$, $5-4 = 1$ y $7-6 = 1$.
Entonces $K_1$ es extensiva. $K_2$ tiene grado $5-3 = 2$: no es extensiva ni
intensiva. $K_3$ tiene grado $4-4 = 0$: es intensiva.

**2.** Cada derivada respecto a $S$ baja el grado en 1.

| Cantidad | Grado | Primera derivada | Segunda derivada |
| -------- | ----- | ---------------- | ---------------- |
| $K_1$    | 1     | 0, intensiva     | −1, ninguna      |
| $K_2$    | 2     | 1, extensiva     | 0, intensiva     |
| $K_3$    | 0     | −1, ninguna      | −2, ninguna      |

{{< /details >}}

## Problema 2

Encuentre las tres ecuaciones de estado en la representación de la entropía
($1/T$, $p/T$ y $\mu/T$) para un sistema con la ecuación fundamental

$$
U = \left(\frac{v_0^{1/2}\,\theta}{R^{3/2}}\right) \frac{S^{5/2}}{N V^{1/2}}
$$

{{< details "Solución" >}}

Llamamos $C = v_0^{1/2}\theta/R^{3/2}$ y despejamos la entropía:

$$
S = C^{-2/5}\, U^{2/5}\, V^{1/5}\, N^{2/5}
$$

El grado total es $2/5 + 1/5 + 2/5 = 1$, como corresponde a una entropía
extensiva. De $dS = \frac{1}{T}dU + \frac{p}{T}dV - \frac{\mu}{T}dN$ se obtiene

$$
\frac{1}{T} = \left(\frac{\partial S}{\partial U}\right)_{V,N}
= \frac{2}{5}\, C^{-2/5}\, U^{-3/5}\, V^{1/5}\, N^{2/5}
$$

$$
\frac{p}{T} = \left(\frac{\partial S}{\partial V}\right)_{U,N}
= \frac{1}{5}\, C^{-2/5}\, U^{2/5}\, V^{-4/5}\, N^{2/5}
$$

$$
\frac{\mu}{T} = -\left(\frac{\partial S}{\partial N}\right)_{U,V}
= -\frac{2}{5}\, C^{-2/5}\, U^{2/5}\, V^{1/5}\, N^{-3/5}
$$

Las tres son intensivas (grado 0). Además, al dividir la segunda entre la
primera queda $pV = U/2$.

{{< /details >}}

## Problema 3

Un sistema tiene $N$ iones magnéticos localizados. Su hamiltoniano es

$$
H = D \sum_{i=1}^{N} S_i^2, \qquad S_i = -1,\ 0,\ 1
$$

Muestre que el número de microestados con energía $E$ es

$$
\Omega(E,N) = \binom{N}{N_0}\, 2^{N-N_0}
= \frac{N!}{N_0!\,(N-N_0)!}\, 2^{N-N_0}
$$

donde $N_0$ es el número de espines con $S_i = 0$.

{{< details "Solución" >}}

Un ion con $S_i = 0$ aporta energía cero. Uno con $S_i = \pm 1$ aporta $D$. Si
hay $N_0$ iones con $S_i = 0$, la energía es

$$
E = D\,(N - N_0) \quad\Rightarrow\quad N_0 = N - \frac{E}{D}
$$

Así, fijar $E$ es lo mismo que fijar $N_0$. Contamos en dos pasos:

- Los iones están localizados, así que se distinguen por su posición. Hay
  $\binom{N}{N_0}$ maneras de elegir cuáles tienen $S_i = 0$.
- Cada uno de los otros $N - N_0$ iones puede tener $S_i = 1$ o $S_i = -1$. Eso
  da $2^{N-N_0}$ posibilidades.

El producto de ambos es el resultado pedido. Como comprobación, la suma sobre
todas las energías cuenta todos los estados:

$$
\sum_{N_0=0}^{N} \binom{N}{N_0}\, 2^{N-N_0} = (1+2)^N = 3^N
$$

{{< /details >}}

## Problema 4

Un sistema tiene $N$ partículas clásicas independientes en un volumen $V$, con
hamiltoniano

$$
H = \sum_{i=1}^{N} \frac{\vec{p}_i^{\,2}}{2m}
$$

Calcule el volumen del espacio de fases $\Omega(E,V)$. ¿Qué unidades tiene?

{{< details "Solución" >}}

Contamos los puntos del espacio de fases con $H \le E$:

$$
\Omega(E,V) = \int d^{3N}r \int_{\sum p_i^2 \le 2mE} d^{3N}p
$$

Las posiciones dan $V^N$. Los momentos llenan una esfera de radio $\sqrt{2mE}$
en $3N$ dimensiones. El volumen de una esfera de radio $R$ en $n$ dimensiones es
$\pi^{n/2}R^n/\Gamma(n/2+1)$. Entonces

$$
\Omega(E,V) = V^N\, \frac{(2\pi m E)^{3N/2}}{\Gamma\left(\frac{3N}{2}+1\right)}
$$

Cada par posición por momento tiene unidades de acción, así que $\Omega$ tiene
unidades de $(\text{J}\cdot\text{s})^{3N}$. Para contar microestados se divide
entre $h^{3N}$, y también entre $N!$ si las partículas son idénticas.

{{< /details >}}

## Problema 5

Un sistema tiene $N$ osciladores armónicos independientes en una dimensión, con
hamiltoniano

$$
H = \sum_{i=1}^{N} \left[\frac{p_i^2}{2m} + \frac{1}{2} m\omega^2 r_i^2\right]
$$

Calcule el volumen del espacio de fases $\Omega(E,V)$. ¿Qué unidades tiene?

{{< details "Solución" >}}

Cambiamos a variables con las mismas unidades: $x_i = p_i/\sqrt{2m}$ e $y_i =
r_i\,\omega\sqrt{m/2}$. La condición $H \le E$ es ahora $\sum (x_i^2 + y_i^2)
\le E$, una esfera de radio $\sqrt{E}$ en $2N$ dimensiones. El jacobiano de cada
oscilador es

$$
dp_i\,dr_i = \sqrt{2m}\,\frac{1}{\omega}\sqrt{\frac{2}{m}}\; dx_i\,dy_i
= \frac{2}{\omega}\, dx_i\,dy_i
$$

El volumen de la esfera es $\pi^N E^N/N!$. Por tanto

$$
\Omega(E) = \left(\frac{2}{\omega}\right)^N \frac{\pi^N E^N}{N!}
= \frac{1}{N!}\left(\frac{2\pi E}{\omega}\right)^N
$$

Sus unidades son $(\text{J}\cdot\text{s})^N$. No depende de $V$, porque el
potencial armónico confina las partículas y no las paredes. Para $N = 1$ es el
área $2\pi E/\omega$ de la elipse que recorre un oscilador.

{{< /details >}}
