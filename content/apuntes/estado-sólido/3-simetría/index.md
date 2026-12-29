---
title: "Simetría"
description:
  "Qué giros y reflexiones dejan igual a un cristal, por qué solo hay 32
  combinaciones posibles y qué puedes saber de un sólido sin resolver ninguna
  ecuación."
lead:
  "Qué giros y reflexiones dejan igual a un cristal, por qué solo hay 32
  combinaciones posibles y qué puedes saber de un sólido sin resolver ninguna
  ecuación."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 30
types: ["física"]
---

Un [cristal]({{< relref "/apuntes/estado-sólido/2-cristales" >}}) se ve igual
desde cualquier punto de su red. Muchos cristales también se ven igual después
de girarlos o reflejarlos. Esa simetría limita sus estados cuánticos y sus
propiedades, y basta conocerla para decir mucho de ellos.

## Las operaciones puntuales

Una **operación de simetría** mueve el cristal y lo deja como estaba. Es
**puntual** si además deja quieto al menos un punto. Hay cinco tipos:

| Operación         | Símbolo  | Qué hace                                                 |
| ----------------- | -------- | -------------------------------------------------------- |
| Identidad         | $E$      | nada                                                     |
| Giro              | $C_n$    | gira $360°/n$ alrededor de un eje                        |
| Reflexión         | $\sigma$ | refleja en un plano                                      |
| Inversión         | $i$      | lleva $\mathbf{r}$ a $-\mathbf{r}$                       |
| Rotación impropia | $S_n$    | gira $360°/n$ y refleja en el plano perpendicular al eje |

Con el origen en el punto quieto, cada operación es una matriz ortogonal $R$ que
transforma las coordenadas, $\mathbf{r}' = R\,\mathbf{r}$. Por ejemplo, el giro
$C_4$ alrededor de $z$ y la reflexión en el plano $yz$ son

$$
C_4 = \begin{pmatrix} 0 & -1 & 0 \\ 1 & 0 & 0 \\ 0 & 0 & 1 \end{pmatrix},
\qquad
\sigma = \begin{pmatrix} -1 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 1 \end{pmatrix}.
$$

El determinante separa dos clases. Los giros tienen $\det R = 1$. Las
reflexiones, la inversión y las rotaciones impropias tienen $\det R = -1$ y
convierten una mano derecha en una izquierda.

## Las operaciones forman un grupo

Si dos operaciones dejan igual a un objeto, hacer una después de la otra también
lo deja igual. El conjunto de todas ellas es un **grupo**, porque cumple cuatro
condiciones:

- **Cerradura**: el producto $AB$, que aplica primero $B$ y luego $A$, también
  está en el conjunto.
- **Asociatividad**: $(AB)C = A(BC)$.
- **Identidad**: existe $E$ tal que $EA = AE = A$.
- **Inverso**: para cada $A$ existe $A^{-1}$ tal que $A^{-1}A = E$.

El número de operaciones es el **orden** del grupo. El triángulo equilátero
tiene seis: la identidad, dos giros, $C_3$ y $C_3^2$, y tres reflexiones, una
por cada vértice. Es el grupo $C_{3v}$.

{{< svg src="composicion.typ" alt="Tres triángulos con los vértices numerados. El primero tiene 1 arriba, 2 a la izquierda y 3 a la derecha. Tras girar 120 grados, 3 queda arriba, 1 a la izquierda y 2 a la derecha. Tras reflejar en el eje vertical, 3 queda arriba, 2 a la izquierda y 1 a la derecha." caption="Girar y luego reflejar en el plano vertical equivale a una sola reflexión: la que pasa por el vértice izquierdo e intercambia 1 y 3." >}}

