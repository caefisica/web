---
title: "Mecánica Cuántica II: examen final 2022-I"
layout: "exam"
exam: "Examen final"
semester: "2022-I"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1u5LCStP4XWD0SFI3IcvcEpCC3O21Ep0q/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 12 de agosto de 2022. Tiempo: 5 horas.

## Problema 1

Los autovalores y los autoestados de energía de los electrones en un _quantum
dot_ parabólico son determinados, aproximadamente, usando el modelo del
oscilador armónico cuántico. Cuando un campo eléctrico externo es aplicado sobre
el _quantum dot_, el hamiltoniano perturbante está dado por

$$
\hat{H}_1 = -e\hat{x}E_0\exp\left(-\frac{t}{\tau}\right).
$$

Determine las amplitudes de probabilidad de las transiciones entre el autoestado
inicial $n = 2$ y los estados finales $n = 3$ y $n = 1$.

{{< details "Solución" >}}

El enunciado no dice cuándo empieza el campo. Aquí se toma que se enciende en
$t = 0$. En primer orden, la amplitud de la transición $i \to f$ es

$$
c_f(t) = -\frac{i}{\hbar}\int_0^t \langle f|\hat{H}_1(t')|i\rangle\,e^{i\omega_{fi}t'}\,dt', \qquad \omega_{fi} = \frac{E_f - E_i}{\hbar}.
$$

Con $\hat{x} = \sqrt{\hbar/2m\omega}\,(\hat{a} + \hat{a}^\dagger)$, los
elementos de matriz son

$$
\langle 3|\hat{x}|2\rangle = \sqrt{\frac{3\hbar}{2m\omega}}, \qquad \langle 1|\hat{x}|2\rangle = \sqrt{\frac{\hbar}{m\omega}}.
$$

Las frecuencias son $\omega_{32} = \omega$ y $\omega_{12} = -\omega$. Al
integrar,

$$
c_3(t) = \frac{ieE_0}{\hbar}\sqrt{\frac{3\hbar}{2m\omega}}\;\frac{1 - e^{-t/\tau}e^{i\omega t}}{1/\tau - i\omega},
$$

$$
c_1(t) = \frac{ieE_0}{\hbar}\sqrt{\frac{\hbar}{m\omega}}\;\frac{1 - e^{-t/\tau}e^{-i\omega t}}{1/\tau + i\omega}.
$$

Mucho después de $\tau$, las exponenciales desaparecen y las probabilidades
quedan constantes:

$$
P_{2\to 3} = \frac{3e^2E_0^2}{2m\hbar\omega}\,\frac{\tau^2}{1 + \omega^2\tau^2}, \qquad P_{2\to 1} = \frac{e^2E_0^2}{m\hbar\omega}\,\frac{\tau^2}{1 + \omega^2\tau^2}.
$$

La razón es $P_{2\to 3}/P_{2\to 1} = 3/2$. Las demás transiciones desde $n = 2$
están prohibidas en primer orden, porque $\hat{x}$ solo conecta estados vecinos.

{{< /details >}}

## Problema 2

Un _ensemble_ mixto de partículas de espín $1/2$ tiene dos polarizaciones. El 50
% del _ensemble_ posee una polarización en la dirección $|\hat{S}_z,+\rangle$ y
el 50 % en la dirección $|\hat{S}_x,+\rangle$. Este _ensemble_ atraviesa una
región de campo magnético orientado en $\vec{B} = (B_x, B_y, B_z)$. Determine la
susceptibilidad magnética del _ensemble_ durante el tiempo de vuelo dentro de la
región de este campo magnético.

{{< details "Solución" >}}

**Estado inicial.** La matriz densidad es

$$
\hat{\rho}_0 = \frac{1}{2}|\hat{S}_z,+\rangle\langle\hat{S}_z,+| + \frac{1}{2}|\hat{S}_x,+\rangle\langle\hat{S}_x,+| = \frac{1}{4}\begin{pmatrix} 3 & 1 \\ 1 & 1 \end{pmatrix}.
$$

Se escribe como $\hat{\rho}_0 = \frac{1}{2}(1 + \vec{P}_0\cdot\vec{\sigma})$,
con el vector de polarización $\vec{P}_0 = \left(\frac{1}{2}, 0,
\frac{1}{2}\right)$. Su módulo es $1/\sqrt{2} < 1$, porque el estado es mixto.

