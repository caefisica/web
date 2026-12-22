---
title: "Mecánica Cuántica I: examen parcial 2022-I"
layout: "exam"
exam: "Examen parcial"
semester: "2022-I"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/1OYngQRvYlMqve5euEtc2OrzM1AKoIDZ4/view"
date: 2026-12-22
draft: false
math: true
---

Tiempo: 2 horas y 30 minutos. Cada pregunta vale 5 puntos.

## Problema 1

Calcule los elementos de matriz de

$$
\langle n|\,\hat{p}^2\,|n\rangle
$$

y compare con el oscilador clásico $\ddot{q} + \omega^2 q = 0$. (5 puntos)

{{< details "Solución" >}}

Los estados $|n\rangle$ son los del oscilador armónico, con $E_n =
\hbar\omega\left(n + \frac{1}{2}\right)$. El momento, en función de los
operadores de creación y aniquilación, es

$$
\hat{p} = i\sqrt{\frac{m\hbar\omega}{2}}\left(\hat{a}^\dagger - \hat{a}\right).
$$

Su cuadrado es

$$
\hat{p}^2 = \frac{m\hbar\omega}{2}\left(\hat{a}^\dagger\hat{a} +
\hat{a}\hat{a}^\dagger - \hat{a}^{\dagger 2} - \hat{a}^2\right).
$$

Los dos últimos términos cambian $n$ en dos unidades y no aportan a la diagonal.
Con $\hat{a}^\dagger\hat{a}|n\rangle = n|n\rangle$ y
$\hat{a}\hat{a}^\dagger|n\rangle = (n + 1)|n\rangle$,

$$
\langle n|\hat{p}^2|n\rangle = m\hbar\omega\left(n + \frac{1}{2}\right) = mE_n.
$$

**Oscilador clásico.** La solución es $q = A\cos(\omega t + \delta)$. Entonces
$p = -m\omega A\sin(\omega t + \delta)$, y el promedio en un periodo es

$$
\overline{p^2} = \frac{1}{2}m^2\omega^2A^2 = mE,
\qquad E = \frac{1}{2}m\omega^2A^2.
$$

La relación es la misma en los dos casos: la energía cinética media es la mitad
de la energía total. La diferencia está en los valores de la energía. En el
oscilador clásico $E$ puede ser cualquier número positivo o cero. En el cuántico
solo toma los valores $E_n$, y en el estado fundamental
$\langle\hat{p}^2\rangle = m\hbar\omega/2$ no es cero.

{{< /details >}}

## Problema 2

Considere el hamiltoniano:

$$
H = \frac{p^2}{2m} + V(\mathbf{r})
$$

con su conjunto de vectores propios $|k\rangle$ y valores propios $k$. Muestre
que si $|\ell\rangle$ es cualquier ket que tiene un valor propio discreto, se
cumple:

$$
\sum_k (E_k - E_\ell)\,|\langle k|x|\ell\rangle|^2 = \frac{\hbar^2}{2m}
$$

donde $x$ es una componente cartesiana de $\mathbf{r}$.

{{< details "Solución" >}}

Llamamos $E_k$ al valor propio de $|k\rangle$, como en la suma del enunciado.
Calculamos el doble conmutador $[x, [H, x]]$ de dos maneras.

**Con los conmutadores.** El potencial conmuta con $x$, y solo queda la parte
cinética:

$$
[H, x] = \frac{1}{2m}[p_x^2, x] = -\frac{i\hbar}{m}p_x,
$$

$$
[x, [H, x]] = -\frac{i\hbar}{m}[x, p_x] = \frac{\hbar^2}{m}.
$$

**Con los estados propios.** Al desarrollar,

$$
[x, [H, x]] = 2xHx - x^2H - Hx^2.
$$

Tomamos el valor medio en $|\ell\rangle$, que es normalizable porque su valor
propio es discreto. Como $H|\ell\rangle = E_\ell|\ell\rangle$,

$$
\langle\ell|[x, [H, x]]|\ell\rangle =
2\langle\ell|xHx|\ell\rangle - 2E_\ell\langle\ell|x^2|\ell\rangle.
$$

Insertamos la identidad $\sum_k |k\rangle\langle k| = 1$ en cada término:

$$
\langle\ell|xHx|\ell\rangle = \sum_k E_k|\langle k|x|\ell\rangle|^2,
\qquad
\langle\ell|x^2|\ell\rangle = \sum_k |\langle k|x|\ell\rangle|^2.
$$

Al igualar los dos resultados,

$$
2\sum_k (E_k - E_\ell)\,|\langle k|x|\ell\rangle|^2 = \frac{\hbar^2}{m},
$$

y al dividir entre 2 se obtiene la expresión pedida. Si $H$ también tiene un
espectro continuo, la suma incluye una integral sobre esa parte. Este resultado
se conoce como la regla de suma de Thomas, Reiche y Kuhn.

{{< /details >}}

## Problema 3

Considere el operador $\hat{q} + i\lambda\hat{p}$ ($\hbar = 1$) y $\lambda \in
\mathbb{R}$. Demuestre que los vectores propios de este operador proporcionan
estados tales que el principio de Heisenberg toma la forma de una igualdad. En
particular muestre que uno de ellos es tal que