La figura muestra que $\sigma_1 C_3 = \sigma_2$, donde $\sigma_1$, $\sigma_2$ y
$\sigma_3$ son las reflexiones que pasan por los vértices superior, izquierdo y
derecho. En el orden contrario el resultado es otro: $C_3\sigma_1 = \sigma_3$.
El orden importa, así que este grupo **no es abeliano**. Las traslaciones de la
red sí conmutan entre sí, y de ahí sale el [teorema de
Bloch]({{< relref "/apuntes/estado-sólido/7-bandas-de-energía" >}}).

La **tabla de multiplicación** reúne todos los productos. En la fila $A$ y la
columna $B$ está $AB$:

|            | $E$        | $C_3$      | $C_3^2$    | $\sigma_1$ | $\sigma_2$ | $\sigma_3$ |
| ---------- | ---------- | ---------- | ---------- | ---------- | ---------- | ---------- |
| $E$        | $E$        | $C_3$      | $C_3^2$    | $\sigma_1$ | $\sigma_2$ | $\sigma_3$ |
| $C_3$      | $C_3$      | $C_3^2$    | $E$        | $\sigma_3$ | $\sigma_1$ | $\sigma_2$ |
| $C_3^2$    | $C_3^2$    | $E$        | $C_3$      | $\sigma_2$ | $\sigma_3$ | $\sigma_1$ |
| $\sigma_1$ | $\sigma_1$ | $\sigma_2$ | $\sigma_3$ | $E$        | $C_3$      | $C_3^2$    |
| $\sigma_2$ | $\sigma_2$ | $\sigma_3$ | $\sigma_1$ | $C_3^2$    | $E$        | $C_3$      |
| $\sigma_3$ | $\sigma_3$ | $\sigma_1$ | $\sigma_2$ | $C_3$      | $C_3^2$    | $E$        |

Cada operación aparece una sola vez en cada fila y en cada columna. El producto
de dos reflexiones es un giro.

Un **subgrupo** es una parte del grupo que ya es un grupo. En $C_{3v}$, los
giros $\{E, C_3, C_3^2\}$ forman uno. Es **cíclico**: todos sus elementos son
potencias de uno solo. Según el **teorema de Lagrange**, el orden de un subgrupo
divide al del grupo. $C_{3v}$ puede tener subgrupos de orden 1, 2, 3 y 6, pero
no de 4 ni de 5.

Un **homomorfismo** asigna a cada elemento de un grupo uno de otro y respeta los
productos: la imagen de $AB$ es la de $A$ por la de $B$. Varios elementos pueden
compartir imagen. Por ejemplo, el determinante lleva cada giro a $+1$ y cada
reflexión a $-1$.

Si además la correspondencia es uno a uno, los grupos son **isomorfos**: si $A$
va con $A'$ y $B$ con $B'$, entonces $AB$ va con $A'B'$. Tienen la misma tabla
de multiplicación, aunque sus elementos sean cosas distintas. $C_{3v}$ es
isomorfo al grupo de las seis permutaciones de tres objetos: cada operación
reordena los vértices de una manera, y ninguna se repite.

## Por qué no hay ejes de orden 5

Una molécula puede tener un eje de cualquier orden. Un cristal, no. Su red
también debe quedar igual, y eso solo es posible con unos pocos ángulos.

{{< svg src="teselas.typ" alt="Polígonos regulares iguales alrededor de un punto. Seis triángulos, cuatro cuadrados y tres hexágonos lo rodean por completo. Tres pentágonos dejan un hueco de 36 grados." caption="Los triángulos, los cuadrados y los hexágonos llenan el plano. Los pentágonos dejan un hueco de 36°." >}}

La demostración es corta. Escribe el giro en la base de los vectores primitivos
$\mathbf{a}_1$, $\mathbf{a}_2$ y $\mathbf{a}_3$. El giro lleva cada uno a otro
vector de la red, que es una combinación con coeficientes enteros. La matriz
solo tiene enteros, y su traza también es un entero. La traza no depende de la
base, y en unos ejes ortogonales con $z$ sobre el eje vale $1 + 2\cos\varphi$.
Entonces

