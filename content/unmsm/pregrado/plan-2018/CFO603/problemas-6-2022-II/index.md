---
title: "Mecánica Cuántica I: problemas 6, 2022-II"
layout: "exam"
exam: "Problemas 6"
semester: "2022-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1Z3ICHBA6lq4ngVGRFtToxhK93K7IQon8/view"
date: 2026-12-31
draft: false
math: true
---

Hoja del 17 de octubre de 2022.

## Problema 1

La representación matricial del hamiltoniano para un fotón que se propaga a lo
largo del eje óptico (el eje $z$) de un cristal de cuarzo, usando los estados de
polarización lineal $|x\rangle$ e $|y\rangle$ como base, está dada por

$$
\hat H \xrightarrow{\text{base }|x\rangle,|y\rangle}
\begin{pmatrix}
0 & -iE_0 \\
iE_0 & 0
\end{pmatrix}.
$$

a) ¿Cuáles son los autovalores y autoestados del hamiltoniano?

b) Los fotones entran al cristal linealmente polarizados en la dirección $x$,
esto es, $|\alpha(0)\rangle = |x\rangle$. Determine $|\alpha(t)\rangle$ en la
base de $|x\rangle$ e $|y\rangle$. Muestre que los fotones permanecen en
polarización lineal a través de todo el cristal. Explique qué ocurre con la
polarización de los fotones conforme el tiempo se incrementa.

{{< details "Solución" >}}

**a)** La matriz es $E_0\sigma_y$. Su ecuación característica es

$$
E^2 - E_0^2 = 0,
$$

así que los autovalores son $+E_0$ y $-E_0$. Dos autoestados normalizados son

$$
|E_+\rangle = \frac{1}{\sqrt2}\begin{pmatrix} 1 \\ i \end{pmatrix},
\qquad E_+ = +E_0,
$$

$$
|E_-\rangle = \frac{1}{\sqrt2}\begin{pmatrix} 1 \\ -i \end{pmatrix},
\qquad E_- = -E_0.
$$

En la base de polarización lineal son las dos polarizaciones circulares.

**b)** El estado inicial se descompone como

$$
|x\rangle = \frac{1}{\sqrt2}\left(|E_+\rangle + |E_-\rangle\right).
$$

Cada componente gana la fase de su energía:

$$
|\alpha(t)\rangle = \frac{1}{\sqrt2}
\left(e^{-iE_0t/\hbar}|E_+\rangle +
e^{iE_0t/\hbar}|E_-\rangle\right).
$$

Al volver a la base lineal,

$$
|\alpha(t)\rangle =
\cos\frac{E_0t}{\hbar}\,|x\rangle +
\sin\frac{E_0t}{\hbar}\,|y\rangle.
$$

Las dos amplitudes son reales salvo por la fase global común que no aparece en
esta escritura. Por tanto, no hay la diferencia de fase de $\pm\pi/2$ propia de
una polarización circular o elíptica: la luz permanece linealmente polarizada.

Lo que cambia es la dirección de polarización. Si $\varphi = E_0t/\hbar$, el
vector de polarización es proporcional a

$$
\cos\varphi\,\hat x + \sin\varphi\,\hat y,
$$

de modo que gira uniformemente desde $x$ hacia $y$ mientras el fotón atraviesa
el cristal. El cuarzo actúa como un rotador óptico.

{{< /details >}}

## Problema 2

Exprese el estado de espín total $s=0$ de dos partículas de espín 1/2 que se
encuentran en los estados $|{+n},{-n}\rangle$ y $|{-n},{+n}\rangle$, donde los
autoestados de una partícula son

$$
|{+n}\rangle = \cos\frac{\theta}{2}|{+z}\rangle +
e^{i\varphi}\sin\frac{\theta}{2}|{-z}\rangle,
$$

$$
|{-n}\rangle = \sin\frac{\theta}{2}|{+z}\rangle -
e^{i\varphi}\cos\frac{\theta}{2}|{-z}\rangle.
$$

{{< details "Solución" >}}

Escribimos $c = \cos(\theta/2)$, $s = \sin(\theta/2)$ y $q = e^{i\varphi}$. Los
dos productos son

$$
|{+n},{-n}\rangle =
cs|{+},{+}\rangle - qc^2|{+},{-}\rangle +
qs^2|{-},{+}\rangle - q^2sc|{-},{-}\rangle,
$$

$$
|{-n},{+n}\rangle =
sc|{+},{+}\rangle + qs^2|{+},{-}\rangle -
qc^2|{-},{+}\rangle - q^2cs|{-},{-}\rangle.
$$

Al restarlos se cancelan los estados con espines paralelos:

$$
|{+n},{-n}\rangle - |{-n},{+n}\rangle
= -q\left(|{+z},{-z}\rangle - |{-z},{+z}\rangle\right).
$$

Los dos estados de producto iniciales son ortogonales y tienen norma uno, así
que su diferencia tiene norma $\sqrt2$. El estado normalizado es

$$
\frac{1}{\sqrt2}\left(|{+n},{-n}\rangle - |{-n},{+n}\rangle\right)
= -\frac{e^{i\varphi}}{\sqrt2}
\left(|{+z},{-z}\rangle - |{-z},{+z}\rangle\right).
$$

El factor $-e^{i\varphi}$ es una fase global. Salvo esa fase, el estado es el
singlete

$$
|s=0,m=0\rangle = \frac{1}{\sqrt2}
\left(|{+z},{-z}\rangle - |{-z},{+z}\rangle\right).
$$

La dependencia de la dirección $\hat n$ desaparece porque el singlete es
invariante ante la misma rotación aplicada a ambos espines.

{{< /details >}}
