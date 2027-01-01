---
title: "Mecánica Clásica II: tarea 5, 2022-I"
layout: "exam"
exam: "Tarea 5"
semester: "2022-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1W1VTg3ftvMHdUmVVdd471OaeIoI_h5IH/view"
date: 2027-01-01
draft: false
math: true
---

Transformaciones canónicas y corchetes de Poisson. Asignada con diez días de
plazo.

## Problema 1

**(a)** Demostrar que la transformación $Q=p$, $P=-q$ es canónica.

**(b)** Demostrar que la transformación $Q=q\tan p$, $P=\ln\sin p$ es canónica.

{{< details "Solución" >}}

Una transformación es canónica si conserva los corchetes de Poisson
fundamentales: basta verificar $\{Q,P\}_{q,p}=1$.

**(a)** Directamente:

$$
\{Q,P\}=\frac{\partial Q}{\partial q}\frac{\partial P}{\partial p}-\frac{\partial Q}{\partial p}\frac{\partial P}{\partial q}
=(0)(0)-(1)(-1)=1
$$

El intercambio de coordenada y momento, con el signo correcto, es canónico — la
prueba de que en la mecánica hamiltoniana la distinción entre posición y momento
es convencional, no fundamental.

**(b)** Las derivadas son

$$
\frac{\partial Q}{\partial q}=\tan p,
\quad
\frac{\partial Q}{\partial p}=q\sec^2p,
\quad
\frac{\partial P}{\partial q}=0,
\quad
\frac{\partial P}{\partial p}=\cot p
$$

y el corchete:

$$
\{Q,P\}=\tan p\cdot\cot p-q\sec^2p\cdot0=1
$$

canónica también. Detrás de este ejemplo aparentemente arbitrario hay una
función generatriz —toda transformación canónica unidimensional la tiene— y
encontrarla es el tema del problema siguiente.

{{< /details >}}

## Problema 2

Demostrar que la función generatriz

$$
S=\frac12\sqrt k\,q^2\cot Q
$$

da lugar a las transformaciones canónicas

$$
q=\sqrt{\frac{P}{\sqrt k}}\sin Q,
\qquad
p=\sqrt{mP\sqrt k}\cos Q
$$

donde $k$ y $m$ son constantes.

{{< details "Solución" >}}

La función es del tipo $S(q,Q)$, así que las relaciones de transformación son

$$
p=\frac{\partial S}{\partial q}=\sqrt k\,q\cot Q,
\qquad
P=-\frac{\partial S}{\partial Q}=\frac12\sqrt k\,q^2\csc^2Q
$$

De la segunda, $q^2=2P\sin^2Q/\sqrt k$, y tomando la raíz,

$$
q=\sqrt{\frac{2P}{\sqrt k}}\sin Q,
\qquad
p=\sqrt k\cot Q\,q=\sqrt{2P\sqrt k}\cos Q
$$

**Nota:** el par impreso en la hoja no lleva el factor $2$ dentro de las raíces
e inserta una $m$ en la segunda; tal como está impreso ni siquiera cumple
$\{q,p\}_{Q,P}=1$. El par correcto de arriba sí lo cumple, como se verifica en
una línea.

Es la transformación del oscilador armónico: con $H=p^2/(2m)+kq^2/2$ las nuevas
variables enderezan el movimiento, como muestra el capítulo de [transformaciones
canónicas]({{< relref "/apuntes/mecánica-clásica/4-transformaciones-canónicas" >}}).

{{< /details >}}

## Problema 3

Si $[F,G]$ es el corchete de Poisson, demostrar que

**(a)** $[AB,C]=A[B,C]+B[A,C]$

**(b)**
$\dfrac{d}{dt}[F,G]=\left[\dfrac{dF}{dt},G\right]+\left[F,\dfrac{dG}{dt}\right]$

{{< details "Solución" >}}

**(a)** Es la regla de Leibniz, heredada de las derivadas parciales que definen
el corchete:

$$
[AB,C]=\sum_i\left(\frac{\partial(AB)}{\partial q_i}\frac{\partial C}{\partial p_i}-\frac{\partial(AB)}{\partial p_i}\frac{\partial C}{\partial q_i}\right)
$$

cada derivada del producto se parte en dos:

$$
\frac{\partial(AB)}{\partial q_i}=A\frac{\partial B}{\partial q_i}+B\frac{\partial A}{\partial q_i}
$$

y reagrupando los cuatro términos salen exactamente $A[B,C]+B[A,C]$.

**(b)** Cada función depende del tiempo por dos vías: explícitamente y a través
de las coordenadas y momentos. La derivada total del corchete deriva sus
definiciones término a término:

$$
\frac{d}{dt}[F,G]=\left[\frac{\partial F}{\partial t},G\right]+\left[F,\frac{\partial G}{\partial t}\right]
+\sum_i\left(\frac{d}{dt}\frac{\partial F}{\partial q_i}\frac{\partial G}{\partial p_i}+\dots\right)
$$

y usando que la derivada temporal total conmuta con las parciales respecto de
$q$ y $p$, los términos se reagrupan en la identidad pedida. La lección física:
el corchete de dos constantes de movimiento es también constante de movimiento
—la base del álgebra de las simetrías.

{{< /details >}}

## Problema 4

Evaluar $[H,t]$ donde $H$ es la hamiltoniana y $t$ es el tiempo.

{{< details "Solución" >}}

Hay que leerlo con cuidado: el tiempo no es una variable del espacio de fases,
así que el corchete solo puede calcularse tratando $t$ como una función más de
$(q,p)$ —una función que no depende de ninguna de ellas. Todas sus derivadas
parciales se anulan:

$$
[H,t]=\sum_i\left(\frac{\partial H}{\partial q_i}\frac{\partial t}{\partial p_i}-\frac{\partial H}{\partial p_i}\frac{\partial t}{\partial q_i}\right)=0
$$

El tiempo es un parámetro, no una coordenada, y su corchete con cualquier
función del espacio de fases es cero. Que la pregunta parezca trivial es el
punto: en la mecánica hamiltoniana clásica el tiempo no es un observable.
Volverlo uno —en la mecánica relativista o en la cuántica— exige cambiar la
estructura misma de la teoría.

{{< /details >}}
