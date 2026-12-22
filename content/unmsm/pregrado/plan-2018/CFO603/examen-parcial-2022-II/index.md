---
title: "Mecánica Cuántica I: examen parcial 2022-II"
layout: "exam"
exam: "Examen parcial"
semester: "2022-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1s3WUZInqKf3G-Xsdpaj39Wo8236hQS4e/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

a) Determine con todo el detalle correspondiente los autovalores y autovectores
de la matriz dada por

$$
\hat{A} = \begin{pmatrix}
0 & -i & 0 & 0 \\
i & 0 & i & 0 \\
0 & -i & 0 & -i \\
0 & 0 & i & 0
\end{pmatrix}.
$$

b) Calcule con todo detalle la inversa de la matriz

$$
\hat{B} = \begin{pmatrix}
3 & -i & 0 \\
i & 3 & -i \\
0 & i & 3
\end{pmatrix}.
$$

{{< details "Solución" >}}

**a)** La matriz es hermítica, así que los autovalores son reales. El
determinante de $\hat{A} - \lambda I$ da la ecuación característica

$$
\lambda^4 - 3\lambda^2 + 1 = 0
\quad\Rightarrow\quad
\lambda^2 = \frac{3 \pm \sqrt{5}}{2}.
$$

Con $\varphi = \frac{1 + \sqrt{5}}{2} \approx 1.618$ se cumple $\varphi^2 =
\frac{3 + \sqrt{5}}{2}$ y $\frac{1}{\varphi^2} = \frac{3 - \sqrt{5}}{2}$. Los
cuatro autovalores son

$$
\lambda = \varphi, \quad \frac{1}{\varphi}, \quad -\frac{1}{\varphi}, \quad
-\varphi.
$$

Para los autovectores escribimos $\mathbf{v} = (s_1,\, is_2,\, s_3,\, is_4)$.
Las cuatro filas de $\hat{A}\mathbf{v} = \lambda\mathbf{v}$ quedan sin números
imaginarios:

$$
s_2 = \lambda s_1, \quad s_1 + s_3 = \lambda s_2, \quad
s_2 + s_4 = \lambda s_3, \quad s_3 = \lambda s_4.
$$

Se elige $s_1$ y se despejan los demás, con $\varphi - 1 = 1/\varphi$. Los
autovectores normalizados, con $N = \frac{1}{\sqrt{2(1 + \varphi^2)}}$, son

$$
\mathbf{v}_{\varphi} = N\begin{pmatrix} 1 \\ i\varphi \\ \varphi \\ i \end{pmatrix},
\quad
\mathbf{v}_{1/\varphi} =
N\begin{pmatrix} \varphi \\ i \\ -1 \\ -i\varphi \end{pmatrix},
$$

$$
\mathbf{v}_{-1/\varphi} =
N\begin{pmatrix} \varphi \\ -i \\ -1 \\ i\varphi \end{pmatrix},
\quad
\mathbf{v}_{-\varphi} =
N\begin{pmatrix} 1 \\ -i\varphi \\ \varphi \\ -i \end{pmatrix}.
$$

**b)** El determinante, por la primera fila, es

$$
\det\hat{B} = 3\,(9 - 1) + i\,(3i) = 24 - 3 = 21.
$$

Con los cofactores, traspuestos, se arma la matriz adjunta:

$$
\hat{B}^{-1} = \frac{1}{21}\begin{pmatrix}
8 & 3i & -1 \\
-3i & 9 & 3i \\
-1 & -3i & 8
\end{pmatrix}.
$$

Comprobación de la primera fila de $\hat{B}\hat{B}^{-1}$: el primer elemento es
$\frac{1}{21}(24 - 3) = 1$, el segundo es $\frac{1}{21}(9i - 9i) = 0$ y el
tercero es $\frac{1}{21}(-3 + 3) = 0$.

{{< /details >}}

## Problema 2

Sea

