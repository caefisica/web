---
title: "Superconductividad"
description:
  "Por qué algunos metales pierden toda la resistencia y expulsan el campo
  magnético: pares de Cooper, teoría BCS, vórtices y efecto Josephson."
lead:
  "Por qué algunos metales pierden toda la resistencia y expulsan el campo
  magnético: pares de Cooper, teoría BCS, vórtices y efecto Josephson."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 100
types: ["física"]
---

En 1911, Kamerlingh Onnes enfrió mercurio con helio líquido. Cerca de 4.2 K, su
resistencia cayó a cero de golpe. Muchos metales hacen lo mismo, cada uno a su
**temperatura crítica** $T_c$. Pasaron 46 años hasta que Bardeen, Cooper y
Schrieffer lo explicaron. La clave es una atracción muy débil entre electrones,
que cambia por completo el estado del gas de Fermi.

## Lo que se mide

### El campo sale del metal

Un metal sin resistencia no deja cambiar el campo magnético en su interior,
porque un campo eléctrico finito daría una corriente infinita. Si solo fuera
eso, un metal enfriado dentro de un campo lo conservaría.

Meissner y Ochsenfeld vieron en 1933 otra cosa: al pasar por $T_c$, el metal
**expulsa** el campo que ya tenía. El interior queda con $B = 0$, sin importar
en qué orden enfríes el metal y enciendas el campo. Por eso el superconductor es
un estado de equilibrio, y se le puede aplicar la termodinámica.

Expulsar un campo $B$ cuesta una energía $B^2/2\mu_0$ por unidad de volumen. Si
el campo es alto, al metal le conviene volver al estado normal. El **campo
crítico** $B_c$ mide cuánta energía gana el metal al hacerse superconductor:

$$
f_n - f_s = \frac{B_c^2}{2\mu_0}. \tag{1}
$$

{{< svg src="campo-critico.typ" alt="Campo crítico del plomo, el estaño y el aluminio según la temperatura. Cada curva es una parábola que baja hasta cero en la temperatura crítica" caption="Campo crítico de tres metales. Las curvas son $B_c(0)\,[1 - (T/T_c)^2]$, una buena aproximación, con los valores medidos de $B_c(0)$ y $T_c$. Debajo de cada curva, el metal es superconductor." >}}

En el aluminio, $B_c = 10.5$ mT y la energía es de 44 J/m³. Son unos $1.5\times
10^{-9}$ eV por electrón, mucho menos que $k_BT_c \approx 10^{-4}$ eV. Una
teoría tiene que explicar por qué es tan poca.

### El calor específico

En el metal normal, los electrones aportan $\gamma T$ al [calor
específico]({{< relref "/apuntes/estado-sólido/1-electrones-libres#el-calor-específico" >}}).
En el superconductor, el calor específico salta hacia arriba en $T_c$ y a baja
temperatura cae como $e^{-\Delta/k_BT}$.

{{< svg src="calor-bcs.typ" alt="Calor específico electrónico según la temperatura. El del superconductor es casi cero a baja temperatura, crece hasta 2.43 en la temperatura crítica y ahí cae de golpe a la recta del metal normal" caption="Calor específico de los electrones según la teoría BCS. En $T_c$ salta de $\gamma T_c$ a $2.43\,\gamma T_c$. La recta discontinua es el metal normal, que se puede medir bajo $T_c$ con un campo mayor que $B_c$." >}}

Una caída exponencial indica que hace falta una energía mínima $\Delta$ para
excitar un electrón. El espectro del superconductor tiene un **gap**. En $T_c$
no hay calor latente si no hay campo: la transición es continua.

## Las ecuaciones de London

Supongamos que una densidad $n_s$ de electrones se mueve sin chocar. Un campo
eléctrico los acelera, y la corriente $\mathbf j_s = -en_s\mathbf v$ cumple

$$
\frac{\partial\mathbf j_s}{\partial t} = \frac{n_se^2}{m}\,\mathbf E. \tag{2}
$$

Con la ley de Faraday, esto dice que $\nabla\times\mathbf j_s +
(n_se^2/m)\,\mathbf B$ no cambia con el tiempo. Es lo que hace un conductor
perfecto. Los hermanos London propusieron en 1935 algo más fuerte: en un
superconductor, esa cantidad es **cero**.

$$
\nabla\times\mathbf j_s = -\frac{n_se^2}{m}\,\mathbf B. \tag{3}
$$

Con la ley de Ampère, $\nabla\times\mathbf B = \mu_0\mathbf j_s$, se llega a

$$
\nabla^2\mathbf B = \frac{\mathbf B}{\lambda^2}, \qquad \lambda = \sqrt{\frac{m}{\mu_0n_se^2}}. \tag{4}
$$

Un campo uniforme no es solución, salvo $B = 0$. Cerca de una superficie plana,
el campo cae como $e^{-x/\lambda}$. La **longitud de penetración** $\lambda$
mide unas decenas de nanómetros. En esa capa circulan las corrientes que anulan
el campo del interior.

