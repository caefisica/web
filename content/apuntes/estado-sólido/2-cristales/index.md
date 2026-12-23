---
title: "Cristales"
description:
  "Cómo se describe un cristal con una red y una base, qué es la red recíproca y
  cómo la difracción de rayos X revela la posición de los átomos."
lead:
  "Cómo se describe un cristal con una red y una base, qué es la red recíproca y
  cómo la difracción de rayos X revela la posición de los átomos."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 20
types: ["física"]
---

El capítulo
[anterior]({{< relref "/apuntes/estado-sólido/1-electrones-libres" >}}) ignoró
los iones. Aquí verás cómo están ordenados y cómo se sabe.

## La red y la base

Un cristal repite el mismo motivo en todo el espacio. Para describirlo necesitas
dos cosas:

- **La red de Bravais**: el conjunto de puntos donde se coloca el motivo.
- **La base**: los átomos que forman el motivo.

Los puntos de la red son

$$
\mathbf{R} = n_1\mathbf{a}_1 + n_2\mathbf{a}_2 + n_3\mathbf{a}_3, \tag{1}
$$

donde $n_1$, $n_2$ y $n_3$ son enteros y los $\mathbf{a}_i$ son los **vectores
primitivos**. Desde cualquier punto de la red, el cristal se ve igual.

Una **celda primitiva** es un volumen que contiene un solo punto de la red y
llena el espacio al repetirse. Hay muchas formas de elegirla, y todas tienen el
mismo volumen, $v = |\mathbf{a}_1\cdot(\mathbf{a}_2\times\mathbf{a}_3)|$. La
**celda de Wigner-Seitz** es la que reúne los puntos del espacio más cercanos a
un punto de la red que a los demás.

{{< svg src="red.typ" alt="Red triangular de puntos. A la izquierda, los dos vectores primitivos forman un rombo sombreado. A la derecha, un hexágono sombreado rodea a un punto de la red." caption="Dos celdas primitivas de la red triangular: el rombo de los vectores primitivos y la celda de Wigner-Seitz. Tienen la misma área." >}}

En tres dimensiones solo hay 14 redes de Bravais, agrupadas en 7 sistemas. Las
tres cúbicas aparecen a cada momento:

| Red                   | Puntos por cubo | Vecinos más cercanos | Fracción ocupada por esferas |
| --------------------- | --------------- | -------------------- | ---------------------------- |
| Cúbica simple         | 1               | 6                    | 0.52                         |
| Centrada en el cuerpo | 2               | 8                    | 0.68                         |
| Centrada en las caras | 4               | 12                   | 0.74                         |

La última columna supone esferas iguales que se tocan. El cobre, el aluminio y
la plata tienen una red centrada en las caras. El sodio y el hierro, a
temperatura ambiente, una centrada en el cuerpo.

### Dos formas de apilar esferas

En una capa de esferas que se tocan, cada una tiene seis vecinas. Llama A a las
posiciones de esa capa. La segunda capa se apoya en la mitad de los huecos, las
posiciones B. La tercera puede ir de dos maneras:

- **Encima de la primera**, y el orden se repite como ABAB… Es la **estructura
  hexagonal compacta**, o hcp.
- **Sobre los huecos que quedaron libres**, las posiciones C, y el orden es
  ABCABC… Es la red centrada en las caras, con las capas perpendiculares a la
  diagonal del cubo.

{{< svg src="apilamiento.typ" alt="A la izquierda, una capa de esferas A vista desde arriba, tres esferas B apoyadas en sus huecos y puntos en los huecos libres. A la derecha, dos pilas de cuatro capas vistas de lado: A, B, A, B, llamada hexagonal, y A, B, C, A, llamada centrada en las caras." caption="Izquierda: una capa A, tres esferas de la capa B y, con puntos, los huecos C. Derecha: los dos órdenes, vistos de lado." >}}

En las dos cada átomo tiene 12 vecinos, y las esferas ocupan el 74 % del
volumen. Ningún otro arreglo de esferas iguales ocupa más.

La hcp no es una red de Bravais, porque los átomos de las capas A y B no ven lo
mismo a su alrededor. Es una red hexagonal con una base de dos átomos. Su celda
tiene lado $a$ y altura $c$, que abarca dos capas. Una esfera B está a la
distancia $a$ de las tres A en que se apoya, y su centro está sobre el del
triángulo que forman, a $a/\sqrt{3}$ de cada vértice. Entonces

