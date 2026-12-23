---
title: "Física del Estado Sólido I: práctica dirigida 3, 2022-II (Landauro)"
layout: "exam"
exam: "Práctica dirigida 3 (Landauro)"
semester: "2022-II"
author: "carlos-vladimir-landauro-saenz"
original: "https://drive.google.com/file/d/1QQykr721_Bvaxjc3q3ixIw4KYhlrslKK/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Muestre que el conjunto de todos los números racionales (sin considerar el cero)
forma un grupo bajo la operación de multiplicación. Muestre que el conjunto de
todos los números racionales (incluido el cero) forma un grupo bajo la operación
de adición.

{{< details "Solución" >}}

Sean $p/q$ y $r/s$ dos racionales, con $q$ y $s$ distintos de cero.

**Multiplicación, sin el cero.**

- Cerradura: $\frac{p}{q}\cdot\frac{r}{s} = \frac{pr}{qs}$ es racional, y no es
  cero porque $p$ y $r$ no lo son.
- Asociatividad: la hereda de la multiplicación de números reales.
- Elemento neutro: el $1$, que es racional.
- Inverso: el de $\frac{p}{q}$ es $\frac{q}{p}$, que existe porque $p\ne0$.

El cero se excluye porque no tiene inverso.

**Adición, con el cero.**

- Cerradura: $\frac{p}{q}+\frac{r}{s} = \frac{ps+rq}{qs}$ es racional.
- Asociatividad: la hereda de la suma de números reales.
- Elemento neutro: el $0$.
- Inverso: el de $\frac{p}{q}$ es $-\frac{p}{q}$.

En los dos casos el grupo es abeliano.

{{< /details >}}

## Problema 2

Muestre que el conjunto de elementos $(1, -1, i, -i)$ forma un grupo bajo
multiplicación de números complejos. Encuentre un grupo geométrico que es
isomórfico a este grupo. Encuentre un subgrupo de este grupo. ¿Es el grupo
completo cíclico? ¿Es el subgrupo cíclico? ¿Es el grupo completo abeliano?

{{< details "Solución" >}}

La tabla de multiplicación es

|      | $1$  | $i$  | $-1$ | $-i$ |
| :--: | :--: | :--: | :--: | :--: |
| $1$  | $1$  | $i$  | $-1$ | $-i$ |
| $i$  | $i$  | $-1$ | $-i$ | $1$  |
| $-1$ | $-1$ | $-i$ | $1$  | $i$  |
| $-i$ | $-i$ | $1$  | $i$  | $-1$ |

- **Es un grupo.** Todos los productos están en el conjunto, la multiplicación
  compleja es asociativa, el neutro es $1$ y cada elemento tiene inverso: $1$ y
  $-1$ son sus propios inversos, e $i$ y $-i$ son inversos entre sí.
- **Grupo geométrico isomórfico.** Multiplicar por $i$ equivale a rotar
  $90^\circ$ en el plano complejo. El grupo es isomórfico al de las rotaciones
  de un cuadrado por $0^\circ$, $90^\circ$, $180^\circ$ y $270^\circ$, llamado
  $C_4$.
- **Subgrupo.** $\{1, -1\}$ es un subgrupo: es cerrado y cada elemento es su
  propio inverso.
- **El grupo es cíclico.** Lo genera $i$: $i^1 = i$, $i^2 = -1$, $i^3 = -i$,
  $i^4 = 1$.
- **El subgrupo es cíclico.** Lo genera $-1$.
- **El grupo es abeliano.** La tabla es simétrica respecto de su diagonal.

{{< /details >}}

## Problema 3

Construya la tabla de multiplicación del grupo $D_4$ (el grupo de rotaciones
tridimensionales que mapean el cuadrado en sí mismo; es decir, que lo mantienen
invariante).

{{< details "Solución" >}}

El cuadrado está en el plano $xy$ con el centro en el origen. Tiene ocho
rotaciones:

- $E$, la identidad.
- $R$, $R^2$ y $R^3$, rotaciones de $90^\circ$, $180^\circ$ y $270^\circ$
  alrededor del eje $z$.
- $S$, rotación de $180^\circ$ alrededor del eje $x$.
- $RS$, $R^2S$ y $R^3S$, rotaciones de $180^\circ$ alrededor de los ejes a
  $45^\circ$, $90^\circ$ y $135^\circ$ del eje $x$.

Los generadores cumplen

$$
R^4 = E, \qquad S^2 = E, \qquad SR = R^{-1}S = R^3S.
$$

Con estas reglas se reduce cualquier producto. Por ejemplo, $(RS)(R) = R(SR) =
R\,R^3S = S$. En la tabla cada entrada es el producto de la fila por la columna,
y primero actúa el elemento de la columna.

|        |  $E$   |  $R$   | $R^2$  | $R^3$  |  $S$   |  $RS$  | $R^2S$ | $R^3S$ |
| :----: | :----: | :----: | :----: | :----: | :----: | :----: | :----: | :----: |
|  $E$   |  $E$   |  $R$   | $R^2$  | $R^3$  |  $S$   |  $RS$  | $R^2S$ | $R^3S$ |
|  $R$   |  $R$   | $R^2$  | $R^3$  |  $E$   |  $RS$  | $R^2S$ | $R^3S$ |  $S$   |
| $R^2$  | $R^2$  | $R^3$  |  $E$   |  $R$   | $R^2S$ | $R^3S$ |  $S$   |  $RS$  |
| $R^3$  | $R^3$  |  $E$   |  $R$   | $R^2$  | $R^3S$ |  $S$   |  $RS$  | $R^2S$ |
|  $S$   |  $S$   | $R^3S$ | $R^2S$ |  $RS$  |  $E$   | $R^3$  | $R^2$  |  $R$   |
|  $RS$  |  $RS$  |  $S$   | $R^3S$ | $R^2S$ |  $R$   |  $E$   | $R^3$  | $R^2$  |
| $R^2S$ | $R^2S$ |  $RS$  |  $S$   | $R^3S$ | $R^2$  |  $R$   |  $E$   | $R^3$  |
| $R^3S$ | $R^3S$ | $R^2S$ |  $RS$  |  $S$   | $R^3$  | $R^2$  |  $R$   |  $E$   |

El grupo no es abeliano: $RS\ne SR$.

{{< /details >}}

## Problema 4

Consideremos un espacio-tiempo relativista con una dimensión temporal ($t$) y
otra espacial ($x$). Los eventos tienen coordenadas $(t, x)\in\mathbb{R}^2$. Las
transformaciones de Lorentz en 1+1 dimensiones son de la forma (usamos unidades
$c = 1$)

$$
\begin{pmatrix}t'\\x'\end{pmatrix} = B(\nu)\begin{pmatrix}t\\x\end{pmatrix},
$$

tal que

$$
B(\nu) = \begin{pmatrix}\gamma&\gamma\nu\\\gamma\nu&\gamma\end{pmatrix} \qquad\text{y}\qquad \gamma(\nu) = \left(\sqrt{1-\nu^2}\right)^{-1},
$$

donde el parámetro $\nu$ es la velocidad y $|\nu|\lt1$.

- (a) Demuestre que el conjunto $G = \{B(\nu),\ |\nu|\lt1\}$ forma un grupo (el
  grupo de Lorentz en 1+1 dimensiones).
- (b) Obtenga la ley de composición $\nu_{12} = f(\nu_1, \nu_2)$. Esta es la ley
  relativista de la suma de velocidades.
- (c) Demuestre que el grupo es abeliano.

{{< details "Solución" >}}

Conviene empezar por la parte (b), porque da la cerradura.

**(b)** El producto de dos transformaciones es

