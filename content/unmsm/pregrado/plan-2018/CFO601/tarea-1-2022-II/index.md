---
title: "Electromagnetismo I: tarea 1, 2022-II"
layout: "exam"
exam: "Tarea 1"
semester: "2022-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1FA1Jz3amaOY8EFuGjFvzu4ZR3g-qWmNl/view"
date: 2027-01-01
draft: false
math: true
---

Álgebra de tensores y análisis vectorial: las identidades con las que se escribe
toda la teoría electromagnética.

## Problema 1

Considerando la convención de suma de Einstein
$\sum_{i,j}\varepsilon_{ijk}\delta_{ij}\equiv\varepsilon_{ijk}\delta_{ij}$
demostrar que:

**(a)** $\varepsilon_{ijk}\delta_{ij}=0$

**(b)** $\varepsilon_{ijk}\varepsilon_{ljk}=2\delta_{il}$

**(c)** $\varepsilon_{ijk}\varepsilon_{ijk}=6$

{{< details "Solución" >}}

**(a)** El símbolo $\delta_{ij}$ es simétrico en $i\leftrightarrow j$ y
$\varepsilon_{ijk}$ es antisimétrico. Renombrando los índices mudos:

$$
\varepsilon_{ijk}\delta_{ij}=\varepsilon_{jik}\delta_{ji}=-\varepsilon_{ijk}\delta_{ij}=0
$$

Toda contracción de un tensor simétrico con uno antisimétrico se anula —es la
mitad de las demostraciones de esta tarea.

**(b)** La identidad general del producto es
$\varepsilon_{ijk}\varepsilon_{lmn}=\delta_{il}\delta_{jm}\delta_{kn}+\cdots$,
el determinante de deltas. Contrayendo $m=j$ y $n=k$:

$$
\varepsilon_{ijk}\varepsilon_{ljk}=\delta_{il}\delta_{jj}\delta_{kk}-\delta_{il}\delta_{jk}\delta_{kj}-\delta_{ij}\delta_{jl}\delta_{kk}+\delta_{ij}\delta_{jk}\delta_{kl}+\delta_{ik}\delta_{jl}\delta_{kj}-\delta_{ik}\delta_{jj}\delta_{kl}
$$

Con $\delta_{jj}=\delta_{kk}=3$ y $\delta_{jk}\delta_{kj}=3$ los seis términos
dan
$9\delta_{il}-3\delta_{il}-3\delta_{il}+\delta_{il}+\delta_{il}-3\delta_{il}=2\delta_{il}$.
Sin álgebra: la suma solo sobrevive cuando $i=l$, y entonces hay exactamente dos
permutaciones de $(j,k)$, cada una aportando $+1$.

**(c)** Contrayendo (b) con $\delta_{il}$:
$\varepsilon_{ijk}\varepsilon_{ijk}=2\delta_{ii}=2\cdot3=6$ —las seis
permutaciones de $(1,2,3)$.

{{< /details >}}

## Problema 2

Haciendo uso del tensor de Levi-Civita demostrar que:

**(a)** $(\vec A\times\vec B)\cdot(\vec C\times\vec D)=(\vec A\cdot\vec C)(\vec
B\cdot\vec D)-(\vec B\cdot\vec C)(\vec A\cdot\vec D)$

**(b)** $(\vec A\times\vec B)\times(\vec C\times\vec D)=\vec C\left[(\vec
A\times\vec B)\cdot\vec D\right]-\vec D\left[(\vec A\times\vec B)\cdot\vec
C\right]$

{{< details "Solución" >}}

**(a)** Con $(\vec A\times\vec B)_i=\varepsilon_{ijk}A_jB_k$:

$$
(\vec A\times\vec B)\cdot(\vec C\times\vec D)=\varepsilon_{ijk}A_jB_k\,\varepsilon_{ilm}C_lD_m
$$

La contracción
$\varepsilon_{ijk}\varepsilon_{ilm}=\delta_{jl}\delta_{km}-\delta_{jm}\delta_{kl}$
da directamente

$$
(\delta_{jl}\delta_{km}-\delta_{jm}\delta_{kl})A_jB_kC_lD_m=(\vec A\cdot\vec C)(\vec B\cdot\vec D)-(\vec A\cdot\vec D)(\vec B\cdot\vec C)
$$

**(b)** Sea $\vec U=\vec A\times\vec B$. El doble producto vectorial es

$$
(\vec U\times(\vec C\times\vec D))_i=\varepsilon_{ijk}U_j\varepsilon_{klm}C_lD_m=(\delta_{il}\delta_{jm}-\delta_{im}\delta_{jl})U_jC_lD_m
$$