$$
a^2 = \frac{a^2}{3} + \frac{c^2}{4} \quad\Rightarrow\quad \frac{c}{a} = \sqrt{\frac{8}{3}} = 1.633.
$$

El cociente medido es 1.633 en el helio, 1.623 en el magnesio, 1.586 en el
titanio y 1.861 en el cinc. Cuanto más se aleja del ideal, peor funciona la idea
de esferas que se tocan. En el cinc, los seis vecinos de la misma capa están
bastante más cerca que los otros seis.

### Una red con dos átomos por punto

El silicio tiene una red centrada en las caras y una base de dos átomos, uno en
$(0, 0, 0)$ y otro en $\frac{a}{4}(1, 1, 1)$. Es la **estructura del diamante**.
Cada átomo tiene solo cuatro vecinos, y las esferas ocupan apenas el 34 % del
volumen.

La sal también tiene una red centrada en las caras. Su base es un ion
$\text{Na}^+$ y un ion $\text{Cl}^-$ separados por $\frac{a}{2}(1, 0, 0)$. Dos
cristales con la misma red pueden ser muy distintos.

## La red recíproca

En un cristal, la densidad de electrones y el potencial se repiten con la red:
$f(\mathbf{r} + \mathbf{R}) = f(\mathbf{r})$. Una función así se puede escribir
como suma de ondas planas,

$$
f(\mathbf{r}) = \sum_{\mathbf{G}} f_{\mathbf{G}}\, e^{i\mathbf{G}\cdot\mathbf{r}}.
$$

Cada onda debe repetirse también con la red. Por eso solo entran los vectores
que cumplen

$$
e^{i\mathbf{G}\cdot\mathbf{R}} = 1 \quad \text{para todo } \mathbf{R}. \tag{2}
$$

Estos vectores $\mathbf{G}$ forman otra red, la **red recíproca**. Sus vectores
primitivos cumplen $\mathbf{a}_i\cdot\mathbf{b}_j = 2\pi\delta_{ij}$, y son

$$
\mathbf{b}_1 = \frac{2\pi}{v}\,\mathbf{a}_2\times\mathbf{a}_3, \qquad
\mathbf{b}_2 = \frac{2\pi}{v}\,\mathbf{a}_3\times\mathbf{a}_1, \qquad
\mathbf{b}_3 = \frac{2\pi}{v}\,\mathbf{a}_1\times\mathbf{a}_2.
$$

Puedes leer la
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/SolidState/ReciprocalLattice.lean),
revisada por computadora.

La recíproca de una red cúbica simple de lado $a$ es otra cúbica simple, de lado
$2\pi/a$. La de una red centrada en las caras es una centrada en el cuerpo, y al
revés.

### Planos de átomos

El vector $\mathbf{G} = h\mathbf{b}_1 + k\mathbf{b}_2 + l\mathbf{b}_3$ es
perpendicular a una familia de planos paralelos de la red. Los enteros $(hkl)$,
sin factor común, son los **índices de Miller** de la familia. La distancia
entre planos vecinos es

$$
d = \frac{2\pi}{|\mathbf{G}|}. \tag{3}
$$

En las redes cúbicas se usan los ejes del cubo, aunque no sean primitivos, y
resulta $d_{hkl} = a/\sqrt{h^2 + k^2 + l^2}$.

Una **dirección** se escribe con corchetes: $[uvw]$ es la del vector
$u\mathbf{a}_1 + v\mathbf{a}_2 + w\mathbf{a}_3$. Un signo menos va encima del
número, como en $[1\bar{1}0]$. En una red cúbica, $[hkl]$ es perpendicular a los
planos $(hkl)$. En las demás, casi nunca. Los símbolos $\{hkl\}$ y $\langle
uvw\rangle$ reúnen todos los planos o direcciones equivalentes por simetría.

Los planos más separados son también los más poblados. Cada punto de la red
ocupa un volumen $v$, así que un plano tiene

$$
\sigma = \frac{d}{v}
$$