$$
B(\nu_1)B(\nu_2) = \gamma_1\gamma_2\begin{pmatrix}1+\nu_1\nu_2&\nu_1+\nu_2\\\nu_1+\nu_2&1+\nu_1\nu_2\end{pmatrix}.
$$

Tiene la forma $B(\nu_{12})$ si $\gamma_{12} = \gamma_1\gamma_2(1+\nu_1\nu_2)$ y

$$
\nu_{12} = \frac{\nu_1+\nu_2}{1+\nu_1\nu_2}.
$$

Las dos condiciones son compatibles, por la identidad

$$
1-\nu_{12}^2 = \frac{(1+\nu_1\nu_2)^2-(\nu_1+\nu_2)^2}{(1+\nu_1\nu_2)^2} = \frac{(1-\nu_1^2)(1-\nu_2^2)}{(1+\nu_1\nu_2)^2}.
$$

**(a)** Se cumplen las cuatro propiedades:

- Cerradura: el lado derecho de la última identidad es positivo si $|\nu_1|$ y
  $|\nu_2|$ son menores que 1. Entonces $|\nu_{12}|\lt1$ y el producto está en
  $G$.
- Asociatividad: la tiene el producto de matrices.
- Elemento neutro: $B(0)$ es la matriz identidad.
- Inverso: con $\nu_2 = -\nu_1$ resulta $\nu_{12} = 0$, de modo que
  $B(\nu)^{-1} = B(-\nu)$.

**(c)** La expresión de $\nu_{12}$ no cambia al intercambiar $\nu_1$ y $\nu_2$.
Entonces $B(\nu_1)B(\nu_2) = B(\nu_2)B(\nu_1)$ y el grupo es abeliano.

{{< /details >}}

## Problema 5

Un supuesto grupo está representado por las tres matrices siguientes:

$$
E = \begin{pmatrix}1&0\\0&1\end{pmatrix}, \quad A = \begin{pmatrix}\alpha&\beta\\-\beta&\alpha\end{pmatrix}, \quad B = \begin{pmatrix}\alpha&-\beta\\\beta&\alpha\end{pmatrix}
$$

donde $\alpha = \operatorname{sen}30^\circ$ y $\beta = \cos30^\circ$.

Determine la tabla de multiplicación y verifique si es realmente un grupo. En
caso no sea un grupo, proponga una mínima modificación de los elementos y/o
complete los elementos para obtener un grupo.

{{< details "Solución" >}}

Como $\alpha = \frac{1}{2} = \cos60^\circ$ y $\beta = \frac{\sqrt{3}}{2} =
\operatorname{sen}60^\circ$, $B$ es una rotación de $60^\circ$ y $A$, una de
$-60^\circ$. Los productos son

$$
AB = BA = E, \qquad A^2 = \begin{pmatrix}-\alpha&\beta\\-\beta&-\alpha\end{pmatrix}, \qquad B^2 = \begin{pmatrix}-\alpha&-\beta\\\beta&-\alpha\end{pmatrix}.
$$

|     | $E$ |  $A$  |  $B$  |
| :-: | :-: | :---: | :---: |
| $E$ | $E$ |  $A$  |  $B$  |
| $A$ | $A$ | $A^2$ |  $E$  |
| $B$ | $B$ |  $E$  | $B^2$ |

$A^2$ y $B^2$ son rotaciones de $-120^\circ$ y $120^\circ$. No están en el
conjunto, así que **no es un grupo**: falla la cerradura.

**Modificación mínima.** Basta cambiar el signo de $\alpha$, es decir, tomar
$\alpha = -\frac{1}{2}$. Entonces $B$ y $A$ son rotaciones de $120^\circ$ y
$-120^\circ$, y se cumple $A^2 = B$ y $B^2 = A$. El conjunto $\{E, A, B\}$ es el
grupo $C_3$:

|     | $E$ | $A$ | $B$ |
| :-: | :-: | :-: | :-: |
| $E$ | $E$ | $A$ | $B$ |
| $A$ | $A$ | $B$ | $E$ |
| $B$ | $B$ | $E$ | $A$ |