$$
1 + 2\cos\varphi = \text{entero}
\quad\Rightarrow\quad
\cos\varphi = 0,\ \pm\tfrac{1}{2},\ \pm 1. \tag{1}
$$

Los únicos giros posibles son los de 60°, 90°, 120°, 180° y 360°. Los ejes de un
cristal son de orden 1, 2, 3, 4 o 6. Para el de orden 5, $1 + 2\cos 72° =
1.618$, que no es entero. La ecuación (1) también tiene una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/SolidState/CrystalRotation.lean),
revisada por computadora.

En 1984, Dan Shechtman y sus colegas publicaron el patrón de difracción de una
aleación de aluminio y manganeso con ejes de orden 5 y picos nítidos. No viola
la ecuación (1), porque esa aleación no tiene una red periódica. Está ordenada
de otra manera, y hoy se llama **cuasicristal**.

## Los 32 grupos puntuales

Con los ejes permitidos por la ecuación (1), las operaciones solo se combinan en
32 grupos. Cada cristal pertenece a uno. Se reparten entre los siete sistemas,
de menor a mayor simetría:

| Sistema      | Grupos                                                         | Cantidad |
| ------------ | -------------------------------------------------------------- | -------- |
| Triclínico   | $C_1$, $C_i$                                                   | 2        |
| Monoclínico  | $C_2$, $C_s$, $C_{2h}$                                         | 3        |
| Ortorrómbico | $D_2$, $C_{2v}$, $D_{2h}$                                      | 3        |
| Tetragonal   | $C_4$, $S_4$, $C_{4h}$, $D_4$, $C_{4v}$, $D_{2d}$, $D_{4h}$    | 7        |
| Trigonal     | $C_3$, $S_6$, $D_3$, $C_{3v}$, $D_{3d}$                        | 5        |
| Hexagonal    | $C_6$, $C_{3h}$, $C_{6h}$, $D_6$, $C_{6v}$, $D_{3h}$, $D_{6h}$ | 7        |
| Cúbico       | $T$, $T_h$, $O$, $T_d$, $O_h$                                  | 5        |

Son los símbolos de Schoenflies, y se leen por partes:

- $C_n$ tiene un eje de orden $n$. $D_n$ tiene además $n$ ejes de orden 2
  perpendiculares a él.
- $T$ y $O$ son los giros del tetraedro y del octaedro. El cubo tiene los mismos
  giros que el octaedro.
- El subíndice $h$ añade un plano perpendicular al eje principal. Los subíndices
  $v$ y $d$ añaden planos que lo contienen.

El agua es $C_{2v}$, y un tetraedro regular es $T_d$, con 24 operaciones. Un
cubo es $O_h$, con 48. La mitad son giros, y la otra mitad, esos mismos giros
seguidos de la inversión:

| Giros                         | Cantidad | Con la inversión                         | Cantidad |
| ----------------------------- | -------- | ---------------------------------------- | -------- |
| $E$                           | 1        | Inversión $i$                            | 1        |
| $C_3$, sobre las diagonales   | 8        | $S_6$                                    | 8        |
| $C_4$, por centros de caras   | 6        | $S_4$                                    | 6        |
| $C_2$, por centros de caras   | 3        | Planos $\sigma_h$, paralelos a las caras | 3        |
| $C_2$, por centros de aristas | 6        | Planos $\sigma_d$, por aristas opuestas  | 6        |

Para comparar dos grupos se dibuja su **proyección estereográfica**. Se elige
una dirección cualquiera, se le aplican todas las operaciones y se proyectan los
resultados sobre un plano.

{{< svg src="proyecciones.typ" alt="Cuatro círculos con puntos. C2v tiene cuatro puntos llenos y dos planos perpendiculares. C3v tiene seis puntos llenos y tres planos. D3 tiene tres puntos llenos y tres vacíos y ningún plano. Td tiene veinticuatro puntos, doce llenos y doce vacíos, y seis planos." caption="Proyecciones estereográficas de cuatro grupos. Un punto lleno apunta hacia ti y uno vacío, hacia atrás. Las líneas son planos de reflexión." >}}