puntos por unidad de área. En el cobre, con $a = 3.615$ Å y una red centrada en
las caras:

| Plano   | Distancia entre planos | Átomos por área     | En el cobre    |
| ------- | ---------------------- | ------------------- | -------------- |
| $(111)$ | $a/\sqrt{3}$           | $4/(\sqrt{3}\,a^2)$ | 17.7 nm$^{-2}$ |
| $(100)$ | $a/2$                  | $2/a^2$             | 15.3 nm$^{-2}$ |
| $(110)$ | $a/(2\sqrt{2})$        | $\sqrt{2}/a^2$      | 10.8 nm$^{-2}$ |

En los planos $(100)$ y $(110)$, la distancia es la mitad de $a/\sqrt{h^2 +
k^2 + l^2}$, porque los átomos de las caras forman planos intermedios.

### La zona de Brillouin

La celda de Wigner-Seitz de la red recíproca se llama **primera zona de
Brillouin**. En una dimensión, con átomos cada $a$, la red recíproca son los
puntos $2\pi n/a$, y la zona va de $-\pi/a$ a $\pi/a$. En los capítulos que
siguen, tanto los electrones como las vibraciones se describen dentro de ella.

En tres dimensiones, la zona es un poliedro de volumen $(2\pi)^3/v$. El de una
red centrada en las caras es un octaedro truncado, con seis caras cuadradas y
ocho hexagonales:

{{< svg src="zona.typ" alt="Octaedro truncado con seis caras cuadradas y ocho hexagonales. Están marcados el centro, gamma, y cuatro puntos de la superficie: L en el centro de un hexágono, X en el centro de un cuadrado, W en un vértice y K en la mitad de una arista entre dos hexágonos. Una línea los une en el orden L, gamma, X, W, K, gamma." caption="La primera zona de una red centrada en las caras. La línea es el camino que usan las figuras de bandas." >}}

Los puntos con más simetría tienen nombre. En unidades de $2\pi/a$:

| Punto    | Posición                                  | Dónde está                                 |
| -------- | ----------------------------------------- | ------------------------------------------ |
| $\Gamma$ | $(0, 0, 0)$                               | El centro                                  |
| X        | $(0, 1, 0)$                               | El centro de un cuadrado                   |
| L        | $(\frac{1}{2}, \frac{1}{2}, \frac{1}{2})$ | El centro de un hexágono                   |
| W        | $(\frac{1}{2}, 1, 0)$                     | Un vértice                                 |
| K        | $(\frac{3}{4}, \frac{3}{4}, 0)$           | La mitad de una arista entre dos hexágonos |

## La difracción

Para ver los átomos necesitas una onda de longitud parecida a la distancia entre
ellos, unos pocos ångströms. Los rayos X sirven, y también los electrones y los
neutrones.

### La ley de Bragg

Imagina que cada familia de planos refleja una pequeña parte de la onda. Dos
planos vecinos devuelven ondas que recorren caminos distintos. La diferencia es
$2d\operatorname{sen}\theta$, donde $\theta$ es el ángulo entre el rayo y el
plano. Las ondas se suman cuando esa diferencia es un número entero de
longitudes de onda:

$$
2d\operatorname{sen}\theta = n\lambda. \tag{4}
$$

{{< svg src="bragg.typ" alt="Dos rayos paralelos llegan a dos planos horizontales de átomos y se reflejan. El rayo de abajo recorre dos tramos más, uno antes y otro después de reflejarse, marcados en otro color. La distancia entre planos es d y el ángulo con el plano es theta." caption="El rayo de abajo recorre de más los dos tramos marcados. Cada uno mide $d\operatorname{sen}\theta$." >}}

**Ejemplo.** El silicio tiene $a = 5.431\ \text{Å}$. Para los planos $(111)$,
$d = a/\sqrt{3} = 3.136\ \text{Å}$. Con rayos X de cobre, $\lambda =
1.542\ \text{Å}$,

$$
\operatorname{sen}\theta = \frac{1.542}{2(3.136)} = 0.246, \qquad 2\theta = 28.5^\circ.
$$

Es el primer pico que aparece al medir polvo de silicio.

### La condición de Laue