**Evolución.** Dentro del campo, $\hat{H} = -\gamma\,\hat{\vec{S}}\cdot\vec{B}$.
La ecuación $i\hbar\,\dot{\hat{\rho}} = [\hat{H},\hat{\rho}]$ da la precesión de
Larmor:

$$
\frac{d\vec{P}}{dt} = \gamma\,\vec{P}\times\vec{B}.
$$

Con $\hat{b} = \vec{B}/B$, un vector unitario, y $\alpha = \gamma Bt$, la
solución es

$$
\vec{P}(t) = \vec{P}_0\cos\alpha + (\vec{P}_0\times\hat{b})\sin\alpha + \hat{b}\,(\hat{b}\cdot\vec{P}_0)(1 - \cos\alpha).
$$

**Magnetización.** Si hay $N$ partículas por unidad de volumen,

$$
\vec{M}(t) = N\gamma\langle\hat{\vec{S}}\rangle = \frac{N\gamma\hbar}{2}\,\vec{P}(t).
$$

**Susceptibilidad.** El enunciado no la define. Aquí se usa la respuesta lineal
a un campo débil, $\chi_{ij} = \mu_0\,\partial M_i/\partial B_j$ en $\vec{B} =
0$. Cuando $\gamma Bt \ll 1$,

$$
\vec{M}(t) \approx \frac{N\gamma\hbar}{2}\left(\vec{P}_0 + \gamma t\,\vec{P}_0\times\vec{B}\right).
$$

El producto vectorial es $\vec{P}_0\times\vec{B} = \frac{1}{2}\left(-B_y,\ B_x -
B_z,\ B_y\right)$, de donde

$$
\chi(t) = \frac{\mu_0 N\gamma^2\hbar\,t}{4}\begin{pmatrix} 0 & -1 & 0 \\ 1 & 0 & -1 \\ 0 & 1 & 0 \end{pmatrix}.
$$

La susceptibilidad crece con el tiempo de vuelo. La matriz es antisimétrica
porque el campo solo hace girar los espines: la respuesta es siempre
perpendicular a $\vec{B}$. Para un campo que no es débil se usa la expresión
completa de $\vec{P}(t)$.

{{< /details >}}

## Problema 3

Usando el modelo _tight binding_ para una cadena de 4 y 5 átomos, cuyos
electrones de valencia son orbitales tipo $s$, con energía relativa $E_0 = 0$ eV
y energía de acoplamiento entre primeros vecinos $t = -1{,}0$ eV, cuyas matrices
están dadas por:

$$
\hat{H}_{4,4} = \begin{pmatrix} E_0 & t & 0 & 0 \\ t & E_0 & t & 0 \\ 0 & t & E_0 & t \\ 0 & 0 & t & E_0 \end{pmatrix} \quad\text{y}\quad \hat{H}_{5,5} = \begin{pmatrix} E_0 & t & 0 & 0 & 0 \\ t & E_0 & t & 0 & 0 \\ 0 & t & E_0 & t & 0 \\ 0 & 0 & t & E_0 & t \\ 0 & 0 & 0 & t & E_0 \end{pmatrix}.
$$

A partir del cálculo de los autovalores y los autoestados de energía de cada
cadena, determine la simetría de los autoestados y, observando la ocupación de
los mismos por los electrones de valencia, determine qué cadena tiene
comportamiento metálico o aislante. Determine la energía de Fermi, considerando
que ambos sistemas están a $T = 0$ K.

Sugerencia: para facilitar el análisis puede usar Python en Jupyter.

{{< details "Solución" >}}

Para una cadena abierta de $N$ átomos, los autovalores y los autoestados son

$$
E_k = E_0 + 2t\cos\frac{k\pi}{N+1}, \qquad c_j^{(k)} = \sqrt{\frac{2}{N+1}}\,\sin\frac{jk\pi}{N+1}, \qquad k = 1,\dots,N.
$$

Aquí $c_j^{(k)}$ es la amplitud en el átomo $j$. Al reflejar la cadena, $j \to
N + 1 - j$, la amplitud se multiplica por $(-1)^{k+1}$. Los estados con $k$
impar son simétricos y los de $k$ par son antisimétricos.