El grupo $C_{3v}$ y el $D_3$ tienen seis operaciones cada uno y son distintos.
En $C_{3v}$ las reflexiones dejan todos los puntos del mismo lado. En $D_3$, que
es el grupo del cuarzo, los ejes de orden 2 llevan la mitad al otro lado.

Si a estas operaciones les sumas las traslaciones, quedan 230 **grupos
espaciales**. Algunos incluyen giros o reflexiones que solo funcionan junto con
una fracción de traslación. El silicio es un ejemplo. Alrededor de un átomo la
simetría es $T_d$, pero el grupo puntual del cristal es $O_h$. La inversión en
el punto medio de un enlace intercambia los dos átomos de la base, que son
iguales. En el GaAs son distintos, y su grupo es solo $T_d$.

## Lo que la simetría obliga

### Niveles degenerados

Si el sistema queda igual tras una operación $R$, su hamiltoniano conmuta con
ella: $HR = RH$. Sea $\psi$ un estado de energía $\varepsilon$. Entonces

$$
H(R\psi) = R(H\psi) = \varepsilon\,(R\psi), \tag{2}
$$

y $R\psi$ tiene la misma energía. Hay dos posibilidades:

- **$R\psi$ es $\psi$ por una constante.** El nivel puede no ser degenerado. Con
  una reflexión, $\sigma^2 = E$ y la constante es $\pm 1$: el estado es par o
  impar. Así son los orbitales del [hidrógeno
  molecular]({{< relref "/apuntes/estado-sólido/1-enlace-químico" >}}).
- **$R\psi$ es otro estado.** El nivel es degenerado, y la simetría lo exige.

Una partícula en una caja cuadrada muestra el segundo caso. Al girar la caja
90°, el estado $(n_1, n_2)$ pasa a ser el $(n_2, n_1)$, y los dos tienen la
misma energía. Si alargas la caja, el giro deja de ser una simetría y el nivel
se separa.

{{< svg src="caja.typ" alt="Energía de seis estados contra la razón entre los lados de la caja, de 1 a 1.5. En la caja cuadrada, (1,2) y (2,1) coinciden, igual que (1,3) y (3,1). Al alargarla, cada pareja se separa. Los niveles (1,3) y (2,2) se cruzan cerca de 1.29." caption="Niveles de una caja de área fija con lados $a$ y $b$, en unidades de $h^2/8mab$. Las parejas solo coinciden en la caja cuadrada." >}}

Los niveles $(1, 3)$ y $(2, 2)$ se cruzan cerca de $b/a = 1.29$. Ninguna
simetría los une: es una **degeneración accidental**.

La teoría de grupos dice cuántos estados puede tener un nivel. Los estados de un
nivel se mezclan entre sí con matrices de $d\times d$. Si ningún cambio de base
las parte en bloques más pequeños, forman una **representación irreducible** de
dimensión $d$. Un grupo finito tiene unas pocas, y sus dimensiones cumplen

$$
\sum_i d_i^2 = \text{orden del grupo}. \tag{3}
$$

| Grupo    | Orden | Dimensiones                        | Degeneración máxima |
| -------- | ----- | ---------------------------------- | ------------------- |
| $C_{2v}$ | 4     | 1, 1, 1, 1                         | 1                   |
| $C_{3v}$ | 6     | 1, 1, 2                            | 2                   |
| $T_d$    | 24    | 1, 1, 2, 3, 3                      | 3                   |
| $O_h$    | 48    | 1, 1, 2, 3, 3, y otra vez lo mismo | 3                   |

La tabla no cuenta el espín. En el silicio, el máximo de la banda de valencia
está en $\Gamma$ y es un nivel triple, como permite $O_h$. El agua, con
$C_{2v}$, no tiene niveles que deban ser degenerados.