La ley de Bragg supone planos que reflejan. Puedes llegar a lo mismo sin esa
idea. Una onda llega con vector $\mathbf{k}$ y sale con $\mathbf{k}'$. Cada
volumen $d^3r$ del cristal dispersa en proporción a su densidad de electrones
$\rho(\mathbf{r})$, con una fase que depende de su posición. Si la onda se
dispersa una sola vez, la amplitud total es

$$
\mathcal{A}(\mathbf{K}) \propto \int\rho(\mathbf{r})\,e^{-i\mathbf{K}\cdot\mathbf{r}}\,d^3r, \qquad \mathbf{K} = \mathbf{k}' - \mathbf{k}.
$$

La densidad se repite con la red, así que $\rho(\mathbf{r}) =
\sum_{\mathbf{G}}\rho_{\mathbf{G}}\,e^{i\mathbf{G}\cdot\mathbf{r}}$, y

$$
\mathcal{A}(\mathbf{K}) \propto \sum_{\mathbf{G}}\rho_{\mathbf{G}}\int e^{i(\mathbf{G} - \mathbf{K})\cdot\mathbf{r}}\,d^3r.
$$

En un cristal grande, cada integral es casi cero salvo que

$$
\mathbf{k}' - \mathbf{k} = \mathbf{G}. \tag{5}
$$

**Cada pico de difracción es un punto de la red recíproca**, y su intensidad es
proporcional a $|\rho_{\mathbf{G}}|^2$. Un experimento mide los módulos de los
coeficientes de Fourier de la densidad, pero pierde sus fases. Por eso no basta
con invertir la suma para obtener $\rho(\mathbf{r})$. Es el **problema de la
fase**.

La dispersión es elástica, $|\mathbf{k}'| = |\mathbf{k}|$. Si reemplazas
$\mathbf{k}' = \mathbf{k} + \mathbf{G}$ y elevas al cuadrado, obtienes
$2\mathbf{k}\cdot\mathbf{G} = -G^2$. Como $-\mathbf{G}$ también está en la red
recíproca, puedes escribir

$$
\mathbf{k}\cdot\mathbf{G} = \frac{G^2}{2}. \tag{6}
$$

Los vectores que cumplen (6) están en el plano que corta a $\mathbf{G}$ por la
mitad. Es decir, una onda se difracta cuando su $\mathbf{k}$ está en el borde de
una zona de Brillouin. La ecuación (6) tiene una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/SolidState/Diffraction.lean).

### La esfera de Ewald

Hay una forma gráfica de saber qué picos aparecen. Dibuja la red recíproca y un
vector $\mathbf{k}$ que termina en el origen. Traza una esfera de radio $k$ con
centro en el inicio de $\mathbf{k}$. Cada punto $\mathbf{G}$ que cae sobre la
esfera da un haz difractado, y su $\mathbf{k}'$ va del centro a ese punto.

{{< svg src="ewald.typ" alt="Red recíproca cuadrada y una circunferencia que pasa por el origen y por otro punto de la red. Del centro salen dos flechas de la misma longitud, k hacia el origen y k prima hacia el otro punto. La flecha G une el origen con ese punto." caption="La construcción de Ewald. La circunferencia pasa por $\mathbf{G}$, así que hay un haz en la dirección de $\mathbf{k}'$." >}}

La esfera es una superficie y los puntos están separados. Con un $\mathbf{k}$
cualquiera, lo normal es que no toque ninguno además del origen: **una onda de
una sola longitud de onda casi nunca se difracta en un cristal quieto**. Además,
ningún punto con $G > 2k$ puede tocarla.

### El factor de estructura

La red dice dónde puede haber picos. La base dice qué tan intensos son. Escribe
la densidad de la celda como una suma de átomos centrados en $\mathbf{r}_j$. La
integral se separa en dos partes:

$$
\rho_{\mathbf{G}} = \frac{1}{v}\,S_{\mathbf{G}}, \qquad S_{\mathbf{G}} = \sum_j f_j(\mathbf{G})\,e^{-i\mathbf{G}\cdot\mathbf{r}_j}, \tag{7}
$$

$$
f_j(\mathbf{G}) = \int\rho_j(\mathbf{r})\,e^{-i\mathbf{G}\cdot\mathbf{r}}\,d^3r.
$$

