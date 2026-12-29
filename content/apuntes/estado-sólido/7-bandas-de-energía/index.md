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
weight: 70
types: ["física"]
---

Los [electrones
libres]({{< relref "/apuntes/estado-sólido/6-electrones-libres" >}}) dejaron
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
cristal. La probabilidad $|\psi|^2 = |u|^2$ es la misma en todas las celdas. El
teorema en una dimensión tiene una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/SolidState/BlochTheorem.lean).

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
mezclan $e^{ikx}$ y $e^{i(k - G)x}$, con $G = 2\pi/a$, si el coeficiente $V_G$
es distinto de cero, por pequeño que sea.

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

Si $V_G \ne 0$, ningún estado de esta cadena tiene una energía entre ellas. Ese
intervalo es una **banda prohibida**, o **gap**. Si $V_G = 0$, las dos ondas no
se acoplan directamente. Para saber si se abre una brecha hay que considerar
también las demás ondas de (1).

{{< svg src="gap.typ" alt="Energía contra k. La parábola del electrón libre, a trazos, y dos bandas continuas que la siguen lejos del borde de la zona. En k igual a más y menos pi sobre a las bandas se separan y dejan un intervalo sin estados." caption="El potencial separa la parábola del electrón libre (a trazos) en el borde de la zona. La separación es $2|V_G|$." >}}

Pon un ion en $x = 0$ y toma un potencial simétrico con $V_G$ real y negativo.
En $k = \pi/a$, las soluciones son dos ondas estacionarias:

$$
\psi_- \propto \cos\frac{\pi x}{a}, \qquad \psi_+ \propto \operatorname{sen}\frac{\pi x}{a}.
$$

La primera onda acumula la carga sobre los iones y tiene energía
$\varepsilon_k + V_G$. La segunda la acumula entre ellos y tiene energía
$\varepsilon_k - V_G$. Si cambia el signo de $V_G$, se invierte el orden de las
energías.

{{< svg src="ondas.typ" alt="Densidad de probabilidad de dos ondas estacionarias sobre una fila de iones. Una tiene sus máximos en los iones y la otra, a mitad de camino entre ellos." caption="Las densidades de las dos ondas en $k = \pi/a$. Los puntos son los iones." >}}

En tres dimensiones, un gap en una dirección puede coincidir con estados
permitidos en otra. Solo hay un gap del cristal si queda un intervalo vacío para
todos los $\mathbf{k}$.

### El esquema extendido y el reducido

Las energías se repiten con $\mathbf{G}$, así que puedes dibujar las mismas
bandas de dos formas. En el **esquema extendido**, cada banda ocupa su propia
zona y se reconoce la parábola. En el **esquema reducido**, trasladas cada pieza
por un $\mathbf{G}$ hasta la primera zona. A cada $\mathbf{k}$ le corresponde
entonces una energía por banda.

{{< svg src="esquemas.typ" alt="A la izquierda, tres bandas de una cadena en el esquema extendido. Siguen una parábola que se corta en cada borde de zona, de menos 3 pi sobre a a 3 pi sobre a. A la derecha, las mismas tres bandas llevadas a la primera zona, una encima de otra, separadas por gaps que se alternan entre el borde y el centro." caption="Las tres primeras bandas de una cadena con un potencial débil, en el esquema extendido (izquierda) y en el reducido (derecha)." >}}

En el esquema reducido, los gaps quedan en el borde de la zona o en su centro.
Las bandas de un cristal real se dibujan siempre así.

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

La versión en una dimensión de la ecuación (7) tiene una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/SolidState/TightBindingChain.lean),
revisada por computadora: las ondas de Bloch son estados propios y la banda mide
$4B$.

**Ejemplo.** Con $a = 3\ \text{Å}$ y $B = 1\ \text{eV}$, el ancho es de 12 eV y
$m^* = 0.42\,m$. Con $B = 0.1\ \text{eV}$, más parecido a una banda $d$, el
ancho baja a 1.2 eV y la masa sube a $4.2\,m$. Una banda estrecha es una banda
pesada.

