---
title: "Mecánica Cuántica I: problemas 1, 2022-II"
layout: "exam"
exam: "Problemas 1"
semester: "2022-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1ZIKx1ecNRfjnlrvm5bQGmvJE3Tvx6T4E/view"
date: 2026-12-31
draft: false
math: true
---

Hoja del 12 de setiembre de 2022.

## Problema 1

Se tiene un operador definido como

$$
\hat A = \begin{pmatrix}
a_{11} & v & 0 \\
v^\dagger & a_{22} & v \\
0 & v^\dagger & a_{33}
\end{pmatrix}.
$$

Diagonalice este operador de modo que cumpla la ecuación de autovalor $\hat
A|a_i\rangle = a_i|a_i\rangle$, donde $i = 1, 2, 3$. Además, debe cumplir la
condición de ortogonalidad $\langle a_i|a_j\rangle = \delta_{ij}$ y la condición
de completez

$$
\hat 1 = \sum_{i=1}^3 |a_i\rangle\langle a_i|.
$$

Determine el vector de estado en función de los autoestados de $\hat A$,
considerando que cada autoestado tiene la misma probabilidad cuántica de estar
ocupado. Considere que $a_{11} = a_{22} = a_{33} = 0$ y $v = i$.

{{< details "Solución" >}}

Con $v = i$ y $v^\dagger = -i$,

$$
\hat A = \begin{pmatrix}
0 & i & 0 \\
-i & 0 & i \\
0 & -i & 0
\end{pmatrix}.
$$

La matriz es hermítica. Su ecuación característica es

$$
\det(\hat A - aI) = -a(a^2 - 2) = 0,
$$

así que los autovalores son

$$
a_+ = \sqrt{2}, \qquad a_0 = 0, \qquad a_- = -\sqrt{2}.
$$

Resolviendo $(\hat A - aI)|a\rangle = 0$ y normalizando cada vector, una
elección de autoestados es

$$
|a_+\rangle = \frac{1}{2}\begin{pmatrix} -1 \\ i\sqrt{2} \\ 1 \end{pmatrix},
\qquad
|a_0\rangle = \frac{1}{\sqrt{2}}\begin{pmatrix} 1 \\ 0 \\ 1 \end{pmatrix},
\qquad
|a_-\rangle = \frac{1}{2}\begin{pmatrix} -1 \\ -i\sqrt{2} \\ 1 \end{pmatrix}.
$$

Cada vector tiene norma uno y son ortogonales dos a dos. Como forman una base
ortonormal de un espacio de dimensión tres,

$$
|a_+\rangle\langle a_+| + |a_0\rangle\langle a_0| +
|a_-\rangle\langle a_-| = \hat 1.
$$

Para un estado puro

$$
|\alpha\rangle = c_+|a_+\rangle + c_0|a_0\rangle + c_-|a_-\rangle,
$$

la probabilidad de medir el autovalor $a_i$ es $|c_i|^2$. Igualar las tres
probabilidades solo fija los módulos:

$$
c_+ = \frac{e^{i\varphi_+}}{\sqrt{3}}, \qquad
c_0 = \frac{e^{i\varphi_0}}{\sqrt{3}}, \qquad
c_- = \frac{e^{i\varphi_-}}{\sqrt{3}}.
$$

Por tanto, las probabilidades no determinan un único vector de estado: las fases
relativas quedan libres. Si se eligen las tres fases iguales,

$$
|\alpha\rangle = \frac{1}{\sqrt{3}}\left(|a_+\rangle + |a_0\rangle +
|a_-\rangle\right).
$$

Si la frase “la misma probabilidad de estar ocupado” describe una mezcla sin
coherencia entre los autoestados, el estado correcto no es un vector sino la
matriz densidad

$$
\hat\rho = \frac{1}{3}\left(|a_+\rangle\langle a_+| +
|a_0\rangle\langle a_0| + |a_-\rangle\langle a_-|\right) = \frac{\hat 1}{3}.
$$

{{< /details >}}