$$
\begin{pmatrix}
E_0 & 0 & A \\
0 & E_1 & 0 \\
A & 0 & E_0
\end{pmatrix}
$$

la representación matricial del hamiltoniano para un sistema de 3 autovalores de
energía con 3 autoestados $|1\rangle$, $|2\rangle$ y $|3\rangle$.

a) Si el estado del sistema en el tiempo $t = 0$ es
$|\alpha(0)\rangle = |2\rangle$, ¿cuál es el valor de $|\alpha(t)\rangle$?

b) Si el estado del sistema en el tiempo $t = 0$ es
$|\alpha(0)\rangle = |3\rangle$, ¿cuál es el valor de $|\alpha(t)\rangle$?

{{< details "Solución" >}}

Los estados $|1\rangle$, $|2\rangle$ y $|3\rangle$ son la base en la que está
escrita la matriz. De los tres, solo $|2\rangle$ es autoestado de $\hat{H}$ si
$A \neq 0$.

**a)** Como $\hat{H}|2\rangle = E_1|2\rangle$, el estado solo gana una fase:

$$
|\alpha(t)\rangle = e^{-iE_1t/\hbar}\,|2\rangle.
$$

**b)** Los estados $|1\rangle$ y $|3\rangle$ están acoplados por $A$. Los
autoestados de ese bloque son

$$
|\pm\rangle = \frac{1}{\sqrt{2}}\left(|1\rangle \pm |3\rangle\right),
\qquad E_\pm = E_0 \pm A.
$$

El estado inicial es $|3\rangle =
\frac{1}{\sqrt{2}}\left(|+\rangle - |-\rangle\right)$. Cada término evoluciona
con su energía:

$$
|\alpha(t)\rangle = \frac{e^{-iE_0t/\hbar}}{\sqrt{2}}
\left(e^{-iAt/\hbar}|+\rangle - e^{iAt/\hbar}|-\rangle\right).
$$

Al volver a la base original,

$$
|\alpha(t)\rangle = e^{-iE_0t/\hbar}
\left(\cos\frac{At}{\hbar}\,|3\rangle - i\sin\frac{At}{\hbar}\,|1\rangle\right).
$$

El sistema oscila entre $|3\rangle$ y $|1\rangle$. La probabilidad de
encontrarlo en $|1\rangle$ es $\sin^2(At/\hbar)$.

{{< /details >}}

## Problema 3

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

{{< details "Solución" >}}

Se trata de espín 1/2, con $\hat{\mathbf{J}} = \hat{\mathbf{S}}$. Los
autoestados de $\hat{S}_y$ son

$$
|{\pm y}\rangle = \frac{1}{\sqrt{2}}\left(|{+z}\rangle \pm i|{-z}\rangle\right).
$$

La matriz de la identidad es entonces

$$
U = \frac{1}{\sqrt{2}}\begin{pmatrix} 1 & 1 \\ i & -i \end{pmatrix}.
$$

Lleva las componentes de la base $y$ a la base $z$. Un operador con matriz $M$
en la base $z$ tiene la matriz $U^\dagger M U$ en la base $y$. Las matrices en
la base $z$ son

$$
\hat{J}_x = \frac{\hbar}{2}\begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix},
\quad
\hat{J}_y = \frac{\hbar}{2}\begin{pmatrix} 0 & -i \\ i & 0 \end{pmatrix},
\quad
\hat{J}_z = \frac{\hbar}{2}\begin{pmatrix} 1 & 0 \\ 0 & -1 \end{pmatrix}.
$$

Para $\hat{J}_z$ el cálculo es

$$
U^\dagger\hat{J}_zU = \frac{\hbar}{4}
\begin{pmatrix} 1 & -i \\ 1 & i \end{pmatrix}
\begin{pmatrix} 1 & 1 \\ -i & i \end{pmatrix}
= \frac{\hbar}{2}\begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}.
$$

Con los otros dos se procede igual. En la base de $\hat{S}_y$,

