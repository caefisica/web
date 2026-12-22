---
title: "Bandas de energía"
description:
  "El potencial periódico de los iones agrupa las energías de los electrones en
  bandas. Según cómo se llenan, el cristal es metal, semiconductor o aislante."
lead:
  "El potencial periódico de los iones agrupa las energías de los electrones en
  bandas. Según cómo se llenan, el cristal es metal, semiconductor o aislante."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 30
types: ["física"]
---

Los [electrones
libres]({{< relref "/apuntes/estado-sólido/1-electrones-libres" >}}) dejaron
tres preguntas: por qué los iones no los frenan, por qué el coeficiente de Hall
cambia de signo y por qué hay aislantes. Las tres se responden al incluir el
potencial de los iones.

Este capítulo usa la **aproximación de un electrón**. Los iones están quietos, y
cada electrón se mueve en un potencial $V(\mathbf{r})$ que ya incluye el efecto
promedio de los demás electrones. Ese potencial se repite con la red.

## El teorema de Bloch

Escribe el potencial y la función de onda como sumas de ondas planas. En el
potencial solo entran vectores de la red recíproca:

$$
V(\mathbf{r}) = \sum_{\mathbf{G}}V_{\mathbf{G}}\,e^{i\mathbf{G}\cdot\mathbf{r}}, \qquad \psi(\mathbf{r}) = \sum_{\mathbf{k}}C_{\mathbf{k}}\,e^{i\mathbf{k}\cdot\mathbf{r}}.
$$

Reemplaza en la ecuación de Schrödinger. El producto $V\psi$ contiene las ondas
$e^{i(\mathbf{k} + \mathbf{G})\cdot\mathbf{r}}$. Al igualar los coeficientes de
cada onda obtienes

$$
\left(\frac{\hbar^2k^2}{2m} - E\right)C_{\mathbf{k}} + \sum_{\mathbf{G}}V_{\mathbf{G}}\,C_{\mathbf{k} - \mathbf{G}} = 0. \tag{1}
$$

El potencial solo relaciona ondas cuyos vectores difieren en un $\mathbf{G}$. El
problema se separa en uno independiente para cada $\mathbf{k}$ de la primera
zona de Brillouin, y sus soluciones son

$$
\psi_{n\mathbf{k}}(\mathbf{r}) = \sum_{\mathbf{G}}C_{\mathbf{k} - \mathbf{G}}\,e^{i(\mathbf{k} - \mathbf{G})\cdot\mathbf{r}} = e^{i\mathbf{k}\cdot\mathbf{r}}\,u_{n\mathbf{k}}(\mathbf{r}). \tag{2}
$$

La función $u_{n\mathbf{k}}(\mathbf{r}) = \sum_{\mathbf{G}}C_{\mathbf{k} -
\mathbf{G}}\,e^{-i\mathbf{G}\cdot\mathbf{r}}$ se repite con la red. Este es el
**teorema de Bloch**: los estados son ondas planas moduladas con el periodo del
cristal. La probabilidad $|\psi|^2 = |u|^2$ es la misma en todas las celdas.

El número $n$ distingue las soluciones con un mismo $\mathbf{k}$. Para cada $n$,
la energía $E_n(\mathbf{k})$ es una función continua que se llama **banda**. Los
vectores $\mathbf{k}$ y $\mathbf{k} + \mathbf{G}$ describen el mismo estado, así
que

$$
E_n(\mathbf{k} + \mathbf{G}) = E_n(\mathbf{k}).
$$

El vector $\hbar\mathbf{k}$ no es el momento del electrón, porque un estado de
Bloch mezcla muchos momentos. Se llama **cuasimomento**, y en los choques se
conserva salvo un $\hbar\mathbf{G}$.

### Por qué los iones no frenan al electrón

La velocidad media de un electrón en un estado de Bloch es

$$
\mathbf{v}_n(\mathbf{k}) = \frac{1}{\hbar}\,\nabla_{\mathbf{k}}E_n(\mathbf{k}). \tag{3}
$$

El estado es estacionario, así que esa velocidad no cambia con el tiempo. **Un
electrón cruza un cristal perfecto sin frenarse.** Drude se equivocó al pensar
que los electrones chocan con los iones. Los desvía lo que rompe el orden: las
impurezas, los defectos y las vibraciones.