**Completar los elementos.** Si se conservan las matrices originales, hay que
añadir $A^2$, $B^2$ y $A^3 = B^3 = -E$. Las seis rotaciones por múltiplos de
$60^\circ$ forman el grupo $C_6$.

{{< /details >}}

## Problema 6

Dibuje un cristal BCC donde se indiquen tres planos atómicos que no sean ni
paralelos ni perpendiculares. Nombre estos planos empleando los índices de
Miller.

{{< details "Solución" >}}

En un cristal cúbico la dirección $[hkl]$ es normal al plano $(hkl)$. Dos planos
son perpendiculares si $h_1h_2+k_1k_2+l_1l_2 = 0$. Elegimos $(100)$, $(110)$ y
$(111)$.

{{< svg src="planos-bcc.typ" alt="Tres celdas cúbicas centradas en el cuerpo. En cada una se sombrea un plano: la cara de adelante para 100, el plano que corta dos aristas verticales opuestas para 110 y el triángulo que une tres vértices para 111." >}}

Los ángulos entre ellos son:

- $(100)$ y $(110)$: $\cos\theta = \frac{1}{\sqrt{2}}$, $\theta = 45^\circ$.
- $(100)$ y $(111)$: $\cos\theta = \frac{1}{\sqrt{3}}$, $\theta = 54{,}7^\circ$.
- $(110)$ y $(111)$: $\cos\theta = \frac{2}{\sqrt{6}}$, $\theta = 35{,}3^\circ$.

Ningún par es paralelo ni perpendicular.

{{< /details >}}

## Problema 7

¿Cuál es la red de Bravais formada por todos los puntos con coordenadas
cartesianas $(n_1, n_2, n_3)$ si (a) los $n_i$ son todos pares o todos impares?
y (b) la suma de los $n_i$ debe ser par?

{{< details "Solución" >}}

**(a)** Los puntos con los tres $n_i$ pares forman una red cúbica simple de
lado 2. Los puntos con los tres impares son los mismos desplazados en $(1, 1,
1)$, el centro de cada cubo. Es una red **cúbica centrada en el cuerpo** (bcc)
de lado 2.

**(b)** La suma es par si los tres $n_i$ son pares o si dos son impares y uno es
par. Los primeros forman una red cúbica simple de lado 2. Los otros son esa red
desplazada en $(1, 1, 0)$, $(1, 0, 1)$ y $(0, 1, 1)$, los centros de las caras.
Es una red **cúbica centrada en las caras** (fcc) de lado 2.

{{< /details >}}

## Problema 8

Estructura hexagonal compacta.

- (a) Demuestre que la razón ideal $c/a$ para la estructura hexagonal
  máximamente empacada es $\sqrt{8/3} = 1{,}633$.
- (b) El sodio se transforma de una estructura bcc a hcp alrededor de
  $23\ \text{K}$ (la transformación martensítica). Asumiendo que la densidad
  permanece fija en la transformación, encuentre la constante de red $a$ de la
  fase hexagonal, dado que en la fase cúbica $a = 4{,}23$ Å y que la razón $c/a$
  es indistinguible del valor ideal.

{{< details "Solución" >}}

**(a)** Tres esferas en contacto de una capa forman un triángulo equilátero de
lado $a$. La esfera de la capa siguiente se apoya sobre las tres y está a la
distancia $a$ de cada una. Las capas están separadas por $c/2$. La distancia del
centro del triángulo a un vértice es $a/\sqrt{3}$. Entonces

$$
a^2 = \left(\frac{a}{\sqrt{3}}\right)^2+\left(\frac{c}{2}\right)^2 \quad\Rightarrow\quad \frac{c^2}{4} = \frac{2a^2}{3} \quad\Rightarrow\quad \frac{c}{a} = \sqrt{\frac{8}{3}} = 1{,}633.
$$