que es $C_i(\vec U\cdot\vec D)-D_i(\vec U\cdot\vec C)$, la identidad pedida.
Notar que aquí el factor del medio no se expande: la regla BAC-CAB se aplica
sobre el grupo $(\vec A\times\vec B)$ entero.

{{< /details >}}

## Problema 3

Teniendo en cuenta que $\nabla\cdot\vec v=\dfrac{\partial}{\partial x_i}v_i$ y
$(\nabla\times\vec v)_i=\varepsilon_{ijk}\dfrac{\partial}{\partial x_j}v_k$
demostrar:

**(a)** $\nabla\cdot(\nabla\times\vec F)=0$

**(b)** $\nabla\times\nabla\varphi=0$

**(c)** $\nabla\times(\nabla\times\vec F)=\nabla(\nabla\cdot\vec F)-\nabla^2\vec
F$

**(d)** $\nabla\times(\vec F\times\vec G)=(\nabla\cdot\vec G)\vec
F-(\nabla\cdot\vec F)\vec G+(\vec G\cdot\nabla)\vec F-(\vec F\cdot\nabla)\vec G$

{{< details "Solución" >}}

**(a)** $\nabla\cdot(\nabla\times\vec
F)=\partial_i(\varepsilon_{ijk}\partial_jF_k)=\varepsilon_{ijk}\partial_i\partial_jF_k=0$,
porque las derivadas parciales conmutan y el símbolo es antisimétrico.

**(b)** Igual:
$(\nabla\times\nabla\varphi)_i=\varepsilon_{ijk}\partial_j\partial_k\varphi=0$.
Estas dos identidades son la razón matemática de que el campo electrostático
tenga potencial: $\nabla\times\vec E=0$ permite escribir $\vec E=-\nabla\varphi$
sin contradecir nada.

**(c)** Aplicando la contracción de los dos épsilon,
$\varepsilon_{ijk}\partial_j(\varepsilon_{klm}\partial_lF_m)=(\delta_{il}\delta_{jm}-\delta_{im}\delta_{jl})\partial_j\partial_lF_m=\partial_i(\partial_lF_l)-\partial_j\partial_jF_i$,
que es exactamente $\nabla(\nabla\cdot\vec F)-\nabla^2\vec F$.

**(d)** Con la regla de Leibniz, $\partial_j$ actúa sobre cada factor por turno:

$$
\varepsilon_{ijk}\partial_j(\varepsilon_{klm}F_lG_m)=\varepsilon_{ijk}\varepsilon_{klm}\left(G_m\partial_jF_l+F_l\partial_jG_m\right)
$$

Expandiendo la contracción de los dos épsilon en cada pieza y reordenando se
obtienen los cuatro términos impresos. La lógica es siempre la misma: la
contracción de dos Levi-Civita es un par de deltas, y cada delta escoge qué
índice copiar.

{{< /details >}}

## Problema 4

Considerando su definición, demuestre la divergencia y el rotacional de un
vector.

{{< details "Solución" >}}

La divergencia se define como el flujo por unidad de volumen de una caja que
colapsa:

$$
\nabla\cdot\vec F=\lim_{\Delta V\to0}\frac{1}{\Delta V}\oint_S\vec F\cdot d\vec a
$$

Para una caja rectangular de lados $\Delta x,\Delta y,\Delta z$ centrada en
$(x,y,z)$, las caras perpendiculares a $x$ aportan $[F_x(x+\Delta
x/2)-F_x(x-\Delta x/2)]\Delta y\Delta z\approx\partial_xF_x\,\Delta V$, y
sumando las tres parejas:

$$
\nabla\cdot\vec F=\frac{\partial F_x}{\partial x}+\frac{\partial F_y}{\partial y}+\frac{\partial F_z}{\partial z}
$$

El rotacional se define componente a componente como la circulación por unidad
de área:

$$
(\nabla\times\vec F)_i=\lim_{\Delta S\to0}\frac{1}{\Delta S}\oint_C\vec F\cdot d\vec l
$$

Para un lazo en el plano $yz$, los dos pares de lados aportan
$(\partial_yF_z-\partial_zF_y)\Delta y\Delta z$, y la componente $x$ del
rotacional es $\partial_yF_z-\partial_zF_y$; el resto sigue por permutación
cíclica.

{{< /details >}}

## Problema 5

Demuestre que:

**(a)** $\displaystyle\int_S\nabla\varphi\times d\vec a=-\oint_C\varphi\,d\vec
l$