**Cadena de 4 átomos.**

| $k$ | $E_k$ (eV) | Autoestado                     | Simetría      | Electrones |
| --- | ---------- | ------------------------------ | ------------- | ---------- |
| 1   | −1,618     | (0,372; 0,602; 0,602; 0,372)   | simétrico     | 2          |
| 2   | −0,618     | (0,602; 0,372; −0,372; −0,602) | antisimétrico | 2          |
| 3   | 0,618      | (0,602; −0,372; −0,372; 0,602) | simétrico     | 0          |
| 4   | 1,618      | (0,372; −0,602; 0,602; −0,372) | antisimétrico | 0          |

Cada átomo aporta un electrón y cada nivel admite dos, uno por espín. Los 4
electrones llenan los dos primeros niveles. Entre el último nivel lleno y el
primero vacío hay una brecha de 1,236 eV, así que la cadena es **aislante**. A
$T = 0$ K, la energía de Fermi queda en el centro de la brecha: $E_F = 0$ eV.

**Cadena de 5 átomos.**

| $k$ | $E_k$ (eV) | Autoestado                            | Simetría      | Electrones |
| --- | ---------- | ------------------------------------- | ------------- | ---------- |
| 1   | −1,732     | (0,289; 0,500; 0,577; 0,500; 0,289)   | simétrico     | 2          |
| 2   | −1,000     | (0,500; 0,500; 0; −0,500; −0,500)     | antisimétrico | 2          |
| 3   | 0          | (0,577; 0; −0,577; 0; 0,577)          | simétrico     | 1          |
| 4   | 1,000      | (0,500; −0,500; 0; 0,500; −0,500)     | antisimétrico | 0          |
| 5   | 1,732      | (0,289; −0,500; 0,577; −0,500; 0,289) | simétrico     | 0          |

El quinto electrón ocupa a medias el nivel $k = 3$. Hay un estado libre con la
misma energía, así que la cadena tiene comportamiento **metálico**. La energía
de Fermi es la de ese nivel: $E_F = 0$ eV.

El cálculo se repite con estas líneas:

```python
import numpy as np

for n in (4, 5):
    h = -np.eye(n, k=1) - np.eye(n, k=-1)
    energias, estados = np.linalg.eigh(h)
    print(energias.round(3))
    print(estados.T.round(3))
```

El signo global de cada autoestado es arbitrario, y el programa puede dar el
opuesto.

{{< /details >}}

## Problema 4

Cuando se analiza la interacción coulombiana de dos fermiones, el hamiltoniano
en el formalismo de la segunda cuantización está dado por:

$$
\hat{H} = \frac{1}{2}\sum_{a,b,c,d} H_{a,b,c,d}\,b_a^\dagger b_b^\dagger b_c b_d
$$

donde

$$
H_{abcd} = \int d\vec{r}_1\,d\vec{r}_2\,\phi_a^\ast(\vec{r}_1)\,\phi_b^\ast(\vec{r}_2)\,\phi_c(\vec{r}_1)\,\phi_d(\vec{r}_2).
$$

Considerando que los fermiones están en los autoestados de energía $k$ y $m$,
respectivamente, el vector de estado de los dos fermiones está dado por

$$
|\alpha_{2F}\rangle = b_k^\dagger b_m^\dagger|0\rangle.
$$

El valor esperado de la interacción coulombiana está dado por

$$
\begin{aligned}
\langle\alpha_{2F}|\hat{H}|\alpha_{2F}\rangle &= \langle 0|b_m b_k\hat{H}b_k^\dagger b_m^\dagger|0\rangle \\
&= \frac{1}{2}\sum_{a,b,c,d} H_{a,b,c,d}\,\langle 0|b_m b_k b_a^\dagger b_b^\dagger b_c b_d b_k^\dagger b_m^\dagger|0\rangle.
\end{aligned}
$$

Demuestre que