El gap tampoco depende de que la red sea periódica. En el silicio, los orbitales
$sp^3$ de átomos vecinos forman estados enlazantes, llenos, y antienlazantes,
vacíos. Por eso el silicio amorfo también tiene un gap. El capítulo sobre el
[enlace
químico]({{< relref "/apuntes/estado-sólido/1-enlace-químico#cuatro-enlaces-por-átomo" >}})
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

### Más allá de la primera zona

La esfera de Fermi puede salir de la primera zona. Para ver qué bandas ocupa,
divide el espacio $k$ con todos los planos que cortan por la mitad a un vector
$\mathbf{G}$. La **zona $n$** reúne los puntos a los que llegas desde el origen
cruzando $n - 1$ de esos planos. Todas las zonas tienen el mismo volumen, y las
piezas de cada una llenan la primera si las trasladas por vectores $\mathbf{G}$.
Los estados de la zona $n$ forman la banda $n$.

{{< svg src="zonas.typ" alt="A la izquierda, las tres primeras zonas de una red cuadrada: un cuadrado, cuatro triángulos sobre sus lados y ocho triángulos más afuera. Una circunferencia rebasa los lados del cuadrado, pero no llega a sus esquinas. A la derecha, dos cuadrados: en el primero están llenos todos los estados salvo las esquinas, y en el segundo solo cuatro segmentos junto a los lados." caption="Las tres primeras zonas de la red cuadrada y la circunferencia de Fermi para dos electrones por celda. A la derecha, los estados ocupados de cada banda, llevados a la primera zona." >}}

La figura muestra una red cuadrada de lado $a$ con dos electrones por celda. El
radio de la circunferencia es $k_F = \sqrt{4\pi}/a = 3.54/a$. El centro de un
lado está a $\pi/a$ y una esquina, a $\sqrt{2}\,\pi/a = 4.44/a$. La
circunferencia rebasa los lados sin llegar a las esquinas. El 9 % de los
electrones pasa a la segunda banda y deja vacíos los estados de las esquinas de
la primera. El cristal es un metal, aunque tenga un número par de electrones.

Un potencial débil abre un gap en los bordes y redondea la superficie de Fermi
donde los toca. Si el gap es bastante grande, todos los electrones caben en la
primera banda y el cristal pasa a ser aislante.

### Una cadena que deja de ser metal

Una cadena con un electrón por átomo llena media banda, así que debería
conducir. Pero puede ganar energía si sus átomos se acercan de dos en dos. La
celda pasa a medir $2a$, y la zona termina en $\pm\pi/2a$, justo en los puntos
de Fermi.

Usa el enlace fuerte con integrales $B(1 + \delta)$ y $B(1 - \delta)$, que se
alternan. Las dos bandas son

$$
E_\pm(k) = \pm 2B\sqrt{\cos^2 ka + \delta^2\operatorname{sen}^2ka},
$$

con un gap de $4B\delta$ en el borde. La de abajo se llena y la de arriba queda
vacía.

{{< svg src="peierls.typ" alt="A la izquierda, dos bandas simétricas entre menos pi sobre 2a y pi sobre 2a, con un gap en los bordes. A trazos, la banda sin distorsión, que cruza el cero en esos bordes. A la derecha, una cadena de átomos a distancias iguales y otra con los átomos acercados de dos en dos." caption="Las bandas de la cadena con $\delta = 0.2$ y, a trazos, sin distorsión. La línea gruesa es la banda llena." >}}

Los electrones cercanos al borde bajan de energía. Al sumar toda la banda, el
cambio por átomo para $\delta \ll 1$ es

$$
\Delta E \simeq -\frac{2B}{\pi}\,\delta^2\left(\ln\frac{4}{\delta} - \frac{1}{2}\right).
$$

Deformar la cadena cuesta una energía elástica proporcional a $\delta^2$. El
logaritmo crece sin límite cuando $\delta \to 0$, así que a temperatura cero la
ganancia siempre supera al costo para alguna distorsión pequeña. **En una
dimensión, un metal con la banda a medio llenar es inestable**. Es la
**distorsión de Peierls**. Al calentar, los electrones que saltan a la banda de
arriba reducen la ganancia, y sobre cierta temperatura la distorsión desaparece.

El poliacetileno es un ejemplo. Sus enlaces entre carbonos se alternan entre
1.36 y 1.45 Å, y tiene un gap de unos 1.5 eV.