**(b)** Si la densidad no cambia, tampoco cambia el volumen por átomo. En la
fase bcc hay 2 átomos por celda y el volumen por átomo es $a_c^3/2$. La celda
hexagonal primitiva tiene 2 átomos y volumen $\frac{\sqrt{3}}{2}a_h^2c$. Con
$c = \sqrt{8/3}\,a_h$ ese volumen es $\sqrt{2}\,a_h^3$. Entonces

$$
\frac{a_c^3}{2} = \frac{\sqrt{2}\,a_h^3}{2} \quad\Rightarrow\quad a_h = \frac{a_c}{2^{1/6}} = \frac{4{,}23}{1{,}122} = 3{,}77\ \text{Å}.
$$

{{< /details >}}

## Problema 9

El $\alpha$-Co tiene estructura hcp con constantes de red $a = 2{,}51$ Å y $c =
4{,}07$ Å; el $\beta$-Co es fcc con constante de red de $3{,}55$ Å. ¿Cuál es la
diferencia en densidad entre las dos formas?

{{< details "Solución" >}}

La densidad numérica es el número de átomos por celda entre su volumen.

- $\alpha$-Co: $n_\alpha = 2/V$, con $V = \frac{\sqrt{3}}{2}a^2c =
  22{,}21\ \text{Å}^3$. Resulta $n_\alpha = 0{,}0901\ \text{Å}^{-3}$.
- $\beta$-Co: $n_\beta = 4/a^3$, con $a^3 = 44{,}74\ \text{Å}^3$. Resulta
  $n_\beta = 0{,}0894\ \text{Å}^{-3}$.

Con la masa molar del cobalto, $58{,}93\ \text{g/mol}$, las densidades son

$$
\rho_\alpha = 8{,}81\ \text{g/cm}^3, \qquad \rho_\beta = 8{,}75\ \text{g/cm}^3.
$$

La diferencia es de $0{,}06\ \text{g/cm}^3$: la forma hcp es 0,7 % más densa.

{{< /details >}}

## Problema 10

La red cúbica de cara centrada (FCC) es la más densa y la red cúbica simple (SC)
es la menos densa de las redes cúbicas. La estructura de diamante es menos densa
que cualquiera de estas redes. Una medida de ello es el número de coordinación
(12 en FCC, 8 en BCC, 6 en SC y 4 en DIAMANTE).

Otra forma es como sigue: suponga esferas sólidas idénticas distribuidas en el
espacio en forma tal que sus centros se encuentran en los puntos de cada una de
esas estructuras. Además, esferas en puntos vecinos solo se llegan a topar sin
sobrelaparse (arreglo máximamente empacado). Asumiendo que las esferas tienen
densidad unitaria, muestre que la densidad de un conjunto de esferas máximamente
empacadas (fracción de empaquetamiento $\eta$) en cada una de las cuatro
estructuras es:

| Estructura | $\eta$                      |
| :--------- | :-------------------------- |
| FCC        | $\sqrt{2}\,\pi/6 = 0{,}74$  |
| BCC        | $\sqrt{3}\,\pi/8 = 0{,}68$  |
| SC         | $\pi/6 = 0{,}52$            |
| Diamante   | $\sqrt{3}\,\pi/16 = 0{,}34$ |

{{< details "Solución" >}}

Si la celda cúbica de lado $a$ tiene $N$ esferas de radio $r$,

$$
\eta = \frac{N\,\frac{4}{3}\pi r^3}{a^3}.
$$

El radio es la mitad de la distancia entre vecinos más próximos, que es distinta
en cada estructura:

| Estructura | $N$ | Vecinos en contacto                              |      $r$      |
| :--------- | :-: | :----------------------------------------------- | :-----------: |
| FCC        |  4  | media diagonal de la cara, $\sqrt{2}a/2$         | $\sqrt{2}a/4$ |
| BCC        |  2  | media diagonal del cubo, $\sqrt{3}a/2$           | $\sqrt{3}a/4$ |
| SC         |  1  | arista, $a$                                      |     $a/2$     |
| Diamante   |  8  | un cuarto de la diagonal del cubo, $\sqrt{3}a/4$ | $\sqrt{3}a/8$ |

