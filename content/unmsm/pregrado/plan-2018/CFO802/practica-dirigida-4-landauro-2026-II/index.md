---
title: "Física del Estado Sólido I: práctica dirigida 4, 2026-II (Landauro)"
layout: "exam"
exam: "Práctica dirigida 4 (Landauro)"
semester: "2026-II"
author: "carlos-vladimir-landauro-saenz"
original: "https://drive.google.com/file/d/1Uv9cgq8UG1BM-_URoXGVrDGtCPdQDy7f/view"
date: 2026-12-29
draft: false
math: true
---

## Problema 1

**Ortogonalidad de la red recíproca.** Demostrar que cualquier vector de la red
recíproca $\vec{G} = n(h\vec{b}_1+k\vec{b}_2+l\vec{b}_3)$ es perpendicular al
plano $(hkl)$.

Nota: los vectores $\vec{b}_1$, $\vec{b}_2$, $\vec{b}_3$ son los vectores base
de la red recíproca y $n$, $h$, $k$, $l$ pertenecen a los números enteros.

Este problema se repite de la
[práctica dirigida 4 de 2022-II](../practica-dirigida-4-landauro-2022-ii/#problema-1),
donde está resuelto.

## Problema 2

**Distancia interplanar y vector recíproco.** Demostrar que la separación entre
dos planos vecinos de la red viene dada por:

$$
d = \frac{2\pi}{|\vec{G}^{\ast}_{hkl}|}
$$

donde $\vec{G}^{\ast}_{hkl}$ representa un vector de la red recíproca
perpendicular al plano $(hkl)$.

Este problema se repite de la
[práctica dirigida 4 de 2022-II](../practica-dirigida-4-landauro-2022-ii/#problema-2),
donde está resuelto.

## Problema 3

**Vectores de la red recíproca hexagonal.** Si los vectores ortogonales de
longitud unidad son $\vec{e}_x$, $\vec{e}_y$ y $\vec{e}_z$, los vectores de
traslación primitivos de la red hexagonal compacta (hcp) se pueden expresar por:

$$
\vec{a}_1 = \frac{\sqrt{3}}{2}a\vec{e}_x+\frac{a}{2}\vec{e}_y, \qquad \vec{a}_2 = -\frac{\sqrt{3}}{2}a\vec{e}_x+\frac{a}{2}\vec{e}_y, \qquad \vec{a}_3 = c\,\vec{e}_z.
$$

Obtener los vectores unitarios primitivos de la red recíproca correspondientes.

Este problema se repite de la
[práctica dirigida 4 de 2022-II](../practica-dirigida-4-landauro-2022-ii/#problema-3),
donde está resuelto.

## Problema 4

**Volumen de la primera zona de Brillouin (BCC).** Determine geométrica y
analíticamente el volumen de la primera zona de Brillouin para una red
cristalina de tipo cúbica centrada en el cuerpo (BCC) con parámetro de red $a$.

{{< details "Solución" >}}

**Analíticamente.** La primera zona de Brillouin es la celda de Wigner-Seitz de
la red recíproca. Su volumen es $(2\pi)^3/V_c$, donde $V_c$ es el volumen de la
celda primitiva de la red directa. La BCC tiene dos puntos por cubo, así que
$V_c = a^3/2$ y

$$
V_{ZB} = \frac{(2\pi)^3}{a^3/2} = \frac{16\pi^3}{a^3}.
$$

**Geométricamente.** La red recíproca es FCC (ver el
[problema 12](#problema-12)) y sus vectores más cortos son los doce de la forma

$$
\frac{2\pi}{a}(\pm1,\pm1,0), \quad \frac{2\pi}{a}(\pm1,0,\pm1), \quad \frac{2\pi}{a}(0,\pm1,\pm1).
$$

Los planos que los cortan perpendicularmente por la mitad cumplen $|k_x|+|k_y| =
2\pi/a$ y sus análogos. Encierran un dodecaedro rómbico, que se arma con dos
piezas:

- Un cubo con vértices en $\frac{\pi}{a}(\pm1,\pm1,\pm1)$, de arista $2\pi/a$.
  Su volumen es $8\pi^3/a^3$.
- Una pirámide sobre cada una de las seis caras del cubo. La punta de la que
  está sobre el eje $k_x$ es $\frac{2\pi}{a}(1,0,0)$, a una altura $\pi/a$ de la
  cara. Las seis suman

$$
6\cdot\frac{1}{3}\left(\frac{2\pi}{a}\right)^2\frac{\pi}{a} = \frac{8\pi^3}{a^3}.
$$

El total es $16\pi^3/a^3$, igual que antes.

{{< /details >}}

## Problema 5

**Volumen de la primera zona de Brillouin (FCC).** Determine geométrica y
analíticamente el volumen de la primera zona de Brillouin para una red
cristalina de tipo cúbica centrada en las caras (FCC) con parámetro de red $a$.

{{< details "Solución" >}}

**Analíticamente.** La FCC tiene cuatro puntos por cubo, así que $V_c = a^3/4$ y

$$
V_{ZB} = \frac{(2\pi)^3}{a^3/4} = \frac{32\pi^3}{a^3}.
$$

**Geométricamente.** La red recíproca es BCC. La zona queda limitada por los
planos de dos grupos de vectores:

- Los ocho $\frac{2\pi}{a}(\pm1,\pm1,\pm1)$ dan $|k_x|+|k_y|+|k_z| = 3\pi/a$, un
  octaedro.
- Los seis $\frac{4\pi}{a}(\pm1,0,0)$, $\frac{4\pi}{a}(0,\pm1,0)$ y
  $\frac{4\pi}{a}(0,0,\pm1)$ dan $|k_x| = 2\pi/a$ y sus análogos, que cortan las
  seis puntas del octaedro.

El resultado es un octaedro truncado. El octaedro completo tiene sus puntas a
una distancia $D = 3\pi/a$ del centro y su volumen es

$$
\frac{4}{3}D^3 = \frac{36\pi^3}{a^3}.
$$

Cada punta cortada es una pirámide de altura $3\pi/a-2\pi/a = \pi/a$. Su base es
el cuadrado $|k_y|+|k_z|\le\pi/a$, de área $2\pi^2/a^2$. Las seis suman

$$
6\cdot\frac{1}{3}\cdot\frac{2\pi^2}{a^2}\cdot\frac{\pi}{a} = \frac{4\pi^3}{a^3}.
$$

La diferencia es $32\pi^3/a^3$, igual que antes.

{{< /details >}}

## Problema 6

**Factor de estructura: red BCC.** Determine el factor de estructura $S_{hkl}$
para una red de Bravais cúbica centrada en el cuerpo (BCC) compuesta por átomos
idénticos, y derive sus reglas de extinción sistemática.

Está resuelto en la parte (c) del
[problema 4 de la práctica dirigida 4 de 2022-II](../practica-dirigida-4-landauro-2022-ii/#problema-4).

## Problema 7

**Factor de estructura: red FCC.** Determine el factor de estructura $S_{hkl}$
para una red de Bravais cúbica centrada en las caras (FCC) compuesta por átomos
idénticos, y derive sus reglas de extinción sistemática.

Está resuelto en la parte (b) del
[problema 4 de la práctica dirigida 4 de 2022-II](../practica-dirigida-4-landauro-2022-ii/#problema-4).

## Problema 8

**Factor de estructura: red de diamante.** Calcule el factor de estructura para
la estructura del diamante (ej. silicio o germanio). ¿Qué reflexiones
adicionales se extinguen en comparación con la red FCC simple?

{{< details "Solución" >}}

El cálculo está en el
[problema 6 de la práctica dirigida 4 de 2022-II](../practica-dirigida-4-landauro-2022-ii/#problema-6).
El resultado es el factor de la red FCC por el de la base de dos átomos:

$$
S_{hkl} = S_{hkl}^{\text{fcc}}\left[1+e^{-i\pi(h+k+l)/2}\right].
$$

La FCC ya extingue los índices mezclados. La base extingue además las
reflexiones en que el corchete se anula, que son las de índices todos pares con

$$
h+k+l = 4m+2, \qquad m \text{ entero}.
$$

Son, por ejemplo, $(200)$, $(222)$, $(420)$ y $(442)$. Quedan todas las de
índices impares, como $(111)$ y $(311)$, y las pares con $h+k+l = 4m$, como
$(220)$ y $(400)$.

{{< /details >}}

## Problema 9

**Factor de estructura: cloruro de sodio (NaCl).** Calcule el factor de
estructura para la red de cloruro de sodio (NaCl). Considere los factores de
forma atómica $f_{Na}$ y $f_{Cl}$. ¿Bajo qué condiciones la intensidad de
difracción es mínima pero no nula?

{{< details "Solución" >}}

El cálculo está en el
[problema 7 de la práctica dirigida 4 de 2022-II](../practica-dirigida-4-landauro-2022-ii/#problema-7).
El resultado es

| Índices     | $S_{hkl}$          |      Intensidad       |
| :---------- | :----------------- | :-------------------: |
| mezclados   | $0$                |         nula          |
| todos pares | $4(f_{Na}+f_{Cl})$ | $16(f_{Na}+f_{Cl})^2$ |
| impares     | $4(f_{Na}-f_{Cl})$ | $16(f_{Na}-f_{Cl})^2$ |

La intensidad es mínima pero no nula cuando $h$, $k$ y $l$ son **todos
impares**, como en $(111)$ y $(311)$. Los dos iones dispersan en oposición de
fase y solo se cancelan en parte, porque $f_{Na}\ne f_{Cl}$. El $\text{Na}^+$
tiene 10 electrones y el $\text{Cl}^-$ tiene 18.

En el KCl los dos iones tienen 18 electrones y factores de forma casi iguales.
Sus picos impares son tan débiles que el patrón parece el de una red cúbica
simple de lado $a/2$.

{{< /details >}}

## Problema 10

**Factor de estructura: cloruro de cesio (CsCl).** Calcule el factor de
estructura para la red de cloruro de cesio (CsCl). Sabiendo que geométricamente
se asemeja a una celda BCC, ¿por qué no se observan las mismas extinciones
sistemáticas que en una red BCC pura formada por un solo tipo de átomo?

{{< details "Solución" >}}

La red es cúbica simple, con un $\text{Cs}^+$ en $(0,0,0)$ y un $\text{Cl}^-$ en
$(\frac{1}{2},\frac{1}{2},\frac{1}{2})$:

$$
S_{hkl} = f_{Cs}+f_{Cl}\,e^{-i\pi(h+k+l)} = f_{Cs}+(-1)^{h+k+l}f_{Cl}.
$$

- Si $h+k+l$ es par, $S_{hkl} = f_{Cs}+f_{Cl}$: pico intenso.
- Si $h+k+l$ es impar, $S_{hkl} = f_{Cs}-f_{Cl}$: pico débil.

En una BCC de un solo tipo de átomo los dos factores de forma son iguales, y la
resta da cero cuando $h+k+l$ es impar. En el CsCl los átomos de la esquina y del
centro son distintos. Sus ondas también llegan en oposición de fase, pero con
amplitudes diferentes, y no se anulan. Por eso se ven picos como el $(100)$ y el
$(111)$.

Dicho de otro modo, el centro del cubo no es un punto de la red de Bravais,
porque allí hay otro ion. Las extinciones de la BCC son una propiedad de esa
red, y el CsCl no la tiene.

{{< /details >}}

## Problema 11

**Ley de Bragg: cristal de aluminio.** Un haz de rayos X de longitud de onda
$\lambda = 0{,}154\ \text{nm}$ incide sobre un cristal de aluminio (FCC,
constante de red $a = 0{,}405\ \text{nm}$). Determine el ángulo de difracción
$2\theta$ para el primer pico observable en el difractograma.

{{< details "Solución" >}}

En una red FCC los índices deben ser todos pares o todos impares. El menor
$h^2+k^2+l^2$ que lo cumple es el del plano $(111)$:

$$
d_{111} = \frac{a}{\sqrt{3}} = \frac{0{,}405\ \text{nm}}{\sqrt{3}} = 0{,}2338\ \text{nm}.
$$

La ley de Bragg con $n = 1$ da

$$
\operatorname{sen}\theta = \frac{\lambda}{2d_{111}} = \frac{0{,}154}{2(0{,}2338)} = 0{,}3293 \quad\Rightarrow\quad \theta = 19{,}23^\circ.
$$

El primer pico está en $2\theta = 38{,}45^\circ$.

{{< /details >}}

## Problema 12

**Dualidad de las redes BCC y FCC.** Demuestre algebraicamente que la red
recíproca generada a partir de los vectores primitivos de una red cúbica
centrada en el cuerpo (BCC) corresponde a los vectores primitivos de una red
cúbica centrada en las caras (FCC), y viceversa.

{{< details "Solución" >}}

Los vectores recíprocos son

$$
\vec{b}_1 = 2\pi\,\frac{\vec{a}_2\times\vec{a}_3}{V_c}, \qquad \vec{b}_2 = 2\pi\,\frac{\vec{a}_3\times\vec{a}_1}{V_c}, \qquad \vec{b}_3 = 2\pi\,\frac{\vec{a}_1\times\vec{a}_2}{V_c}.
$$

**De BCC a FCC.** Los vectores primitivos de la BCC son

$$
\vec{a}_1 = \frac{a}{2}(-1,1,1), \qquad \vec{a}_2 = \frac{a}{2}(1,-1,1), \qquad \vec{a}_3 = \frac{a}{2}(1,1,-1), \qquad V_c = \frac{a^3}{2}.
$$

El primer producto es

$$
\vec{a}_2\times\vec{a}_3 = \frac{a^2}{4}(1-1,\;1+1,\;1+1) = \frac{a^2}{2}(0,1,1).
$$

Los otros dos salen al rotar los ejes. Entonces

$$
\vec{b}_1 = \frac{2\pi}{a}(0,1,1), \qquad \vec{b}_2 = \frac{2\pi}{a}(1,0,1), \qquad \vec{b}_3 = \frac{2\pi}{a}(1,1,0).
$$

Son los vectores primitivos $\frac{A}{2}(0,1,1)$, $\frac{A}{2}(1,0,1)$ y
$\frac{A}{2}(1,1,0)$ de una FCC con lado $A = 4\pi/a$.

**De FCC a BCC.** Ahora

$$
\vec{a}_1 = \frac{a}{2}(0,1,1), \qquad \vec{a}_2 = \frac{a}{2}(1,0,1), \qquad \vec{a}_3 = \frac{a}{2}(1,1,0), \qquad V_c = \frac{a^3}{4},
$$

y

$$
\vec{a}_2\times\vec{a}_3 = \frac{a^2}{4}(0-1,\;1-0,\;1-0) = \frac{a^2}{4}(-1,1,1).
$$

Entonces

$$
\vec{b}_1 = \frac{2\pi}{a}(-1,1,1), \qquad \vec{b}_2 = \frac{2\pi}{a}(1,-1,1), \qquad \vec{b}_3 = \frac{2\pi}{a}(1,1,-1),
$$

que son los vectores primitivos de una BCC con lado $4\pi/a$.

{{< /details >}}

## Problema 13

**Determinación del parámetro de red.** Demuestre que para un sistema cúbico, la
representación gráfica de $\operatorname{sen}^2\theta$ en función de
$h^2+k^2+l^2$ es una línea recta que pasa por el origen. ¿Cómo utilizaría la
pendiente de esta recta para determinar experimentalmente la constante de red
$a$?

{{< details "Solución" >}}

En un sistema cúbico $d_{hkl} = a/\sqrt{h^2+k^2+l^2}$. Al reemplazarlo en la ley
de Bragg, $2d_{hkl}\operatorname{sen}\theta = \lambda$, y elevar al cuadrado,

$$
\operatorname{sen}^2\theta = \frac{\lambda^2}{4a^2}\,(h^2+k^2+l^2).
$$

Es una recta $y = mx$, sin término independiente, con pendiente $m =
\lambda^2/(4a^2)$.

**Uso experimental.**

1. Se miden los ángulos $2\theta$ de los picos con una $\lambda$ conocida.
2. Se asignan los índices $hkl$ a cada pico, como en el
   [problema 5 de la práctica dirigida 4 de 2022-II](../practica-dirigida-4-landauro-2022-ii/#problema-5).
3. Se grafica $\operatorname{sen}^2\theta$ contra $h^2+k^2+l^2$ y se ajusta una
   recta.
4. De la pendiente se despeja

$$
a = \frac{\lambda}{2\sqrt{m}}.
$$

El ajuste combina todos los picos para estimar $a$. No cambia el error de cada
medida. Si los puntos se apartan de la recta más de lo que permiten sus
incertidumbres, conviene revisar la indexación y la hipótesis de simetría
cúbica. Para comprobar el origen, ajusta también una recta con intercepto libre.
Un intercepto incompatible con cero puede indicar un error de calibración,
aunque por sí solo no identifica la causa.

{{< /details >}}

## Problema 14

**Indexación de patrón de difracción: óxido de magnesio (MgO).** Cuando se mide
el patrón de difracción de óxido de magnesio (MgO) en polvo empleando radiación
Cu-$K_\alpha$ ($\lambda = 0{,}1542\ \text{nm}$), se obtienen diez picos de
difracción en los ángulos de dispersión ($2\theta$), como se muestra abajo.
Indexe el patrón y determine el parámetro de red considerando que el MgO tiene
la estructura tipo NaCl.

$2\theta$ (grados): 36,93; 42,91; 62,30; 74,64; 78,64; 94,06; 105,75; 109,78;
127,29; 143,77.

Este problema se repite de la
[práctica dirigida 4 de 2022-II](../practica-dirigida-4-landauro-2022-ii/#problema-14),
donde está resuelto.

## Problema 15

**Indexación de patrón de difracción: cloruro de potasio (KCl).** Cuando se mide
el patrón de difracción de cloruro de potasio (KCl) en polvo empleando radiación
Cu-$K_\alpha$ ($\lambda = 0{,}1542\ \text{nm}$), se obtienen doce picos de
difracción en los ángulos de dispersión ($2\theta$), como se muestra abajo.
Indexe el patrón y determine el parámetro de red considerando que el KCl tiene
la estructura tipo NaCl.

$2\theta$ (grados): 24,48; 28,35; 40,50; 47,92; 50,18; 58,66; 66,39; 73,54;
87,68; 94,58; 101,51; 108,65.

Este problema se repite de la
[práctica dirigida 4 de 2022-II](../practica-dirigida-4-landauro-2022-ii/#problema-15),
donde está resuelto.

## Problema 16

**Red recíproca en 2D y zona de Brillouin.** Una red de Bravais bidimensional
tiene como vectores primitivos (en nm):

$$
\vec{a}_1 = 0{,}4\,\vec{e}_x, \qquad \vec{a}_2 = 0{,}1\,\vec{e}_x+0{,}2\,\vec{e}_y.
$$

- (a) Calcule los vectores primitivos de la red recíproca bidimensional
  ($\vec{b}_1$, $\vec{b}_2$).
- (b) Dibuje geométricamente la primera zona de Brillouin en el espacio
  recíproco para esta red.

Está resuelto en las partes (a) y (b) del
[problema 16 de la práctica dirigida 4 de 2022-II](../practica-dirigida-4-landauro-2022-ii/#problema-16).
