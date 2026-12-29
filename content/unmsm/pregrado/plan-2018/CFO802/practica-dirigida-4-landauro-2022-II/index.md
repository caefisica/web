---
title: "Física del Estado Sólido I: práctica dirigida 4, 2022-II (Landauro)"
layout: "exam"
exam: "Práctica dirigida 4 (Landauro)"
semester: "2022-II"
author: "carlos-vladimir-landauro-saenz"
original: "https://drive.google.com/file/d/1X9fv2_tGj8jFHsLipQZrceMPFQVtwAmz/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Demuestre que cualquier vector de la red recíproca

$$
\vec{G} = n(h\vec{b}_1+k\vec{b}_2+l\vec{b}_3)
$$

es perpendicular al plano $(hkl)$. Nota: los vectores $\vec{b}_1$, $\vec{b}_2$,
$\vec{b}_3$ son los vectores base de la red recíproca y $n, h, k, l$ pertenecen
a los números enteros.

{{< details "Solución" >}}

Los vectores base cumplen $\vec{a}_i\cdot\vec{b}_j = 2\pi\delta_{ij}$. Por
definición de los índices de Miller, un plano $(hkl)$ corta los ejes cristalinos
en $\vec{a}_1/h$, $\vec{a}_2/k$ y $\vec{a}_3/l$. Dos vectores no paralelos
contenidos en el plano son

$$
\vec{u} = \frac{\vec{a}_1}{h}-\frac{\vec{a}_2}{k}, \qquad \vec{v} = \frac{\vec{a}_1}{h}-\frac{\vec{a}_3}{l}.
$$

Su producto escalar con $\vec{G}$ es

$$
\vec{G}\cdot\vec{u} = n\left(h\,\frac{2\pi}{h}-k\,\frac{2\pi}{k}\right) = 0, \qquad \vec{G}\cdot\vec{v} = n\left(h\,\frac{2\pi}{h}-l\,\frac{2\pi}{l}\right) = 0.
$$

$\vec{G}$ es perpendicular a dos vectores independientes del plano, y por tanto
al plano.

Si un índice es cero, el plano es paralelo al eje correspondiente. Por ejemplo,
con $l = 0$ se toma $\vec{v} = \vec{a}_3$, y $\vec{G}\cdot\vec{a}_3 = 2\pi nl =
0$.

{{< /details >}}

## Problema 2

Demuestre que la separación entre dos planos vecinos de la red viene dada por

$$
d = \frac{2\pi}{|\vec{G}^{\ast}_{hkl}|}
$$

donde $\vec{G}^{\ast}_{hkl}$ representa un vector de la red recíproca
perpendicular al plano $(hkl)$.

{{< details "Solución" >}}

Tomamos el vector más corto en esa dirección, $\vec{G}^{\ast}_{hkl} =
h\vec{b}_1+k\vec{b}_2+l\vec{b}_3$, con $h$, $k$ y $l$ sin factor común. Para un
punto de la red $\vec{R} = n_1\vec{a}_1+n_2\vec{a}_2+n_3\vec{a}_3$,

$$
\vec{G}^{\ast}_{hkl}\cdot\vec{R} = 2\pi(hn_1+kn_2+ln_3) = 2\pi m,
$$

con $m$ entero. Los puntos con el mismo $m$ están en un plano perpendicular a
$\vec{G}^{\ast}_{hkl}$, a la distancia del origen

$$
d_m = \frac{\vec{G}^{\ast}_{hkl}\cdot\vec{R}}{|\vec{G}^{\ast}_{hkl}|} = \frac{2\pi m}{|\vec{G}^{\ast}_{hkl}|}.
$$

Como $h$, $k$ y $l$ no tienen factor común, la suma $hn_1+kn_2+ln_3$ puede tomar
cualquier valor entero. Los planos vecinos tienen $m$ y $m+1$, y su separación
es

$$
d = d_{m+1}-d_m = \frac{2\pi}{|\vec{G}^{\ast}_{hkl}|}.
$$

{{< /details >}}

## Problema 3