{{< svg src="lamina.typ" alt="Campo dentro de tres láminas de distinto espesor. En la más gruesa el campo es casi cero en el centro y en la más delgada baja poco" caption="Campo dentro de láminas de espesor $d$, con el mismo campo $B_0$ a cada lado. En una lámina gruesa el centro queda sin campo. Si $d = \lambda$, el campo del centro solo baja 11 %." >}}

Con todos los electrones de valencia del aluminio, la ecuación (4) da $\lambda =
12.5$ nm, y con la masa efectiva del metal, unos 15 nm. Se miden unos 50 nm. La
ecuación (3) relaciona la corriente y el campo en el mismo punto, pero en el
aluminio la corriente depende del campo promedio en una región mucho mayor que
$\lambda$. Más abajo verás de dónde sale esa longitud.

## Los pares de Cooper

### Una atracción entre electrones

Un electrón que pasa atrae a los iones cercanos. Los iones son lentos: cuando
terminan de juntarse, el electrón ya está lejos, a unos 100 nm. Queda una zona
con un poco más de carga positiva, y un segundo electrón se siente atraído hacia
ella. Como los dos electrones están ahí en momentos distintos, casi no sienten
su repulsión.

En el lenguaje cuántico, los electrones intercambian un fonón. La atracción
actúa entre electrones cuya energía está a menos de $\hbar\omega_D$ del nivel de
Fermi, donde $\omega_D$ es la [frecuencia de
Debye]({{< relref "/apuntes/estado-sólido/4-vibraciones-de-la-red#el-modelo-de-debye" >}}).

La idea tiene una prueba directa, el **efecto isotópico**. Al cambiar un isótopo
por otro, los electrones siguen igual y solo cambian los fonones, con
$\omega_D\propto M^{-1/2}$. En el estaño y el mercurio, $T_c$ cambia justo en
esa proporción.

### Dos electrones sobre el mar de Fermi

Cooper estudió en 1956 un caso simple. El mar de Fermi está lleno y agregamos
dos electrones, con vectores de onda $\mathbf k$ y $-\mathbf k$ y espines
opuestos. La atracción los pasa de un par $(\mathbf k, -\mathbf k)$ a otro. Para
simplificar, todas las transiciones dentro de la capa $\hbar\omega_D$ tienen la
misma amplitud $-V$, en un cristal de volumen 1.

Medimos la energía de cada electrón desde el nivel de Fermi, $\xi_k = E_k -
E_F$. Si $a_k$ es la amplitud del par $\mathbf k$ y $-\varepsilon$ es la energía
total, la ecuación de Schrödinger es

$$
(2\xi_k + \varepsilon)\,a_k = V\sum_{k'} a_{k'}. \tag{5}
$$

El lado derecho no depende de $k$. Despejamos $a_k$ y sumamos sobre $k$:

$$
1 = V\sum_k\frac{1}{2\xi_k + \varepsilon} = \eta\int_0^{\hbar\omega_D}\frac{d\xi}{2\xi + \varepsilon} = \frac{\eta}{2}\ln\frac{2\hbar\omega_D + \varepsilon}{\varepsilon}. \tag{6}
$$

Aquí $\eta = V g(E_F)/2$ mide la fuerza de la atracción. El factor 1/2 está
porque la densidad de estados $g$ cuenta los dos espines. Si $\eta$ es pequeño,

$$
\varepsilon \approx 2\hbar\omega_D\,e^{-2/\eta}. \tag{7}
$$

Los dos electrones forman un estado ligado, **por débil que sea la atracción**.
Dos partículas solas en tres dimensiones no lo harían. Aquí ocurre porque el mar
de Fermi ocupa los estados de baja energía y el par tiene muchos estados
disponibles justo sobre $E_F$.

El resultado no se puede obtener con teoría de perturbaciones: $e^{-2/\eta}$ no
tiene una serie de potencias en $\eta$. Esa fue una razón de los 46 años de
espera.

## La teoría BCS

Si un par gana energía, muchos pares también. El mar de Fermi es inestable y los
electrones cercanos a $E_F$ se reordenan. Bardeen, Cooper y Schrieffer
describieron en 1957 el nuevo estado: cada par $(\mathbf k\uparrow, -\mathbf
k\downarrow)$ está ocupado con probabilidad $v_k^2$ y vacío con probabilidad
$u_k^2 = 1 - v_k^2$. La energía es