## Dos bandas calculadas

Las figuras que siguen resuelven la ecuación (1) con 113 ondas planas y un
**pseudopotencial empírico**: dos o tres coeficientes $V_G$ ajustados a datos
experimentales. El camino por la zona une los [puntos de alta
simetría]({{< relref "/apuntes/estado-sólido/4-red-recíproca-y-difracción#la-zona-de-brillouin" >}})
de la red centrada en las caras.

### Por qué bastan tan pocos coeficientes

Cerca del núcleo, el potencial del ion es muy profundo y la onda de un electrón
de valencia oscila deprisa, porque debe ser ortogonal a las de los electrones
internos. Describir esas oscilaciones exige muchísimas ondas planas. Pero los
electrones internos casi no participan en los enlaces, y puedes quitarlos del
problema.

Un **pseudopotencial** reemplaza el del ion por otro suave dentro de un radio
$r_c$ y lo deja igual fuera. Se elige de modo que las energías de valencia no
cambien y que la onda coincida con la verdadera a partir de $r_c$.

{{< svg src="pseudopotencial.typ" alt="Potencial de un ion y onda de un electrón de valencia según la distancia al núcleo. A trazos, el potencial real cae sin límite cerca del núcleo y la onda oscila. Con línea continua, el pseudopotencial tiene un fondo suave y su onda no oscila. A partir del radio r c, las líneas coinciden." caption="Esquema de un pseudopotencial y de su onda. A trazos, el potencial del ion y la onda verdadera." >}}

La onda suave necesita pocas ondas planas, y el potencial que ve es débil. Por
eso los electrones de valencia del aluminio parecen casi libres, aunque sus
iones los atraigan con fuerza.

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

El potencial también se puede calcular sin ajustar datos. La **teoría del
funcional de la densidad** lo obtiene a partir de la densidad de electrones. Las
ondas dan una densidad, la densidad da un potencial nuevo, y se repite el
cálculo hasta que los dos concuerdan. Es el método más usado hoy, aunque sus
aproximaciones más simples dan gaps menores que los medidos.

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
de estados por volumen entre $E$ y $E + dE$. Con dos espines por cada
$\mathbf{k}$, en un cristal de volumen $\mathcal{V}$,

$$
g(E) = \frac{2}{\mathcal{V}}\sum_{n\mathbf{k}}\delta\left(E - E_n(\mathbf{k})\right).
$$

Así se calcula en la práctica: se recorre una malla de puntos $\mathbf{k}$ y se
cuenta cuántas energías caen en cada intervalo. En un cristal grande, la suma se
vuelve una integral. Los estados entre $E$ y $E + dE$ están entre dos
superficies de energía constante, separadas una distancia
$dE/|\nabla_{\mathbf{k}}E|$, y

$$
g(E) = \frac{1}{4\pi^3}\oint_{E(\mathbf{k}) = E}\frac{dS}{|\nabla_{\mathbf{k}}E|}. \tag{11}
$$

Para electrones libres, la superficie es una esfera y recuperas la [raíz
cuadrada de $E$]({{< relref "/apuntes/estado-sólido/6-electrones-libres" >}})
del modelo de Sommerfeld.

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

## Sólidos amorfos

El vidrio y el silicio depositado en frío no tienen una red periódica. No hay
teorema de Bloch y $\mathbf{k}$ ya no sirve para nombrar los estados. Aun así,
el vidrio es transparente: tiene un gap.

La razón es el orden local. En el silicio amorfo, casi todos los átomos
conservan cuatro vecinos, a casi la misma distancia y con casi los mismos
ángulos que en el cristal. El gap viene de la separación entre los orbitales
enlazantes y los antienlazantes, y esa separación depende sobre todo de los
vecinos. Lo que cambia es el borde de las bandas:

- **Colas de estados.** Los ángulos y las distancias varían un poco de un átomo
  a otro. Los enlaces más deformados dan energías dentro del gap. La densidad de
  estados no termina de golpe, sino que cae de forma casi exponencial.
- **Estados localizados.** Un electrón de la cola queda atrapado en una zona de
  unos pocos átomos. Más adentro de la banda, los estados siguen extendidos por
  todo el sólido. La energía que separa los dos tipos es el **borde de
  movilidad**.