$S_{\mathbf{G}}$ es el **factor de estructura** y depende de las posiciones.
$f_j$ es el **factor de forma atómico** y depende de cada átomo. Con $G = 0$
vale el número de electrones, y baja al crecer $G$, porque las ondas que salen
de distintas partes del átomo se desfasan. Por eso los rayos X distinguen mal
los átomos ligeros, como el hidrógeno.

Tres ejemplos, con los índices del cubo:

- **Red centrada en el cuerpo.** Trátala como un cubo con átomos en $(0, 0, 0)$
  y $\frac{a}{2}(1, 1, 1)$. Resulta $S = f\left[1 + e^{-i\pi(h + k +
  l)}\right]$, y desaparecen los picos con $h + k + l$ impar. En el CsCl los dos
  átomos son distintos, y esos picos solo se debilitan.
- **Red centrada en las caras.** Solo quedan los picos con $h$, $k$ y $l$ todos
  pares o todos impares.
- **Silicio.** La base añade a la condición anterior el factor

  $$
  S_{hkl} = f\left[1 + e^{-i\pi(h + k + l)/2}\right].
  $$

  Para $(200)$ la suma $h + k + l$ es 2, la exponencial vale $-1$ y el pico
  desaparece. La red permite esa reflexión, pero los dos átomos la cancelan. Así
  se distingue la estructura del diamante de una red centrada en las caras con
  un solo átomo.

## Cómo se mide una estructura

Cada método es una forma de hacer que los puntos de la red recíproca pasen por
la esfera de Ewald:

| Método           | Onda                      | Cristal                 | Para qué sirve                                 |
| ---------------- | ------------------------- | ----------------------- | ---------------------------------------------- |
| Laue             | Muchas longitudes de onda | Uno, quieto             | Ver la simetría y orientar un cristal conocido |
| Cristal que gira | Una longitud de onda      | Uno, girando            | Hallar una estructura desconocida              |
| Polvo            | Una longitud de onda      | Muchos, sin orientación | Medir el parámetro de red con mucha precisión  |

En el método del polvo hay cristales en todas las orientaciones. Es como girar
la red recíproca en todas las direcciones, y aparecen todos los picos permitidos
con $G < 2k$.

### Leer un patrón de polvo

Un patrón de polvo es una lista de ángulos $2\theta$. Para una red cúbica, las
ecuaciones (3) y (4) dan

$$
\operatorname{sen}^2\theta = \frac{\lambda^2}{4a^2}\,(h^2 + k^2 + l^2). \tag{8}
$$

Los valores de $\operatorname{sen}^2\theta$ están entre sí como números enteros,
y cada red deja su propia lista:

| Red                   | $h^2 + k^2 + l^2$ de los primeros picos |
| --------------------- | --------------------------------------- |
| Cúbica simple         | 1, 2, 3, 4, 5, 6, 8                     |
| Centrada en el cuerpo | 2, 4, 6, 8, 10, 12, 14                  |
| Centrada en las caras | 3, 4, 8, 11, 12, 16, 19                 |
| Diamante              | 3, 8, 11, 16, 19, 24, 27                |

**Ejemplo.** Un metal cúbico da picos en 38.2°, 44.3°, 64.5°, 77.5° y 81.6° con
$\lambda = 1.542$ Å. Divide cada $\operatorname{sen}^2\theta$ entre el primero:

| $2\theta$ | $\operatorname{sen}^2\theta$ | Cociente | Por 3 | $(hkl)$ | $a$ (Å) |
| --------- | ---------------------------- | -------- | ----- | ------- | ------- |
| 38.2°     | 0.1071                       | 1        | 3     | $(111)$ | 4.08    |
| 44.3°     | 0.1422                       | 1.33     | 3.98  | $(200)$ | 4.09    |
| 64.5°     | 0.2847                       | 2.66     | 7.98  | $(220)$ | 4.09    |
| 77.5°     | 0.3918                       | 3.66     | 10.98 | $(311)$ | 4.09    |
| 81.6°     | 0.4270                       | 3.99     | 11.96 | $(222)$ | 4.09    |

La lista es 3, 4, 8, 11, 12: la red está centrada en las caras. El parámetro de
4.09 Å es el de la plata.