**(b)** $\displaystyle\int_V\nabla\varphi\,dv=\oint_S\varphi\,d\vec a$

**(c)** $\displaystyle\int_V\nabla\times\vec F\,dv=-\oint_S\vec F\times d\vec a$

**(d)** $\displaystyle\int_V\left[(\nabla\cdot\vec G)+\vec
G\cdot\nabla\right]\vec F\,dv=\oint_S\vec F(\vec G\cdot d\vec a)$

{{< details "Solución" >}}

El truco maestro de los cuatro es el mismo: introducir un vector constante
arbitrario $\vec c$ y aplicar los teoremas conocidos a la combinación escalar,
usando que $\vec c$ saldrá factorizado.

**(b)** Aplicando el teorema de Gauss a $\vec c\varphi$: $\int\nabla\cdot(\vec
c\varphi)dv=\vec c\cdot\int\nabla\varphi\,dv=\oint\vec c\varphi\cdot d\vec
a=\vec c\cdot\oint\varphi\,d\vec a$. Como vale para todo $\vec c$, los
integrandos vectoriales coinciden.

**(c)** Igual con $\vec c\times\vec F$ y la identidad $\nabla\cdot(\vec
c\times\vec F)=-\vec c\cdot(\nabla\times\vec F)$ para $\vec c$ constante.

**(a)** Es la versión de Stokes: aplicar el teorema de Stokes a $\varphi\vec c$
y usar $\nabla\times(\varphi\vec c)=\nabla\varphi\times\vec c$.

**(d)** Componente a componente es el teorema de Gauss sobre el flujo de
$F_i\vec G$: en efecto $\nabla\cdot(F_i\vec G)=F_i(\nabla\cdot\vec G)+\vec
G\cdot\nabla F_i$, y la integral de volumen de esa divergencia es el flujo de
$F_i\vec G$ a través de la superficie, es decir $\oint F_i(\vec G\cdot d\vec
a)$.

{{< /details >}}

## Problema 6

Halle el flujo del campo $\vec F=x\hat e_x+y\hat e_y+z\hat e_z$ a través de la
superficie exterior del cono circular con vértice en el origen de coordenadas,
cuyo radio de la base es $R$ y altura $h$, siendo el eje $Z^+$ el eje del cono.

{{< details "Solución" >}}

Sin integrar nada: el campo es la posición misma, $\vec F=\vec r$, radial desde
el vértice. Sobre el manto lateral del cono las líneas de campo corren a lo
largo de la superficie —cada generatriz es una línea de campo— así que el flujo
lateral es exactamente cero. Todo el flujo sale por la base, en $z=h$:

$$
\Phi=\int_{\text{base}}\vec F\cdot d\vec a=h\cdot\pi R^2=\pi R^2h
$$

De comprobación, el teorema de Gauss sobre el volumen cerrado: $\nabla\cdot\vec
F=3$ y el volumen del cono es $\pi R^2h/3$, así que el flujo total es $\pi R^2h$
—todo por la base, como debe ser.

{{< /details >}}

## Problema 7

La altura de una colina (en metros) está dada por
$h=3(2xy-3x^2-4y^2-18x+28y+12)$ donde $x$ e $y$ son las distancias (en
kilómetros) al este y al norte de un pueblo respectivamente. ¿Cuál es la
dirección en la que la pendiente es máxima para un punto situado a 1 km al norte
y a 1 km al este de dicho pueblo? ¿Cuál es el valor de esa pendiente máxima?

{{< details "Solución" >}}

La pendiente máxima es la magnitud del gradiente y su dirección es la del
gradiente. Las componentes:

$$
\frac{\partial h}{\partial x}=3(2y-6x-18),
\qquad
\frac{\partial h}{\partial y}=3(2x-8y+28)
$$

En $(x,y)=(1,1)$: $\partial h/\partial x=3(2-6-18)=-66$ y $\partial h/\partial
y=3(2-8+28)=66$, así que

$$
\nabla h=(-66,66)=66\sqrt2\left(-\frac{1}{\sqrt2},\frac{1}{\sqrt2}\right)
$$

La dirección de máxima pendiente es el noroeste, a 45° entre el oeste y el
norte, y el valor de la pendiente máxima es

$$
|\nabla h|=66\sqrt2\approx93.3\ \frac{\text{m}}{\text{km}}
$$

El signo importa físicamente: subiendo al noroeste se asciende lo más rápido
posible; al sureste se desciende igual de rápido, y a lo largo de la diagonal
noreste-sudoeste la altura no cambia —es la curva de nivel local.

{{< /details >}}