- **Enlaces sueltos.** Algunos átomos tienen solo tres vecinos. Les sobra un
  orbital, con una energía cercana al centro del gap. El hidrógeno se une a esos
  orbitales y los quita del gap. Por eso el silicio amorfo de las celdas solares
  contiene hidrógeno.

{{< svg src="amorfo.typ" alt="Esquema del logaritmo de la densidad de estados según la energía. En el cristal, a trazos, las dos bandas terminan de golpe en los bordes del gap. En el sólido amorfo, dos rectas inclinadas entran en el gap desde cada banda. Los estados de esas colas son localizados y los de las bandas son extendidos." caption="Esquema de los bordes de las bandas en un cristal (a trazos) y en un sólido amorfo. La escala vertical es logarítmica, y una cola exponencial se ve como una recta." >}}

## Cómo se miden las bandas

La **fotoemisión** mide la energía de los estados ocupados. Un fotón de energía
$h\nu$ saca un electrón del cristal. Si el electrón estaba a una energía $E_B$
por debajo del nivel de Fermi, sale con

$$
E_{\text{cin}} = h\nu - W - E_B, \tag{13}
$$

donde $W$ es la [función
trabajo]({{< relref "/apuntes/estado-sólido/6-electrones-libres#cómo-sale-un-electrón-del-metal" >}}).
El espectro de $E_{\text{cin}}$ reproduce, de forma aproximada, la densidad de
estados ocupados. Con luz ultravioleta (21.2 eV en una lámpara de helio) se
estudian las bandas de valencia. Con rayos X (1487 eV con un tubo de aluminio)
se ven también los niveles internos, que identifican cada elemento.

Si además mides el ángulo de salida $\theta$, obtienes $E(\mathbf{k})$. La
superficie conserva la periodicidad en su plano, así que la componente de
$\mathbf{k}$ paralela a ella no cambia al salir, salvo un vector de la red
recíproca de la superficie:

$$
k_\parallel = \frac{\sqrt{2mE_{\text{cin}}}}{\hbar}\,\operatorname{sen}\theta. \tag{14}
$$

La componente perpendicular sí cambia, porque la superficie frena al electrón.
Para hallarla se suele suponer que dentro del cristal el electrón es casi libre,
en un pozo de profundidad $V_0$:

$$
k_\perp = \frac{1}{\hbar}\sqrt{2m\left(E_{\text{cin}}\cos^2\theta + V_0\right)}. \tag{15}
$$

{{< svg src="fotoemision.typ" alt="Un fotón llega a la superficie del cristal. Dentro, el vector de onda del electrón apunta hacia la superficie, cerca de la normal. Fuera es más corto y se aleja más de la normal. La componente paralela a la superficie es igual en los dos lados." caption="El electrón conserva $k_\parallel$ al salir y pierde parte de $k_\perp$. Es la refracción de una onda." >}}

El electrón solo conserva su energía si no choca antes de salir. A estas
energías su recorrido libre es de unos 3 a 30 Å. La fotoemisión ve las primeras
capas de átomos y necesita una superficie limpia, en ultra alto vacío. Los
estados vacíos se estudian con el proceso inverso: entra un electrón y sale un
fotón.

## Lo que falta

Los iones de este capítulo están quietos. Si el cristal fuera perfecto y sus
iones no se movieran, un metal no tendría resistencia. Para saber de qué depende
$\tau$ hay que dejar que [la red
vibre]({{< relref "/apuntes/estado-sólido/8-vibraciones-de-la-red" >}}).

## En el libro

Este capítulo sigue el capítulo 7 de Ibach y Lüth, su panel V y las secciones
9.1, 9.2 y 12.1. El libro escribe $D(E)$ para la densidad de estados y
$\mathbf{r}_n$ para los vectores de la red. Las zonas superiores y la distorsión
de Peierls no están en esas secciones. Las añadimos porque aparecen en las
prácticas del curso. Los dos esquemas de las bandas, la explicación del
pseudopotencial y la densidad de estados como suma siguen la unidad 4 de las
clases de Carlos Landauro.

## Preguntas