Al sustituir:

$$
\eta_{\text{FCC}} = \frac{16\pi}{3}\,\frac{2\sqrt{2}}{64} = \frac{\sqrt{2}\,\pi}{6} = 0{,}74,
$$

$$
\eta_{\text{BCC}} = \frac{8\pi}{3}\,\frac{3\sqrt{3}}{64} = \frac{\sqrt{3}\,\pi}{8} = 0{,}68,
$$

$$
\eta_{\text{SC}} = \frac{4\pi}{3}\,\frac{1}{8} = \frac{\pi}{6} = 0{,}52,
$$

$$
\eta_{\text{diamante}} = \frac{32\pi}{3}\,\frac{3\sqrt{3}}{512} = \frac{\sqrt{3}\,\pi}{16} = 0{,}34.
$$

{{< /details >}}

## Problema 11

Imagine empaquetar una superficie plana con discos de igual radio y que forman
una estructura cuadrada. Determine la fracción de empaquetamiento (superficial)
correspondiente a esta estructura. ¿Es posible empaquetar los discos en otra
geometría que tenga una mayor fracción de empaquetamiento que el caso anterior?
Grafique la celda de Wigner-Seitz para cada caso.

{{< details "Solución" >}}

**Red cuadrada.** Los discos de radio $r$ se tocan a lo largo de los lados, de
modo que $a = 2r$. Hay un disco por celda:

$$
\eta = \frac{\pi r^2}{(2r)^2} = \frac{\pi}{4} = 0{,}785.
$$

**Red triangular.** Sí hay una geometría mejor. Si cada disco toca a otros seis,
la celda primitiva es un rombo de lado $2r$ y área $\frac{\sqrt{3}}{2}(2r)^2$:

$$
\eta = \frac{\pi r^2}{2\sqrt{3}\,r^2} = \frac{\pi}{2\sqrt{3}} = 0{,}907.
$$

Es el mayor valor posible para discos iguales.

{{< svg src="discos.typ" alt="A la izquierda, discos en red cuadrada con la celda de Wigner-Seitz cuadrada alrededor de uno de ellos. A la derecha, discos en red triangular con la celda de Wigner-Seitz hexagonal." >}}

La celda de Wigner-Seitz se obtiene con las mediatrices de los segmentos que
unen un punto con sus vecinos. Es un cuadrado de lado $a$ en el primer caso y un
hexágono regular en el segundo.

{{< /details >}}

## Problema 12

La estructura cristalina del hierro es BCC a temperaturas menores a
$910\ \text{°C}$ y FCC arriba de dicha temperatura. Calcule la razón de las
densidades (masa por unidad de volumen) de las dos estructuras, asumiendo que
los átomos pueden ser considerados que están en una estructura máximamente
empaquetada. (Considere igual diámetro de los discos en ambas estructuras).

{{< details "Solución" >}}