## Electrones casi libres

Hay dos aproximaciones que resuelven la ecuación (1) desde extremos opuestos. La
primera supone un potencial débil.

En una dimensión, con iones cada $a$, la energía lejos del borde de la zona es
casi la del electrón libre, $\varepsilon_k = \hbar^2k^2/2m$. De (1), la onda
$k - G$ tiene una amplitud

$$
C_{k - G} \simeq \frac{V_{-G}\,C_k}{\varepsilon_k - \varepsilon_{k - G}},
$$

pequeña salvo que $\varepsilon_k \simeq \varepsilon_{k - G}$. Eso ocurre cuando
$|k| = |k - G|$, que es la condición de Bragg. En el borde, $k = \pi/a$, se
mezclan $e^{ikx}$ y $e^{i(k - G)x}$, con $G = 2\pi/a$, por débil que sea el
potencial.

Conserva solo esas dos ondas en (1). El determinante del sistema debe ser cero:

$$
\left(\varepsilon_k - E\right)\left(\varepsilon_{k - G} - E\right) = |V_G|^2.
$$

La energía se mide desde el promedio de $V$, de modo que $V_0 = 0$. Las
soluciones son

$$
E_\pm = \frac{\varepsilon_k + \varepsilon_{k - G}}{2} \pm \sqrt{\left(\frac{\varepsilon_k - \varepsilon_{k - G}}{2}\right)^2 + |V_G|^2}. \tag{4}
$$

En el borde, $\varepsilon_k = \varepsilon_{k - G}$, y las dos energías se
separan

$$
E_g = 2|V_G|. \tag{5}
$$

Ningún estado tiene una energía entre ellas. Ese intervalo es una **banda
prohibida**, o **gap**.

{{< svg src="gap.typ" alt="Energía contra k. La parábola del electrón libre, a trazos, y dos bandas continuas que la siguen lejos del borde de la zona. En k igual a más y menos pi sobre a las bandas se separan y dejan un intervalo sin estados." caption="El potencial separa la parábola del electrón libre (a trazos) en el borde de la zona. La separación es $2|V_G|$." >}}

En $k = \pi/a$, las soluciones son dos ondas estacionarias:

$$
\psi_- \propto \cos\frac{\pi x}{a}, \qquad \psi_+ \propto \operatorname{sen}\frac{\pi x}{a}.
$$

Pon un ion en $x = 0$. La primera onda acumula la carga sobre los iones, que la
atraen, y tiene menor energía. La segunda la acumula entre ellos y tiene mayor
energía. El gap es la diferencia entre las dos.

{{< svg src="ondas.typ" alt="Densidad de probabilidad de dos ondas estacionarias sobre una fila de iones. Una tiene sus máximos en los iones y la otra, a mitad de camino entre ellos." caption="Las densidades de las dos ondas en $k = \pi/a$. Los puntos son los iones." >}}

En tres dimensiones, un gap en una dirección puede coincidir con estados
permitidos en otra. Solo hay un gap del cristal si queda un intervalo vacío para
todos los $\mathbf{k}$.

## Enlace fuerte

El extremo opuesto parte de átomos separados. Sirve para electrones que siguen
muy ligados a su átomo, como los $d$ de los metales de transición.

Sea $\phi$ un estado $s$ del átomo aislado, de energía $E_i$. Con uno en cada
punto $\mathbf{R}$ de la red, la combinación

$$
\Phi_{\mathbf{k}}(\mathbf{r}) = \sum_{\mathbf{R}}e^{i\mathbf{k}\cdot\mathbf{R}}\,\phi(\mathbf{r} - \mathbf{R})
$$

cumple el teorema de Bloch. El hamiltoniano del cristal es el del átomo más el
potencial $\delta V$ de los demás átomos. Calcula $\langle\Phi|H|\Phi\rangle /
\langle\Phi|\Phi\rangle$ con dos simplificaciones: desprecia el traslape
$\langle\phi(\mathbf{r} - \mathbf{R})|\phi(\mathbf{r})\rangle$ entre átomos
distintos, y conserva $\delta V$ solo entre vecinos más cercanos, separados
$\boldsymbol{\delta}$. Queda