**1.** ¿Con cuántos electrones libres por átomo toca la esfera de Fermi el borde
de la zona de Brillouin en una red fcc? ¿Y en una bcc? ¿Qué fracción de esa
distancia alcanza la esfera del cobre?

{{< details "Solución" >}}

En la fcc, la cara más cercana está en $\frac{2\pi}{a}(\frac{1}{2}, \frac{1}{2},
\frac{1}{2})$, con $k = \sqrt{3}\,\pi/a$, y hay 4 átomos por cubo. En la bcc
está en $\frac{2\pi}{a}(\frac{1}{2}, \frac{1}{2}, 0)$, con $k =
\sqrt{2}\,\pi/a$, y hay 2. Los electrones por átomo son

$$
\frac{(\sqrt{3}\,\pi)^3}{3\pi^2\cdot 4} = 1.36, \qquad \frac{(\sqrt{2}\,\pi)^3}{3\pi^2\cdot 2} = 1.48.
$$

En el cobre, con un electrón por átomo, $k_Fa = (12\pi^2)^{1/3} = 4.91$, el 90 %
de $\sqrt{3}\,\pi = 5.44$. El potencial del cristal deforma la esfera, que en el
cobre real sí toca las caras hexagonales.

{{< /details >}}

**2.** Un campo constante lleva a un electrón de un borde de la zona al otro, y
su velocidad oscila. Calcula el periodo con $E = 10^6$ V/m y $a = 3$ Å. ¿Por qué
no se ve en un metal?

{{< details "Solución" >}}

Por la ecuación (9), $k$ recorre $2\pi/a$ en un tiempo

$$
T = \frac{2\pi\hbar}{eEa} = \frac{h}{eEa} = 1.4\times 10^{-11}\ \text{s}.
$$

En un metal, el electrón choca cada $10^{-14}$ s y nunca completa la oscilación.
Además, un campo así fundiría el metal. Las **oscilaciones de Bloch** se
observan en superredes de semiconductores: su periodo espacial es mucho mayor, y
$T$, menor.

{{< /details >}}

**3.** Cerca del fondo de la banda de conducción del silicio, las superficies de
energía son seis elipsoides, con masas $0.92\,m$, $0.19\,m$ y $0.19\,m$. ¿Qué
masa debe tener una banda esférica única con la misma densidad de estados?

{{< details "Solución" >}}

El volumen de un elipsoide de energía $E$ es proporcional a
$\sqrt{m_1m_2m_3}\,E^{3/2}$. Cada uno equivale a una esfera de masa

$$
m_d = \left(0.92\times 0.19^2\right)^{1/3}m = 0.32\,m.
$$

La densidad de estados es proporcional a $m^{3/2}$, y hay seis elipsoides. La
masa total es $6^{2/3}\,m_d = 1.06\,m$. Esta masa cuenta estados. La que decide
la aceleración es otra.

{{< /details >}}

**4.** ¿Por qué el cobre es rojizo y la plata no tiene color? Las bandas $d$ del
cobre terminan unos 2 eV por debajo del nivel de Fermi, y las de la plata, unos
4 eV.

{{< details "Solución" >}}

Un fotón puede llevar un electrón de la banda $d$ a un estado vacío solo si su
energía supera esa distancia. En el cobre, 2 eV corresponden al naranja, 620 nm.
El metal absorbe parte del verde y del azul y refleja bien el rojo. En la plata,
4 eV están en el ultravioleta, así que refleja por igual toda la luz visible.

{{< /details >}}

**5.** El gap del silicio es 1.17 eV a 0 K y 1.12 eV a 300 K. ¿Qué error cometes
en el número de electrones a 300 K si usas el valor de 0 K en la ecuación (8)?

{{< details "Solución" >}}

El cociente es $e^{-0.05\ \text{eV}/2k_BT} = 0.38$. Obtendrías casi tres veces
menos electrones. El gap disminuye porque la red se dilata y porque los átomos
vibran.

{{< /details >}}

**6.** Iluminas cobre ($W = 4.65$ eV) con fotones de 21.22 eV. Un electrón que
estaba 2 eV por debajo del nivel de Fermi sale a 30° de la normal. Halla
$E_{\text{cin}}$, $k_\parallel$ y $k_\perp$. Supón $V_0 = 13.5$ eV.

