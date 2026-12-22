---
title: "Mecánica Cuántica II: examen parcial 2022-I"
layout: "exam"
exam: "Examen parcial"
semester: "2022-I"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1PbbfXY9SxV0tXSfQCHmiBKRpGdGqzUMO/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 24 de junio de 2022. Tiempo: 4 horas.

## Problema 1

La energía de un rotor rígido está dada por:

$$
\hat{H}\,|5,1\rangle = E_{5,1}\,|5,1\rangle.
$$

Determine la autofunción de energía $\langle\theta,\varphi|5,1\rangle$.

{{< details "Solución" >}}

El hamiltoniano del rotor rígido es $\hat{H} = \hat{L}^2/2I$. Sus autoestados
son los de $\hat{L}^2$ y $\hat{L}_z$, así que
$\langle\theta,\varphi|l,m\rangle = Y_l^m(\theta,\varphi)$ y la energía es

$$
E_{5,1} = \frac{\hbar^2\,5(5+1)}{2I} = \frac{15\hbar^2}{I}.
$$

El armónico esférico se obtiene del polinomio de Legendre

$$
P_5(x) = \frac{1}{8}\left(63x^5 - 70x^3 + 15x\right).
$$

La función asociada con $m = 1$, con la fase de Condon y Shortley, es

$$
P_5^1(x) = -\sqrt{1-x^2}\,\frac{dP_5}{dx} = -\frac{15}{8}\sqrt{1-x^2}\left(21x^4 - 14x^2 + 1\right).
$$

La constante de normalización es

$$
\sqrt{\frac{2l+1}{4\pi}\frac{(l-m)!}{(l+m)!}} = \sqrt{\frac{11}{4\pi}\frac{4!}{6!}} = \sqrt{\frac{11}{120\pi}}.
$$

Con $x = \cos\theta$, el resultado es

$$
\langle\theta,\varphi|5,1\rangle = -\frac{1}{16}\sqrt{\frac{165}{2\pi}}\,\sin\theta\left(21\cos^4\theta - 14\cos^2\theta + 1\right)e^{i\varphi}.
$$

El signo global depende de la convención de fase y no cambia ninguna
probabilidad.

{{< /details >}}

## Problema 2

Una partícula de masa $\mu$ se mueve bidimensionalmente como un oscilador
armónico cuyo hamiltoniano está dado por

$$
\hat{H} = \frac{\hat{p}_x^2}{2\mu} + \frac{1}{2}\mu\omega^2\hat{x}^2 + \frac{\hat{p}_y^2}{2\mu} + \frac{1}{2}\mu\omega^2\hat{y}^2.
$$

Determine el operador $\hat{L}_z = \hat{x}\hat{p}_y - \hat{y}\hat{p}_x$ en
términos de los operadores

$$
\hat{a}_1 = \sqrt{\frac{\mu\omega}{2\hbar}}\left(\hat{x} + \frac{i}{\mu\omega}\hat{p}_x\right) \quad\text{y}\quad \hat{a}_2 = \sqrt{\frac{\mu\omega}{2\hbar}}\left(\hat{y} + \frac{i}{\mu\omega}\hat{p}_y\right)
$$

y los correspondientes operadores de creación $\hat{a}_1^\dagger$ y
$\hat{a}_2^\dagger$.

{{< details "Solución" >}}

Al sumar y restar cada operador con su adjunto se despejan la posición y el
momento:

$$
\hat{x} = \sqrt{\frac{\hbar}{2\mu\omega}}\left(\hat{a}_1 + \hat{a}_1^\dagger\right), \qquad \hat{p}_x = -i\sqrt{\frac{\hbar\mu\omega}{2}}\left(\hat{a}_1 - \hat{a}_1^\dagger\right).
$$

Para $\hat{y}$ y $\hat{p}_y$ valen las mismas expresiones con $\hat{a}_2$. Al
reemplazar,

$$
\hat{L}_z = -\frac{i\hbar}{2}\left[\left(\hat{a}_1 + \hat{a}_1^\dagger\right)\left(\hat{a}_2 - \hat{a}_2^\dagger\right) - \left(\hat{a}_2 + \hat{a}_2^\dagger\right)\left(\hat{a}_1 - \hat{a}_1^\dagger\right)\right].
$$

Los operadores de los dos modos conmutan. Los términos $\hat{a}_1\hat{a}_2$ y
$\hat{a}_1^\dagger\hat{a}_2^\dagger$ se cancelan, y los otros aparecen dos
veces:

$$
\hat{L}_z = i\hbar\left(\hat{a}_1\hat{a}_2^\dagger - \hat{a}_1^\dagger\hat{a}_2\right).
$$

Cada término quita un cuanto de un modo y lo pone en el otro. Por eso
$\hat{L}_z$ conserva el número total de cuantos y conmuta con $\hat{H} =
\hbar\omega\left(\hat{a}_1^\dagger\hat{a}_1 + \hat{a}_2^\dagger\hat{a}_2 +
1\right)$.

{{< /details >}}

## Problema 3

Considerando una perturbación $\hat{H}_1 = b\hat{x}^2$ al hamiltoniano de un
oscilador armónico simple dado por

$$
\hat{H}_0 = \frac{\hat{p}^2}{2m} + \frac{1}{2}m\omega^2\hat{x}^2,
$$

determine el corrimiento de segundo orden para el autovalor de energía y el
autoestado dado por $n = 4$.

{{< details "Solución" >}}

En términos de los operadores de creación y aniquilación,

