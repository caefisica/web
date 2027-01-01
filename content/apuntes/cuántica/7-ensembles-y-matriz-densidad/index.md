---
title: "Ensembles y la matriz densidad"
description:
  "La matriz densidad de un ensemble mezclado, el vector de polarización de un
  sistema de espín 1/2, la precesión en un campo magnético y la susceptibilidad
  del ensemble."
lead:
  "La matriz densidad de un ensemble mezclado, el vector de polarización de un
  sistema de espín 1/2, la precesión en un campo magnético y la susceptibilidad
  del ensemble."
date: 2026-12-31T16:00:00-05:00
draft: false
weight: 70
contributors: ["andrea-palacios"]
types: ["física"]
---

Un haz de partículas que sale de un horno no está en un autoestado de espín: es
una mezcla estadística. La mecánica cuántica de un solo vector de estado no
alcanza para describirlo, porque no existe ningún vector cuyos valores esperados
reproduzcan los del haz. La herramienta correcta es la **matriz densidad**, y
con ella se describe la polarización, su evolución en un campo magnético y la
respuesta magnética del material.

## Puro y mezclado

Si el ensemble es la superposición estadística de estados $|\alpha_i\rangle$ con
probabilidades $w_i$, su matriz densidad es

$$
\hat\rho=\sum_iw_i|\alpha_i\rangle\langle\alpha_i|,
\qquad
\sum_iw_i=1. \tag{1}
$$

El valor esperado de cualquier observable es la media cuántica dentro de cada
estado, promediada con los pesos:

$$
\langle\hat A\rangle=\sum_iw_i\langle\alpha_i|\hat A|\alpha_i\rangle=\operatorname{Tr}(\hat\rho\hat A). \tag{2}
$$

Toda la información del ensemble está en $\hat\rho$. Sus propiedades la
caracterizan: es hermítica, de traza uno y semidefinida positiva. La pureza se
mide con

$$
\operatorname{Tr}(\hat\rho^2)=1\ \text{(puro)},\qquad
\operatorname{Tr}(\hat\rho^2)<1\ \text{(mezclado)}, \tag{3}
$$

y vale $1/d$ para la mezcla máxima en $d$ dimensiones. Un estado puro es el caso
particular $\hat\rho=|\alpha\rangle\langle\alpha|$, un proyector.

## El ejemplo del haz polarizado

Toma el ensemble de partículas de espín $1/2$ del curso: el 55 % polarizado en
$|S_z,+\rangle$ y el 45 % en $|S_x,+\rangle$. En la base de $S_z$, con
$|S_x,+\rangle=(|S_z,+\rangle+|S_z,-\rangle)/\sqrt2$,

$$
\hat\rho=0{,}55\begin{pmatrix}1&0\\0&0\end{pmatrix}
+\frac{0{,}45}{2}\begin{pmatrix}1&1\\1&1\end{pmatrix}
=\begin{pmatrix}0{,}775&0{,}225\\0{,}225&0{,}225\end{pmatrix}. \tag{4}
$$

La pureza es
$\operatorname{Tr}(\hat\rho^2)=0{,}775^2+0{,}225^2+2(0{,}225)^2\approx0{,}75$:
un ensemble parcialmente polarizado, ni puro ni despolarizado.

Todo sistema de espín $1/2$ admite la escritura

$$
\hat\rho=\frac12\left(\mathbb1+\vec P\cdot\vec\sigma\right), \tag{5}
$$

donde el **vector de polarización** $\vec P=\langle\vec\sigma\rangle$ tiene
componentes $P_i=\operatorname{Tr}(\hat\rho\sigma_i)$. Para el haz del ejemplo:

$$
P_x=2\operatorname{Re}\rho_{12}=0{,}45,\qquad
P_y=0,\qquad
P_z=\rho_{11}-\rho_{22}=0{,}55. \tag{6}
$$

La longitud $|\vec P|=0{,}71$ mide la polarización del haz: uno para un estado
puro, cero para el despolarizado. La identidad $|\vec
P|^2=2\operatorname{Tr}(\hat\rho^2)-1$ lo liga con la pureza.

## Evolución en un campo magnético

La matriz densidad evoluciona con la ecuación de von Neumann,

$$
i\hbar\frac{\mathrm d\hat\rho}{\mathrm dt}=[\hat H,\hat\rho], \tag{7}
$$

que es la versión estadística de la ecuación de Schrödinger. En un campo
magnético $\vec B$ el hamiltoniano de un espín es $\hat H=-\gamma\vec
B\cdot\hat{\vec S}$, con $\gamma$ la razón giromagnética. Al sustituir la
descomposición (5) y usar $[\sigma_i,\sigma_j]=2i\varepsilon_{ijk}\sigma_k$, la
ecuación de la matriz se convierte en una de precesión del vector:

$$
\frac{\mathrm d\vec P}{\mathrm dt}=-\gamma\,\vec B\times\vec P
=\gamma\,\vec P\times\vec B. \tag{8}
$$

La polarización gira alrededor del campo con la frecuencia de Larmor
$\omega=\gamma|\vec B|$, igual que un momento magnético clásico. La mezcla no
cambia la dinámica: cada componente del ensemble precesa igual, y la pureza se
conserva porque la evolución es unitaria.

## La respuesta magnética del ensemble

La magnetización es la densidad de momentos, $\vec M=n\gamma(\hbar/2)\vec P$ con
$n$ partículas por unidad de volumen. La precesión (8) explica la respuesta del
haz durante su tiempo de vuelo: una polarización que entra apuntando en una
dirección sale rotada en un ángulo $\gamma B\tau$, y la magnetización
transversal que aparece es proporcional al campo aplicado.

En equilibrio térmico la respuesta es más simple. Las poblaciones de los dos
niveles, separados por $\gamma\hbar B$, siguen el factor de Boltzmann y la
polarización de equilibrio a lo largo del campo es

$$
P_z=\tanh\frac{\gamma\hbar B}{2k_{\mathrm B}T}. \tag{9}
$$

A campos débiles frente a la temperatura, la tangente se linealiza y la
magnetización es proporcional al campo: $M=\chi B$ con la susceptibilidad de
Curie

$$
\chi=\frac{n}{k_{\mathrm B}T}\left(\frac{\gamma\hbar}{2}\right)^2. \tag{10}
$$

La dependencia como $1/T$ es la firma del paramagnetismo de espines: la
agitación térmica desordena los momentos y enfríar el material lo magnetiza. La
matriz densidad del equilibrio, $\hat\rho\propto e^{-\hat H/k_{\mathrm B}T}$,
contiene ese resultado como caso particular del formalismo.

## Problemas de práctica

- [Examen final
  2022-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-final-2022-I" >}}),
  problema 2: el ensemble mezclado de espines $1/2$ en el campo magnético, el
  mismo modelo de este capítulo.
- [Examen final
  2019-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-final-2019-I" >}}),
  problema 4: los valores esperados de un ensemble de bosones de espín 1.
- [Examen parcial
  2012-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2012-I" >}}),
  problema 6: la composición de ensembles de espín 1.