$$
E(\mathbf{k}) = E_i - A - B\sum_{\boldsymbol{\delta}}e^{i\mathbf{k}\cdot\boldsymbol{\delta}}, \tag{6}
$$

$$
A = -\langle\phi(\mathbf{r})|\delta V|\phi(\mathbf{r})\rangle, \qquad B = -\langle\phi(\mathbf{r} - \boldsymbol{\delta})|\delta V|\phi(\mathbf{r})\rangle.
$$

Los dos números son positivos, porque $\delta V$ es negativo y $\phi$ tiene el
mismo signo en los dos átomos. En una red cúbica simple hay seis vecinos:

$$
E(\mathbf{k}) = E_i - A - 2B\left(\cos k_xa + \cos k_ya + \cos k_za\right). \tag{7}
$$

{{< svg src="enlace.typ" alt="Energía de una banda a lo largo del camino gamma, X, M, R, gamma. Es mínima en gamma, sube por X y M hasta el máximo en R y vuelve a bajar. El ancho total está marcado como 12 B." caption="La banda (7) a lo largo de los bordes de la zona. $\Gamma$ es el centro, X el centro de una cara, M el de una arista y R una esquina." >}}

El nivel atómico baja $A$ y se ensancha en una banda de ancho $12B$. De aquí
salen tres resultados:

- **El ancho depende del traslape.** Los electrones internos casi no se
  traslapan y forman bandas muy estrechas. Los externos forman bandas anchas.
- **Los estados se cuentan solos.** $N$ átomos con un nivel dan $N$ valores de
  $\mathbf{k}$, y la banda tiene lugar para $2N$ electrones.
- **Cerca de $\Gamma$ la banda es parabólica.** Si $ka \ll 1$, la ecuación (7)
  da $E \simeq E_i - A - 6B + Ba^2k^2$. Es un electrón libre de masa $m^* =
  \hbar^2/(2Ba^2)$.

**Ejemplo.** Con $a = 3\ \text{Å}$ y $B = 1\ \text{eV}$, el ancho es de 12 eV y
$m^* = 0.42\,m$. Con $B = 0.1\ \text{eV}$, más parecido a una banda $d$, el
ancho baja a 1.2 eV y la masa sube a $4.2\,m$. Una banda estrecha es una banda
pesada.

El gap tampoco depende de que la red sea periódica. En el silicio, los orbitales
$sp^3$ de átomos vecinos forman estados enlazantes, llenos, y antienlazantes,
vacíos. Por eso el silicio amorfo también tiene un gap. El capítulo sobre el
[enlace
químico]({{< relref "/apuntes/estado-sólido/6-enlace-químico#cuatro-enlaces-por-átomo" >}})
explica esos orbitales.

## Cómo se llenan las bandas

En un cristal de $N$ celdas, con condiciones de contorno periódicas, los valores
permitidos de $k$ en una dimensión están separados por $2\pi/(Na)$. En la zona,
de ancho $2\pi/a$, caben $N$ valores. Pasa lo mismo en tres dimensiones. Con dos
espines, **cada banda tiene lugar para dos electrones por celda**.

Una banda llena no conduce. La simetría de inversión temporal asegura que por
cada electrón con velocidad $\mathbf{v}$ hay otro en $-\mathbf{k}$ con velocidad
$-\mathbf{v}$, y la corriente total es cero. Un campo eléctrico débil no lo
cambia, porque no quedan estados vacíos en la banda.

Eso separa los cristales en dos grupos:

- **Metal.** Alguna banda está llena solo en parte. Ocurre siempre que hay un
  número impar de electrones por celda. El cobre aporta uno a su banda de
  conducción, y la llena hasta la mitad.
- **Aislante.** Unas bandas están llenas, las demás vacías, y un gap las separa.
  Solo es posible con un número par de electrones por celda. El diamante tiene
  ocho electrones de valencia por celda, cuatro por cada átomo, y llenan justo
  cuatro bandas.

Un número par no asegura que sea aislante. En el magnesio, con dos electrones
por átomo, la segunda banda empieza por debajo del máximo de la primera. Las dos
quedan llenas en parte y el magnesio es un metal.

## Dos bandas calculadas