Si los vectores ortogonales de longitud unidad son $\vec{e}_x$, $\vec{e}_y$ y
$\vec{e}_z$, los vectores de traslación primitivos de la red hexagonal compacta
(hcp) se pueden expresar por:

$$
\vec{a}_1 = \frac{\sqrt{3}}{2}a\vec{e}_x+\frac{a}{2}\vec{e}_y, \qquad \vec{a}_2 = -\frac{\sqrt{3}}{2}a\vec{e}_x+\frac{a}{2}\vec{e}_y, \qquad \vec{a}_3 = c\,\vec{e}_z.
$$

Obtenga los vectores unitarios de la red recíproca.

{{< details "Solución" >}}

El volumen de la celda es

$$
V = \vec{a}_1\cdot(\vec{a}_2\times\vec{a}_3) = \frac{\sqrt{3}}{2}a^2c.
$$

Los productos vectoriales son

$$
\vec{a}_2\times\vec{a}_3 = \frac{ac}{2}\vec{e}_x+\frac{\sqrt{3}\,ac}{2}\vec{e}_y, \qquad \vec{a}_3\times\vec{a}_1 = -\frac{ac}{2}\vec{e}_x+\frac{\sqrt{3}\,ac}{2}\vec{e}_y.
$$

Con $\vec{b}_1 = \dfrac{2\pi}{V}\,\vec{a}_2\times\vec{a}_3$ y las permutaciones
cíclicas,

$$
\vec{b}_1 = \frac{2\pi}{a}\left(\frac{1}{\sqrt{3}}\vec{e}_x+\vec{e}_y\right),
$$

$$
\vec{b}_2 = \frac{2\pi}{a}\left(-\frac{1}{\sqrt{3}}\vec{e}_x+\vec{e}_y\right),
$$

$$
\vec{b}_3 = \frac{2\pi}{c}\vec{e}_z.
$$

Cumplen $\vec{a}_i\cdot\vec{b}_j = 2\pi\delta_{ij}$. Los vectores $\vec{b}_1$ y
$\vec{b}_2$ tienen módulo $\dfrac{4\pi}{\sqrt{3}\,a}$ y forman $60^\circ$: la
red recíproca también es hexagonal, girada $30^\circ$ respecto de la directa.

{{< /details >}}

## Problema 4

Mientras que la relación de Bragg da solo información sobre el ángulo de
dispersión $2\theta$, el factor de estructura $S_{hkl}$ de la red proporciona
información sobre la intensidad de los picos de reflexión
($I_{hkl}\propto|S_{hkl}|^2$). ¿Cuál es la condición de no extinción de un pico
de reflexión $hkl$ para el caso de (a) una red primitiva cúbica simple, (b) de
cara y (c) de cuerpo centradas?

{{< details "Solución" >}}

Con átomos iguales de factor de forma $f$ en las posiciones $(x_j, y_j, z_j)$ de
la celda cúbica,

$$
S_{hkl} = f\sum_j e^{-2\pi i(hx_j+ky_j+lz_j)}.
$$

**(a) Cúbica simple.** Hay un átomo en $(0,0,0)$ y $S_{hkl} = f$. Ningún pico se
extingue.

**(b) Centrada en las caras.** Los átomos están en $(0,0,0)$,
$(\frac{1}{2},\frac{1}{2},0)$, $(\frac{1}{2},0,\frac{1}{2})$ y
$(0,\frac{1}{2},\frac{1}{2})$:

$$
S_{hkl} = f\left[1+(-1)^{h+k}+(-1)^{h+l}+(-1)^{k+l}\right].
$$

Vale $4f$ si $h$, $k$ y $l$ son todos pares o todos impares, y cero si están
mezclados.

**(c) Centrada en el cuerpo.** Los átomos están en $(0,0,0)$ y
$(\frac{1}{2},\frac{1}{2},\frac{1}{2})$:

$$
S_{hkl} = f\left[1+(-1)^{h+k+l}\right].
$$

Vale $2f$ si $h+k+l$ es par y cero si es impar.

{{< /details >}}

## Problema 5

Indexación de estructuras cúbicas.