La lista de la cúbica simple salta el 7, que no es suma de tres cuadrados. Si
solo ves los seis primeros picos, no la distingues de la centrada en el cuerpo,
porque los cocientes son los mismos.

### De dónde salen los rayos X

Un tubo de rayos X lanza electrones contra un metal con un voltaje $V$ de
decenas de kilovoltios. El metal emite de dos maneras:

- **Un espectro continuo.** Los electrones frenan al desviarse cerca de los
  núcleos. Un fotón no puede llevarse más que la energía de un electrón, $eV$,
  así que hay una longitud de onda mínima:

  $$
  \lambda_{\text{mín}} = \frac{hc}{eV} = \frac{12.4\ \text{Å·kV}}{V}. \tag{9}
  $$

  Depende del voltaje, pero no del metal.

- **Líneas características.** Un electrón arranca otro de la capa más interna,
  la K. Uno de una capa superior baja al hueco y emite un fotón. Si viene de la
  capa L, la línea se llama $K_\alpha$, y si viene de la M, $K_\beta$. Sus
  energías dependen del metal, pero no del voltaje.

{{< svg src="tubo.typ" alt="Intensidad contra longitud de onda. El espectro continuo empieza de golpe cerca de 0.35 ångströms, llega a un máximo alrededor de 0.7 y baja despacio. Sobre él hay dos líneas delgadas, K beta en 1.39 y K alfa, más alta, en 1.54." caption="El espectro de un tubo de cobre a 35 kV. La altura de las líneas no está a escala." >}}

En el cobre, la $K_\alpha$ tiene 8.04 keV, es decir, 1.542 Å. Es la que usan los
ejemplos de este capítulo. Un filtro de níquel absorbe casi toda la $K_\beta$.
Para arrancar un electrón de la capa K del cobre hacen falta 8.98 keV, y con
menos voltaje no aparecen estas líneas.

### Rayos X, electrones o neutrones

También importa qué onda usas. Para una longitud de onda de 1 Å:

| Onda       | Energía  | Qué la dispersa                       | Cuánto penetra        |
| ---------- | -------- | ------------------------------------- | --------------------- |
| Rayos X    | 12.4 keV | Los electrones                        | Hasta unos milímetros |
| Electrones | 150 eV   | El potencial eléctrico                | De 10 a 50 Å          |
| Neutrones  | 82 meV   | Los núcleos y los momentos magnéticos | Centímetros           |

- Los **electrones** de baja energía solo ven las primeras capas. Sirven para
  estudiar superficies.
- Los **neutrones** ven bien el hidrógeno y distinguen elementos vecinos, como
  el hierro y el cobalto, que para los rayos X son casi iguales. También ven el
  orden magnético. Necesitan un reactor o una fuente de espalación.

## Qué significa para los electrones

Un electrón también es una onda. Según la ecuación (6), la red solo lo difracta
si su $\mathbf{k}$ está en el borde de una zona de Brillouin. Lejos de los
bordes, casi no nota los iones. El capítulo de
[bandas]({{< relref "/apuntes/estado-sólido/3-bandas-de-energía" >}}) parte de
esa idea.

## En el libro

Este capítulo sigue las secciones 2.1 y 2.5 y el capítulo 3 de Ibach y Lüth. La
simetría, en las secciones 2.2 a 2.4, tiene su [propio
capítulo]({{< relref "/apuntes/estado-sólido/7-simetría" >}}), y las aleaciones
y los defectos, en las 2.6 y 2.7,
[otro]({{< relref "/apuntes/estado-sólido/8-defectos-y-aleaciones" >}}). El
libro escribe $\mathbf{r}_n$ para los vectores de la red y $\mathbf{g}_i$ para
los primitivos de la red recíproca. La lectura de un patrón de polvo y el
espectro de un tubo no están desarrollados en el libro. Los añadimos porque
aparecen en las prácticas del curso.

## Preguntas

**1.** Mides polvo de aluminio, $a = 4.05$ Å, con rayos X de 1.542 Å. ¿Cuántos
picos distintos puedes ver?

{{< details "Solución" >}}

La condición $G < 2k$ equivale a $\sqrt{h^2 + k^2 + l^2} < 2a/\lambda = 5.25$,
es decir, $h^2 + k^2 + l^2 < 27.6$.