#### El campo cristalino

En un átomo aislado, los cinco orbitales $d$ tienen la misma energía. Dentro de
un cristal, el átomo pierde la simetría de la esfera. Si sus vecinos forman un
octaedro, su grupo es $O_h$, que no admite niveles de cinco estados. El nivel
$d$ se separa al menos en dos, con $5 = 2 + 3$:

{{< svg src="campo.typ" alt="A la izquierda, cinco niveles d iguales del ion aislado. A la derecha, dos niveles e g suben y tres niveles t 2 g bajan. Entre los dos grupos hay una energía delta cero." caption="El nivel $d$ de un ion rodeado por un octaedro de vecinos negativos, sin contar la subida común a los cinco." >}}

Los dos orbitales $e_g$ apuntan hacia los vecinos, y los electrones se repelen
más. Los tres $t_{2g}$ apuntan entre ellos. La simetría solo dice en cuántos
niveles se parte. La separación $\Delta_0$ depende del ion y de la distancia, y
suele ser de 1 a 3 eV. Por eso muchos cristales con metales de transición
absorben luz visible y tienen color. En el rubí, los iones $\text{Cr}^{3+}$
absorben el verde y el violeta.

### Propiedades de un material

La conductividad de un cristal es un tensor: $J_i = \sum_j \sigma_{ij}E_j$. Si
$R$ es una simetría del cristal, el tensor debe quedar igual al aplicarla:

$$
\sigma = R\,\sigma R^{T}. \tag{4}
$$

Es el **principio de Neumann**. Prueba con un giro de 180° alrededor de $z$, que
cambia el signo de $x$ y de $y$. La componente $\sigma_{xz}$ pasa a ser
$-\sigma_{xz}$, así que es cero. Con los tres ejes de orden 4 de un cubo, solo
queda un número: $\sigma_{ij} = \sigma\,\delta_{ij}$. Por eso un cristal cúbico
de cobre conduce igual en todas las direcciones.

Lo mismo vale para la dilatación térmica, la constante dieléctrica o cualquier
otro tensor simétrico de dos índices:

| Sistema                          | Componentes independientes |
| -------------------------------- | -------------------------- |
| Cúbico                           | 1                          |
| Tetragonal, trigonal o hexagonal | 2                          |
| Ortorrómbico                     | 3                          |
| Monoclínico                      | 4                          |
| Triclínico                       | 6                          |

La inversión es todavía más estricta con los tensores de tres índices. Un
cristal **piezoeléctrico** se polariza al deformarlo: $P_i = \sum_{jk}
d_{ijk}\,s_{jk}$, donde $s$ es la deformación. La inversión cambia el signo de
$P$ y no cambia el de $s$, así que $d = -d = 0$. **Un cristal con centro de
inversión no puede ser piezoeléctrico.** El silicio no lo es. El GaAs y el
cuarzo, sin centro de inversión, sí.

### Leyes de conservación

Los grupos puntuales son finitos. Otros dependen de un parámetro continuo:

- **$U(1)$**, los cambios de fase $e^{i\varphi}$ de una función de onda.
- **$SO(3)$**, los giros del espacio con cualquier ángulo y cualquier eje. Cada
  uno se describe con tres números, como los ángulos de Euler.

Según el **teorema de Noether**, cada simetría continua conserva una cantidad:

| El sistema queda igual al… | Se conserva        |
| -------------------------- | ------------------ |
| Trasladarlo                | El momento lineal  |
| Girarlo                    | El momento angular |
| Esperar un tiempo          | La energía         |
| Cambiar la fase, $U(1)$    | La carga           |

Un cristal solo queda igual con las traslaciones $\mathbf{R}$ de su red. Un
electrón dentro de él no conserva su momento lineal. Conserva una versión más
débil, $\hbar\mathbf{k}$, que está definida salvo un vector de la [red
recíproca]({{< relref "/apuntes/estado-sólido/4-red-recíproca-y-difracción" >}}).

