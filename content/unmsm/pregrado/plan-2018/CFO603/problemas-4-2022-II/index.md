---
title: "Mecánica Cuántica I: problemas 4, 2022-II"
layout: "exam"
exam: "Problemas 4"
semester: "2022-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1lljBPt5mb2N8LLbadzL23bjacxgHnRc2/view"
date: 2026-12-31
draft: false
math: true
---

Hoja del 3 de octubre de 2022.

## Problema 1

Se tiene un flujo de partículas con espín $j = 3/2$. Determine la forma
matricial de los operadores $\hat{\mathbf J}^2$, $\hat J_\pm$, $\hat J_x$, $\hat
J_y$ y $\hat J_z$.

{{< details "Solución" >}}

En la base $|j,m\rangle$, ordenada de $m = 3/2$ a $m = -3/2$,

$$
\hat{\mathbf J}^2|j,m\rangle = \hbar^2j(j+1)|j,m\rangle,
\qquad
\hat J_z|j,m\rangle = \hbar m|j,m\rangle.
$$

Como $j(j+1) = 15/4$,

$$
\hat{\mathbf J}^2 = \frac{15}{4}\hbar^2
\begin{pmatrix}
1 & 0 & 0 & 0 \\
0 & 1 & 0 & 0 \\
0 & 0 & 1 & 0 \\
0 & 0 & 0 & 1
\end{pmatrix},
\qquad
\hat J_z = \frac{\hbar}{2}\begin{pmatrix}
3 & 0 & 0 & 0 \\
0 & 1 & 0 & 0 \\
0 & 0 & -1 & 0 \\
0 & 0 & 0 & -3
\end{pmatrix}.
$$

Los operadores escalera cumplen

$$
\hat J_\pm|j,m\rangle =
\hbar\sqrt{j(j+1)-m(m\pm1)}\,|j,m\pm1\rangle.
$$

Para $j=3/2$, los coeficientes no nulos son $\sqrt3$, $2$ y $\sqrt3$. Por eso

$$
\hat J_+ = \hbar\begin{pmatrix}
0 & \sqrt3 & 0 & 0 \\
0 & 0 & 2 & 0 \\
0 & 0 & 0 & \sqrt3 \\
0 & 0 & 0 & 0
\end{pmatrix},
\qquad
\hat J_- = \hbar\begin{pmatrix}
0 & 0 & 0 & 0 \\
\sqrt3 & 0 & 0 & 0 \\
0 & 2 & 0 & 0 \\
0 & 0 & \sqrt3 & 0
\end{pmatrix}.
$$

Con

$$
\hat J_x = \frac{\hat J_+ + \hat J_-}{2},
\qquad
\hat J_y = \frac{\hat J_+ - \hat J_-}{2i},
$$

se obtiene

$$
\hat J_x = \frac{\hbar}{2}\begin{pmatrix}
0 & \sqrt3 & 0 & 0 \\
\sqrt3 & 0 & 2 & 0 \\
0 & 2 & 0 & \sqrt3 \\
0 & 0 & \sqrt3 & 0
\end{pmatrix},
$$

$$
\hat J_y = \frac{\hbar}{2}\begin{pmatrix}
0 & -i\sqrt3 & 0 & 0 \\
i\sqrt3 & 0 & -2i & 0 \\
0 & 2i & 0 & -i\sqrt3 \\
0 & 0 & i\sqrt3 & 0
\end{pmatrix}.
$$

{{< /details >}}

## Problema 2

Para partículas de espín 3/2, la representación matricial del operador $\hat
S_x$ en la base de $\hat S_z$ está dada por

$$
\hat S_x \rightarrow \frac{\hbar}{2}\begin{pmatrix}
0 & \sqrt3 & 0 & 0 \\
\sqrt3 & 0 & 2 & 0 \\
0 & 2 & 0 & \sqrt3 \\
0 & 0 & \sqrt3 & 0
\end{pmatrix}.
$$

Para cada autoestado, verifique si son autoestados de $\hat S_x$ con un
autovalor adecuado:

$$
\left|\frac32,+\frac32\right\rangle_x \rightarrow
\frac{1}{2\sqrt2}\begin{pmatrix} 1 \\ \sqrt3 \\ \sqrt3 \\ 1 \end{pmatrix},
\qquad
\left|\frac32,-\frac32\right\rangle_x \rightarrow
\frac{1}{2\sqrt2}\begin{pmatrix} 1 \\ -\sqrt3 \\ \sqrt3 \\ -1 \end{pmatrix},
$$

$$
\left|\frac32,+\frac12\right\rangle_x \rightarrow
\frac{1}{2\sqrt2}\begin{pmatrix} \sqrt3 \\ 1 \\ -1 \\ -\sqrt3 \end{pmatrix},
\qquad
\left|\frac32,-\frac12\right\rangle_x \rightarrow
\frac{1}{2\sqrt2}\begin{pmatrix} \sqrt3 \\ -1 \\ -1 \\ \sqrt3 \end{pmatrix}.
$$

{{< details "Solución" >}}

Sin la normalización ni el factor $\hbar/2$, la primera verificación es

$$
\begin{pmatrix}
0 & \sqrt3 & 0 & 0 \\
\sqrt3 & 0 & 2 & 0 \\
0 & 2 & 0 & \sqrt3 \\
0 & 0 & \sqrt3 & 0
\end{pmatrix}
\begin{pmatrix} 1 \\ \sqrt3 \\ \sqrt3 \\ 1 \end{pmatrix} =
\begin{pmatrix} 3 \\ 3\sqrt3 \\ 3\sqrt3 \\ 3 \end{pmatrix} =
3\begin{pmatrix} 1 \\ \sqrt3 \\ \sqrt3 \\ 1 \end{pmatrix}.
$$

El factor 3, multiplicado por $\hbar/2$, da el autovalor $+3\hbar/2$. Las tres
cuentas restantes son iguales. El resultado es

| Autoestado de $\hat S_x$   | Autovalor   |
| -------------------------- | ----------- |
| $\lvert 3/2,+3/2\rangle_x$ | $+3\hbar/2$ |
| $\lvert 3/2,+1/2\rangle_x$ | $+\hbar/2$  |
| $\lvert 3/2,-1/2\rangle_x$ | $-\hbar/2$  |
| $\lvert 3/2,-3/2\rangle_x$ | $-3\hbar/2$ |

Los cuatro vectores tienen norma uno:

$$
\frac{1+3+3+1}{8} = 1,
$$

y son ortogonales dos a dos. Por tanto, sí forman la base de autoestados de
$\hat S_x$ con los autovalores esperados para espín 3/2.

{{< /details >}}
