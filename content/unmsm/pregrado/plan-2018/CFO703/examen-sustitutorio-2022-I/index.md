---
title: "Mecánica Cuántica II: examen sustitutorio 2022-I"
layout: "exam"
exam: "Examen sustitutorio"
semester: "2022-I"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1x56jKL_tV5rvJnnGCsB7ZZV6KTIk-uu_/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 19 de agosto de 2022. Tiempo: 5 horas.

## Problema 1

La energía de un rotor rígido está dada por:

$$
\hat{H}\,|4,2\rangle = E_{4,2}\,|4,2\rangle.
$$

Determine la autofunción de energía $\langle\theta,\varphi|4,2\rangle$.

{{< details "Solución" >}}

El método es el del problema 1 del [examen parcial](../examen-parcial-2022-i/).
La autofunción es el armónico esférico $Y_4^2(\theta,\varphi)$ y la energía es

$$
E_{4,2} = \frac{\hbar^2\,4(4+1)}{2I} = \frac{10\hbar^2}{I}.
$$

Del polinomio $P_4(x) = \frac{1}{8}\left(35x^4 - 30x^2 + 3\right)$ se obtiene

$$
P_4^2(x) = (1-x^2)\,\frac{d^2P_4}{dx^2} = \frac{15}{2}(1-x^2)(7x^2 - 1).
$$

La constante de normalización es

$$
\sqrt{\frac{9}{4\pi}\frac{2!}{6!}} = \sqrt{\frac{1}{160\pi}}.
$$

Con $x = \cos\theta$, el resultado es

$$
\langle\theta,\varphi|4,2\rangle = \frac{3}{8}\sqrt{\frac{5}{2\pi}}\,\sin^2\theta\left(7\cos^2\theta - 1\right)e^{2i\varphi}.
$$

{{< /details >}}

## Problema 2

Una partícula de masa $m$ está confinada en un pozo de potencial 2D simétrico,

$$
V(x,y) = \begin{cases} 0 & -L < x < +L,\ -L < y < +L \\ \infty & \text{en cualquier otro lado.} \end{cases}
$$

Determine el corrimiento de energía de primer orden para el estado fundamental y
el primer estado excitado cuando se aplica una perturbación

$$
\hat{H}_1 = \begin{cases} V_1 & -L/4 < x < +L/4,\ -L/4 < y < +L/4 \\ 0 & \text{en cualquier otro lado.} \end{cases}
$$

{{< details "Solución" >}}

El pozo tiene ancho $2L$. Los dos primeros estados de una dimensión son

$$
\phi_1(x) = \frac{1}{\sqrt{L}}\cos\frac{\pi x}{2L}, \qquad \phi_2(x) = \frac{1}{\sqrt{L}}\sin\frac{\pi x}{L}.
$$

Las integrales en la zona perturbada son

$$
I_{11} = \int_{-L/4}^{L/4}\phi_1^2\,dx = \frac{1}{4} + \frac{\sqrt{2}}{2\pi} \approx 0{,}475,
$$

$$
I_{22} = \int_{-L/4}^{L/4}\phi_2^2\,dx = \frac{1}{4} - \frac{1}{2\pi} \approx 0{,}091.
$$

La integral $I_{12}$ es cero, porque $\phi_1$ es par, $\phi_2$ es impar y la
zona es simétrica.

**Estado fundamental.** Es $\phi_1(x)\phi_1(y)$ y no es degenerado:

$$
E_{11}^{(1)} = V_1 I_{11}^2 = V_1\left(\frac{1}{4} + \frac{\sqrt{2}}{2\pi}\right)^2 \approx 0{,}226\,V_1.
$$

**Primer estado excitado.** Los estados $\phi_1(x)\phi_2(y)$ y
$\phi_2(x)\phi_1(y)$ tienen la misma energía. El elemento de matriz entre ellos
es $V_1 I_{12}^2 = 0$, así que la perturbación ya es diagonal. Los dos se corren
lo mismo:

$$
E_{12}^{(1)} = E_{21}^{(1)} = V_1 I_{11}I_{22} = V_1\left(\frac{1}{4} + \frac{\sqrt{2}}{2\pi}\right)\left(\frac{1}{4} - \frac{1}{2\pi}\right) \approx 0{,}043\,V_1.
$$

La degeneración se mantiene, porque la perturbación conserva la simetría del
cuadrado. En el [examen parcial](../examen-parcial-2022-i/), la perturbación
está en una esquina y la degeneración sí se rompe.

{{< /details >}}

## Problema 3

Un _ensemble_ mixto de partículas de espín $1/2$ tiene dos polarizaciones. El 50
% del _ensemble_ posee una polarización en la dirección $|\hat{S}_z,+\rangle$ y
el 50 % en la dirección $|\hat{S}_y,+\rangle$. Este _ensemble_ atraviesa una
región de campo magnético orientado en $\vec{B} = (B_x, B_y, B_z)$. Determine la
susceptibilidad magnética del _ensemble_ durante el tiempo de vuelo dentro de la
región de este campo magnético.

