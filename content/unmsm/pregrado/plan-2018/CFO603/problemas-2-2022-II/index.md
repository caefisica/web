---
title: "Mecánica Cuántica I: problemas 2, 2022-II"
layout: "exam"
exam: "Problemas 2"
semester: "2022-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1_uVkSMse702I5EKTknjwkUM2ndX-RNz8/view"
date: 2026-12-31
draft: false
math: true
---

Hoja del 16 de setiembre de 2022.

## Problema 1

Se tiene un operador definido como

$$
\hat A = \begin{pmatrix}
0 & 1 & 0 & 0 \\
1 & 0 & 1 & 0 \\
0 & 1 & 0 & 1 \\
0 & 0 & 1 & 0
\end{pmatrix}.
$$

Determine los autovalores y autovectores.

{{< details "Solución" >}}

La ecuación característica es

$$
\det(\hat A - \lambda I) = \lambda^4 - 3\lambda^2 + 1
= (\lambda^2 - \lambda - 1)(\lambda^2 + \lambda - 1).
$$

Los cuatro autovalores son

$$
\lambda = \frac{1+\sqrt5}{2},\quad \frac{\sqrt5-1}{2},\quad
\frac{1-\sqrt5}{2},\quad -\frac{1+\sqrt5}{2}.
$$

Es la cadena abierta de cuatro sitios con acoplamiento uno. Sus autovalores y
autovectores se escriben de forma compacta con $k = 1,2,3,4$:

$$
\lambda_k = 2\cos\frac{k\pi}{5},
$$

$$
|a_k\rangle = \sqrt{\frac{2}{5}}\begin{pmatrix}
\sin\frac{k\pi}{5} \\
\sin\frac{2k\pi}{5} \\
\sin\frac{3k\pi}{5} \\
\sin\frac{4k\pi}{5}
\end{pmatrix}.
$$

En efecto, en el sitio $n$ la ecuación de autovalor es

$$
\sin\frac{(n-1)k\pi}{5} + \sin\frac{(n+1)k\pi}{5}
= 2\cos\frac{k\pi}{5}\sin\frac{nk\pi}{5}.
$$

En los extremos aparece solo un vecino, lo cual reproduce exactamente las
primera y cuarta filas de la matriz. Los cuatro vectores son reales, ortogonales
y están normalizados.

{{< /details >}}

## Problema 2

Un operador hermitiano está dado por

$$
\hat B = \begin{pmatrix}
b & 0 & 0 \\
0 & 0 & -ib \\
0 & ib & 0
\end{pmatrix}.
$$

Determine $\hat B^\dagger$ y verifique que $\hat B^\dagger\hat B = \hat 1$.

{{< details "Solución" >}}

Si el operador es hermítico, $b$ es real. Al trasponer y conjugar,

$$
\hat B^\dagger = \begin{pmatrix}
b & 0 & 0 \\
0 & 0 & -ib \\
0 & ib & 0
\end{pmatrix} = \hat B.
$$

Entonces

$$
\hat B^\dagger\hat B = \hat B^2
= \begin{pmatrix}
b^2 & 0 & 0 \\
0 & b^2 & 0 \\
0 & 0 & b^2
\end{pmatrix}
= b^2\hat 1.
$$

La afirmación impresa $\hat B^\dagger\hat B = \hat 1$ no vale para un $b$
arbitrario: falta la condición $b^2 = 1$. Con $b = \pm1$ el operador es a la vez
hermítico y unitario.

{{< /details >}}