$$
W = \sum_k 2\xi_kv_k^2 - V\sum_{k,k'}u_kv_k\,u_{k'}v_{k'}. \tag{8}
$$

El primer término es la energía cinética. El segundo es la atracción: para pasar
de $k$ a $k'$, el primer par debe estar ocupado y el segundo vacío.

Al buscar el mínimo de $W$ aparece la cantidad $\Delta = V\sum_ku_kv_k$, y el
resultado es

$$
v_k^2 = \frac{1}{2}\left(1 - \frac{\xi_k}{E_k}\right), \qquad E_k = \sqrt{\xi_k^2 + \Delta^2}. \tag{9}
$$

Desde aquí, $E_k$ es la energía de excitación y no la de la banda.

{{< svg src="pares.typ" alt="Ocupación de los pares según la energía. Baja de uno a cero de forma suave en un ancho de pocas veces delta, casi igual que la función de Fermi a la temperatura crítica" caption="Ocupación de los pares en $T = 0$. El borde se suaviza en un ancho de unas pocas $\Delta$. Se parece a la función de Fermi del metal normal en $T_c$, pero aquí no hay desorden: es un solo estado cuántico." >}}

Los electrones suben un poco su energía cinética, y a cambio ganan más con la
atracción. La diferencia con el estado normal es (pregunta 7)

$$
W_s - W_n = -\frac{1}{4}\,g(E_F)\,\Delta^2. \tag{10}
$$

Esto explica por qué la ganancia es tan pequeña. Solo participa la fracción
$\Delta/E_F$ de los electrones, y cada uno gana del orden de $\Delta$. En el
aluminio, con el $g(E_F)$ que da el calor específico y $\Delta = 1.76\,k_BT_c$,
las ecuaciones (1) y (10) dan $B_c = 10.7$ mT. Se miden 10.5 mT.

### El gap

Romper un par y dejar un electrón solo en $\mathbf k$ cuesta $E_k$. El mínimo es
$\Delta$. Como los electrones de un par se separan juntos, la excitación más
barata cuesta $2\Delta$.

Los estados que en el metal normal estaban repartidos cerca de $E_F$ se acumulan
en los bordes del gap. Como no se pierde ninguno, $D_s\,dE = D_n\,d\xi$, y

$$
\frac{D_s(E)}{D_n} = \frac{|E|}{\sqrt{E^2 - \Delta^2}}, \qquad |E| > \Delta. \tag{11}
$$

{{< svg src="espectro.typ" alt="Densidad de estados del superconductor. Es cero entre menos delta y delta, crece sin límite en los dos bordes y lejos de ellos se acerca a la del metal normal" caption="Densidad de estados de un electrón en el superconductor. El gap está centrado en el nivel de Fermi. En un semiconductor lo fija la red. Aquí lo crean los propios electrones." >}}

El **efecto túnel** permite medir esta curva. Se separa el superconductor de un
metal normal con una capa aislante de pocos nanómetros. A temperatura muy baja
no pasa corriente mientras el voltaje sea menor que $\Delta/e$. Después, $dI/dV$
es proporcional a $D_s(eV)$. Giaever lo midió en 1960.

La luz da el mismo número. Un superconductor frío no absorbe fotones con
$\hbar\omega < 2\Delta$. En el aluminio, $2\Delta/h \approx 88$ GHz, en las
microondas.

### La temperatura crítica

La definición de $\Delta$ junto con la ecuación (9) da una condición para
$\Delta$. A temperatura $T$, una parte de los estados está ocupada por
excitaciones, que bloquean pares. Eso agrega el factor $\tanh(E/2k_BT)$:

$$
\frac{1}{\eta} = \int_0^{\hbar\omega_D}\frac{d\xi}{\sqrt{\xi^2 + \Delta^2}}\,\tanh\frac{\sqrt{\xi^2 + \Delta^2}}{2k_BT}. \tag{12}
$$

En $T = 0$ la integral es $\operatorname{arcsenh}(\hbar\omega_D/\Delta)$. La
temperatura crítica es aquella en que $\Delta = 0$. Con $\eta$ pequeño:

$$
\Delta(0) = 2\hbar\omega_D\,e^{-1/\eta}, \qquad k_BT_c = 1.13\,\hbar\omega_D\,e^{-1/\eta}. \tag{13}
$$

Los fonones y la atracción desaparecen al dividir:

$$
\frac{\Delta(0)}{k_BT_c} = 1.764. \tag{14}
$$

También $\Delta(T)/\Delta(0)$ es la misma función de $T/T_c$ para todos los
superconductores con acoplamiento débil.

{{< svg src="brecha.typ" alt="Gap según la temperatura. Casi no cambia hasta la mitad de la temperatura crítica y luego baja cada vez más rápido hasta cero" caption="El gap según la teoría BCS, calculado con la ecuación (12). Cerca de $T_c$ cae como $\sqrt{1 - T/T_c}$, igual que la magnetización en la teoría de campo medio." >}}

La tabla usa los datos del libro. El acoplamiento $\eta$ sale de la ecuación
(13) con $\theta_D$ y $T_c$.

| Metal    | $\theta_D$ (K) | $T_c$ (K) | $\eta$ | $\Delta(0)/k_BT_c$ |
| -------- | -------------- | --------- | ------ | ------------------ |
| Zinc     | 235            | 0.9       | 0.18   | 1.6                |
| Aluminio | 375            | 1.2       | 0.18   | 1.7                |
| Estaño   | 195            | 3.75      | 0.25   | 1.75               |
| Indio    | 109            | 3.4       | 0.29   | 1.8                |
| Plomo    | 96             | 7.22      | 0.39   | 2.15               |
| Mercurio | 70             | 4.16      | 0.35   | 2.3                |

Los cuatro primeros están a menos de 10 % de 1.764. El plomo y el mercurio se
alejan porque su acoplamiento es fuerte, y ahí la teoría simple ya no basta.

La tabla también resuelve una paradoja. El cobre, la plata y el oro conducen muy
bien, pero no se conoce que sean superconductores. Conducen bien porque sus
electrones casi no interactúan con los fonones, y sin esa interacción no hay
pares.

## La corriente que no se detiene

### Un solo estado cuántico

Un par ocupa mucho espacio. Su tamaño es la **longitud de coherencia**, la
distancia que recorre un electrón en un tiempo $\hbar/\Delta$, salvo un factor
$\pi$:

$$
\xi_0 = \frac{\hbar v_F}{\pi\Delta}. \tag{15}
$$

En el aluminio es de unos 1.6 µm. En ese volumen caben los centros de otros diez
millones de pares. No son moléculas separadas: todos comparten la misma función
de onda, con una sola fase $\varphi(\mathbf r)$ en todo el metal:

$$
\Psi = \sqrt{\frac{n_s}{2}}\;e^{i\varphi}. \tag{16}
$$

Cada par tiene carga $-2e$ y masa $2m$. En un campo magnético, su velocidad es
$(\hbar\nabla\varphi + 2e\mathbf A)/2m$, y la corriente es

$$
\mathbf j_s = -\frac{n_se}{2m}\left(\hbar\nabla\varphi + 2e\mathbf A\right). \tag{17}
$$

El rotacional de un gradiente es cero, así que el rotacional de (17) es la
ecuación de London (3). La hipótesis de los London es una consecuencia de que
todos los pares tengan la misma fase.

En un metal normal, un choque desvía un electrón y la corriente baja un poco. En
el superconductor, un choque tendría que cambiar el estado de todos los pares a
la vez, o romper uno. Romperlo cuesta $2\Delta$, y si la corriente es pequeña no
hay de dónde sacar esa energía.

### El límite

Con corriente, todos los electrones se desplazan $\delta k$ y tienen una
velocidad extra $v = \hbar\,\delta k/m$. Pasar un electrón de un extremo al otro
de la esfera de Fermi libera $2\hbar k_Fv$. Los pares empiezan a romperse cuando
eso llega a $2\Delta$:

$$
j_c \approx \frac{en_s\Delta}{\hbar k_F}. \tag{18}
$$

En el estaño se miden unos $2\times 10^7$ A/cm². Con sus cuatro electrones de
valencia por átomo, (18) da $1.2\times 10^8$, seis veces más: solo sirve para
estimar un límite. Un cable grueso se rinde antes, por su propio campo. El plomo
lleva la corriente en la superficie, y un alambre de radio $R$ deja de ser
superconductor cuando $\mu_0I/2\pi R = B_c$. Con $R = 1$ mm son 400 A. Es mucho
menos de lo que permite (18), y no alcanza para un buen electroimán.

### El flujo avanza a pasos

Tomemos un anillo grueso y un camino cerrado por su interior, donde $\mathbf
j_s = 0$. La ecuación (17) da $\hbar\nabla\varphi = -2e\mathbf A$. Al dar la
vuelta, la fase solo puede cambiar en un múltiplo de $2\pi$, porque $\Psi$ tiene
un solo valor en cada punto. La integral de $\mathbf A$ es el flujo $\Phi$ que
atraviesa el anillo:

$$
\Phi = N\Phi_0, \qquad \Phi_0 = \frac{h}{2e} = 2.068\times 10^{-15}\ \text{Wb}. \tag{19}
$$

El flujo está cuantizado. Doll y Näbauer, y también Deaver y Fairbank, lo
midieron en 1961 con cilindros de unos 10 µm de diámetro. Ahí un cuanto equivale
a 0.026 mT, cerca del campo de la Tierra. El 2 del denominador muestra que la
carga que circula es $2e$: los electrones van en pares.

Por esto la corriente del anillo no baja poco a poco. Para perder un cuanto, el
superconductor tendría que romperse en algún punto del anillo.

## Tipo I y tipo II

Hay dos longitudes. El campo entra una distancia $\lambda$, y la densidad de
pares tarda una distancia $\xi$ en pasar de cero a su valor normal. Pensemos en
la frontera entre una zona normal y una superconductora.

- En una capa $\xi$ faltan pares. El metal pierde una energía
  $\sim\xi\,B_c^2/2\mu_0$ por unidad de área.
- En una capa $\lambda$ entra el campo. El metal se ahorra el costo de
  expulsarlo, $\sim\lambda\,B^2/2\mu_0$.

Si $\xi$ es mayor, la frontera cuesta energía y el metal evita formarlas. Es un
superconductor de **tipo I**: expulsa todo el campo hasta $B_c$. Si $\lambda$ es
mayor, la frontera ahorra energía y conviene tener muchas. Es de **tipo II**. La
teoría de Ginzburg y Landau pone el límite en $\lambda/\xi = 1/\sqrt2$.

{{< svg src="tipos.typ" alt="Magnetización de los dos tipos. En el tipo I crece en línea recta hasta el campo crítico y cae a cero. En el tipo II crece hasta un primer campo crítico y luego baja poco a poco hasta un segundo campo, mucho mayor" caption="Magnetización de un cilindro largo. En el tipo I la expulsión se acaba de golpe. En el tipo II, el campo entra poco a poco entre $B_{c1}$ y $B_{c2}$. Las dos áreas son iguales, porque miden la misma energía. La curva del tipo II es un esquema." >}}

El aluminio, con $\xi_0 = 1600$ nm y $\lambda_L = 16$ nm, es claramente de tipo
I. El niobio tiene las dos cerca de 39 nm y es de tipo II. En una aleación, los
electrones chocan más, $\xi$ se acorta y $\lambda$ crece. Por eso casi todas las
aleaciones son de tipo II. Basta agregar 4 % de bismuto al indio para que cambie
de tipo.

### Los vórtices

Entre $B_{c1}$ y $B_{c2}$ el campo entra en tubos delgados. Cada **vórtice**
tiene un centro normal de radio $\sim\xi$, y a su alrededor circula una
corriente. Lleva un solo cuanto de flujo $\Phi_0$, porque así hay más frontera.
Los vórtices se repelen y forman una red triangular.

{{< svg src="vortices.typ" alt="Red triangular de vórtices vista desde arriba. Cada uno tiene un centro normal rodeado de corrientes circulares" caption="Vórtices vistos a lo largo del campo. El centro de cada uno es metal normal y las flechas son corrientes. Hay un cuanto $\Phi_0$ por vórtice, así que la distancia $a$ solo depende del campo." >}}

Con un cuanto por celda, $B = 2\Phi_0/\sqrt3\,a^2$. A 0.056 T, la distancia es
$a = 206$ nm. Es justo lo que mide la dispersión de neutrones en el niobio.

Al subir el campo, los vórtices se juntan. Cuando sus centros casi se tocan, no
queda superconductor entre ellos:

$$
B_{c2} = \frac{\Phi_0}{2\pi\xi^2}. \tag{20}
$$

Un $\xi$ corto permite campos enormes. El Nb-Ti llega a unos 13 T y el Nb₃Sn
pasa de 20 T. Con ellos se hacen los imanes de resonancia magnética.

Queda un problema. Una corriente empuja los vórtices hacia un lado, y al moverse
producen un voltaje: vuelve a haber resistencia. La solución es estropear el
material. Los
[defectos]({{< relref "/apuntes/estado-sólido/8-defectos-y-aleaciones" >}}),
como las dislocaciones y los precipitados, atrapan los vórtices y los dejan
quietos. Un buen cable superconductor es un cristal malo.

## El efecto Josephson

Acerquemos dos superconductores hasta que solo los separe una capa aislante de 1
o 2 nm. Las funciones de onda se superponen un poco, con energía de acoplamiento
$K$. Si entre los dos hay un voltaje $U$,

$$
i\hbar\dot\Psi_1 = eU\,\Psi_1 + K\Psi_2, \qquad i\hbar\dot\Psi_2 = -eU\,\Psi_2 + K\Psi_1. \tag{21}
$$

Escribimos cada $\Psi$ como en (16) y separamos la parte real de la imaginaria.
Si los dos metales son iguales, la corriente y la diferencia de fase $\delta$
cumplen

$$
I = I_0\operatorname{sen}\delta, \qquad \frac{d\delta}{dt} = \frac{2eU}{\hbar}. \tag{22}
$$

Son las predicciones que Josephson hizo en 1962, cuando era estudiante de
doctorado:

- **Sin voltaje pasa corriente.** Los pares atraviesan el aislante sin
  resistencia, hasta un máximo $I_0$.
- **Un voltaje constante da una corriente alterna.** Su frecuencia es $2eU/h$,
  es decir, 483.6 GHz por cada milivolt. Solo depende de $e$ y $h$, no del
  material. Por eso los laboratorios de metrología reproducen el volt con
  uniones Josephson.

### Dos uniones en un anillo

Si la corriente se divide entre dos uniones iguales de un anillo, el flujo
$\Phi$ que lo atraviesa cambia la diferencia de fase entre los dos caminos en
$2\pi\Phi/\Phi_0$, como en (19). Las corrientes se suman con esa fase:

$$
I = I_0\operatorname{sen}\!\left(\delta_0 + \frac{\pi\Phi}{\Phi_0}\right) + I_0\operatorname{sen}\!\left(\delta_0 - \frac{\pi\Phi}{\Phi_0}\right) = 2I_0\operatorname{sen}\delta_0\,\cos\frac{\pi\Phi}{\Phi_0}. \tag{23}
$$

{{< svg src="squid.typ" alt="Corriente máxima del anillo según el flujo. Es una serie de arcos iguales, con máximos en los múltiplos enteros del cuanto de flujo y ceros a la mitad" caption="Mayor corriente que pasa sin voltaje por un anillo con dos uniones iguales. Es una figura de interferencia, como la de dos rendijas, hecha con corriente." >}}

Este aparato se llama **SQUID**. Si el anillo tiene 1 mm² de área, un período
corresponde a 2 nT, unas diez mil veces menos que el campo de la Tierra. Y se
puede medir una fracción muy pequeña de un período. Así se registran los campos
magnéticos del corazón y del cerebro.

## Superconductores de alta temperatura

En 1986, Bednorz y Müller hallaron superconductividad cerca de 30 K en un óxido
de cobre. Un año después, el YBa₂Cu₃O₇ llegó a 90 K, y basta nitrógeno líquido
(77 K) para enfriarlo. El récord a presión ambiente está en unos 133 K, en otro
óxido de cobre con mercurio.

Estos óxidos son distintos en casi todo:

- La corriente va por planos de CuO₂. En la mayoría, los pares son de huecos.
- El material sin huecos es un [aislante
  antiferromagnético]({{< relref "/apuntes/estado-sólido/10-magnetismo#antiferromagnetismo" >}}).
  Al YBa₂Cu₃O₇ hay que quitarle oxígeno para llegar a él.
- Los pares son pequeños: 2 a 3 nm en el plano y menos de 1 nm entre planos. Con
  (20), eso da campos $B_{c2}$ de cientos de teslas.
- $\Delta/k_BT_c$ vale entre 3 y 4, lejos de 1.764.

El flujo también se cuantiza en unidades de $h/2e$, así que hay pares. No hay
una teoría aceptada de qué los une.

Los fonones aún dan sorpresas. En la ecuación (13), $T_c$ crece con $\omega_D$,
que es muy alta si los átomos son ligeros. A presiones de más de un millón de
atmósferas, el H₃S es superconductor hasta 203 K y el LaH₁₀ hasta unos 250 K.

## En el libro

Este capítulo sigue el capítulo 10 y los paneles IX y X de Ibach y Lüth. El
libro obtiene el estado BCS con matrices de espín, y conviene leerlo ahí. Los
campos críticos del aluminio, el estaño y el plomo, la $\lambda$ del aluminio y
el niobio y sus longitudes de coherencia no están en el libro. Son los valores
usuales en las tablas, como las de Kittel. Los récords de temperatura son
posteriores al libro.

## Preguntas

**1.** Un anillo superconductor de 1 cm de radio, hecho con alambre de 1 mm² de
sección, tiene una inductancia de 40 nH. Durante un año, su corriente no cambia
ni en una parte en $10^8$. ¿Qué puedes decir de su resistencia? Compárala con la
de un anillo igual de cobre, con $\rho = 1.7\times 10^{-8}$ Ω m.

{{< details "Solución" >}}

La corriente de un anillo cae como $e^{-Rt/L}$. Si el cambio relativo es menor
que $10^{-8}$ en $t = 3.15\times 10^7$ s,

$$
R < \frac{10^{-8}L}{t} = \frac{10^{-8}\times 4\times 10^{-8}}{3.15\times 10^7} = 1.3\times 10^{-23}\ \Omega.
$$

El anillo de cobre tiene $R = \rho\,2\pi r/A = 1.1\times 10^{-3}$ Ω. Es
$10^{20}$ veces más, y su corriente cae en $L/R = 37$ µs.

{{< /details >}}

**2.** Una lámina de espesor $d$ está en un campo $B_0$ paralelo a sus caras.
Halla el campo en su interior. Usa la ecuación (1) para mostrar que una lámina
delgada soporta un campo mucho mayor que $B_c$. Estímalo en aluminio con $d =
10$ nm y $\lambda = 50$ nm.

{{< details "Solución" >}}

Con $x = 0$ en el centro, la solución simétrica de (4) es

$$
B(x) = B_0\,\frac{\cosh(x/\lambda)}{\cosh(d/2\lambda)}.
$$

El costo de expulsar el campo depende de la magnetización media. Su promedio es
$\mu_0\bar M = \bar B - B_0$, y con $s = d/2\lambda$,

$$
-\mu_0\bar M = B_0\left(1 - \frac{\tanh s}{s}\right).
$$

La energía magnética por volumen es $\tfrac12\bar M B_0$ en valor absoluto. Al
igualarla a $B_c^2/2\mu_0$,

$$
B_0 = \frac{B_c}{\sqrt{1 - \tanh s/s}} \approx \sqrt3\,\frac{B_c}{s} = 2\sqrt3\,\frac{\lambda}{d}\,B_c.
$$

La última forma vale si $s\ll 1$. En el aluminio da $17\,B_c \approx 180$ mT. La
lámina casi no expulsa el campo, y por eso le cuesta poco. En realidad $\Delta$
también baja con el campo. La teoría de Ginzburg y Landau lo incluye y cambia
$\sqrt3$ por $\sqrt6$. En una lámina tan delgada, además, $\lambda$ es mayor.

{{< /details >}}

**3.** Con la ecuación (1), halla la diferencia de entropía entre los dos
estados y el calor latente de la transición dentro de un campo. Toma $B_c =
B_c(0)\,[1 - t^2]$, con $t = T/T_c$. ¿A qué temperatura es mayor el calor
latente? ¿Cuánto salta el calor específico del aluminio en $T_c$ sin campo?

{{< details "Solución" >}}

La entropía es $-\partial f/\partial T$:

$$
s_n - s_s = -\frac{B_c}{\mu_0}\frac{dB_c}{dT}.
$$

Es positiva, porque $B_c$ baja con la temperatura: el superconductor está más
ordenado. El calor latente es

$$
L = T(s_n - s_s) = \frac{2B_c(0)^2}{\mu_0}\,t^2(1 - t^2).
$$

Es cero en $T = 0$ y en $T_c$. El máximo está en $t = 1/\sqrt2$ y vale
$B_c(0)^2/2\mu_0$, igual que la energía de condensación: 44 J/m³ en el aluminio.

El calor específico es $T\,\partial s/\partial T$. En $T_c$, donde $B_c = 0$,
solo queda

$$
c_s - c_n = \frac{T_c}{\mu_0}\left(\frac{dB_c}{dT}\right)^2 = \frac{4B_c(0)^2}{\mu_0T_c}.
$$

Con $B_c(0) = 10.5$ mT, $T_c = 1.2$ K y un volumen molar de 10 cm³, son 2.9
mJ/mol K. La teoría BCS da $1.43\,\gamma T_c = 2.3$ mJ/mol K, con $\gamma =
1.35$ mJ/mol K². La diferencia viene de la parábola: cerca de $T_c$, la
pendiente correcta es $1.74\,B_c(0)/T_c$ y no $2\,B_c(0)/T_c$. Con ella salen
2.2.

{{< /details >}}

**4.** Usa la ecuación (2) para hallar la conductividad de un superconductor a
frecuencia $\omega$ en $T = 0$. Calcúlala a 5 GHz con $n_s = 10^{28}$ m⁻³ y
compárala con la del cobre, $6\times 10^7$ S/m. ¿Hay pérdidas? ¿Y si la
temperatura no es cero?

{{< details "Solución" >}}

Con $E\,e^{-i\omega t}$, la ecuación (2) da $-i\omega j = (n_se^2/m)E$:

$$
\sigma = i\,\frac{n_se^2}{m\omega} = \frac{i}{\mu_0\omega\lambda^2}.
$$

A 5 GHz son $9\times 10^9$ S/m, 150 veces la del cobre. Es imaginaria: la
corriente va un cuarto de período atrasada respecto del campo. La potencia media
es cero y no hay pérdidas. Los pares guardan energía cinética y la devuelven,
como una inductancia.

Si $T > 0$, hay electrones excitados que sí chocan. Conducen en paralelo con los
pares. En corriente continua, los pares anulan $E$ y los otros no sienten nada.
En corriente alterna $E$ no es cero y los electrones excitados disipan. Por eso
las cavidades superconductoras de los aceleradores tienen pérdidas pequeñas, que
caen como $e^{-\Delta/k_BT}$. Sobre $\hbar\omega = 2\Delta$ hay pérdidas incluso
en $T = 0$, porque los fotones rompen pares.

{{< /details >}}

**5.** Un metal puro se enfría muy por debajo de $T_c$. ¿Conduce el calor mejor
o peor que en el estado normal? ¿Y una aleación con muchas impurezas? Propón un
interruptor de calor sin partes móviles.

{{< details "Solución" >}}

En un metal puro, los electrones llevan casi todo el calor. Los pares no pueden
llevarlo: todos están en el mismo estado y no tienen entropía. Solo quedan los
electrones excitados, que son $\sim e^{-\Delta/k_BT}$. El superconductor conduce
el calor mucho **peor** que el metal normal, aunque conduzca la electricidad sin
resistencia. La ley de Wiedemann y Franz no se cumple.

En una aleación, los fonones llevan una buena parte del calor, y los electrones
los frenan. Al formarse los pares, un fonón con menos de $2\Delta$ ya no puede
ser absorbido. Los fonones llegan más lejos, y el calor puede pasar **mejor**
que en el estado normal.

El interruptor es un alambre de metal puro, por ejemplo de aluminio o plomo. Sin
campo es superconductor y casi no deja pasar calor. Con un campo mayor que
$B_c$, se vuelve normal y conduce. Se usa en los refrigeradores que trabajan
debajo de 1 K.

{{< /details >}}

**6.** Usa la ecuación (13) con el aluminio y el plomo de la tabla. ¿Cuánto
cambia $T_c$ si el acoplamiento $\eta$ sube 10 %? Después, el mercurio con masa
media 199.5 tiene $T_c = 4.185$ K. ¿Qué esperas con masa 203.4?

{{< details "Solución" >}}

Primero, $\eta = 1/\ln(1.13\,\theta_D/T_c)$ da 0.17 en el aluminio y 0.37 en el
plomo. Con $\eta$ 10 % mayor:

| Metal    | $T_c$ (K) | Con $1.1\,\eta$ (K) | Cambio |
| -------- | --------- | ------------------- | ------ |
| Aluminio | 1.2       | 2.0                 | 70 %   |
| Plomo    | 7.22      | 9.2                 | 28 %   |

El exponente amplifica cualquier error, y más si el acoplamiento es débil. Por
eso es tan difícil predecir $T_c$ desde cero.

En los isótopos, $\eta$ no cambia y $T_c\propto\omega_D\propto M^{-1/2}$:

$$
T_c = 4.185\sqrt{\frac{199.5}{203.4}} = 4.145\ \text{K}.
$$

Kittel cita una medida de 4.146 K.

{{< /details >}}

**7.** Obtén la ecuación (10) a partir de (8) y (9). Supón
$\Delta\ll\hbar\omega_D$ y una densidad de estados constante.

{{< details "Solución" >}}

El segundo término de (8) es $-V(\sum u_kv_k)^2 = -\Delta^2/V$. En el estado
normal, $v_k^2 = 1$ si $\xi_k < 0$ y 0 si $\xi_k > 0$. La diferencia de energía
cinética es igual para $\xi$ y $-\xi$. Con $N = g(E_F)/2$ estados por espín,

$$
W_s - W_n = 2N\int_0^{\hbar\omega_D}\xi\left(1 - \frac{\xi}{\sqrt{\xi^2 + \Delta^2}}\right)d\xi - \frac{\Delta^2}{V}.
$$

La integral de $\xi^2/\sqrt{\xi^2 + \Delta^2}$ es

$$
\frac{1}{2}\left[\hbar\omega_D\sqrt{(\hbar\omega_D)^2 + \Delta^2} - \Delta^2\operatorname{arcsenh}\frac{\hbar\omega_D}{\Delta}\right].
$$

La ecuación (12) en $T = 0$ dice que $1/V =
N\operatorname{arcsenh}(\hbar\omega_D/\Delta)$. Los dos términos con arcsenh se
cancelan:

$$
W_s - W_n = N\left[(\hbar\omega_D)^2 - \hbar\omega_D\sqrt{(\hbar\omega_D)^2 + \Delta^2}\right] \approx -\frac{1}{2}N\Delta^2.
$$

Con $N = g(E_F)/2$ es la ecuación (10). La energía cinética sola sube casi
$N\Delta^2\,[\ln(2\hbar\omega_D/\Delta) - 1/2]$. La atracción baja un poco más
que eso, y el balance es pequeño.

{{< /details >}}

**8.** Un superconductor de Nb₃Sn tiene $B_{c2} = 25$ T. Estima su longitud de
coherencia. ¿A qué distancia están los vórtices a 10 T, y cuántos hay en 1 mm²?
¿Por qué un material así necesita defectos muy juntos?

{{< details "Solución" >}}

La ecuación (20) da

$$
\xi = \sqrt{\frac{\Phi_0}{2\pi B_{c2}}} = 3.6\ \text{nm}.
$$

A 10 T,

$$
a = \sqrt{\frac{2\Phi_0}{\sqrt3\,B}} = 15.5\ \text{nm},
$$

y en 1 mm² hay $B A/\Phi_0 = 5\times 10^9$ vórtices.

Un defecto atrapa un vórtice porque su centro ya es normal: si pasa por un sitio
donde no había pares, se ahorra el costo de romperlos. El defecto funciona mejor
si mide unos pocos $\xi$. Para sujetar la red entera, tiene que haber defectos a
distancias parecidas a $a$, de decenas de nanómetros. En el Nb₃Sn, los que más
ayudan son los bordes entre granos muy pequeños.

{{< /details >}}

## Para practicar

Estos problemas de exámenes tienen solución:

- [Examen parcial 2019-I de
  Bustamante]({{< relref "/unmsm/pregrado/plan-2018/CFO701/examen-parcial-bustamante-2019-I" >}}):
  el problema 3 aplica la ecuación de London a una esfera.
- [Examen final 2019-II de
  Vento]({{< relref "/unmsm/pregrado/plan-2018/CFO802/examen-final-vento-2019-II" >}}):
  una pregunta explica por qué la densidad de estados en $E_F$ aparece en tantos
  fenómenos, entre ellos la superconductividad.