Las figuras que siguen resuelven la ecuación (1) con 113 ondas planas y un
**pseudopotencial empírico**: dos o tres coeficientes $V_G$ ajustados a datos
experimentales. El camino por la zona es el del [capítulo
anterior]({{< relref "/apuntes/estado-sólido/2-cristales#la-zona-de-brillouin" >}}).

### Aluminio

{{< svg src="aluminio.typ" alt="Bandas del aluminio por el camino L, gamma, X, W, K, gamma. Son arcos de parábola con separaciones pequeñas en los bordes de la zona, y el nivel de Fermi, en 11.6 electronvoltios, corta varias. A la derecha, su densidad de estados casi coincide con la raíz cuadrada del electrón libre." caption="Las bandas del aluminio y su densidad de estados. A trazos, la de los electrones libres." >}}

Las bandas son la parábola del electrón libre doblada hacia la primera zona. Los
gaps miden 1 o 2 eV como máximo, y ninguno abarca todas las direcciones. El
nivel de Fermi calculado está a 11.62 eV del fondo, y el de los electrones
libres, a 11.65 eV. Esto explica por qué Sommerfeld acertó sin conocer el
potencial.

Con tres electrones por átomo, la esfera de Fermi es más grande que la primera
zona. Los bordes la cortan, y la superficie de Fermi se reparte entre varias
bandas.

### Silicio

{{< svg src="silicio.typ" alt="Bandas del silicio por el camino L, gamma, X, U o K, gamma. Cuatro bandas llenas terminan en cero electronvoltios, en gamma. Las vacías empiezan más arriba, con el mínimo cerca de X. La densidad de estados es cero en la franja que las separa." caption="Las bandas del silicio, medidas desde el máximo de la banda de valencia. La franja es el gap." >}}

Los ocho electrones de la celda llenan cuatro bandas, y un gap las separa de las
siguientes en toda la zona. Fíjate en dónde está cada extremo:

- El máximo de la banda de valencia está en $\Gamma$.
- El mínimo de la banda de conducción está entre $\Gamma$ y X, al 85 % del
  camino. Hay seis mínimos iguales, uno por cada dirección $\langle 100\rangle$.

Es un **gap indirecto**. Un fotón casi no cambia $\mathbf{k}$, así que para
cruzar el gap con la energía mínima hace falta también un fonón. Por eso el
silicio absorbe poco la luz cercana al gap y casi no la emite.

El cálculo da un gap de 0.82 eV, y el medido a 300 K es 1.12 eV. Un modelo con
tres coeficientes acierta la forma de las bandas, pero no el valor exacto del
gap.

## Semiconductores

Si el gap es pequeño, la temperatura pasa algunos electrones de la **banda de
valencia**, la última llena, a la **banda de conducción**, la primera vacía. En
un cristal puro, su número es proporcional a

$$
n \propto T^{3/2}\,e^{-E_g/2k_BT}. \tag{8}
$$

A 300 K, $k_BT = 0.026$ eV. Compara tres cristales con la misma estructura:

| Cristal  | $E_g$ (eV) | $e^{-E_g/2k_BT}$   |
| -------- | ---------- | ------------------ |
| Germanio | 0.67       | $2\times 10^{-6}$  |
| Silicio  | 1.12       | $4\times 10^{-10}$ |
| Diamante | 5.5        | $6\times 10^{-47}$ |

El silicio conduce un poco y el diamante no conduce. La diferencia entre un
semiconductor y un aislante es solo el tamaño del gap. Por la misma razón, al
calentar un semiconductor puro su resistencia baja, y al calentar un metal sube.

## La masa efectiva y los huecos

Un campo eléctrico que varía poco entre celdas cambia el vector $\mathbf{k}$
según

$$
\hbar\,\frac{d\mathbf{k}}{dt} = -e\mathbf{E}. \tag{9}
$$

Combina esta ecuación con la (3):

$$
\frac{dv_i}{dt} = \sum_j\left(\frac{1}{m^*}\right)_{ij}(-eE_j), \qquad \left(\frac{1}{m^*}\right)_{ij} = \frac{1}{\hbar^2}\frac{\partial^2E}{\partial k_i\,\partial k_j}. \tag{10}
$$

El electrón responde al campo como si tuviera otra masa, la **masa efectiva**.
Resume el efecto de los iones. Una banda muy curva da una masa pequeña, y una
banda plana, una masa grande.

