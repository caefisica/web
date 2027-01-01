---
title: "Mecánica Cuántica I: problemas 3, 2022-II"
layout: "exam"
exam: "Problemas 3"
semester: "2022-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1bh0O2qRCwB6hPcis3twJb8aDrvlrMIlx/view"
date: 2026-12-31
draft: false
math: true
---

Hoja del 26 de setiembre de 2022.

## Problema 1

Evaluar $\hat R(\theta\hat j)$, donde

$$
\hat R(\theta\hat j) = \exp\left(-i\hat J_y\theta/\hbar\right)
$$

es el operador que rota un ángulo $\theta$ alrededor del eje $y$. Mostrar que
$\hat R(\theta\hat j)|{+z}\rangle = |{+x}\rangle$.

{{< details "Solución" >}}

Para espín 1/2,

$$
\hat J_y = \frac{\hbar}{2}\sigma_y, \qquad
\sigma_y^2 = I.
$$

Al separar las potencias pares e impares de la serie exponencial,

$$
\hat R(\theta\hat j)
= I\cos\frac{\theta}{2} - i\sigma_y\sin\frac{\theta}{2}
= \begin{pmatrix}
\cos\frac{\theta}{2} & -\sin\frac{\theta}{2} \\
\sin\frac{\theta}{2} & \cos\frac{\theta}{2}
\end{pmatrix}.
$$

Por tanto,

$$
\hat R(\theta\hat j)|{+z}\rangle
= \cos\frac{\theta}{2}|{+z}\rangle +
\sin\frac{\theta}{2}|{-z}\rangle.
$$

El resultado impreso no vale para un ángulo arbitrario: hace falta $\theta =
\pi/2$. En ese caso,

$$
\hat R\left(\frac{\pi}{2}\hat j\right)|{+z}\rangle
= \frac{1}{\sqrt{2}}\left(|{+z}\rangle + |{-z}\rangle\right)
= |{+x}\rangle.
$$

{{< /details >}}

## Problema 2

El vector columna que representa el estado $|\alpha\rangle$ está dado por

$$
|\alpha\rangle \xrightarrow{\hat S_z} \frac{1}{\sqrt6}
\begin{pmatrix} i \\ 2 \\ 1 \end{pmatrix}.
$$

Usando la mecánica matricial, mostrar que $|\alpha\rangle$ obedece
apropiadamente los postulados de Dirac. Calcule las mediciones realizadas por el
operador $\hat S_x$.

{{< details "Solución" >}}

El vector tiene tres componentes, así que describe espín 1 en la base
$|1,1\rangle_z$, $|1,0\rangle_z$, $|1,-1\rangle_z$. Su norma es

$$
\langle\alpha|\alpha\rangle = \frac{1}{6}\left(|-i|^2 + 2^2 + 1^2\right) = 1.
$$

Por tanto, está normalizado y sus coeficientes pueden leerse como amplitudes de
probabilidad.

En esa base,

$$
\hat S_x = \frac{\hbar}{\sqrt2}\begin{pmatrix}
0 & 1 & 0 \\
1 & 0 & 1 \\
0 & 1 & 0
\end{pmatrix}.
$$

Sus autovalores son $+\hbar$, $0$ y $-\hbar$, con autoestados normalizados

$$
|\chi_+\rangle = \frac{1}{2}\begin{pmatrix} 1 \\ \sqrt2 \\ 1 \end{pmatrix},
\qquad
|\chi_0\rangle = \frac{1}{\sqrt2}\begin{pmatrix} 1 \\ 0 \\ -1 \end{pmatrix},
\qquad
|\chi_-\rangle = \frac{1}{2}\begin{pmatrix} 1 \\ -\sqrt2 \\ 1 \end{pmatrix}.
$$

Las amplitudes son

$$
\langle\chi_+|\alpha\rangle = \frac{1+i+2\sqrt2}{2\sqrt6},
$$

$$
\langle\chi_0|\alpha\rangle = \frac{i-1}{\sqrt{12}},
$$

$$
\langle\chi_-|\alpha\rangle = \frac{1+i-2\sqrt2}{2\sqrt6}.
$$

Las probabilidades de las tres mediciones posibles son

| Medida de $S_x$ | Probabilidad            |
| --------------- | ----------------------- |
| $+\hbar$        | $\dfrac{5+2\sqrt2}{12}$ |
| $0$             | $\dfrac16$              |
| $-\hbar$        | $\dfrac{5-2\sqrt2}{12}$ |

Suman uno:

$$
\frac{5+2\sqrt2}{12} + \frac{2}{12} + \frac{5-2\sqrt2}{12} = 1.
$$

El valor esperado es

$$
\langle\hat S_x\rangle =
\hbar\left(\frac{5+2\sqrt2}{12}\right) -
\hbar\left(\frac{5-2\sqrt2}{12}\right) =
\frac{\sqrt2}{3}\hbar.
$$

Después de una medición ideal, el estado colapsa al autoestado asociado al
resultado: $|\chi_+\rangle$, $|\chi_0\rangle$ o $|\chi_-\rangle$.

{{< /details >}}

## Problema 3

Sean $\hat X$ e $\hat Y$ dos operadores tridimensionales dados por

$$
\hat X \rightarrow \begin{pmatrix}
1 & 2i & 0 \\
3 & 1 & i \\
0 & -i & 1
\end{pmatrix},
\qquad
\hat Y \rightarrow \begin{pmatrix}
5 & 6i & 0 \\
7 & 5 & 8 \\
0 & 2 & 5
\end{pmatrix}.
$$

Mostrar que $(\hat X\hat Y)^\dagger = \hat Y^\dagger\hat X^\dagger$.

{{< details "Solución" >}}

Primero se calcula el producto y luego se trasponen y conjugan sus elementos.
También se pueden multiplicar las adjuntas en orden inverso. Las dos cuentas dan
la misma matriz:

$$
(\hat X\hat Y)^\dagger
= \hat Y^\dagger\hat X^\dagger
= \begin{pmatrix}
5-14i & 22 & 7i \\
-16i & 5-20i & 2+5i \\
-16i & 8-5i & 5+8i
\end{pmatrix}.
$$

La identidad no requiere que $\hat X$ o $\hat Y$ sean hermíticos; es una
propiedad general del producto de matrices.

{{< /details >}}