$$
(\Delta q)^2 + (\Delta p)^2 = 1
$$

{{< details "Solución" >}}

Sea $(\hat{q} + i\lambda\hat{p})|\psi\rangle = z|\psi\rangle$. En la
representación de posición, $\hat{p} = -i\,\frac{d}{dq}$, y la ecuación queda

$$
\lambda\frac{d\psi}{dq} = (z - q)\,\psi.
$$

Su solución es

$$
\psi(q) = C\exp\left[-\frac{(q - z)^2}{2\lambda}\right].
$$

Solo es normalizable si $\lambda > 0$. Para $\lambda \leq 0$ el operador no
tiene vectores propios normalizables.

Escribimos $z = q_0 + i\lambda p_0$, con $q_0$ y $p_0$ reales. Salvo una
constante,

$$
\psi(q) = C'\exp\left[-\frac{(q - q_0)^2}{2\lambda} + ip_0q\right].
$$

Es una gaussiana centrada en $q_0$ y con momento medio $p_0$. La densidad
$|\psi|^2$ es proporcional a $e^{-(q - q_0)^2/\lambda}$, de donde

$$
(\Delta q)^2 = \frac{\lambda}{2}.
$$

Para el momento usamos la ecuación de valores propios. De ella, $(\hat{p} -
p_0)|\psi\rangle = \frac{i}{\lambda}(\hat{q} - q_0)|\psi\rangle$, y al tomar la
norma de los dos lados

$$
(\Delta p)^2 = \frac{1}{\lambda^2}(\Delta q)^2 = \frac{1}{2\lambda}.
$$

El producto no depende de $\lambda$:

$$
\Delta q\,\Delta p = \frac{1}{2}.
$$

Es el valor mínimo que permite el principio de Heisenberg con $\hbar = 1$.

**Caso particular.** La suma de las varianzas es

$$
(\Delta q)^2 + (\Delta p)^2 = \frac{1}{2}\left(\lambda + \frac{1}{\lambda}\right).
$$

Vale 1 cuando $\lambda = 1$, que además es su valor mínimo. En ese caso
$\hat{q} + i\hat{p} = \sqrt{2}\,\hat{a}$, y los vectores propios son los estados
coherentes del oscilador armónico con $m = \omega = 1$.

{{< /details >}}

## Problema 4

_Pozo infinito simétrico:_ El problema de una partícula en movimiento en una
caja unidimensional es definido por el potencial

$$
V(x) = \begin{cases}
+\infty & \text{para } |x| > b \\
0 & \text{para } |x| < b
\end{cases}
$$

con la siguiente condición de contorno $\psi(x) = 0$ para $|x| > b$. Encuentre
los autovalores y las autofunciones. Hacer un diagrama esquemático de ambos.

{{< details "Solución" >}}

Dentro de la caja, la ecuación de Schrödinger es

$$
\psi'' + k^2\psi = 0, \qquad k = \frac{\sqrt{2mE}}{\hbar},
$$

con solución $\psi = A\cos kx + B\sin kx$. La función es continua, así que
$\psi(b) = \psi(-b) = 0$. Al sumar y restar las dos condiciones,

$$
A\cos kb = 0, \qquad B\sin kb = 0.
$$

No pueden anularse el coseno y el seno a la vez. Hay dos familias de soluciones:

- Pares ($B = 0$): $kb = \frac{n\pi}{2}$, con $n = 1, 3, 5, \dots$
- Impares ($A = 0$): $kb = \frac{n\pi}{2}$, con $n = 2, 4, 6, \dots$

En los dos casos $k_n = \frac{n\pi}{2b}$, y los autovalores son

$$
E_n = \frac{\hbar^2k_n^2}{2m} = \frac{n^2\pi^2\hbar^2}{8mb^2},
\qquad n = 1, 2, 3, \dots
$$

La normalización $\int_{-b}^{b}|\psi|^2\,dx = 1$ da la constante $1/\sqrt{b}$:

$$
\psi_n(x) = \begin{cases}
\frac{1}{\sqrt{b}}\cos\frac{n\pi x}{2b} & n \text{ impar} \\
\frac{1}{\sqrt{b}}\sin\frac{n\pi x}{2b} & n \text{ par}
\end{cases}
$$

**Diagrama.** Los niveles se dibujan como líneas horizontales dentro del pozo, a
alturas que crecen como $n^2$. Sobre cada nivel se dibuja su función, que se
anula en $x = \pm b$:

| $n$ | Energía | Paridad | Ceros dentro del pozo  |
| --- | ------- | ------- | ---------------------- |
| 1   | $E_1$   | par     | ninguno                |
| 2   | $4E_1$  | impar   | $x = 0$                |
| 3   | $9E_1$  | par     | $x = \pm b/3$          |
| 4   | $16E_1$ | impar   | $x = 0$, $x = \pm b/2$ |

La función del nivel $n$ tiene $n - 1$ ceros dentro del pozo.

{{< /details >}}