En general es un tensor. Cerca de cada mínimo del silicio, las superficies de
energía constante son elipsoides alargados hacia X. La masa a lo largo del eje
es $0.92\,m$ y la transversal, $0.19\,m$. Las bandas de la figura dan $0.87\,m$
y $0.18\,m$.

Cerca del máximo de una banda, la curvatura es negativa y también $m^*$. Si la
banda está casi llena, conviene contar los estados vacíos en vez de los
electrones. La corriente de una banda llena es cero, así que la de una banda a
la que le faltan algunos electrones es

$$
\mathbf{J} = \frac{-e}{\mathcal{V}}\sum_{\text{llenos}}\mathbf{v} = \frac{+e}{\mathcal{V}}\sum_{\text{vacíos}}\mathbf{v},
$$

donde $\mathcal{V}$ es el volumen. Los estados vacíos se comportan como
partículas de carga $+e$ y masa $|m^*|$. Se llaman **huecos**.

Esto explica el efecto Hall. En el berilio y el magnesio, una banda está casi
llena y otra casi vacía, y pesan más los huecos. En el aluminio, los bordes de
zona cortan la esfera de Fermi, y en campos intensos los portadores también se
comportan como huecos. En los tres, $R_H$ es positivo.

## La densidad de estados

Muchas propiedades dependen solo de cuántos estados hay en cada intervalo de
energía. La **densidad de estados** $g(E)$ los cuenta: $g(E)\,dE$ es el número
de estados por volumen entre $E$ y $E + dE$. En el espacio de $\mathbf{k}$, esos
estados están entre dos superficies de energía constante, separadas una
distancia $dE/|\nabla_{\mathbf{k}}E|$. Con dos espines,

$$
g(E) = \frac{1}{4\pi^3}\oint_{E(\mathbf{k}) = E}\frac{dS}{|\nabla_{\mathbf{k}}E|}. \tag{11}
$$

Para electrones libres, la superficie es una esfera y resulta

$$
g(E) = \frac{1}{2\pi^2}\left(\frac{2m}{\hbar^2}\right)^{3/2}\sqrt{E}.
$$

En un cristal, $\nabla_{\mathbf{k}}E$ se anula en los máximos, los mínimos y los
puntos de silla de cada banda. Son los **puntos críticos**. En tres dimensiones,
$g(E)$ es continua en ellos, pero su pendiente no: cambia de golpe, y estos
quiebres se llaman **singularidades de van Hove**. En una dimensión, $g(E)$
diverge. Las bandas planas concentran muchos estados y producen los picos de la
figura del silicio.

En un metal, solo los estados cercanos a la energía de Fermi pueden absorber
calor. El calor específico de los electrones es proporcional a $g(E_F)$, sea
cual sea la forma de las bandas:

$$
c_v = \frac{\pi^2}{3}\,k_B^2\,T\,g(E_F). \tag{12}
$$

Por eso el hierro y el níquel tienen un calor electrónico entre diez y quince
veces mayor que el de los electrones libres. Su nivel de Fermi cae dentro de una
banda $d$, estrecha y con muchos estados.

## Lo que falta

Los iones de este capítulo están quietos. Si el cristal fuera perfecto y sus
iones no se movieran, un metal no tendría resistencia. Para saber de qué depende
$\tau$ hay que dejar que [la red
vibre]({{< relref "/apuntes/estado-sólido/4-vibraciones-de-la-red" >}}).

## En el libro

Este capítulo sigue el capítulo 7 de Ibach y Lüth y las secciones 9.1, 9.2 y
12.1. El libro escribe $D(E)$ para la densidad de estados y $\mathbf{r}_n$ para
los vectores de la red.

## Para practicar

Estos problemas de prácticas del curso tienen solución:

- [Problema 3 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-3" >}}):
  las bandas de una cadena de funciones delta.
- [Problema 7 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-7" >}}):
  la superficie de Fermi de un metal bivalente en dos dimensiones.
- [Problema 9 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-9" >}}):
  la densidad de estados de la banda (7) en una dimensión.
- [Problema 11 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-11" >}}):
  las bandas del aluminio con electrones libres.
- [Problema 12 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-12" >}}):
  electrones en una red cuadrada con un potencial periódico.