$$
\hat{H}_1 = \frac{b\hbar}{2m\omega}\left(\hat{a}^2 + \hat{a}^{\dagger 2} + 2\hat{a}^\dagger\hat{a} + 1\right).
$$

Desde $n = 4$, la perturbación solo conecta con $n = 2$ y $n = 6$:

$$
\langle 2|\hat{H}_1|4\rangle = \frac{b\hbar}{2m\omega}\sqrt{12}, \qquad \langle 6|\hat{H}_1|4\rangle = \frac{b\hbar}{2m\omega}\sqrt{30}.
$$

**Energía.** Las diferencias son $E_4 - E_2 = 2\hbar\omega$ y $E_4 - E_6 =
-2\hbar\omega$, así que

$$
E_4^{(2)} = \left(\frac{b\hbar}{2m\omega}\right)^2\left(\frac{12}{2\hbar\omega} - \frac{30}{2\hbar\omega}\right) = -\frac{9}{4}\frac{b^2\hbar}{m^2\omega^3}.
$$

El problema tiene solución exacta, y sirve para comprobarlo. El hamiltoniano
completo es un oscilador de frecuencia $\omega' = \omega\sqrt{1 +
2b/m\omega^2}$. Al desarrollar $\frac{9}{2}\hbar\omega'$ en potencias de $b$,

$$
E_4 = \frac{9}{2}\hbar\omega\left(1 + \frac{b}{m\omega^2} - \frac{b^2}{2m^2\omega^4} + \cdots\right).
$$

El término en $b^2$ es el mismo.

**Autoestado.** Se usa el parámetro sin dimensiones $\epsilon = b/(4m\omega^2)$.
La corrección de primer orden es

$$
|4^{(1)}\rangle = \epsilon\left(2\sqrt{3}\,|2\rangle - \sqrt{30}\,|6\rangle\right).
$$

En segundo orden, los coeficientes con $k \neq 4$ son

$$
c_k^{(2)} = \sum_{l \neq 4}\frac{\langle k|\hat{H}_1|l\rangle\langle l|\hat{H}_1|4\rangle}{(E_4 - E_k)(E_4 - E_l)} - \frac{\langle 4|\hat{H}_1|4\rangle\langle k|\hat{H}_1|4\rangle}{(E_4 - E_k)^2}.
$$

El coeficiente de $|4\rangle$ sale de la normalización: $c_4^{(2)} =
-\frac{1}{2}\langle 4^{(1)}|4^{(1)}\rangle = -21\epsilon^2$. Los estados $l$ que
contribuyen son 2 y 6, y se llega a

$$
|4^{(2)}\rangle = \epsilon^2\left(\sqrt{6}\,|0\rangle - 8\sqrt{3}\,|2\rangle - 21\,|4\rangle + 4\sqrt{30}\,|6\rangle + 2\sqrt{105}\,|8\rangle\right).
$$

{{< /details >}}

## Problema 4

Una partícula de masa $m$ está confinada en un pozo de potencial 2D,

$$
V(x,y) = \begin{cases} 0 & 0 < x < L,\ 0 < y < L \\ \infty & \text{en cualquier otro lado.} \end{cases}
$$

Determine el corrimiento de energía de primer orden para el estado fundamental y
el primer estado excitado cuando se aplica una perturbación

$$
\hat{H}_1 = \begin{cases} V_1 & 0 < x < L/2,\ 0 < y < L/2 \\ 0 & \text{en cualquier otro lado.} \end{cases}
$$

{{< details "Solución" >}}

Los estados sin perturbar son

$$
\psi_{n_x n_y}(x,y) = \frac{2}{L}\sin\frac{n_x\pi x}{L}\,\sin\frac{n_y\pi y}{L}, \qquad E_{n_x n_y} = \frac{\pi^2\hbar^2}{2mL^2}\left(n_x^2 + n_y^2\right).
$$

La perturbación es un producto de un factor en $x$ y otro en $y$. Basta conocer
las integrales de una dimensión

$$
I_{nn'} = \frac{2}{L}\int_0^{L/2}\sin\frac{n\pi x}{L}\,\sin\frac{n'\pi x}{L}\,dx.
$$

Resultan $I_{11} = I_{22} = \frac{1}{2}$ e $I_{12} = \frac{4}{3\pi}$.

**Estado fundamental.** No es degenerado:

$$
E_{11}^{(1)} = V_1 I_{11}^2 = \frac{V_1}{4}.
$$

**Primer estado excitado.** Los estados $\psi_{12}$ y $\psi_{21}$ tienen la
misma energía, $5\pi^2\hbar^2/2mL^2$. Hay que diagonalizar la perturbación entre
ellos. Los elementos diagonales son $V_1 I_{11}I_{22} = V_1/4$. El elemento
fuera de la diagonal es $V_1 I_{12}^2 = 16V_1/9\pi^2$. La matriz es

$$
W = V_1\begin{pmatrix} \dfrac{1}{4} & \dfrac{16}{9\pi^2} \\ \dfrac{16}{9\pi^2} & \dfrac{1}{4} \end{pmatrix}.
$$

Sus autovalores son los corrimientos:

$$
E_\pm^{(1)} = V_1\left(\frac{1}{4} \pm \frac{16}{9\pi^2}\right) \approx \begin{cases} 0{,}430\,V_1 \\ 0{,}070\,V_1. \end{cases}
$$

Los estados correspondientes son $(\psi_{12} \pm \psi_{21})/\sqrt{2}$. La
perturbación rompe la degeneración.

{{< /details >}}