## En el libro

Este capítulo sigue las secciones 2.2 a 2.4 de Ibach y Lüth. El libro usa el eje
de rotación e inversión donde aquí aparece $S_n$: el de orden 3 del libro es el
$S_6$ de estas notas. El teorema de Lagrange, los homomorfismos, las 48
operaciones del cubo, el campo cristalino y las leyes de conservación siguen la
unidad 2 de las clases de Carlos Landauro. La demostración de la ecuación (1),
la suma (3) y la piezoelectricidad no están en esas secciones.

## Preguntas

**1.** Un grupo finito contiene al menos una reflexión. Demuestra que
exactamente la mitad de sus operaciones son giros, contando la identidad.

{{< details "Solución" >}}

Sea $\sigma$ la reflexión y $R$ un giro del grupo. El producto $\sigma R$ está
en el grupo y su determinante es $-1$. Dos giros distintos dan productos
distintos, porque $\sigma R = \sigma R'$ implica $R = R'$. Hay entonces al menos
tantas operaciones con determinante $-1$ como giros.

Al revés, si $\det A = -1$, el producto $\sigma A$ es un giro, y operaciones
distintas dan giros distintos. Los dos números son iguales. En $C_{3v}$ hay tres
y tres, y en $O_h$, 24 y 24.

{{< /details >}}

**2.** Un patrón de difracción muestra picos nítidos y un eje de orden 8. ¿Puede
venir de un cristal periódico?

{{< details "Solución" >}}

No. La traza del giro sería $1 + 2\cos 45° = 1 + \sqrt{2} = 2.414$, que no es
entera. Podría ser un cuasicristal, o varios cristales girados entre sí cuyos
patrones se superponen.

{{< /details >}}

**3.** Comprueba con matrices de $2\times 2$ que $\sigma_1 C_3 \neq C_3\sigma_1$
en el triángulo equilátero.

{{< details "Solución" >}}

El plano $\sigma_1$ pasa por el vértice superior, así que cambia el signo de
$x$:

$$
C_3 = \frac{1}{2}\begin{pmatrix} -1 & -\sqrt{3} \\ \sqrt{3} & -1 \end{pmatrix},
\qquad
\sigma_1 = \begin{pmatrix} -1 & 0 \\ 0 & 1 \end{pmatrix}.
$$

Los productos son

$$
\sigma_1 C_3 = \frac{1}{2}\begin{pmatrix} 1 & \sqrt{3} \\ \sqrt{3} & -1 \end{pmatrix},
\qquad
C_3\sigma_1 = \frac{1}{2}\begin{pmatrix} 1 & -\sqrt{3} \\ -\sqrt{3} & -1 \end{pmatrix}.
$$

Los dos tienen determinante $-1$ y son reflexiones distintas. El vértice
izquierdo está en $(-\sqrt{3}/2, -1/2)$, y la primera matriz lo deja quieto: es
$\sigma_2$. La segunda deja quieto al derecho: es $\sigma_3$.

{{< /details >}}

**4.** En una caja rectangular de lados $a$ y $2a$, el nivel $(2, 2)$ es
degenerado. ¿Con qué estado coincide? ¿Lo exige la simetría?

{{< details "Solución" >}}

La energía es proporcional a $n_1^2 + n_2^2/4$. Para $(2, 2)$ vale $4 + 1 = 5$,
y para $(1, 4)$, $1 + 4 = 5$. Coinciden.

La simetría no lo exige. Las reflexiones y el giro de 180° del rectángulo solo
multiplican cada estado por $\pm 1$, y nunca llevan $(2, 2)$ a $(1, 4)$. Es una
degeneración accidental, y desaparece si el lado mayor cambia un poco.

{{< /details >}}