El aluminio tiene una red centrada en las caras, así que $h$, $k$ y $l$ son
todos pares o todos impares. Las sumas permitidas son 3, 4, 8, 11, 12, 16, 19,
20, 24 y 27. Son 10 picos.

{{< /details >}}

**2.** El NaCl y el KCl tienen la misma estructura. En el polvo de KCl casi no
se ve el pico $(111)$, que en el NaCl sí aparece. ¿Por qué?

{{< details "Solución" >}}

Los dos iones están separados por $\frac{a}{2}(1, 0, 0)$. Con índices impares,
la fase entre ellos es $e^{-i\pi h} = -1$ y $S = 4(f_+ - f_-)$.

El $\text{K}^+$ y el $\text{Cl}^-$ tienen 18 electrones cada uno, y sus factores
de forma son casi iguales. El $\text{Na}^+$ tiene 10, y la resta no se anula.
Para los rayos X, el KCl parece una red cúbica simple de lado $a/2$.

{{< /details >}}

**3.** Lanzas electrones de frente contra la cara $(100)$ de un cristal de
níquel, $a = 3.52$ Å. Solo ven la primera capa. ¿Desde qué energía aparece el
primer haz difractado, además del reflejado?

{{< details "Solución" >}}

Los átomos de la cara forman una red cuadrada de lado $d = a/\sqrt{2} = 2.49$ Å.
En dos dimensiones solo se conserva la componente de $\mathbf{k}$ paralela a la
superficie, salvo un vector $\mathbf{G}$ de la red cuadrada. El haz sale si $k
\geq G = 2\pi/d$, es decir, $\lambda \leq d$.

$$
E = \frac{h^2}{2m\lambda^2} = \frac{150.4\ \text{eV}}{(2.49)^2} = 24\ \text{eV}.
$$

Por encima de esa energía siempre hay haces, para cualquier ángulo. La red
recíproca de una capa está hecha de rectas, no de puntos, y la esfera de Ewald
las corta sin necesidad de ajustar nada.

{{< /details >}}

**4.** El pico de polvo del silicio en $2\theta = 28.5^\circ$ mide $0.5^\circ$
de ancho, y el instrumento casi no lo ensancha. Estima el tamaño de los
cristales.

{{< details "Solución" >}}

En un cristal de tamaño $L$, la integral de la condición de Laue no es cero para
$\Delta K \lesssim 2\pi/L$. Como $K = (4\pi/\lambda)\operatorname{sen}\theta$,
el ancho en $2\theta$ es

$$
\Delta(2\theta) \approx \frac{\lambda}{L\cos\theta}.
$$

Con $0.5^\circ = 0.0087$ rad, $L \approx 1.542/(0.0087\times 0.97) = 180$ Å,
unos 18 nm. El factor exacto depende de la forma del cristal y suele ser cercano
a 0.9.

{{< /details >}}

**5.** Al calentar un metal 100 K, su parámetro de red crece 0.17 %. ¿Cuánto se
mueve un pico en $2\theta = 30^\circ$? ¿Y uno en $150^\circ$?

{{< details "Solución" >}}

Deriva la ley de Bragg con $\lambda$ fija: $\Delta\theta = -\tan\theta\,\Delta
a/a$. El pico se mueve $\Delta(2\theta) = -2\tan\theta\,(0.0017)$ radianes.

En $30^\circ$ son $-0.05^\circ$ y en $150^\circ$, $-0.73^\circ$. Para medir bien
el parámetro de red se usan los picos de ángulo grande.

{{< /details >}}

**6.** ¿Por qué la luz visible no se difracta en un cristal de aluminio? ¿Qué
energía mínima necesita un fotón?

{{< details "Solución" >}}

La ley de Bragg exige $\lambda \leq 2d$. La mayor distancia entre planos del
aluminio es $d_{111} = 4.05/\sqrt{3} = 2.34$ Å, así que $\lambda$ no puede pasar
de 4.68 Å. La luz visible tiene miles de ångströms.

La energía mínima es $12.4/4.68 = 2.65$ keV.

{{< /details >}}

**7.** El titanio es hcp, con $a = 2.95$ Å y $c/a = 1.586$. Calcula su densidad.
Su masa atómica es 47.87 u.

