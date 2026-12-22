---
title: "Mecánica Cuántica I: examen parcial 2018-II"
layout: "exam"
exam: "Examen parcial"
semester: "2018-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1yRmHCh97E8OuJ_uzrPqyU47_oS7KmcRc/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 28 de setiembre de 2018, titulado «Primer Examen».

## Problema 1

Considere la matriz dada por

$$
\hat A=\begin{pmatrix}1&-i&0&i\\ i&1&-i&0\\ 0&i&1&-i\\ -i&0&i&1\end{pmatrix}
$$

- (a) Encuentre los autovalores $a_1$, $a_2$, $a_3$, $a_4$ y los autoestados
  $|a_1\rangle$, $|a_2\rangle$, $|a_3\rangle$ y $|a_4\rangle$.
- (b) ¿La matriz $\hat A$ es hermitiana?

{{< details "Solución" >}}

**(a) Autovalores.** Cada fila es la anterior desplazada un lugar. En una matriz
de este tipo los autovectores son $(1,w,w^2,w^3)$ con $w^4=1$. La primera fila
da el autovalor:

$$
a=1-iw+iw^3=1-iw+\frac{i}{w}
$$

Los cuatro valores de $w$ son $1$, $i$, $-1$ y $-i$:

| $w$  | Autovalor | Autoestado normalizado   |
| ---- | --------- | ------------------------ |
| $1$  | $a_1=1$   | $\frac{1}{2}(1,1,1,1)$   |
| $i$  | $a_2=3$   | $\frac{1}{2}(1,i,-1,-i)$ |
| $-1$ | $a_3=1$   | $\frac{1}{2}(1,-1,1,-1)$ |
| $-i$ | $a_4=-1$  | $\frac{1}{2}(1,-i,-1,i)$ |

La suma de los autovalores es $4$, igual a la traza. El autovalor $1$ es doble:
cualquier combinación de $|a_1\rangle$ y $|a_3\rangle$ también es autoestado.

**(b) Hermiticidad.** Sí. Los elementos de la diagonal son reales, y cada par
cumple $A_{jk}=A_{kj}^{\ast}$; por ejemplo, $A_{12}=-i$ y $A_{21}=i$. Por eso
los autovalores son reales y los autoestados se pueden elegir ortonormales.

{{< /details >}}

## Problema 2

Se tiene un sistema de partículas de espín $1$. Considere la forma matricial de
los autoestados $|1,+1\rangle$, $|1,0\rangle$ y $|1,-1\rangle$, y use las
condiciones de completez y ortogonalidad de dichos autoestados. Determine la
forma matricial de $\hat S^2$, $\hat S_z$, $\hat S_+$, $\hat S_-$, $\hat S_x$ y
$\hat S_y$.

{{< details "Solución" >}}

Los autoestados forman la base, en el orden $m=1,0,-1$:

$$
|1,+1\rangle=\begin{pmatrix}1\\0\\0\end{pmatrix},\qquad|1,0\rangle=\begin{pmatrix}0\\1\\0\end{pmatrix},\qquad|1,-1\rangle=\begin{pmatrix}0\\0\\1\end{pmatrix}
$$

Con la relación de completez, todo operador se escribe con sus elementos de
matriz:

$$
\hat O=\sum_{m',m}|1,m'\rangle\langle1,m'|\hat O|1,m\rangle\langle1,m|
$$

**Operadores diagonales.** Se cumple $\hat S^2|1,m\rangle=2\hbar^2|1,m\rangle$ y
$\hat S_z|1,m\rangle=m\hbar|1,m\rangle$. Por la ortogonalidad sólo quedan los
elementos con $m'=m$:

$$
\hat S^2=2\hbar^2\begin{pmatrix}1&0&0\\0&1&0\\0&0&1\end{pmatrix},\qquad\hat S_z=\hbar\begin{pmatrix}1&0&0\\0&0&0\\0&0&-1\end{pmatrix}
$$

**Operadores escalera.** De $\hat
S_\pm|1,m\rangle=\hbar\sqrt{2-m(m\pm1)}\,|1,m\pm1\rangle$, los elementos no
nulos valen $\sqrt2\,\hbar$:

$$
\hat S_+=\sqrt2\,\hbar\begin{pmatrix}0&1&0\\0&0&1\\0&0&0\end{pmatrix},\qquad\hat S_-=\sqrt2\,\hbar\begin{pmatrix}0&0&0\\1&0&0\\0&1&0\end{pmatrix}
$$

**Componentes transversales.** Con $\hat S_x=\frac12(\hat S_++\hat S_-)$ y $\hat
S_y=\frac{1}{2i}(\hat S_+-\hat S_-)$,

$$
\hat S_x=\frac{\hbar}{\sqrt2}\begin{pmatrix}0&1&0\\1&0&1\\0&1&0\end{pmatrix},\qquad\hat S_y=\frac{\hbar}{\sqrt2}\begin{pmatrix}0&-i&0\\i&0&-i\\0&i&0\end{pmatrix}
$$

{{< /details >}}

## Problema 3

Partículas de espín $1$ con momento magnético $\vec\mu=gq\hat{\vec S}/2m$ se
sitúan en un campo magnético $\vec B=(0,0,B_0)$. En el tiempo $t=0$ las
partículas están en el autoestado $|1,0\rangle$.

- (a) Determine el estado de las partículas en el tiempo $t$.
- (b) Calcule cómo varían en el tiempo los valores esperados $\langle\hat
  S_x\rangle$, $\langle\hat S_y\rangle$ y $\langle\hat S_z\rangle$.

{{< details "Solución" >}}

**(a) Estado.** El hamiltoniano sólo contiene $\hat S_z$:

$$
\hat H=-\vec\mu\cdot\vec B=-\omega_0\hat S_z,\qquad\omega_0=\frac{gqB_0}{2m}
$$

El operador de evolución agrega una fase a cada autoestado de $\hat S_z$:

$$
e^{-i\hat Ht/\hbar}|1,m\rangle=e^{im\omega_0t}|1,m\rangle
$$

Como $m=0$, la fase es $1$ y el estado no cambia:

$$
|\alpha(t)\rangle=|1,0\rangle
$$

**(b) Valores esperados.** El valor de $\langle\hat S_z\rangle$ es $m\hbar=0$.
Los operadores $\hat S_x$ y $\hat S_y$ son combinaciones de $\hat S_\pm$, que
cambian $m$ en una unidad, y sus elementos diagonales son nulos. Por tanto, en
todo instante

$$
\langle\hat S_x\rangle=\langle\hat S_y\rangle=\langle\hat S_z\rangle=0
$$

Ninguno varía en el tiempo. Eso no significa que el espín sea nulo, pues
$\langle\hat S_x^2\rangle=\langle\hat S_y^2\rangle=\hbar^2$. Para observar la
precesión hace falta un estado inicial que combine valores vecinos de $m$.

{{< /details >}}

## Problema 4

Se tiene un átomo de hidrógeno dentro de un campo magnético externo en la
dirección $z$, $\vec B=(0,0,B)$, cuyo hamiltoniano de espín es

$$
\hat H=\frac{2A}{\hbar^2}\hat{\vec S}_e\cdot\hat{\vec S}_p+\omega_e\hat S_{ez}-\omega_p\hat S_{pz}
$$

donde $\omega_e=\dfrac{eB}{2m_e}$ y $\omega_p=\dfrac{eB}{2m_p}$. Calcule los
autovalores del sistema.

{{< details "Solución" >}}

Se usa la base $|{+}{+}\rangle$, $|{+}{-}\rangle$, $|{-}{+}\rangle$,
$|{-}{-}\rangle$, donde el primer signo es el del electrón. El producto de
espines se escribe

$$
\hat{\vec S}_e\cdot\hat{\vec S}_p=\hat S_{ez}\hat S_{pz}+\frac12\left(\hat S_{e+}\hat S_{p-}+\hat S_{e-}\hat S_{p+}\right)
$$

El último término sólo mezcla $|{+}{-}\rangle$ con $|{-}{+}\rangle$. Si se
definen $\Delta=\frac{\hbar}{2}(\omega_e-\omega_p)$ y
$\Sigma=\frac{\hbar}{2}(\omega_e+\omega_p)$, la matriz es

$$
\hat H=\begin{pmatrix}\frac A2+\Delta&0&0&0\\[1ex]0&-\frac A2+\Sigma&A&0\\[1ex]0&A&-\frac A2-\Sigma&0\\[1ex]0&0&0&\frac A2-\Delta\end{pmatrix}
$$

**Estados sin mezcla.** Los estados $|{+}{+}\rangle$ y $|{-}{-}\rangle$ ya son
autoestados:

$$
E_1=\frac A2+\frac{\hbar}{2}(\omega_e-\omega_p),\qquad E_2=\frac A2-\frac{\hbar}{2}(\omega_e-\omega_p)
$$

**Bloque central.** Su ecuación secular es $\left(E+\frac
A2\right)^2=\Sigma^2+A^2$, de donde

$$
E_{3,4}=-\frac A2\pm\sqrt{A^2+\frac{\hbar^2}{4}(\omega_e+\omega_p)^2}
$$

**Límites.** Sin campo, tres niveles valen $\frac{A}{2}$ (el triplete) y uno
vale $-\frac{3A}{2}$ (el singlete). La diferencia, $2A$, es la que produce la
línea de $21$ cm del hidrógeno. Con un campo intenso, $\hbar\omega_e\gg A$, los
autoestados del bloque central tienden a $|{+}{-}\rangle$ y $|{-}{+}\rangle$.

{{< /details >}}