**5.** Un cristal tetragonal conduce el doble en el plano $xy$ que a lo largo de
$z$. Se le aplica un campo eléctrico en el plano $xz$, a 45° de los dos ejes.
¿En qué dirección va la corriente?

{{< details "Solución" >}}

Por simetría, el tensor es diagonal, con $\sigma_{xx} = \sigma_{yy} =
2\sigma_{zz}$. Con $E_x = E_z$,

$$
\frac{J_z}{J_x} = \frac{\sigma_{zz}E_z}{\sigma_{xx}E_x} = \frac{1}{2}.
$$

La corriente forma un ángulo de $\arctan(1/2) = 26.6°$ con el eje $x$. No es
paralela al campo. En un cristal cúbico siempre lo sería.

{{< /details >}}

**6.** ¿Cuáles de estos cristales pueden ser piezoeléctricos: NaCl ($O_h$), GaAs
($T_d$), ZnO ($C_{6v}$) y CsCl ($O_h$)?

{{< details "Solución" >}}

El GaAs y el ZnO. Los grupos $T_d$ y $C_{6v}$ no tienen inversión. El grupo
$O_h$ sí la tiene, así que en el NaCl y el CsCl el efecto es cero.

No tener inversión es necesario, pero no siempre alcanza. El grupo $O$ no la
tiene, y sus ejes de orden 4 anulan de todos modos el tensor piezoeléctrico.

{{< /details >}}

**7.** La molécula de agua tiene tres vibraciones. Usa la reflexión en el plano
que pasa por el oxígeno y separa los dos hidrógenos para decir cuántas son pares
y cuántas impares.

{{< details "Solución" >}}

En una vibración, los átomos se mueven en el plano de la molécula. Eso da
$3\times 2 = 6$ coordenadas. Tres corresponden a mover la molécula entera, con
dos traslaciones y un giro, y quedan tres vibraciones.

En un movimiento par, el oxígeno solo se mueve a lo largo del eje y los
hidrógenos se mueven como imágenes uno del otro. Son $1 + 2 = 3$ coordenadas.
Una es la traslación a lo largo del eje, y quedan **dos vibraciones pares**.

Las otras tres coordenadas son impares. Dos son la traslación perpendicular al
eje y el giro, y queda **una vibración impar**. Las pares son el estiramiento
simétrico y el cambio de ángulo. La impar es el estiramiento en que un enlace se
alarga mientras el otro se acorta.

{{< /details >}}

**8.** Demuestra la ecuación (1) sin matrices. Usa dos puntos vecinos de una
fila de la red, separados una distancia $a$: gira la fila un ángulo $\varphi$
alrededor de uno y $-\varphi$ alrededor del otro.

{{< details "Solución" >}}

Pon los puntos en $x = 0$ y $x = a$. El giro de $\varphi$ alrededor del primero
lleva el segundo a $x = a\cos\varphi$. El de $-\varphi$ alrededor del segundo
lleva el primero a $x = a - a\cos\varphi$. Los dos quedan a la misma altura,
$a\operatorname{sen}\varphi$.

Los dos puntos nuevos son de la red y están en una fila paralela a la primera,
así que los separa un múltiplo entero de $a$:

$$
a - 2a\cos\varphi = ma \quad\Rightarrow\quad \cos\varphi = \frac{1 - m}{2}.
$$

El coseno solo puede ser 0, $\pm\frac{1}{2}$ o $\pm 1$.

{{< /details >}}

## Para practicar

Estos problemas de prácticas del curso tienen solución:

- [Problema 1 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-1" >}}):
  los números racionales como grupo.
- [Problema 2 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-2" >}}):
  un grupo cíclico y su subgrupo.
- [Problema 3 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-3" >}}):
  la tabla de multiplicación del cuadrado.
- [Problema 4 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-4" >}}):
  las transformaciones de Lorentz como grupo.
- [Problema 5 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-5" >}}):
  un grupo de tres matrices.