{{< details "Solución" >}}

La celda tiene dos átomos y volumen

$$
v = \frac{\sqrt{3}}{2}\,a^2c = \frac{\sqrt{3}}{2}\,(1.586)(2.95\ \text{Å})^3 = 35.3\ \text{Å}^3.
$$

La densidad es $2(47.87)(1.6605\times 10^{-24}\ \text{g})/(35.3\times
10^{-24}\ \text{cm}^3) = 4.51\ \text{g/cm}^3$, igual a la medida.

{{< /details >}}

**8.** Un metal cúbico da picos en 40.3°, 58.3°, 73.3°, 87.1° y 100.8° con
$\lambda = 1.542$ Å. Supón que la red está centrada en el cuerpo y halla $a$.
¿Qué valor obtendrías si fuera cúbica simple? ¿Cómo decides?

{{< details "Solución" >}}

Los valores de $\operatorname{sen}^2\theta$ son 0.1187, 0.2373, 0.3563, 0.4747 y
0.5937. Los cocientes son 1, 2, 3, 4 y 5.

Si la red está centrada en el cuerpo, las sumas son 2, 4, 6, 8 y 10. El primer
pico da $a = \lambda\sqrt{2}/(2\operatorname{sen}\theta) = 3.165$ Å, que es el
parámetro del tungsteno. Si fuera cúbica simple, las sumas serían 1, 2, 3, 4 y
5, y $a$ saldría $\sqrt{2}$ veces menor, 2.24 Å.

Decide el séptimo pico. En la centrada en el cuerpo la suma es 14 y el cociente
es 7. En la cúbica simple ese pico no existe. La densidad también decide: con un
átomo por celda de 2.24 Å sería $\sqrt{2}$ veces mayor que la medida.

{{< /details >}}

**9.** ¿Qué voltaje mínimo necesita un tubo para dar rayos X de 0.5 Å? ¿Puedes
obtener así la línea $K_\alpha$ del molibdeno, de 0.71 Å? La energía para
arrancar un electrón de su capa K es 20.0 keV.

{{< details "Solución" >}}

La ecuación (9) da $V = 12.4/0.5 = 24.8$ kV. Supera los 20.0 kV necesarios para
abrir el hueco, así que la línea aparece.

El fotón de la línea solo tiene $12.4/0.71 = 17.5$ keV. Aun así, 17.5 kV no
bastan: primero hay que sacar el electrón de la capa K, y eso cuesta más de lo
que devuelve el salto desde la capa L.

{{< /details >}}

## Para practicar

Estos problemas de prácticas del curso tienen solución:

- [Problema 8 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-8" >}}):
  el cociente ideal de la hcp y el sodio a baja temperatura.
- [Problema 18 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-18" >}}):
  la densidad de átomos a lo largo de tres direcciones.
- [Problema 11 de la práctica dirigida
  4]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-4-landauro-2022-II#problema-11" >}}):
  las líneas características del molibdeno.
- [Problema 1 de la lista
  4]({{< relref "/unmsm/pregrado/plan-2018/CFO802/lista-de-problemas-4-vento-2019-II#problema-1" >}}):
  los vectores primitivos del diamante.
- [Problema 4 de la lista
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/lista-de-problemas-5-vento-2019-II#problema-4" >}}):
  las caras y las aristas de dos zonas de Brillouin.
- [Problema 7 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-7" >}}):
  reconocer una red de Bravais por sus coordenadas.
- [Problema 10 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-10" >}}):
  la fracción de volumen que ocupan las esferas.
- [Problema 16 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-16" >}}):
  los índices de Miller de cuatro planos.
- [Problema 2 de la práctica dirigida
  4]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-4-landauro-2022-II#problema-2" >}}):
  la distancia entre planos, ecuación (3).
- [Problema 6 de la práctica dirigida
  4]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-4-landauro-2022-II#problema-6" >}}):
  el factor de estructura del diamante.
- [Problema 12 de la práctica dirigida
  4]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-4-landauro-2022-II#problema-12" >}}):
  los tres primeros picos del aluminio.
- [Problema 17 de la práctica dirigida
  4]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-4-landauro-2022-II#problema-17" >}}):
  las zonas de Brillouin de la red triangular.
