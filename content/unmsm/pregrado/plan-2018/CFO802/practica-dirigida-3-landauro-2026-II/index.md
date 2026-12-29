---
title: "Física del Estado Sólido I: práctica dirigida 3, 2026-II (Landauro)"
layout: "exam"
exam: "Práctica dirigida 3 (Landauro)"
semester: "2026-II"
author: "carlos-vladimir-landauro-saenz"
original: "https://drive.google.com/file/d/1pjXhBfznuLfMxHp4BQOGciY_hfucUU7s/view"
date: 2026-12-29
draft: false
math: true
---

## Problema 1

**Operaciones de grupo: números racionales.** Mostrar que el conjunto de todos
los números racionales (sin considerar el cero) forman un grupo bajo la
operación de multiplicación. Mostrar que el conjunto de todos los números
racionales (incluido el cero) forman un grupo bajo la operación de adición.

Este problema se repite de la
[práctica dirigida 3 de 2022-II](../practica-dirigida-3-landauro-2022-ii/#problema-1),
donde está resuelto.

## Problema 2

**Isomorfismos y subgrupos cíclicos.** Mostrar que el conjunto de elementos
$\{1, -1, i, -i\}$ forman un grupo bajo multiplicación de números complejos.
Encuentre un grupo geométrico que es isomórfico a este grupo. Encuentre un
subgrupo de este grupo. ¿Es el grupo completo cíclico? ¿Es el subgrupo cíclico?
¿Es el grupo completo abeliano?

Este problema se repite de la
[práctica dirigida 3 de 2022-II](../practica-dirigida-3-landauro-2022-ii/#problema-2),
donde está resuelto.

## Problema 3

**Tabla de multiplicación del grupo $D_4$.** Construya la tabla de
multiplicación del grupo $D_4$ (el grupo de rotaciones tridimensionales que
mapean el cuadrado en sí mismo; es decir, que lo mantienen invariante).

Este problema se repite de la
[práctica dirigida 3 de 2022-II](../practica-dirigida-3-landauro-2022-ii/#problema-3),
donde está resuelto.

## Problema 4

**Transformaciones de Lorentz y teoría de grupos.** Consideremos un
espacio-tiempo relativista con una dimensión temporal ($t$) y otra espacial
($x$). Los eventos tienen coordenadas $(t, x)\in\mathbb{R}^2$. Las
transformaciones de Lorentz en $1+1$ dimensiones son de la forma (usamos
unidades $c = 1$):

$$
\begin{pmatrix}t'\\x'\end{pmatrix} = B(\nu)\begin{pmatrix}t\\x\end{pmatrix},
$$

tal que

$$
B(\nu) = \begin{pmatrix}\gamma(\nu)&-\nu\gamma(\nu)\\-\nu\gamma(\nu)&\gamma(\nu)\end{pmatrix} \qquad\text{y}\qquad \gamma(\nu) = \left(\sqrt{1-\nu^2}\right)^{-1},
$$

donde el parámetro continuo de la transformación es la velocidad $\nu$ tal que
$-1 \lt \nu \lt 1$.

- (a) Considere dos transformaciones sucesivas, $B(\nu_1)$ y $B(\nu_2)$. Muestre
  la ley de clausura para el grupo, es decir que: $B(\nu_1)B(\nu_2) =
  B(\nu_{12})$.
- (b) Determine el elemento inverso de la transformación de Lorentz,
  $B^{-1}(\nu)$.
- (c) Encuentre el subgrupo discreto invariante asociado al grupo formado por
  las transformaciones $B(\nu)$.

{{< details "Solución" >}}

**(a)** Con $\gamma_1 = \gamma(\nu_1)$ y $\gamma_2 = \gamma(\nu_2)$,

$$
B(\nu_1)B(\nu_2) = \gamma_1\gamma_2\begin{pmatrix}1+\nu_1\nu_2&-(\nu_1+\nu_2)\\-(\nu_1+\nu_2)&1+\nu_1\nu_2\end{pmatrix}.
$$

Al sacar el factor $1+\nu_1\nu_2$ queda la forma de $B(\nu_{12})$ con

$$
\nu_{12} = \frac{\nu_1+\nu_2}{1+\nu_1\nu_2}.
$$

Falta comprobar que el factor $\gamma_1\gamma_2(1+\nu_1\nu_2)$ es
$\gamma(\nu_{12})$. Se cumple porque

$$
1-\nu_{12}^2 = \frac{(1+\nu_1\nu_2)^2-(\nu_1+\nu_2)^2}{(1+\nu_1\nu_2)^2} = \frac{(1-\nu_1^2)(1-\nu_2^2)}{(1+\nu_1\nu_2)^2}.
$$

El lado derecho es positivo, así que $|\nu_{12}|\lt1$ y el producto pertenece al
conjunto.

**(b)** El neutro es $B(0)$, la identidad. El inverso debe dar $\nu_{12} = 0$, y
eso exige $\nu_2 = -\nu_1$:

$$
B^{-1}(\nu) = B(-\nu) = \gamma(\nu)\begin{pmatrix}1&\nu\\\nu&1\end{pmatrix}.
$$

**(c)** Se usa la rapidez $\phi$, definida por $\nu = \tanh\phi$. La ley de (a)
es la fórmula de la tangente hiperbólica de una suma, de modo que

$$
B(\phi) = \begin{pmatrix}\cosh\phi&-\operatorname{senh}\phi\\-\operatorname{senh}\phi&\cosh\phi\end{pmatrix}, \qquad B(\phi_1)B(\phi_2) = B(\phi_1+\phi_2).
$$

El grupo es isomórfico al de los números reales con la suma. Los subgrupos
discretos de los reales son los múltiplos enteros de un número fijo. Por tanto,
para cada rapidez $\phi_0 \gt 0$ hay un subgrupo discreto

$$
H = \{B(n\phi_0),\ n = 0, \pm1, \pm2, \ldots\}.
$$

- Es cerrado: $B(n\phi_0)B(m\phi_0) = B((n+m)\phi_0)$.
- Contiene la identidad ($n = 0$) y el inverso de cada elemento ($-n$).
- Es invariante. El grupo es abeliano, porque $\nu_{12}$ no cambia al
  intercambiar $\nu_1$ y $\nu_2$, y entonces $B(\nu)\,h\,B^{-1}(\nu) = h$ para
  todo $h$ de $H$.

Si $\nu_0 = \tanh\phi_0$, las velocidades del subgrupo son $\nu_n =
\tanh(n\phi_0)$: $0$, $\pm\nu_0$, $\pm\frac{2\nu_0}{1+\nu_0^2}$, etc. El
subgrupo no es único, porque $\phi_0$ es libre. El único finito es $\{B(0)\}$.

{{< /details >}}

## Problema 5

**Axiomas de grupo: representaciones matriciales.** Considere el conjunto de
matrices de orden $(2\times2)$ con determinantes iguales a $+1$ y $-1$. ¿Forma
este conjunto de matrices un grupo considerando la operación de multiplicación
de matrices? Muestre su procedimiento en el cual sustenta cada uno de los
axiomas de la definición de grupo.

{{< details "Solución" >}}

Sí. Sea $G$ el conjunto de las matrices $2\times2$ con $\det A = \pm1$.

- **Clausura.** $\det(AB) = \det A\,\det B$, y el producto de dos números
  iguales a $\pm1$ es $\pm1$. Entonces $AB$ está en $G$.
- **Asociatividad.** La multiplicación de matrices es asociativa.
- **Elemento neutro.** La identidad $I$ tiene $\det I = 1$ y está en $G$.
- **Inverso.** Como $\det A\ne0$, existe

$$
A^{-1} = \frac{1}{\det A}\begin{pmatrix}d&-b\\-c&a\end{pmatrix} \qquad\text{para}\qquad A = \begin{pmatrix}a&b\\c&d\end{pmatrix},
$$

y $\det A^{-1} = 1/\det A = \pm1$, así que también está en $G$.

El grupo no es abeliano. Por ejemplo, con $A =
\begin{pmatrix}1&1\\0&1\end{pmatrix}$ y $B =
\begin{pmatrix}0&1\\1&0\end{pmatrix}$ se obtiene

$$
AB = \begin{pmatrix}1&1\\1&0\end{pmatrix}, \qquad BA = \begin{pmatrix}0&1\\1&1\end{pmatrix}.
$$

Las matrices con determinante $+1$ forman un subgrupo. Las de determinante $-1$
solas no: el producto de dos de ellas tiene determinante $+1$.

{{< /details >}}

## Problema 6

**Grupos de funciones y traslaciones.** Sea el espacio vectorial de las
funciones complejas $f(x)$ que tienen período $a$. Se define el operador de
traslación $T_uf(x) = f(x+u)$. Las matrices $2\times2$ con determinante 1 forman
el grupo $SU(2)$. Muestre que todas las traslaciones $\vec{u}$ forman un grupo
abeliano.

**Nota:** la frase sobre $SU(2)$ no se usa en la solución y está incompleta. Las
matrices de $SU(2)$, además de tener determinante 1, son unitarias.

{{< details "Solución" >}}

Primero, $T_u$ lleva el espacio en sí mismo: si $f$ tiene período $a$, entonces
$(T_uf)(x+a) = f(x+a+u) = f(x+u) = (T_uf)(x)$.

- **Clausura.** Sea $g = T_vf$, es decir, $g(x) = f(x+v)$. Entonces
  $T_uT_vf(x) = g(x+u) = f(x+u+v)$, o sea $T_uT_v = T_{u+v}$.
- **Asociatividad.** $(T_uT_v)T_w = T_{u+v+w} = T_u(T_vT_w)$.
- **Elemento neutro.** $T_0f(x) = f(x)$.
- **Inverso.** $T_uT_{-u} = T_0$, así que $T_u^{-1} = T_{-u}$.
- **Conmutatividad.** $T_uT_v = T_{u+v} = T_{v+u} = T_vT_u$.

Las traslaciones forman un grupo abeliano. Además, $T_{u+a} = T_u$ sobre estas
funciones, por lo que basta con $0\le u\lt a$. El grupo es isomórfico al de las
rotaciones en el plano, con el ángulo $2\pi u/a$.

{{< /details >}}

## Problema 7

**Subgrupos generados por rotaciones.** Considerar el grupo puntual de las
matrices $3\times3$ ortogonales $O(3)$. Considerar el conjunto generado por
todas las potencias de la rotación:

$$
R_\phi = \begin{pmatrix}\cos\phi&-\operatorname{sen}\phi&0\\\operatorname{sen}\phi&\cos\phi&0\\0&0&1\end{pmatrix}
$$

donde el ángulo $\phi$ es un múltiplo racional de $\pi$. ¿Podemos afirmar que
este conjunto genera un subgrupo cíclico de $O(3)$? Sustente su respuesta.

{{< details "Solución" >}}

Sí. Dos rotaciones alrededor del mismo eje suman sus ángulos, así que
$R_\phi^n = R_{n\phi}$. Sea $\phi = \frac{p}{q}\pi$, con $p$ y $q$ enteros sin
divisores comunes y $q \gt 0$.

**Es finito.** $R_\phi^n = I$ cuando $n\phi$ es múltiplo de $2\pi$, es decir,
cuando $np$ es múltiplo de $2q$. El menor $n$ positivo que lo cumple es

$$
N = \begin{cases}2q&\text{si } p \text{ es impar},\\q&\text{si } p \text{ es par}.\end{cases}
$$

El conjunto es $C_N = \{I, R_\phi, R_\phi^2, \ldots, R_\phi^{N-1}\}$.

**Es un subgrupo de $O(3)$.**

- Cada potencia es ortogonal, porque $R_\phi^TR_\phi = I$. Está en $O(3)$, y
  como su determinante es $+1$, también en $SO(3)$.
- Es cerrado: $R_\phi^nR_\phi^m = R_\phi^{n+m}$, y el exponente se reduce con
  $R_\phi^N = I$.
- Contiene la identidad, y el inverso de $R_\phi^n$ es $R_\phi^{N-n}$.

**Es cíclico**, porque todos sus elementos son potencias de uno solo, $R_\phi$.

Por ejemplo, $\phi = \pi/3$ genera $C_6$ y $\phi = 2\pi/3$ genera $C_3$. Si
$\phi/\pi$ fuera irracional, ninguna potencia positiva daría la identidad, y el
subgrupo sería cíclico pero infinito.

{{< /details >}}

## Problema 8

**Isomorfismo: matrices ortogonales y ángulos.** Considere la matriz de rotación
del problema 7. Demostrar que el conjunto de matrices ortogonales ortonormales
en dos dimensiones y el conjunto de los ángulos es isomórfico.

{{< details "Solución" >}}

Se toman las matrices del problema 7 restringidas al plano, que son las
ortogonales con determinante $+1$, y los ángulos con la suma módulo $2\pi$. El
isomorfismo es

$$
\phi\;\longmapsto\;R(\phi) = \begin{pmatrix}\cos\phi&-\operatorname{sen}\phi\\\operatorname{sen}\phi&\cos\phi\end{pmatrix}.
$$

**Conserva la operación.** Con las fórmulas del seno y el coseno de una suma,

$$
R(\phi_1)R(\phi_2) = \begin{pmatrix}\cos(\phi_1+\phi_2)&-\operatorname{sen}(\phi_1+\phi_2)\\\operatorname{sen}(\phi_1+\phi_2)&\cos(\phi_1+\phi_2)\end{pmatrix} = R(\phi_1+\phi_2).
$$

**Es inyectivo.** Si $R(\phi_1) = R(\phi_2)$, los dos ángulos tienen el mismo
seno y el mismo coseno. Entonces difieren en un múltiplo de $2\pi$ y son el
mismo elemento.

**Es sobreyectivo.** Las columnas de una matriz ortogonal son vectores unitarios
perpendiculares entre sí. La primera se puede escribir como $(\cos\phi,
\operatorname{sen}\phi)$. La segunda solo puede ser
$\pm(-\operatorname{sen}\phi, \cos\phi)$, y el determinante $+1$ elige el signo
positivo. Toda matriz del conjunto es entonces un $R(\phi)$.

La condición sobre el determinante es necesaria. Las matrices ortogonales con
determinante $-1$ son reflexiones y no corresponden a un ángulo de rotación. Con
ellas el grupo deja de ser abeliano, y no puede ser isomórfico al de los
ángulos, que sí lo es.

{{< /details >}}

## Problema 9

**Clases y elementos conjugados.** Escribir todos los elementos de los grupos
$D_3$, $T_d$ y $O_h$, e identificar todos los elementos que están en la misma
clase de equivalencia.

{{< details "Solución" >}}

Dos elementos $A$ y $B$ están en la misma clase si existe $X$ en el grupo tal
que $B = XAX^{-1}$. En un grupo puntual esto tiene un sentido geométrico: $A$ y
$B$ son la misma operación, y $X$ lleva el eje o el plano de una al de la otra.

**$D_3$, 6 elementos.** Son las rotaciones que conservan un triángulo
equilátero.

| Clase   | Elementos                                                       |
| :------ | :-------------------------------------------------------------- |
| $E$     | la identidad                                                    |
| $2C_3$  | $C_3$ y $C_3^2$: $\pm120^\circ$ alrededor del eje del triángulo |
| $3C_2'$ | $180^\circ$ alrededor de cada una de las tres alturas           |

Las rotaciones $C_3$ y $C_3^{-1}$ son conjugadas porque un giro $C_2'$ invierte
el eje: $C_2'C_3C_2'^{-1} = C_3^{-1}$. Los tres $C_2'$ lo son porque $C_3$ lleva
una altura a la siguiente.

**$T_d$, 24 elementos.** Son las operaciones que conservan un tetraedro regular
con vértices en $(1,1,1)$, $(1,\bar{1},\bar{1})$, $(\bar{1},1,\bar{1})$ y
$(\bar{1},\bar{1},1)$.

| Clase       | Elementos                                                                                            |
| :---------- | :--------------------------------------------------------------------------------------------------- |
| $E$         | la identidad                                                                                         |
| $8C_3$      | $\pm120^\circ$ alrededor de $[111]$, $[1\bar{1}\bar{1}]$, $[\bar{1}1\bar{1}]$ y $[\bar{1}\bar{1}1]$  |
| $3C_2$      | $180^\circ$ alrededor de $x$, $y$ y $z$                                                              |
| $6S_4$      | $\pm90^\circ$ alrededor de $x$, $y$ y $z$, seguida de una reflexión en el plano perpendicular al eje |
| $6\sigma_d$ | reflexiones en los planos $x = y$, $x = -y$, $y = z$, $y = -z$, $z = x$ y $z = -x$                   |

**$O_h$, 48 elementos.** Son las operaciones que conservan un cubo. Contiene las
24 rotaciones del cubo y el producto de cada una con la inversión $i$.

| Clase       | Elementos                                                                                        |
| :---------- | :----------------------------------------------------------------------------------------------- |
| $E$         | la identidad                                                                                     |
| $8C_3$      | $\pm120^\circ$ alrededor de las cuatro diagonales del cubo                                       |
| $6C_4$      | $\pm90^\circ$ alrededor de $x$, $y$ y $z$                                                        |
| $3C_2$      | $180^\circ$ alrededor de $x$, $y$ y $z$ (son los $C_4^2$)                                        |
| $6C_2'$     | $180^\circ$ alrededor de $[110]$, $[1\bar{1}0]$, $[011]$, $[01\bar{1}]$, $[101]$ y $[10\bar{1}]$ |
| $i$         | la inversión                                                                                     |
| $8S_6$      | cada $C_3$ por la inversión                                                                      |
| $6S_4$      | cada $C_4$ por la inversión                                                                      |
| $3\sigma_h$ | reflexiones en los planos $x = 0$, $y = 0$ y $z = 0$ (cada $C_2$ por $i$)                        |
| $6\sigma_d$ | reflexiones en los planos $x = \pm y$, $y = \pm z$ y $z = \pm x$ (cada $C_2'$ por $i$)           |

Los $C_2$ y los $C_2'$ de $O_h$ son todos giros de $180^\circ$, pero no están en
la misma clase: ninguna operación del cubo lleva un eje que pasa por el centro
de una cara a uno que pasa por el centro de una arista.

Como comprobación, los tamaños suman el orden de cada grupo: $1+2+3 = 6$,
$1+8+3+6+6 = 24$ y $2(1+8+6+3+6) = 48$.

{{< /details >}}

## Problema 10

**Área cristalográfica en red 2D.** Se tiene una red bidimensional con vectores
primitivos dados por $a_1 = (1, 0)$ y $a_2 = (0{,}5, \sqrt{3}/2)$ (en
nanómetros). Expresar los vectores base de una celda rectangular centrada y
encontrar el área de una celda primitiva de Wigner-Seitz y de la celda de red
rectangular.

{{< details "Solución" >}}

Los dos vectores miden $1\ \text{nm}$ y forman $60^\circ$: la red es triangular.
Se busca un vector de la red perpendicular a $\vec{a}_1$. El más corto es
$2\vec{a}_2-\vec{a}_1$, y la celda rectangular es

$$
\vec{a} = \vec{a}_1 = (1, 0)\ \text{nm}, \qquad \vec{b} = 2\vec{a}_2-\vec{a}_1 = (0, \sqrt{3})\ \text{nm}.
$$

Es centrada porque su centro es un punto de la red:
$\frac{1}{2}(\vec{a}+\vec{b}) = \vec{a}_2$.

{{< svg src="red-centrada.typ" alt="Red triangular de puntos. Un rectángulo de lados a y b tiene un punto de la red en cada esquina y otro en el centro. A su derecha, un hexágono regular rodea un solo punto: es la celda de Wigner-Seitz." >}}

**Celda de Wigner-Seitz.** Es primitiva, así que su área es la del paralelogramo
de $\vec{a}_1$ y $\vec{a}_2$:

$$
A_{WS} = |a_{1x}a_{2y}-a_{1y}a_{2x}| = \frac{\sqrt{3}}{2}\ \text{nm}^2\approx 0{,}866\ \text{nm}^2.
$$

Coincide con el área del hexágono regular de apotema $r = 0{,}5\ \text{nm}$, que
es $2\sqrt{3}\,r^2$.

**Celda rectangular.**

$$
A_{\text{rect}} = |\vec{a}||\vec{b}| = \sqrt{3}\ \text{nm}^2\approx 1{,}732\ \text{nm}^2.
$$

Es el doble, porque contiene dos puntos de la red: uno de las esquinas y el del
centro.

{{< /details >}}

## Problema 11

**Estructuras de red cúbicas (sc, bcc, fcc).** Determine para cada red
cristalina del sistema cúbico (a) los vectores base primitivos de la red, y (b)
exprese el volumen de la celda de Wigner-Seitz para cada caso.

{{< details "Solución" >}}

**(a)** Con $a$ el lado del cubo y $\hat{x}$, $\hat{y}$, $\hat{z}$ a lo largo de
sus aristas:

| Red | $\vec{a}_1$                             | $\vec{a}_2$                            | $\vec{a}_3$                            |
| :-- | :-------------------------------------- | :------------------------------------- | :------------------------------------- |
| sc  | $a\hat{x}$                              | $a\hat{y}$                             | $a\hat{z}$                             |
| bcc | $\frac{a}{2}(-\hat{x}+\hat{y}+\hat{z})$ | $\frac{a}{2}(\hat{x}-\hat{y}+\hat{z})$ | $\frac{a}{2}(\hat{x}+\hat{y}-\hat{z})$ |
| fcc | $\frac{a}{2}(\hat{y}+\hat{z})$          | $\frac{a}{2}(\hat{x}+\hat{z})$         | $\frac{a}{2}(\hat{x}+\hat{y})$         |

En la bcc los vectores unen una esquina con los centros de tres cubos vecinos.
En la fcc la unen con los centros de tres caras.

**(b)** La celda de Wigner-Seitz es primitiva y su volumen es
$V = |\vec{a}_1\cdot(\vec{a}_2\times\vec{a}_3)|$:

$$
V_{\text{bcc}} = \frac{a^3}{8}\left|\det\begin{pmatrix}-1&1&1\\1&-1&1\\1&1&-1\end{pmatrix}\right| = \frac{4a^3}{8} = \frac{a^3}{2},
$$

$$
V_{\text{fcc}} = \frac{a^3}{8}\left|\det\begin{pmatrix}0&1&1\\1&0&1\\1&1&0\end{pmatrix}\right| = \frac{2a^3}{8} = \frac{a^3}{4}.
$$

| Red | Puntos por cubo | Volumen de Wigner-Seitz | Forma de la celda  |
| :-- | :-------------: | :---------------------: | :----------------- |
| sc  |        1        |          $a^3$          | cubo               |
| bcc |        2        |         $a^3/2$         | octaedro truncado  |
| fcc |        4        |         $a^3/4$         | dodecaedro rómbico |

El volumen es el del cubo dividido entre el número de puntos que contiene.

{{< /details >}}

## Problema 12

**Transición de fase en el hierro (BCC → FCC).** La estructura cristalina del
hierro es BCC a temperaturas menores a $910\ \text{°C}$ y FCC arriba de dicha
temperatura. Calcule la razón de las densidades (masa por unidad de volumen) de
las dos estructuras, asumiendo que los átomos pueden ser considerados que están
en una estructura máximamente empaquetada. (Considere igual diámetro de los
discos -átomos- en ambas estructuras).

Este problema se repite de la
[práctica dirigida 3 de 2022-II](../practica-dirigida-3-landauro-2022-ii/#problema-12),
donde está resuelto.

## Problema 13

**Identificación estructural del iridio (Ir).** Determine cuál de las
estructuras cúbicas corresponde al iridio (Ir) si se sabe que su radio atómico
es $0{,}136\ \text{nm}$, su peso atómico $192{,}2\ \text{g/mol}$ y la densidad
$\rho = 22{,}5\ \text{g/cm}^3$.

Este problema se repite de la
[práctica dirigida 3 de 2022-II](../practica-dirigida-3-landauro-2022-ii/#problema-13),
donde está resuelto.

## Problema 14

**Densidad del circonio (Zr) en estructura HCP.** La estructura del circonio
(Zr) es de tipo hexagonal compacta (HCP) con relación $c/a = 1{,}593$. Si su
radio atómico es de $0{,}160\ \text{nm}$ y el peso atómico es
$91{,}22\ \text{g/mol}$, determine su densidad.

Este problema se repite de la
[práctica dirigida 3 de 2022-II](../practica-dirigida-3-landauro-2022-ii/#problema-14),
donde está resuelto.

## Problema 15

**Densidad numérica superficial de planos.** Sabiendo que la constante de red es
$a$, determine (en función de $a$) la densidad (numérica) superficial de los
planos $(100)$, $(110)$ y $(111)$ de las estructuras cúbicas (a) FCC, y (b) BCC.

Este problema se repite de la
[práctica dirigida 3 de 2022-II](../practica-dirigida-3-landauro-2022-ii/#problema-15),
donde está resuelto.

## Problema 16

**Índices de Miller gráficos (planos).** Determine los índices de Miller para
los siguientes planos representados:

{{< svg src="planos.typ" alt="Dos planos en ejes x, y, z. (a) Corta los ejes en a medios, 3a y 2a. (b) Corta los ejes en a, menos a y a." >}}

{{< details "Solución" >}}

Se escriben los cortes con los ejes en unidades de $a$, se toman los inversos y
se multiplican por el menor entero que los hace enteros.

| Plano |      Cortes       |          Inversos           | Índices       |
| :---: | :---------------: | :-------------------------: | :------------ |
|  (a)  | $\frac{1}{2},3,2$ | $2,\frac{1}{3},\frac{1}{2}$ | $(12\;2\;3)$  |
|  (b)  |     $1,-1,1$      |          $1,-1,1$           | $(1\bar{1}1)$ |

En (a) el factor es 6. En (b) el corte negativo se indica con una barra.

{{< /details >}}

## Problema 17

**Índices de Miller gráficos (direcciones).** Determine los índices de Miller
para las direcciones cristalográficas representadas en la siguiente celda
unitaria:

{{< svg src="direcciones.typ" alt="Cubo de lado a con seis flechas desde el origen O. A sigue el eje x hasta la esquina. B llega a la esquina opuesta de la base. C llega a la esquina opuesta del cubo. D llega a la mitad de la arista vertical que sale de A. E va en el sentido negativo del eje y. F llega al centro de la cara superior." >}}

{{< details "Solución" >}}

Todas las flechas salen de $O$, así que las componentes de cada una son las
coordenadas de su punta. Se llevan a los menores enteros con la misma
proporción.

| Dirección | Punta, en unidades de $a$     | Índices       |
| :-------: | :---------------------------- | :------------ |
|     A     | $(1,0,0)$                     | $[100]$       |
|     B     | $(1,1,0)$                     | $[110]$       |
|     C     | $(1,1,1)$                     | $[111]$       |
|     D     | $(1,0,\frac{1}{2})$           | $[201]$       |
|     E     | sentido $-y$                  | $[0\bar{1}0]$ |
|     F     | $(\frac{1}{2},\frac{1}{2},1)$ | $[112]$       |

El original no acota la punta de F. Se lee del dibujo, donde está en el centro
de la cara superior.

{{< /details >}}

## Problema 18

**Distancia interplanar y ángulos.** Para un material cristalino con estructura
cúbica y parámetro de red $a$:

- (a) Calcule la distancia interplanar $d_{hkl}$ para las familias de planos
  $\{111\}$ y $\{220\}$.
- (b) Determine el ángulo formado entre las normales de los planos $(111)$ y
  $(220)$.

{{< details "Solución" >}}

**(a)** En un cristal cúbico $d_{hkl} = a/\sqrt{h^2+k^2+l^2}$:

$$
d_{111} = \frac{a}{\sqrt{3}} = 0{,}577\,a, \qquad d_{220} = \frac{a}{\sqrt{8}} = \frac{a}{2\sqrt{2}} = 0{,}354\,a.
$$

**(b)** En un cristal cúbico la normal del plano $(hkl)$ es la dirección
$[hkl]$. El ángulo sale del producto escalar:

$$
\cos\alpha = \frac{1\cdot2+1\cdot2+1\cdot0}{\sqrt{3}\,\sqrt{8}} = \frac{4}{\sqrt{24}} = \sqrt{\frac{2}{3}} \quad\Rightarrow\quad \alpha = 35{,}26^\circ.
$$

{{< /details >}}