Como los átomos son iguales, la densidad es proporcional a la fracción de
empaquetamiento del [problema 10](#problema-10):

$$
\frac{\rho_{\text{BCC}}}{\rho_{\text{FCC}}} = \frac{\sqrt{3}\,\pi/8}{\sqrt{2}\,\pi/6} = \frac{3\sqrt{3}}{4\sqrt{2}} = 0{,}919.
$$

Según este modelo, el hierro se contrae al pasar de BCC a FCC y su densidad
aumenta cerca de 9 %.

{{< /details >}}

## Problema 13

Determine cuál de las estructuras cúbicas corresponde al iridio (Ir) si se sabe
que su radio atómico es $0{,}136\ \text{nm}$, su peso atómico
$192{,}2\ \text{g/mol}$ y la densidad $\rho = 22{,}5\ \text{g/cm}^3$.

{{< details "Solución" >}}

La densidad es $\rho = \dfrac{NM}{N_Aa^3}$. Para cada estructura, $a$ se obtiene
del radio atómico:

| Estructura | $N$ |      $a$       | $a$ (nm)  | $\rho$ (g/cm³) |
| :--------- | :-: | :------------: | :-------: | :------------: |
| SC         |  1  |      $2r$      | $0{,}272$ |    $15{,}9$    |
| BCC        |  2  | $4r/\sqrt{3}$  | $0{,}314$ |    $20{,}6$    |
| FCC        |  4  | $2\sqrt{2}\,r$ | $0{,}385$ |    $22{,}4$    |

El valor más cercano a $22{,}5\ \text{g/cm}^3$ es el de la estructura **FCC**.

{{< /details >}}

## Problema 14

La estructura del circonio (Zr) es de tipo hexagonal compacta (hcp) con relación
$c/a = 1{,}593$. Si su radio atómico es de $0{,}160\ \text{nm}$ y el peso
atómico $91{,}22\ \text{g/mol}$, determine su densidad.

{{< details "Solución" >}}

Los átomos se tocan en el plano basal: $a = 2r = 0{,}320\ \text{nm}$ y $c =
1{,}593a = 0{,}510\ \text{nm}$. La celda primitiva tiene 2 átomos y su volumen
es

$$
V = \frac{\sqrt{3}}{2}a^2c = \frac{\sqrt{3}}{2}(0{,}320)^2(0{,}510) = 0{,}0452\ \text{nm}^3 = 4{,}52\times10^{-23}\ \text{cm}^3.
$$

La densidad es

$$
\rho = \frac{2M}{N_AV} = \frac{2(91{,}22)}{(6{,}022\times10^{23})(4{,}52\times10^{-23})} = 6{,}70\ \text{g/cm}^3.
$$

{{< /details >}}

## Problema 15

Sabiendo que la constante de red es $a$, determine (en función de $a$) la
densidad (numérica) superficial de los planos $(100)$, $(110)$ y $(111)$ de las
estructuras cúbicas (a) _fcc_, y (b) _bcc_.

{{< details "Solución" >}}

Se cuentan los átomos con centro en el plano dentro de una figura que se repite,
cada uno con la fracción que le corresponde.

**(a)** En la red fcc:

- $(100)$, cuadrado de lado $a$: 4 esquinas de $\frac{1}{4}$ y un átomo en el
  centro. Son 2 átomos en $a^2$.
- $(110)$, rectángulo de $a$ por $\sqrt{2}a$: 4 esquinas de $\frac{1}{4}$ y 2
  átomos en la mitad de los lados largos. Son 2 átomos en $\sqrt{2}a^2$.
- $(111)$, triángulo equilátero de lado $\sqrt{2}a$: 3 esquinas de $\frac{1}{6}$
  y 3 puntos medios de $\frac{1}{2}$. Son 2 átomos en $\frac{\sqrt{3}}{2}a^2$.

**(b)** En la red bcc:

- $(100)$: solo las esquinas. Es 1 átomo en $a^2$.
- $(110)$: 4 esquinas de $\frac{1}{4}$ y el átomo del centro del cubo. Son 2
  átomos en $\sqrt{2}a^2$.
- $(111)$: el triángulo de lado $\sqrt{2}a$ solo tiene las 3 esquinas de
  $\frac{1}{6}$. Es $\frac{1}{2}$ átomo en $\frac{\sqrt{3}}{2}a^2$.

|  Plano  |              fcc               |              bcc               |
| :-----: | :----------------------------: | :----------------------------: |
| $(100)$ |            $2/a^2$             |            $1/a^2$             |
| $(110)$ |  $\sqrt{2}/a^2 = 1{,}41/a^2$   |  $\sqrt{2}/a^2 = 1{,}41/a^2$   |
| $(111)$ | $4/(\sqrt{3}a^2) = 2{,}31/a^2$ | $1/(\sqrt{3}a^2) = 0{,}58/a^2$ |

El plano más denso es el $(111)$ en la red fcc y el $(110)$ en la bcc.

{{< /details >}}

## Problema 16

Determine los índices de Miller para los siguientes planos:

{{< svg src="planos-miller.typ" alt="Cuatro planos en ejes x, y, z. (a) Corta los ejes en 2a, a y 2a. (b) Pasa por (0,0,a), (0,a,0), (a,a,0) y (a,0,a). (c) Corta los ejes en a medios, 3a y 2a. (d) Corta los ejes en a, menos a y a." >}}

{{< details "Solución" >}}

Los índices son los inversos de los cortes con los ejes, en unidades de $a$,
llevados a los menores enteros.

| Plano |       Cortes        |           Inversos            |    Índices    |
| :---: | :-----------------: | :---------------------------: | :-----------: |
|  (a)  |      $2, 1, 2$      | $\frac{1}{2}, 1, \frac{1}{2}$ |    $(121)$    |
|  (b)  |   $\infty, 1, 1$    |           $0, 1, 1$           |    $(011)$    |
|  (c)  | $\frac{1}{2}, 3, 2$ | $2, \frac{1}{3}, \frac{1}{2}$ | $(12\ 2\ 3)$  |
|  (d)  |     $1, -1, 1$      |          $1, -1, 1$           | $(1\bar{1}1)$ |

El plano (b) es paralelo al eje $x$: por eso el corte es infinito y el primer
índice es cero.

{{< /details >}}

## Problema 17

Grafique lo siguiente:

- (a) $(010)$
- (b) $[010]$
- (c) $(203)$
- (d) $(\bar{1}1\bar{1})$

{{< details "Solución" >}}

Los paréntesis indican un plano y los corchetes, una dirección. Los cortes de un
plano con los ejes son los inversos de los índices.

- $(010)$: corta el eje $y$ en $a$ y es paralelo a $x$ y a $z$.
- $[010]$: es la dirección del eje $y$, normal al plano anterior en un cristal
  cúbico.
- $(203)$: corta el eje $x$ en $a/2$ y el eje $z$ en $a/3$, y es paralelo a $y$.
- $(\bar{1}1\bar{1})$: corta los ejes en $-a$, $a$ y $-a$.

{{< svg src="planos-y-direccion.typ" alt="Cuatro dibujos en ejes x, y, z: el plano 010 en la cara y igual a a; la dirección 010 como flecha a lo largo de y; el plano 203 que corta x en a medios y z en a tercios; y el plano menos 1, 1, menos 1 que corta los ejes en menos a, a y menos a." >}}

{{< /details >}}

## Problema 18

Sabiendo que la constante de red es $a$, determine (en función de $a$) la
densidad (numérica) lineal en las direcciones $[100]$, $[110]$ y $[111]$ de las
estructuras cúbicas (a) _fcc_, y (b) _bcc_.

{{< details "Solución" >}}

La densidad lineal es el inverso de la distancia entre átomos consecutivos sobre
la dirección.

| Dirección |       Período de la celda        |            fcc             |            bcc             |
| :-------: | :------------------------------: | :------------------------: | :------------------------: |
|  $[100]$  |           arista, $a$            |           $1/a$            |           $1/a$            |
|  $[110]$  | diagonal de la cara, $\sqrt{2}a$ |  $\sqrt{2}/a = 1{,}41/a$   | $1/(\sqrt{2}a) = 0{,}71/a$ |
|  $[111]$  |  diagonal del cubo, $\sqrt{3}a$  | $1/(\sqrt{3}a) = 0{,}58/a$ | $2/(\sqrt{3}a) = 1{,}15/a$ |

En fcc, la dirección $[110]$ tiene un átomo más en el centro de la cara. En bcc,
la dirección $[111]$ tiene un átomo más en el centro del cubo. Son las
direcciones de contacto entre átomos, y por eso las más densas.

{{< /details >}}