{{< details "Solución" >}}

La ecuación (13) da $E_{\text{cin}} = 21.22 - 4.65 - 2 = 14.57\ \text{eV}$.
Fuera, $k = 1.96\ \text{Å}^{-1}$ y

$$
k_\parallel = 1.96\,\operatorname{sen}30° = 0.98\ \text{Å}^{-1}.
$$

Con la ecuación (15), $k_\perp = 2.53\ \text{Å}^{-1}$. Son los valores de la
figura. El dato menos seguro es $V_0$, que se ajusta comparando medidas con
distintos $h\nu$.

{{< /details >}}

**7.** En la superficie (111) del cobre hay electrones que solo se mueven en
ella. Su banda empieza 0.44 eV por debajo del nivel de Fermi y tiene $m^* =
0.41\,m$. ¿En qué ángulo cruza el nivel de Fermi con luz de 21.22 eV y $W =
4.94$ eV?

{{< details "Solución" >}}

La banda cruza el nivel de Fermi en

$$
k_F = \frac{\sqrt{2m^*(0.44\ \text{eV})}}{\hbar} = 0.22\ \text{Å}^{-1}.
$$

Ahí $E_B = 0$ y $E_{\text{cin}} = 16.28\ \text{eV}$, con $k = 2.07\
\text{Å}^{-1}$. El ángulo es $\operatorname{arcsen}(0.22/2.07) = 6°$. Como el
estado no se extiende hacia dentro, su energía no depende de $k_\perp$, y se
reconoce porque no cambia con $h\nu$.

{{< /details >}}

**8.** La cola de un sólido amorfo cae como $e^{-E/E_0}$, con $E_0 = 50$ meV. ¿A
qué distancia del borde ha bajado mil veces la densidad de estados? ¿Qué le hace
esa cola a la absorción de luz?

{{< details "Solución" >}}

La distancia es $E_0\ln 1000 = 0.35\ \text{eV}$. La absorción empieza por debajo
del gap y crece de forma exponencial con la energía del fotón, en lugar de
comenzar de golpe. El borde es borroso, y el valor del gap depende de cómo lo
definas.

{{< /details >}}

**9.** En una red cuadrada de lado $a$, ¿desde cuántos electrones libres por
celda se ocupa la segunda banda? ¿Desde cuántos se llena la primera?

{{< details "Solución" >}}

Con $z$ electrones por celda, $\pi k_F^2 = \frac{z}{2}(2\pi/a)^2$, es decir,
$k_Fa = \sqrt{2\pi z}$.

La circunferencia toca los lados cuando $k_Fa = \pi$, con $z = \pi/2 = 1.57$.
Llega a las esquinas cuando $k_Fa = \sqrt{2}\,\pi$, con $z = \pi = 3.14$. Entre
esos valores las dos bandas están llenas en parte.

{{< /details >}}

**10.** El gap del poliacetileno mide 1.5 eV y la banda completa, unos 10 eV.
Estima $\delta$ y la energía que ganan los electrones por átomo.

{{< details "Solución" >}}

El ancho total es $4B$, así que $B = 2.5$ eV. Del gap, $4B\delta = 1.5$ eV, sale
$\delta = 0.15$. La ganancia es

$$
\frac{2(2.5)}{\pi}\,(0.15)^2\left(\ln\frac{4}{0.15} - 0.5\right) = 0.10\ \text{eV}.
$$

Este modelo ignora la repulsión entre los electrones, que también contribuye al
gap del material real.

{{< /details >}}

## Para practicar

Estos problemas de prácticas del curso tienen solución:

- [Problema 3 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-3" >}}):
  las bandas de una cadena de funciones delta.
- [Problema 7 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-7" >}}):
  la superficie de Fermi de un metal bivalente en dos dimensiones.
- [Problema 8 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-8" >}}):
  las bandas de la cadena de Peierls.
- [Problema 9 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-9" >}}):
  la densidad de estados de la banda (7) en una dimensión.
- [Problema 11 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-11" >}}):
  las bandas del aluminio con electrones libres.
- [Problema 12 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-12" >}}):
  electrones en una red cuadrada con un potencial periódico.