$$
\hat{J}_z = \frac{\hbar}{2}\begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix},
\quad
\hat{J}_x = \frac{\hbar}{2}\begin{pmatrix} 0 & -i \\ i & 0 \end{pmatrix},
\quad
\hat{J}_y = \frac{\hbar}{2}\begin{pmatrix} 1 & 0 \\ 0 & -1 \end{pmatrix}.
$$

Son las tres matrices de Pauli con los ejes cambiados en orden cíclico.
$\hat{J}_y$ es diagonal, porque estamos en su propia base.

{{< /details >}}

## Problema 4

Átomos de arsenio en el estado fundamental son partículas de espín 3/2. Un haz
de átomos de arsenio entra en un equipo Stern-Gerlach orientado en la dirección
$x$, es decir, el campo magnético no homogéneo está orientado en la dirección
$x$. Átomos que salen con autovalor $S_x = +\hbar/2$ entran en un Stern-Gerlach
orientado en la dirección $z$. Determine qué fracción de los átomos que salen
del equipo Stern-Gerlach SG$_z$ salen con los autovalores $S_z = +3\hbar/2$,
$S_z = +\hbar/2$, $S_z = -\hbar/2$ y $S_z = -3\hbar/2$.

{{< details "Solución" >}}

En la base de $\hat{S}_z$, ordenada de $m = 3/2$ a $m = -3/2$, la matriz de
$\hat{S}_x$ sale de $\hat{S}*x = \frac{1}{2}(\hat{S}*+ + \hat{S}_-)$:

$$
\hat{S}_x = \frac{\hbar}{2}\begin{pmatrix}
0 & \sqrt{3} & 0 & 0 \\
\sqrt{3} & 0 & 2 & 0 \\
0 & 2 & 0 & \sqrt{3} \\
0 & 0 & \sqrt{3} & 0
\end{pmatrix}.
$$

Buscamos el vector $(c_1, c_2, c_3, c_4)$ con autovalor $+\hbar/2$. Las cuatro
filas dan

$$
\sqrt{3}c_2 = c_1, \quad \sqrt{3}c_1 + 2c_3 = c_2, \quad
2c_2 + \sqrt{3}c_4 = c_3, \quad \sqrt{3}c_3 = c_4.
$$

Con $c_2 = 1$ se obtiene $c_1 = \sqrt{3}$, $c_3 = -1$ y $c_4 = -\sqrt{3}$. La
suma de los cuadrados es 8, y el estado normalizado es

$$
\left|S_x = +\frac{\hbar}{2}\right\rangle = \frac{1}{\sqrt{8}}
\begin{pmatrix} \sqrt{3} \\ 1 \\ -1 \\ -\sqrt{3} \end{pmatrix}.
$$

La fracción de átomos en cada salida es el cuadrado de su componente:

| $S_z$       | Fracción |
| ----------- | -------- |
| $+3\hbar/2$ | $3/8$    |
| $+\hbar/2$  | $1/8$    |
| $-\hbar/2$  | $1/8$    |
| $-3\hbar/2$ | $3/8$    |

Las cuatro fracciones suman 1.

{{< /details >}}

## Problema 5

Los elementos de la tabla periódica denominados Tierras Raras como Ce, Pr, Nd,
Pm, Sm, Eu, Gd, Tb, Dy, Ho, Er, Tm, Yb y Lu, tienen como capa electrónica más
externa los orbitales $4f$. Esto significa que su momento angular orbital es
$l = 3$ y su espín $s = 1/2$, resultando un $j = l + s = 7/2$. Determine los
operadores $\hat{\mathbf{J}}^2$, $\hat{J}_z$, $\hat{J}_\pm$, $\hat{J}_x$ y
$\hat{J}_y$ para dichos orbitales en la base $|j, m\rangle$.

{{< details "Solución" >}}

Con $j = 7/2$ hay $2j + 1 = 8$ estados, de $m = 7/2$ a $m = -7/2$. Los
operadores actúan así:

