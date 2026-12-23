---
title: "Mecánica Cuántica II: examen final 2023-I"
layout: "exam"
exam: "Examen final"
semester: "2023-I"
author: "pablo-rivera"
date: 2026-12-23
draft: false
math: true
---

Examen del 7 de julio de 2023, de 14:00 a 17:00. La foto del original se corta
en el problema 3: falta el final de ese problema y puede faltar alguno más.

## Problema 1

Demuestre que:

$$
\frac{\hbar^2}{2m}\langle\vec{r}|\frac{1}{E - \hat{H}_0 \pm i\varepsilon}|\vec{r}'\rangle = -\frac{1}{4\pi}\frac{e^{\pm ik|\vec{r}-\vec{r}'|}}{|\vec{r}-\vec{r}'|}.
$$

{{< details "Solución" >}}

Aquí $\hat{H}_0 = \hat{p}^2/2m$ y $E = \hbar^2k^2/2m$. Sea $\vec{R} = \vec{r} -
\vec{r}'$ y $G_\pm$ el lado izquierdo.

**Base de momentos.** Los estados $|\vec{q}\rangle$, con
$\langle\vec{r}|\vec{q}\rangle = e^{i\vec{q}\cdot\vec{r}}/(2\pi)^{3/2}$, son
autoestados de $\hat{H}_0$. Al insertarlos,

$$
G_\pm = \frac{\hbar^2}{2m}\int\frac{d^3q}{(2\pi)^3}\,\frac{e^{i\vec{q}\cdot\vec{R}}}{\frac{\hbar^2}{2m}(k^2 - q^2) \pm i\varepsilon} = \int\frac{d^3q}{(2\pi)^3}\,\frac{e^{i\vec{q}\cdot\vec{R}}}{k^2 - q^2 \pm i\varepsilon'},
$$

con $\varepsilon' = 2m\varepsilon/\hbar^2$, que también tiende a $0^+$.

**Ángulos.** La integral angular da $4\pi\sin(qR)/qR$. El integrando que queda
es par en $q$, así que

$$
G_\pm = \frac{1}{4\pi^2R}\int_{-\infty}^{\infty}\frac{q\sin(qR)}{k^2 - q^2 \pm i\varepsilon'}\,dq = \frac{1}{4\pi^2 iR}\int_{-\infty}^{\infty}\frac{q\,e^{iqR}}{k^2 - q^2 \pm i\varepsilon'}\,dq.
$$

El último paso usa que la parte con $\cos(qR)$ es impar y se anula.

**Residuos.** Como $R > 0$, el contorno se cierra por el semiplano superior. Los
polos están en $q = \pm(k + i\eta)$ para el signo $+$ y en $q = \pm(k - i\eta)$
para el signo $-$, con $\eta \to 0^+$. Dentro del contorno queda solo $q = k$ en
el primer caso y $q = -k$ en el segundo. El residuo es

$$
\left.\frac{q\,e^{iqR}}{-2q}\right|_{q=\pm k} = -\frac{1}{2}e^{\pm ikR}.
$$

Entonces

$$
G_\pm = \frac{1}{4\pi^2iR}\,(2\pi i)\left(-\frac{1}{2}e^{\pm ikR}\right) = -\frac{1}{4\pi}\frac{e^{\pm ik|\vec{r}-\vec{r}'|}}{|\vec{r}-\vec{r}'|}.
$$

**Comprobación.** $G_\pm$ debe cumplir $(\nabla^2 + k^2)G_\pm =
\delta(\vec{R})$. Para $R \neq 0$,

$$
\nabla^2G_\pm = \frac{1}{R}\frac{d^2}{dR^2}(RG_\pm) = -k^2G_\pm.
$$

Cerca del origen, $G_\pm \approx -1/4\pi R$, y $\nabla^2(-1/4\pi R) =
\delta(\vec{R})$.

{{< /details >}}

## Problema 2

Explique el efecto Hall cuántico entero como la interacción de dos osciladores
armónicos acoplados mediante el potencial vectorial magnético. Relacione los
niveles de Landau con la cuantización de la conductancia.

{{< details "Solución" >}}

**Dos osciladores acoplados.** Un electrón de carga $-e$ se mueve en el plano
$xy$ con un campo $\vec{B} = B\hat{z}$. En el calibre simétrico, $\vec{A} =
\frac{B}{2}(-y, x, 0)$. Con $\omega_c = eB/m$,

$$
\begin{aligned}
\hat{H} &= \frac{(\hat{\vec{p}} + e\vec{A})^2}{2m} = \hat{H}_x + \hat{H}_y + \frac{\omega_c}{2}\hat{L}_z, \\
\hat{H}_x &= \frac{\hat{p}_x^2}{2m} + \frac{1}{2}m\left(\frac{\omega_c}{2}\right)^2\hat{x}^2,
\end{aligned}
$$

y $\hat{H}_y$ es igual con $y$ en lugar de $x$. Son dos osciladores de
frecuencia $\omega_c/2$. El término $\hat{L}_z = \hat{x}\hat{p}_y -
\hat{y}\hat{p}_x$ los acopla y viene del producto $\vec{A}\cdot\hat{\vec{p}}$.

**Niveles de Landau.** Los operadores $\hat a_\pm = (\hat a_x \mp i\hat
a_y)/\sqrt{2}$ desacoplan el sistema. Con $\hat N_\pm = \hat a_\pm^\dagger\hat
a_\pm$,

$$
\hat{H}_x + \hat{H}_y = \frac{\hbar\omega_c}{2}(\hat{N}_+ + \hat{N}_- + 1), \qquad \hat{L}_z = \hbar(\hat{N}_+ - \hat{N}_-).
$$

Al sumar, $\hat{N}_-$ se cancela:

$$
\hat{H} = \hbar\omega_c\left(\hat{N}_+ + \frac{1}{2}\right), \qquad E_n = \hbar\omega_c\left(n + \frac{1}{2}\right).
$$

**Degeneración.** La energía no depende de $n_-$, así que cada nivel tiene
muchos estados. En el nivel más bajo, la densidad del estado $n_-$ es máxima en
un anillo de radio $r$, con $r^2 = 2n_-\hbar/eB$. En una muestra de área $S =
\pi r^2$ caben

$$
N_\phi = \frac{eB}{h}S
$$

estados por nivel, uno por cada cuanto de flujo $h/e$. Los demás niveles tienen
la misma degeneración.

**Conductancia.** Si hay $\nu$ niveles llenos, la densidad de electrones es
$n_e = \nu eB/h$. Con un campo eléctrico $E_y$ en el plano, los electrones
derivan en la dirección $x$ con rapidez $E_y/B$. La corriente, en magnitud, es

$$
j_x = n_e e\,\frac{E_y}{B} = \nu\frac{e^2}{h}E_y \quad\Rightarrow\quad \sigma_{xy} = \nu\frac{e^2}{h}, \qquad \nu = 1, 2, 3, \dots
$$

El campo $B$ se cancela, y la conductancia de Hall solo depende de $e$, $h$ y un
entero. Con los niveles llenos no hay estados libres cercanos en energía, así
que $\sigma_{xx} = 0$. Aquí no se cuenta el espín: si sus dos orientaciones
tienen la misma energía, cada nivel cuenta doble.

**Mesetas.** El desorden de la muestra ensancha los niveles y localiza los
estados de energía alejada del centro de cada nivel. Mientras la energía de
Fermi pasa por estados localizados, estos no conducen y $\sigma_{xy}$ no cambia.
Por eso se miden mesetas y no solo puntos aislados.

**Comprobación.** La fórmula de Středa, con la energía de Fermi entre dos
niveles, da la misma magnitud:

$$
\sigma_{xy} = e\,\frac{\partial n_e}{\partial B} = e\,\frac{\partial}{\partial B}\left(\frac{\nu eB}{h}\right) = \nu\frac{e^2}{h}.
$$

{{< /details >}}

## Problema 3

Como el hamiltoniano de dos partículas con interacción Coulombiana, en el
enfoque de campo fermiónico, está dado por:

$$
\hat{H} = \frac{1}{2}\sum_{a,b,c,d} H_{abcd}\,b_a^\dagger b_b^\dagger b_d b_c,
$$

donde

$$
H_{abcd} = \iint d\vec{r}_1\,d\vec{r}_2\,\phi_a^\ast(\vec{r}_1)\,\phi_b^\ast(\vec{r}_2)\,\hat{H}_r(\vec{r}_1,\vec{r}_2)\,\phi_c(\vec{r}_1)\,\phi_d(\vec{r}_2)
$$

y

$$
\hat{H}_r = -\frac{\hbar^2}{2m}(\nabla_1^2 + \nabla_2^2) + \frac{1}{4\pi\varepsilon_0}\frac{e^2}{|\vec{r}_1 - \vec{r}_2|}.
$$

El valor esperado del sistema calculado con el vector de estado de 2 fermiones
está dado por

$$
\begin{aligned}
\langle\alpha_{2F}|\hat{H}|\alpha_{2F}\rangle &= \langle 0|b_m b_k\hat{H}b_k^\dagger b_m^\dagger|0\rangle \\
&= \langle 0|b_m b_k\frac{1}{2}\sum_{a,b,c,d} H_{abcd}\,b_a^\dagger b_b^\dagger b_d b_c b_k^\dagger b_m^\dagger|0\rangle
\end{aligned}
$$

_La foto se corta aquí._

{{< details "Solución" >}}

Falta la pregunta. Aquí se calcula el valor esperado que el enunciado prepara,
como en el problema 4 del [examen final 2022-I](../examen-final-2022-i/).

**Operadores.** Con $\{b_i, b_j^\dagger\} = \delta_{ij}$, $b_i|0\rangle = 0$ y
$k \neq m$,

$$
b_d b_c b_k^\dagger b_m^\dagger|0\rangle = (\delta_{ck}\delta_{dm} - \delta_{cm}\delta_{dk})|0\rangle,
$$

$$
\langle 0|b_m b_k b_a^\dagger b_b^\dagger = (\delta_{ak}\delta_{bm} - \delta_{am}\delta_{bk})\langle 0|.
$$

**Suma.** El producto deja cuatro términos:

$$
\langle\hat{H}\rangle = \frac{1}{2}\left(H_{kmkm} + H_{mkmk} - H_{kmmk} - H_{mkkm}\right).
$$

$\hat{H}_r$ no cambia al intercambiar las dos partículas. Entonces $H_{mkmk} =
H_{kmkm}$, $H_{mkkm} = H_{kmmk}$ y

$$
\langle\hat{H}\rangle = H_{kmkm} - H_{kmmk}.
$$

**Términos.** Los orbitales $\phi_k$ y $\phi_m$ son ortogonales, así que la
energía cinética no aparece en $H_{kmmk}$. Con $T_k =
\langle\phi_k|\hat{p}^2/2m|\phi_k\rangle$,

$$
\begin{aligned}
\langle\hat{H}\rangle ={}& T_k + T_m + \frac{e^2}{4\pi\varepsilon_0}\iint d\vec{r}_1\,d\vec{r}_2\,\frac{|\phi_k(\vec{r}_1)|^2\,|\phi_m(\vec{r}_2)|^2}{|\vec{r}_1 - \vec{r}_2|} \\
&- \frac{e^2}{4\pi\varepsilon_0}\iint d\vec{r}_1\,d\vec{r}_2\,\frac{\phi_k^\ast(\vec{r}_1)\,\phi_m^\ast(\vec{r}_2)\,\phi_m(\vec{r}_1)\,\phi_k(\vec{r}_2)}{|\vec{r}_1 - \vec{r}_2|}.
\end{aligned}
$$

La primera integral es la repulsión directa entre las dos nubes de carga. La
segunda es el término de intercambio, que existe porque los fermiones son
idénticos.

**Comprobación.** El determinante de Slater

$$
\Phi(\vec r_1,\vec r_2) = \frac{1}{\sqrt{2}}\left[\phi_k(\vec r_1)\,\phi_m(\vec r_2) - \phi_m(\vec r_1)\,\phi_k(\vec r_2)\right]
$$

da el mismo resultado: en $\langle\hat H_r\rangle$, los productos iguales suman
$H_{kmkm}$ y los cruzados restan $H_{kmmk}$.

{{< /details >}}