$$
\begin{aligned}
\langle 0|b_m b_k b_a^\dagger b_b^\dagger b_c b_d b_k^\dagger b_m^\dagger|0\rangle ={}& \delta_{ak}\delta_{bm}\delta_{ck}\delta_{dm} + \delta_{am}\delta_{bk}\delta_{cm}\delta_{dk} \\
&- \delta_{am}\delta_{bk}\delta_{ck}\delta_{dm} - \delta_{ak}\delta_{bm}\delta_{cm}\delta_{dk}
\end{aligned}
$$

origina los términos de intercambio y correlación.

{{< details "Solución" >}}

**Sobre el enunciado.** En la integral, el original escribe $b_c(\vec{r}_1)$ en
lugar de $\phi_c(\vec{r}_1)$, y no escribe el potencial $V(\vec{r}_1 -
\vec{r}*2)$, que debe estar dentro de $H*{abcd}$. Además, con esa definición de
$H_{abcd}$ los operadores deben ir en el orden $b_a^\dagger b_b^\dagger b_d
b_c$. Con el orden impreso, $b_c b_d$, la igualdad pedida sale con el signo
global cambiado, porque $b_c b_d = -b_d b_c$. La demostración usa el orden $b_d
b_c$.

**Lado derecho.** Se usa $\{b_i, b_j^\dagger\} = \delta_{ij}$ y $b_i|0\rangle =
0$. Primero actúa $b_c$:

$$
b_c b_k^\dagger b_m^\dagger|0\rangle = \delta_{ck}\,b_m^\dagger|0\rangle - \delta_{cm}\,b_k^\dagger|0\rangle.
$$

Luego actúa $b_d$:

$$
b_d b_c b_k^\dagger b_m^\dagger|0\rangle = \left(\delta_{ck}\delta_{dm} - \delta_{cm}\delta_{dk}\right)|0\rangle.
$$

**Lado izquierdo.** Es el adjunto de la misma cuenta, con $a$ en lugar de $c$ y
$b$ en lugar de $d$:

$$
\langle 0|b_m b_k b_a^\dagger b_b^\dagger = \left(\delta_{ak}\delta_{bm} - \delta_{am}\delta_{bk}\right)\langle 0|.
$$

**Producto.** Al multiplicar los dos paréntesis,

$$
\begin{aligned}
\langle 0|b_m b_k b_a^\dagger b_b^\dagger b_d b_c b_k^\dagger b_m^\dagger|0\rangle ={}& \delta_{ak}\delta_{bm}\delta_{ck}\delta_{dm} + \delta_{am}\delta_{bk}\delta_{cm}\delta_{dk} \\
&- \delta_{am}\delta_{bk}\delta_{ck}\delta_{dm} - \delta_{ak}\delta_{bm}\delta_{cm}\delta_{dk}.
\end{aligned}
$$

**Valor esperado.** La suma sobre $a, b, c, d$ deja cuatro términos:

$$
\langle\hat{H}\rangle = \frac{1}{2}\left(H_{kmkm} + H_{mkmk} - H_{mkkm} - H_{kmmk}\right).
$$

Como $V(\vec{r}_1 - \vec{r}*2)$ no cambia al intercambiar las dos partículas,
$H*{mkmk} = H_{kmkm}$ y $H_{mkkm} = H_{kmmk}$. Entonces

$$
\langle\hat{H}\rangle = H_{kmkm} - H_{kmmk}.
$$

El primer término es el directo, la repulsión entre las dos densidades de carga:

$$
H_{kmkm} = \int d\vec{r}_1\,d\vec{r}_2\,|\phi_k(\vec{r}_1)|^2\,V(\vec{r}_1 - \vec{r}_2)\,|\phi_m(\vec{r}_2)|^2.
$$

El segundo es el de intercambio:

$$
H_{kmmk} = \int d\vec{r}_1\,d\vec{r}_2\,\phi_k^\ast(\vec{r}_1)\phi_m^\ast(\vec{r}_2)\,V(\vec{r}_1 - \vec{r}_2)\,\phi_m(\vec{r}_1)\phi_k(\vec{r}_2).
$$

Este no tiene análogo clásico: su signo negativo viene de la anticonmutación. El
enunciado llama «correlación» al término directo. Hoy se suele llamar energía de
correlación a lo que falta después de sumar estos dos términos, y no aparece con
un solo estado $b_k^\dagger b_m^\dagger|0\rangle$.

{{< /details >}}