$$
\hat{\mathbf{J}}^2|j, m\rangle = \hbar^2j(j + 1)|j, m\rangle, \qquad
\hat{J}_z|j, m\rangle = \hbar m|j, m\rangle,
$$

$$
\hat{J}_\pm|j, m\rangle = \hbar\sqrt{j(j + 1) - m(m \pm 1)}\;|j, m \pm 1\rangle.
$$

**Los dos operadores diagonales.** Como $j(j + 1) = 63/4$,

$$
\hat{\mathbf{J}}^2 = \frac{63}{4}\hbar^2\,I_{8\times 8},
$$

$$
\hat{J}_z = \frac{\hbar}{2}\,\text{diag}(7, 5, 3, 1, -1, -3, -5, -7).
$$

**Los operadores escalera.** Las raíces para cada paso son

| Paso de $m$     | $\sqrt{j(j+1) - m(m+1)}$ |
| --------------- | ------------------------ |
| $5/2 \to 7/2$   | $\sqrt{7}$               |
| $3/2 \to 5/2$   | $\sqrt{12}$              |
| $1/2 \to 3/2$   | $\sqrt{15}$              |
| $-1/2 \to 1/2$  | $4$                      |
| $-3/2 \to -1/2$ | $\sqrt{15}$              |
| $-5/2 \to -3/2$ | $\sqrt{12}$              |
| $-7/2 \to -5/2$ | $\sqrt{7}$               |

En la matriz de $\hat{J}_+$ esos números van justo encima de la diagonal:

$$
\hat{J}_+ = \hbar\begin{pmatrix}
0 & \sqrt{7} & 0 & 0 & 0 & 0 & 0 & 0 \\
0 & 0 & \sqrt{12} & 0 & 0 & 0 & 0 & 0 \\
0 & 0 & 0 & \sqrt{15} & 0 & 0 & 0 & 0 \\
0 & 0 & 0 & 0 & 4 & 0 & 0 & 0 \\
0 & 0 & 0 & 0 & 0 & \sqrt{15} & 0 & 0 \\
0 & 0 & 0 & 0 & 0 & 0 & \sqrt{12} & 0 \\
0 & 0 & 0 & 0 & 0 & 0 & 0 & \sqrt{7} \\
0 & 0 & 0 & 0 & 0 & 0 & 0 & 0
\end{pmatrix}.
$$

$\hat{J}_-$ es la matriz traspuesta, con los mismos números debajo de la
diagonal.

**Las componentes x e y.** Se obtienen de los operadores escalera:

$$
\hat{J}_x = \frac{1}{2}\left(\hat{J}_+ + \hat{J}_-\right), \qquad
\hat{J}_y = \frac{1}{2i}\left(\hat{J}_+ - \hat{J}_-\right).
$$

$$
\hat{J}_x = \frac{\hbar}{2}\begin{pmatrix}
0 & \sqrt{7} & 0 & 0 & 0 & 0 & 0 & 0 \\
\sqrt{7} & 0 & \sqrt{12} & 0 & 0 & 0 & 0 & 0 \\
0 & \sqrt{12} & 0 & \sqrt{15} & 0 & 0 & 0 & 0 \\
0 & 0 & \sqrt{15} & 0 & 4 & 0 & 0 & 0 \\
0 & 0 & 0 & 4 & 0 & \sqrt{15} & 0 & 0 \\
0 & 0 & 0 & 0 & \sqrt{15} & 0 & \sqrt{12} & 0 \\
0 & 0 & 0 & 0 & 0 & \sqrt{12} & 0 & \sqrt{7} \\
0 & 0 & 0 & 0 & 0 & 0 & \sqrt{7} & 0
\end{pmatrix}.
$$

La matriz de $\hat{J}_y$ tiene los mismos números que la de $\hat{J}_x$,
multiplicados por $-i$ encima de la diagonal y por $i$ debajo.

{{< /details >}}