{{< details "Solución" >}}

El método y las definiciones son los del problema 2 del
[examen final](../examen-final-2022-i/). Solo cambia el estado inicial:

$$
\hat{\rho}_0 = \frac{1}{4}\begin{pmatrix} 3 & -i \\ i & 1 \end{pmatrix}, \qquad \vec{P}_0 = \left(0, \frac{1}{2}, \frac{1}{2}\right).
$$

La magnetización durante el vuelo es $\vec{M}(t) =
\frac{1}{2}N\gamma\hbar\,\vec{P}(t)$. Con $\hat{b} = \vec{B}/B$ y $\alpha =
\gamma Bt$,

$$
\vec{P}(t) = \vec{P}_0\cos\alpha + (\vec{P}_0\times\hat{b})\sin\alpha + \hat{b}\,(\hat{b}\cdot\vec{P}_0)(1 - \cos\alpha).
$$

Para un campo débil, $\gamma Bt \ll 1$, basta el término lineal, con

$$
\vec{P}_0\times\vec{B} = \frac{1}{2}\left(B_z - B_y,\ B_x,\ -B_x\right).
$$

La susceptibilidad $\chi_{ij} = \mu_0\,\partial M_i/\partial B_j$ es

$$
\chi(t) = \frac{\mu_0 N\gamma^2\hbar\,t}{4}\begin{pmatrix} 0 & -1 & 1 \\ 1 & 0 & 0 \\ -1 & 0 & 0 \end{pmatrix}.
$$

{{< /details >}}

## Problema 4

Usando el modelo _tight binding_ para una cadena de 4 y 5 átomos, cuyos
electrones de valencia son orbitales tipo $s$, con energía relativa $E_0 = 0$ eV
y energía de acoplamiento entre primeros vecinos $t = -1{,}0$ eV, cuyas matrices
están dadas por:

$$
\hat{H}_{5,5} = \begin{pmatrix} E_0 & t & 0 & 0 & 0 \\ t & E_0 & t & 0 & 0 \\ 0 & t & E_0 & t & 0 \\ 0 & 0 & t & E_0 & t \\ 0 & 0 & 0 & t & E_0 \end{pmatrix} \quad\text{y}\quad \hat{H}_{6,6} = \begin{pmatrix} E_0 & t & 0 & 0 & 0 & 0 \\ t & E_0 & t & 0 & 0 & 0 \\ 0 & t & E_0 & t & 0 & 0 \\ 0 & 0 & t & E_0 & t & 0 \\ 0 & 0 & 0 & t & E_0 & t \\ 0 & 0 & 0 & 0 & t & E_0 \end{pmatrix}.
$$

A partir del cálculo de los autovalores y los autoestados de energía de cada
cadena, determine la simetría de los autoestados y, observando la ocupación de
los mismos por los electrones de valencia, determine qué cadena tiene
comportamiento metálico o aislante. Determine la energía de Fermi, considerando
que ambos sistemas están a $T = 0$ K.

Sugerencia: para facilitar el análisis puede usar Python o Julia en Jupyter.

{{< details "Solución" >}}

El enunciado dice «4 y 5 átomos», pero las matrices son de 5 y 6 átomos. Aquí se
resuelven las matrices.

La cadena de 5 átomos está resuelta en el problema 3 del
[examen final](../examen-final-2022-i/). Es **metálica**, con $E_F = 0$ eV.

Para la cadena de 6 átomos, los autovalores son $E_k = 2t\cos(k\pi/7)$ y las
amplitudes son $c_j^{(k)} = \sqrt{2/7}\,\sin(jk\pi/7)$:

| $k$ | $E_k$ (eV) | Autoestado                                    | Simetría      | Electrones |
| --- | ---------- | --------------------------------------------- | ------------- | ---------- |
| 1   | −1,802     | (0,232; 0,418; 0,521; 0,521; 0,418; 0,232)    | simétrico     | 2          |
| 2   | −1,247     | (0,418; 0,521; 0,232; −0,232; −0,521; −0,418) | antisimétrico | 2          |
| 3   | −0,445     | (0,521; 0,232; −0,418; −0,418; 0,232; 0,521)  | simétrico     | 2          |
| 4   | 0,445      | (0,521; −0,232; −0,418; 0,418; 0,232; −0,521) | antisimétrico | 0          |
| 5   | 1,247      | (0,418; −0,521; 0,232; 0,232; −0,521; 0,418)  | simétrico     | 0          |
| 6   | 1,802      | (0,232; −0,418; 0,521; −0,521; 0,418; −0,232) | antisimétrico | 0          |

Los 6 electrones llenan los tres primeros niveles. La brecha hasta el siguiente
es de 0,890 eV, así que la cadena es **aislante**. A $T = 0$ K, la energía de
Fermi queda en el centro de la brecha: $E_F = 0$ eV.

La brecha es menor que la de la cadena de 4 átomos, 1,236 eV. Sigue bajando al
agregar átomos y tiende a cero en una cadena muy larga, que es metálica.

{{< /details >}}