- (a) Para indexar sustancias con estructura cúbica se considera la suma
  cuadrática $\Sigma = h^2+k^2+l^2$. Construya una tabla de los valores $hkl$
  correspondientes a valores de $\Sigma$ de 1 a 20. ¿Por qué en este caso es
  suficiente considerar solo tripletes de $hkl$ tales que $h\ge k\ge l$?
- (b) ¿Por qué a partir de la identificación de los picos de reflexión con
  $\operatorname{sen}^2\theta$ se puede conocer si la sustancia bajo
  investigación posee una red cúbica y determinar el tipo específico (SC, FCC,
  BCC)?

{{< details "Solución" >}}

**(a)** La tabla incluye qué redes muestran cada pico, según las condiciones del
[problema 4](#problema-4).

| $\Sigma$ |   $hkl$   | SC  | BCC | FCC |
| :------: | :-------: | :-: | :-: | :-: |
|    1     |    100    | sí  | no  | no  |
|    2     |    110    | sí  | sí  | no  |
|    3     |    111    | sí  | no  | sí  |
|    4     |    200    | sí  | sí  | sí  |
|    5     |    210    | sí  | no  | no  |
|    6     |    211    | sí  | sí  | no  |
|    7     | no existe | no  | no  | no  |
|    8     |    220    | sí  | sí  | sí  |
|    9     | 300, 221  | sí  | no  | no  |
|    10    |    310    | sí  | sí  | no  |
|    11    |    311    | sí  | no  | sí  |
|    12    |    222    | sí  | sí  | sí  |
|    13    |    320    | sí  | no  | no  |
|    14    |    321    | sí  | sí  | no  |
|    15    | no existe | no  | no  | no  |
|    16    |    400    | sí  | sí  | sí  |
|    17    | 410, 322  | sí  | no  | no  |
|    18    | 411, 330  | sí  | sí  | no  |
|    19    |    331    | sí  | no  | sí  |
|    20    |    420    | sí  | sí  | sí  |

Basta con $h\ge k\ge l$ porque, en un cristal cúbico, permutar los índices o
cambiarles el signo da planos equivalentes por simetría. Tienen el mismo
$\Sigma$, la misma separación y el mismo ángulo.

**(b)** En una red cúbica $d_{hkl} = a/\sqrt{\Sigma}$. La ley de Bragg,
$2d\operatorname{sen}\theta = \lambda$, da

$$
\operatorname{sen}^2\theta = \frac{\lambda^2}{4a^2}\,\Sigma.
$$

Los valores medidos de $\operatorname{sen}^2\theta$ deben estar entre sí como
números enteros. Si no lo están, la red no es cúbica. Si lo están, la sucesión
de enteros identifica el tipo:

- SC: 1, 2, 3, 4, 5, 6, 8, 9…
- BCC: 2, 4, 6, 8, 10, 12, 14, 16…
- FCC: 3, 4, 8, 11, 12, 16, 19, 20…

SC y BCC tienen los mismos cocientes al principio, pero en SC falta el séptimo
valor. El factor común da además la constante de red.

{{< /details >}}

## Problema 6

Una celda elemental de la estructura tipo diamante pertenece a los sistemas
cristalinos cúbicos y contiene ocho átomos del mismo tipo y sus posiciones están
dadas por:

- $(0,0,0)$, $(1/2,1/2,0)$, $(1/2,0,1/2)$, $(0,1/2,1/2)$
- $(1/4,1/4,1/4)$, $(3/4,3/4,1/4)$, $(3/4,1/4,3/4)$, $(1/4,3/4,3/4)$

Calcule el factor de estructura $S_{hkl}$ y $|S_{hkl}|^2$.

{{< details "Solución" >}}

Las cuatro últimas posiciones son las cuatro primeras desplazadas en
$(\frac{1}{4},\frac{1}{4},\frac{1}{4})$. El factor de estructura es el producto
del factor de la red fcc y el de la base de dos átomos:

$$
S_{hkl} = f\left[1+(-1)^{h+k}+(-1)^{h+l}+(-1)^{k+l}\right]\left[1+e^{-i\pi(h+k+l)/2}\right].
$$

El primer corchete vale 4 si los índices son todos pares o todos impares, y cero
si están mezclados. El cuadrado del segundo es

$$
\left|1+e^{-i\pi(h+k+l)/2}\right|^2 = 4\cos^2\left[\frac{\pi(h+k+l)}{4}\right].
$$

Entonces:

| Índices                 | $S_{hkl}$ | $\lvert S_{hkl}\rvert^2$ |
| :---------------------- | :-------: | :----------------------: |
| mezclados               |    $0$    |           $0$            |
| impares, $h+k+l = 4m+1$ | $4f(1-i)$ |         $32f^2$          |
| impares, $h+k+l = 4m+3$ | $4f(1+i)$ |         $32f^2$          |
| pares, $h+k+l = 4m$     |   $8f$    |         $64f^2$          |
| pares, $h+k+l = 4m+2$   |    $0$    |           $0$            |

Por eso en el diamante faltan picos permitidos en la red fcc, como el $(200)$ y
el $(222)$.

{{< /details >}}

## Problema 7

El cloruro de sodio (NaCl) tiene una red cúbica con cuatro iones $\text{Na}^+$ y
cuatro iones $\text{Cl}^-$ por celda unitaria. Adicionalmente, los iones
$\text{Na}^+$ ocupan las esquinas de la celda unitaria, así como el centro del
plano, mientras que los iones $\text{Cl}^-$ ocupan el centro del cubo, así como
el punto medio de cada arista.

Esta estructura también puede ser producida con ocho iones en la celda unitaria
de NaCl de la siguiente forma:

- $\text{Na}^+$: $(0,0,0)$, $(1/2,1/2,0)$, $(1/2,0,1/2)$, $(0,1/2,1/2)$
- $\text{Cl}^-$: $(0,1/2,0)$, $(1/2,0,0)$, $(0,0,1/2)$, $(1/2,1/2,1/2)$

Calcule:

- (a) El factor de estructura $S_{hkl}$, asumiendo que los factores de forma
  atómicos de Na y Cl son expresados por $f_{\text{Na}}$ y $f_{\text{Cl}}$,
  respectivamente.
- (b) Determine los factores de estructura y sus cuadrados para los planos
  $(111)$ y $(200)$.

{{< details "Solución" >}}

**(a)** Las posiciones del $\text{Cl}^-$ son las del $\text{Na}^+$ desplazadas
en $(\frac{1}{2},\frac{1}{2},\frac{1}{2})$, salvo vectores de la red. Entonces

$$
S_{hkl} = \left[1+(-1)^{h+k}+(-1)^{h+l}+(-1)^{k+l}\right]\left[f_{\text{Na}}+(-1)^{h+k+l}f_{\text{Cl}}\right].
$$

Hay tres casos:

- Índices mezclados: $S_{hkl} = 0$.
- Todos pares: $S_{hkl} = 4(f_{\text{Na}}+f_{\text{Cl}})$.
- Todos impares: $S_{hkl} = 4(f_{\text{Na}}-f_{\text{Cl}})$.

**(b)** Para $(111)$, con índices impares,

$$
S_{111} = 4(f_{\text{Na}}-f_{\text{Cl}}), \qquad |S_{111}|^2 = 16(f_{\text{Na}}-f_{\text{Cl}})^2.
$$

Para $(200)$, con índices pares,

$$
S_{200} = 4(f_{\text{Na}}+f_{\text{Cl}}), \qquad |S_{200}|^2 = 16(f_{\text{Na}}+f_{\text{Cl}})^2.
$$

El pico $(111)$ es mucho más débil que el $(200)$: en el primero los dos tipos
de iones dispersan en oposición de fase.

{{< /details >}}

## Problema 8

Se sabe que una celda hexagonal compacta contiene dos átomos del mismo tipo
ubicados en las posiciones $(0,0,0)$ y $(1/3,2/3,1/2)$. Determine el factor de
estructura $S_{hkl}$.

{{< details "Solución" >}}

$$
S_{hkl} = f\left[1+e^{-2\pi i\left(\frac{h+2k}{3}+\frac{l}{2}\right)}\right].
$$

Su cuadrado es

$$
|S_{hkl}|^2 = 4f^2\cos^2\left[\pi\left(\frac{h+2k}{3}+\frac{l}{2}\right)\right].
$$

|  $h+2k$  |  $l$  | $\lvert S_{hkl}\rvert^2$ |
| :------: | :---: | :----------------------: |
|   $3m$   |  par  |          $4f^2$          |
|   $3m$   | impar |           $0$            |
| $3m\pm1$ |  par  |          $f^2$           |
| $3m\pm1$ | impar |          $3f^2$          |

El pico $(001)$, por ejemplo, se extingue y el $(002)$ es intenso.

{{< /details >}}

## Problema 9

Determine la máxima frecuencia de una emisión de rayos X causada por un electrón
viajando con una energía cinética de $75000\ \text{eV}$.

{{< details "Solución" >}}

La frecuencia es máxima cuando el electrón entrega toda su energía a un solo
fotón:

$$
\nu_{\text{máx}} = \frac{K}{h} = \frac{7{,}5\times10^4\ \text{eV}}{4{,}136\times10^{-15}\ \text{eV·s}} = 1{,}81\times10^{19}\ \text{Hz}.
$$

{{< /details >}}

## Problema 10

Un electrón es acelerado a través de una diferencia de potencial de
$500\ \text{V}$. Encuentre la longitud de onda mínima de los rayos X que podrían
ser emitidos por el electrón.

{{< details "Solución" >}}

El electrón adquiere $500\ \text{eV}$. La longitud de onda es mínima si toda esa
energía pasa a un fotón:

$$
\lambda_{\text{mín}} = \frac{hc}{eV} = \frac{1240\ \text{eV·nm}}{500\ \text{eV}} = 2{,}48\ \text{nm}.
$$

{{< /details >}}

## Problema 11

Para los siguientes niveles de energía del molibdeno (Mo), determine la mayor
frecuencia característica de los rayos X.

{{< svg src="niveles-mo.typ" alt="Tres niveles de energía: n igual a 3 con menos 0,5 keV, n igual a 2 con menos 3,0 keV y n igual a 1 con menos 20,0 keV." >}}

{{< details "Solución" >}}

La mayor frecuencia corresponde a la transición de mayor energía, de $n = 3$ a
$n = 1$:

$$
\Delta E = -0{,}5-(-20{,}0) = 19{,}5\ \text{keV},
$$

$$
\nu = \frac{\Delta E}{h} = \frac{1{,}95\times10^4\ \text{eV}}{4{,}136\times10^{-15}\ \text{eV·s}} = 4{,}71\times10^{18}\ \text{Hz}.
$$

Es la línea $K_\beta$ del molibdeno.

{{< /details >}}

## Problema 12

Utilizando la ley de Bragg, calcule los ángulos de difracción de los tres
primeros picos del espectro de difracción de polvos de aluminio. Considere que
este material cristaliza con una estructura FCC con parámetro de red $a =
0{,}404\ \text{nm}$. La radiación utilizada para el experimento de difracción de
rayos X es de $\lambda = 0{,}1542\ \text{nm}$.

{{< details "Solución" >}}

En una red FCC los tres primeros picos son $(111)$, $(200)$ y $(220)$. Con $d =
a/\sqrt{\Sigma}$, la ley de Bragg da

$$
\operatorname{sen}\theta = \frac{\lambda\sqrt{\Sigma}}{2a} = 0{,}1908\sqrt{\Sigma}.
$$

| $hkl$ | $\Sigma$ | $\operatorname{sen}\theta$ |    $\theta$    |   $2\theta$    |
| :---: | :------: | :------------------------: | :------------: | :------------: |
|  111  |    3     |         $0{,}3305$         | $19{,}3^\circ$ | $38{,}6^\circ$ |
|  200  |    4     |         $0{,}3817$         | $22{,}4^\circ$ | $44{,}9^\circ$ |
|  220  |    8     |         $0{,}5398$         | $32{,}7^\circ$ | $65{,}3^\circ$ |

{{< /details >}}

## Problema 13

Determine los ángulos de difracción para los tres primeros picos del patrón de
difracción de rayos X del polvo de Fe-$\alpha$. Considere que para el
experimento se ha empleado radiación $K_\alpha$ del Cu ($\lambda =
0{,}1542\ \text{nm}$). El sistema Fe-$\alpha$ tiene una estructura BCC.
Considere que la estructura es compacta y que el radio atómico de los átomos de
Fe es $0{,}124\ \text{nm}$.

{{< details "Solución" >}}

En la estructura BCC compacta los átomos se tocan a lo largo de la diagonal del
cubo, $\sqrt{3}a = 4r$:

$$
a = \frac{4(0{,}124)}{\sqrt{3}} = 0{,}286\ \text{nm}.
$$

Los tres primeros picos cumplen $h+k+l$ par: $(110)$, $(200)$ y $(211)$.
Entonces $\operatorname{sen}\theta = \dfrac{\lambda\sqrt{\Sigma}}{2a} =
0{,}2692\sqrt{\Sigma}$.

| $hkl$ | $\Sigma$ | $\operatorname{sen}\theta$ |    $\theta$    |   $2\theta$    |
| :---: | :------: | :------------------------: | :------------: | :------------: |
|  110  |    2     |         $0{,}3808$         | $22{,}4^\circ$ | $44{,}8^\circ$ |
|  200  |    4     |         $0{,}5385$         | $32{,}6^\circ$ | $65{,}2^\circ$ |
|  211  |    6     |         $0{,}6595$         | $41{,}3^\circ$ | $82{,}5^\circ$ |

{{< /details >}}

## Problema 14

Cuando se mide el patrón de difracción de óxido de magnesio (MgO) en polvo
empleando radiación Cu-$K_\alpha$ ($\lambda = 0{,}1542\ \text{nm}$), se obtienen
diez picos de difracción en los ángulos de dispersión ($2\theta$), como se
muestra abajo. Indexe el patrón y determine el parámetro de red considerando que
la estructura de MgO tiene la estructura tipo NaCl.

$2\theta$ (grados): $36{,}93$; $42{,}91$; $62{,}30$; $74{,}64$; $78{,}64$;
$94{,}06$; $105{,}75$; $109{,}78$; $127{,}29$; $143{,}77$.

{{< details "Solución" >}}

La estructura tipo NaCl tiene una red FCC, así que los picos tienen los índices
todos pares o todos impares: $\Sigma = 3, 4, 8, 11, 12, 16, 19, 20, 24, 27$. Son
justo diez. Para cada pico se calcula $a =
\dfrac{\lambda\sqrt{\Sigma}}{2\operatorname{sen}\theta}$.

|    $2\theta$     | $\operatorname{sen}^2\theta$ | $\Sigma$ |   $hkl$   |  $a$ (nm)  |
| :--------------: | :--------------------------: | :------: | :-------: | :--------: |
| $36{,}93^\circ$  |          $0{,}1003$          |    3     |    111    | $0{,}4216$ |
| $42{,}91^\circ$  |          $0{,}1338$          |    4     |    200    | $0{,}4216$ |
| $62{,}30^\circ$  |          $0{,}2676$          |    8     |    220    | $0{,}4216$ |
| $74{,}64^\circ$  |          $0{,}3676$          |    11    |    311    | $0{,}4218$ |
| $78{,}64^\circ$  |          $0{,}4015$          |    12    |    222    | $0{,}4215$ |
| $94{,}06^\circ$  |          $0{,}5354$          |    16    |    400    | $0{,}4215$ |
| $105{,}75^\circ$ |          $0{,}6357$          |    19    |    331    | $0{,}4215$ |
| $109{,}78^\circ$ |          $0{,}6692$          |    20    |    420    | $0{,}4215$ |
| $127{,}29^\circ$ |          $0{,}8029$          |    24    |    422    | $0{,}4215$ |
| $143{,}77^\circ$ |          $0{,}9033$          |    27    | 511 y 333 | $0{,}4215$ |

El cociente $\operatorname{sen}^2\theta/\Sigma$ es casi constante, lo que
respalda la asignación. La mediana de los diez valores de $a$ es
$0{,}4215\ \text{nm}$.

{{< /details >}}

## Problema 15

Cuando se mide el patrón de difracción de cloruro de potasio (KCl) en polvo
empleando radiación Cu-$K_\alpha$ ($\lambda = 0{,}1542\ \text{nm}$), se obtienen
doce picos de difracción en los ángulos de dispersión ($2\theta$), como se
muestra abajo. Indexe el patrón y determine el parámetro de red considerando que
la estructura de KCl tiene la estructura tipo NaCl.

$2\theta$ (grados): $24{,}48$; $28{,}35$; $40{,}50$; $47{,}92$; $50{,}18$;
$58{,}66$; $66{,}39$; $73{,}54$; $87{,}68$; $94{,}58$; $101{,}51$; $108{,}65$.

{{< details "Solución" >}}

Se procede como en el [problema 14](#problema-14). El primer pico corresponde a
$\Sigma = 3$, y con él los demás valores de $\Sigma$ salen de los cocientes de
$\operatorname{sen}^2\theta$.

|    $2\theta$     | $\operatorname{sen}^2\theta$ | $\Sigma$ |   $hkl$   |  $a$ (nm)  |
| :--------------: | :--------------------------: | :------: | :-------: | :--------: |
| $24{,}48^\circ$  |          $0{,}0449$          |    3     |    111    | $0{,}6299$ |
| $28{,}35^\circ$  |          $0{,}0600$          |    4     |    200    | $0{,}6297$ |
| $40{,}50^\circ$  |          $0{,}1198$          |    8     |    220    | $0{,}6301$ |
| $47{,}92^\circ$  |          $0{,}1649$          |    11    |    311    | $0{,}6297$ |
| $50{,}18^\circ$  |          $0{,}1798$          |    12    |    222    | $0{,}6298$ |
| $58{,}66^\circ$  |          $0{,}2399$          |    16    |    400    | $0{,}6296$ |
| $66{,}39^\circ$  |          $0{,}2997$          |    20    |    420    | $0{,}6298$ |
| $73{,}54^\circ$  |          $0{,}3583$          |    24    |    422    | $0{,}6310$ |
| $87{,}68^\circ$  |          $0{,}4798$          |    32    |    440    | $0{,}6297$ |
| $94{,}58^\circ$  |          $0{,}5399$          |    36    | 600 y 442 | $0{,}6296$ |
| $101{,}51^\circ$ |          $0{,}5998$          |    40    |    620    | $0{,}6296$ |
| $108{,}65^\circ$ |          $0{,}6599$          |    44    |    622    | $0{,}6296$ |

El parámetro de red es $a = 0{,}630\ \text{nm}$.

En la lista faltan $\Sigma = 19$, $27$, $35$ y $43$, permitidos en una red FCC.
Son picos con índices impares, cuya intensidad es proporcional a
$(f_{\text{K}}-f_{\text{Cl}})^2$. Los iones $\text{K}^+$ y $\text{Cl}^-$ tienen
18 electrones cada uno y factores de forma casi iguales, por lo que esos picos
son muy débiles.

{{< /details >}}

## Problema 16

Una red de Bravais bidimensional tiene como vectores primitivos (en nm):

$$
\vec{a}_1 = 0{,}4\,\vec{e}_x, \qquad \vec{a}_2 = 0{,}1\,\vec{e}_x+0{,}2\,\vec{e}_y.
$$

- (a) Calcule los vectores primitivos de la red recíproca.
- (b) Esquematice la red recíproca y determine la primera zona de Brillouin.
- (c) Dibuje los planos con los índices de Miller $(11)$, $(10)$ y $(52)$.
- (d) Calcule la distancia entre dos planos vecinos en la dirección $(11)$.

{{< details "Solución" >}}

**(a)** Buscamos $\vec{b}_1$ y $\vec{b}_2$ con $\vec{a}_i\cdot\vec{b}_j =
2\pi\delta_{ij}$. El vector $\vec{b}_2$ es perpendicular a $\vec{a}_1$, y
$\vec{b}_1$ lo es a $\vec{a}_2$. El resultado, en $\text{nm}^{-1}$, es

$$
\vec{b}_1 = 2\pi(2{,}5\,\vec{e}_x-1{,}25\,\vec{e}_y), \qquad \vec{b}_2 = 2\pi(5\,\vec{e}_y).
$$

**(b)** La primera zona de Brillouin está limitada por las mediatrices de los
vectores recíprocos más cortos: $\pm\vec{b}_1$, $\pm(\vec{b}_1+\vec{b}_2)$ y
$\pm\vec{b}_2$. Es un hexágono irregular.

{{< svg src="red-reciproca.typ" alt="Red recíproca de puntos con los vectores b1 y b2 y la primera zona de Brillouin, un hexágono irregular alrededor del origen, más alto que ancho." >}}

**(c)** En dos dimensiones los planos son rectas. La familia $(hk)$ corta los
ejes cristalinos en $\vec{a}_1/h$ y $\vec{a}_2/k$.

{{< svg src="planos-2d.typ" alt="Tres copias de la red directa con las familias de rectas 11, 10 y 52. Las rectas 10 son paralelas a a2; las 52 están mucho más juntas que las otras." >}}

**(d)** Con $\vec{G}_{11} = \vec{b}_1+\vec{b}_2 =
2\pi(2{,}5\,\vec{e}_x+3{,}75\,\vec{e}_y)$,

$$
d_{11} = \frac{2\pi}{|\vec{G}_{11}|} = \frac{1}{\sqrt{2{,}5^2+3{,}75^2}} = 0{,}222\ \text{nm}.
$$

{{< /details >}}

## Problema 17

Construya la primera, segunda y tercera zonas de Brillouin para una red
bidimensional tipo triangular.

{{< details "Solución" >}}

La red recíproca de una red triangular también es triangular. Se dibujan las
mediatrices de los segmentos que unen el origen con los demás puntos. La zona
$n$ es el conjunto de puntos a los que se llega desde el origen cruzando $n-1$
mediatrices.

{{< svg src="zonas-triangular.typ" alt="Zonas de Brillouin de la red triangular: la primera es un hexágono regular; la segunda, seis triángulos sobre sus lados, que forman una estrella; la tercera, seis triángulos en los huecos de la estrella." >}}

- La primera zona es un hexágono regular.
- La segunda son seis triángulos sobre los lados del hexágono.
- La tercera son regiones que llenan los huecos entre las puntas de la estrella.

Las tres zonas tienen la misma área, igual a la de la celda primitiva de la red
recíproca.

{{< /details >}}

## Problema 18

Para el átomo de hidrógeno en su estado fundamental, la densidad numérica es

$$
n(\vec{r}) = (\pi a_0^3)^{-1}\exp(-2r/a_0),
$$

donde $a_0$ es el radio de Bohr. Demuestre que el factor de forma es

$$
f_{\vec{G}} = \frac{16}{(4+G^2a_0^2)^2}.
$$

{{< details "Solución" >}}

El factor de forma es $f_{\vec{G}} = \int
n(\vec{r})\,e^{-i\vec{G}\cdot\vec{r}}\,dV$. La densidad es esférica y la
integral angular da

$$
f_{\vec{G}} = 4\pi\int_0^\infty n(r)\,r^2\,\frac{\operatorname{sen} Gr}{Gr}\,dr = \frac{4}{a_0^3G}\int_0^\infty r\,e^{-2r/a_0}\operatorname{sen} Gr\,dr.
$$

Con $\alpha = 2/a_0$, la integral se obtiene al derivar la transformada del seno
respecto de $\alpha$:

$$
\int_0^\infty r\,e^{-\alpha r}\operatorname{sen} Gr\,dr = -\frac{d}{d\alpha}\,\frac{G}{\alpha^2+G^2} = \frac{2\alpha G}{(\alpha^2+G^2)^2}.
$$

Entonces

$$
f_{\vec{G}} = \frac{4}{a_0^3}\,\frac{4/a_0}{\left(4/a_0^2+G^2\right)^2} = \frac{16}{(4+G^2a_0^2)^2}.
$$

Si $G = 0$, $f = 1$, el número de electrones del átomo.

{{< /details >}}
