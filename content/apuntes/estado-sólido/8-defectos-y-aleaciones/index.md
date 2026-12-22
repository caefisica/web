---
title: "Defectos y aleaciones"
description:
  "Por qué ningún cristal es perfecto, cuántas vacantes tiene, por qué un metal
  se dobla y cuándo se mezclan dos elementos en un mismo cristal."
lead:
  "Por qué ningún cristal es perfecto, cuántas vacantes tiene, por qué un metal
  se dobla y cuándo se mezclan dos elementos en un mismo cristal."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 24
types: ["física"]
---

Los [cristales]({{< relref "/apuntes/estado-sólido/2-cristales" >}}) de los
capítulos anteriores son perfectos. Los reales tienen átomos que faltan, átomos
de otro elemento y planos que no terminan donde deberían. En todos estos casos
compiten la energía y la entropía, y gana el estado con menor energía libre.

## Las vacantes

Una **vacante** es un sitio de la red sin átomo. Crearla cuesta una energía
$E_v$, porque hay que romper enlaces y llevar el átomo a la superficie. Aun así,
un cristal en equilibrio siempre tiene vacantes. La razón es que hay muchas
formas de repartirlas.

Reparte $n$ vacantes entre $N$ sitios. El número de formas es

$$
\Omega = \frac{N!}{n!\,(N-n)!},
$$

y la energía libre es $F = nE_v - k_BT\ln\Omega$. Con la aproximación de
Stirling, $\ln N! \approx N\ln N - N$, la derivada es

$$
\frac{\partial F}{\partial n} = E_v + k_BT\ln\frac{n}{N-n}.
$$

En el mínimo es cero. Si $n \ll N$,

$$
\frac{n}{N} = e^{-E_v/k_BT}. \tag{1}
$$

Para el primer puñado de vacantes el logaritmo es muy negativo, así que $F$
siempre baja al crearlas. Por eso el cristal perfecto solo es estable a $T = 0$.

En el cobre se mide $E_v \approx 1.29$ eV. A 300 K, la ecuación (1) da $2\times
10^{-22}$: un centímetro cúbico, con $8.5\times 10^{22}$ átomos, tiene unas 20
vacantes. A 1300 K, cerca de la fusión, la fracción es $10^{-5}$. El cálculo
deja fuera el cambio de las vibraciones alrededor de la vacante, que multiplica
el resultado por un factor de orden 1 a 10.

### El par de Frenkel

El átomo también puede quedarse dentro del cristal, en un hueco entre los demás.
Es un **átomo intersticial**, y junto con su vacante forma un **par de
Frenkel**. Crear el par cuesta $E_F$. Ahora la vacante y el intersticial se
reparten por separado, la vacante entre $N$ sitios y el intersticial entre $N'$
huecos. La entropía tiene dos términos y el resultado es

$$
n = \sqrt{NN'}\, e^{-E_F/2k_BT}. \tag{2}
$$

El 2 del exponente aparece porque una sola energía paga dos objetos que se
mueven libremente. Lo mismo pasa en un [semiconductor
puro]({{< relref "/apuntes/estado-sólido/3-bandas-de-energía" >}}): cada
excitación crea un electrón y un hueco, y el exponente es $E_g/2k_BT$.

### La difusión

Un átomo solo puede cambiar de sitio si tiene una vacante al lado. Para saltar a
ella debe además superar una barrera $E_m$. El coeficiente de difusión contiene
las dos probabilidades:

$$
D = D_0\, e^{-(E_v + E_m)/k_BT}. \tag{3}
$$

En el cobre, la energía total medida con átomos radiactivos es 2.19 eV. Entonces
la barrera es de unos 0.9 eV. Entre 1300 K y 300 K, $D$ baja por un factor de
$10^{28}$. Un metal a temperatura ambiente está congelado en la práctica, aunque
su estado de equilibrio sea otro.

## Las dislocaciones

Una vacante es un defecto puntual. Una **dislocación** es un defecto a lo largo
de una línea. La **dislocación de borde** es el borde de un plano de átomos que
termina dentro del cristal.

{{< svg src="dislocacion.typ" alt="Red cuadrada de átomos con un semiplano extra que entra desde arriba y termina en el centro. Un circuito cerrado en un cristal perfecto queda abierto alrededor del centro, y una flecha b, de un espacio de red, une su final con su inicio." caption="Una dislocación de borde, perpendicular a la página. El semiplano extra termina en ella. El circuito naranja da seis pasos a la derecha, cinco arriba, seis a la izquierda y cinco abajo, y no se cierra. Lo que falta es el vector de Burgers $\mathbf{b}$." >}}

Para reconocerla, recorre un circuito alrededor de ella que se cerraría en un
cristal perfecto. Aquí no se cierra, y el tramo que falta es el **vector de
Burgers** $\mathbf{b}$. No depende del circuito que elijas. En una dislocación
de borde, $\mathbf{b}$ es perpendicular a la línea. En una **dislocación
helicoidal** es paralelo, y cada vuelta alrededor de la línea te sube un plano,
como una escalera de caracol.

### Por qué se dobla un metal

Para deformar un cristal de forma permanente, un plano de átomos debe deslizarse
sobre otro. Supón primero que se desliza entero. La tensión se repite con cada
átomo, así que la forma más simple es

$$
\tau(x) = \tau_{\text{máx}}\sin\frac{2\pi x}{b},
$$

donde $x$ es el desplazamiento. Para desplazamientos pequeños debe coincidir con
la ley de Hooke, $\tau = Gx/d$, donde $G$ es el módulo de corte y $d$ la
distancia entre planos. Con $b \approx d$,

$$
\tau_{\text{máx}} \approx \frac{G}{2\pi}. \tag{4}
$$

En el cobre, $G \approx 48$ GPa y la ecuación (4) da 8 GPa. Un cristal de cobre
puro y recocido cede con una tensión varios órdenes de magnitud menor.

El plano no se desliza entero. Una dislocación avanza una fila cada vez, y en
cada paso solo se reacomodan los enlaces cercanos a su línea. Es como mover una
alfombra pesada: en vez de arrastrarla entera, haces una arruga y la empujas.
Cuando la dislocación cruza todo el cristal, la mitad de arriba avanzó
$\mathbf{b}$.

**Un metal es resistente si sus dislocaciones no se pueden mover.** Al
martillarlo se crean tantas que se estorban entre sí. Los bordes entre granos y
los átomos de otro elemento también las frenan. Al calentarlo, las dislocaciones
se reordenan y muchas desaparecen, y el metal vuelve a ser blando.

## Mezclar dos elementos

En una **aleación sustitucional**, los átomos A y B ocupan los sitios de una
misma red. ¿Se mezclan o se separan?

Usa el modelo más simple. Cada átomo tiene $z$ vecinos, y cada enlace baja la
energía en $V_{AA}$, $V_{BB}$ o $V_{AB}$. Los átomos se reparten al azar, con
una fracción $x$ de B. Un enlace es AA con probabilidad $(1-x)^2$, BB con
probabilidad $x^2$ y AB con probabilidad $2x(1-x)$. La energía de mezcla por
átomo es

$$
u_{\text{mez}} = w\,x(1-x), \qquad
w = z\left[\frac{V_{AA} + V_{BB}}{2} - V_{AB}\right]. \tag{5}
$$

Si $w < 0$, los átomos distintos se atraen más que los iguales. Si $w > 0$,
prefieren a los de su clase. La entropía siempre favorece la mezcla, y la
energía libre por átomo es

$$
g_{\text{mez}} = w\,x(1-x) + k_BT\left[x\ln x + (1-x)\ln(1-x)\right]. \tag{6}
$$

{{< svg src="mezcla.typ" alt="Energía libre de mezcla contra la concentración para w igual a kT, 2kT y 3kT. Con kT hay un solo mínimo en el centro. Con 2kT el fondo es plano. Con 3kT hay dos mínimos, en 0.07 y 0.93, unidos por una recta punteada que pasa por debajo de la curva." caption="Con $w$ mayor que $2k_BT$ aparecen dos mínimos. Entre ellos, la mezcla tiene más energía libre que dos fases separadas, que están sobre la recta." >}}

La segunda derivada en el centro es $4k_BT - 2w$. Es negativa cuando

$$
k_BT < \frac{w}{2}. \tag{7}
$$

Entonces la curva tiene dos mínimos, en $x'$ y $x''$. Una aleación con una
concentración intermedia baja su energía libre si se separa en dos fases, una
con $x'$ y otra con $x''$. Ese intervalo es la **laguna de miscibilidad**.

En general la curva no es simétrica, y las dos fases son los puntos donde una
misma recta la toca. Esa **tangente común** iguala los potenciales químicos de
cada elemento en las dos fases. La cantidad de cada fase sale de contar los
átomos de B. Si la concentración total es $x_0$,

$$
\frac{N'}{N''} = \frac{x'' - x_0}{x_0 - x'}. \tag{8}
$$

Es la **regla de la palanca**: hay más de la fase cuya concentración está más
cerca de $x_0$.

## Los diagramas de fase

Un diagrama de fase dice qué hay en equilibrio a cada temperatura y
concentración. Se construye con la tangente común, ahora entre las curvas del
sólido y del líquido.

### Germanio y silicio

Los dos tienen la estructura del diamante y enlaces parecidos, y se mezclan en
cualquier proporción. Toma $w = 0$ en el sólido y en el líquido. El diagrama
solo depende de las temperaturas y los calores de fusión de los elementos puros.

{{< svg src="silicio-germanio.typ" alt="Diagrama de fase del germanio y el silicio. Entre 940 grados, el germanio puro, y 1412 grados, el silicio puro, dos curvas encierran una región donde coexisten líquido y sólido. A 1238 grados, el líquido tiene 50 por ciento de silicio y el sólido, 76 por ciento." caption="Diagrama de fase del Ge y el Si, calculado como dos mezclas ideales. Encima de la curva naranja todo es líquido, y debajo de la azul todo es sólido. La línea punteada une las dos fases en equilibrio." >}}

Enfría un líquido con 50 % de silicio. En este modelo empieza a solidificar a
1238 °C, y el primer sólido tiene 76 % de silicio. En el experimento son unos
1270 °C y 80 %. El líquido que queda se empobrece en silicio, y el sólido
siguiente también. El cristal que crece no es uniforme.

Esa diferencia sirve para purificar. Si se funde una zona estrecha de una barra
y se desplaza hacia un extremo, las impurezas que prefieren el líquido viajan
con ella. Es el **refinado por zonas**, y se repite hasta obtener la pureza
necesaria.

### Plata y cobre

Los dos tienen una red centrada en las caras, pero sus átomos son de tamaños
distintos: los parámetros de red son 4.09 Å y 3.61 Å. Aquí $w$ es positivo y el
sólido tiene una laguna de miscibilidad.

{{< svg src="plata-cobre.typ" alt="Diagrama de fase de la plata y el cobre. El líquido llega hasta 779 grados con 39.9 por ciento de cobre, el punto eutéctico. A los lados hay dos sólidos, alfa, rico en plata, y beta, rico en cobre. Debajo de 779 grados coexisten los dos." caption="Diagrama de fase de la Ag y el Cu. Se calculó con la ecuación (6) y un término asimétrico más, ajustados a las concentraciones medidas a 779 °C. En la región sombreada coexisten los dos sólidos." >}}

La plata pura funde a 962 °C y el cobre puro a 1085 °C. La mezcla con 39.9 % de
cobre funde a 779 °C, menos que cualquiera de los dos. Es el **punto
eutéctico**. Ahí el líquido se convierte de golpe en dos sólidos: $\alpha$, con
13.5 % de cobre, y $\beta$, con 95.1 %. Por eso las soldaduras de plata y las de
estaño usan composiciones cercanas a la eutéctica: funden a poca temperatura.

Al seguir enfriando, las dos fases deberían volverse casi puras. No ocurre,
porque la difusión se detiene. A temperatura ambiente se observan las
concentraciones de una temperatura mucho mayor.

## En el libro

Este capítulo sigue las secciones 2.6 y 2.7 de Ibach y Lüth. La ecuación (2.8)
del libro cuenta la mitad de los enlaces AB. La (2.9), que es la que usa
después, es correcta y equivale a la (5) de aquí. La estimación de la ecuación
(4) y la difusión no están en esas secciones. La energía de una vacante del
cobre es de Triftshäuser y McGervey (1975), y la de la difusión, de Rothman y
Peterson (1969).

## Preguntas

**1.** En un metal, la fracción de vacantes a 1000 K es $10^{-6}$. ¿Cuál es
$E_v$? ¿Qué fracción hay a 500 K?

{{< details "Solución" >}}

De la ecuación (1), $E_v = k_BT\ln 10^{6} = 0.0862\times 13.8 = 1.19$ eV.

A la mitad de temperatura, el exponente es el doble y la fracción se eleva al
cuadrado: $10^{-12}$.

{{< /details >}}

**2.** Se templa un alambre de cobre desde 1300 K hasta la temperatura ambiente
en una fracción de segundo. ¿Qué pasa con sus vacantes y con su resistividad?

{{< details "Solución" >}}

No tienen tiempo de llegar a la superficie, así que el alambre conserva casi
toda la fracción de $10^{-5}$ que tenía a 1300 K. En equilibrio tendría
$10^{-22}$.

Cada vacante rompe la periodicidad y desvía electrones, y la resistividad es
mayor que la de un alambre enfriado despacio. Medir ese exceso para varias
temperaturas iniciales es una forma de obtener $E_v$.

{{< /details >}}

**3.** Deduce la ecuación (2) para $N' = N$.

{{< details "Solución" >}}

Las vacantes y los intersticiales se reparten cada uno de $N!/[n!(N-n)!]$
formas, así que la entropía es el doble. La energía libre es

$$
F = nE_F - 2k_BT\ln\frac{N!}{n!\,(N-n)!}.
$$

Al derivar, $E_F + 2k_BT\ln[n/(N-n)] = 0$. Con $n\ll N$ queda $n = N
e^{-E_F/2k_BT}$.

{{< /details >}}

**4.** El hierro tiene una red centrada en el cuerpo, con $a = 2.87$ Å, por
debajo de 910 °C, y una centrada en las caras, con $a = 3.64$ Å, por encima.
Calcula el radio de la esfera más grande que cabe en el centro de una arista de
cada cubo. ¿Cuál de los dos disuelve más carbono, cuyo radio es 0.77 Å?

{{< details "Solución" >}}

En la red centrada en las caras, los átomos se tocan a lo largo de la diagonal
de una cara y $r = \sqrt{2}\,a/4 = 1.29$ Å. En la arista caben dos radios del
hierro y el diámetro del hueco: $a/2 - r = 1.82 - 1.29 = 0.53$ Å. Los seis
vecinos están a la misma distancia.

En la red centrada en el cuerpo, los átomos se tocan a lo largo de la diagonal
del cubo y $r = \sqrt{3}\,a/4 = 1.24$ Å. En la arista, $a/2 - r = 0.19$ Å. Los
otros cuatro vecinos están más lejos, a $a/\sqrt{2}$, y el hueco es achatado.

En ninguno cabe un átomo de carbono sin deformar la red, pero en la red centrada
en las caras la deformación es mucho menor. Esa fase disuelve más carbono. Al
enfriar el acero, el carbono sobrante forma carburo de hierro, $\text{Fe}_3$C,
cuyos granos estorban a las dislocaciones.

{{< /details >}}

**5.** Una aleación tiene $w = 0.15$ eV. ¿Por encima de qué temperatura se
mezclan los dos elementos en cualquier proporción?

{{< details "Solución" >}}

De la ecuación (7), $T_c = w/2k_B = 0.15/(2\times 8.62\times 10^{-5}) = 870$ K.

Por debajo de 870 K hay una laguna de miscibilidad. Si la difusión es lenta a
esa temperatura, una aleación enfriada rápido puede quedar mezclada por mucho
tiempo.

{{< /details >}}

**6.** Un líquido de plata y cobre con 20 % de cobre se enfría hasta justo
debajo de 779 °C. ¿Qué fracción de los átomos está en la fase $\alpha$?

{{< details "Solución" >}}

Con $x' = 0.135$, $x'' = 0.951$ y $x_0 = 0.20$, la ecuación (8) da

$$
\frac{N_\alpha}{N_\alpha + N_\beta} = \frac{x'' - x_0}{x'' - x'} =
\frac{0.751}{0.816} = 0.92.
$$

{{< /details >}}

**7.** Estima $w$ para la plata y el cobre a partir de una sola medida: a 779
°C, el cobre disuelve 4.9 % de plata. Usa la ecuación (6).

{{< details "Solución" >}}

En la ecuación (6), los mínimos cumplen $g'_{\text{mez}} = 0$:

$$
w(1 - 2x) = k_BT\ln\frac{1-x}{x}.
$$

Con $x = 0.049$ y $k_BT = 0.0907$ eV, $w = 0.0907\times 2.97/0.902 = 0.30$ eV.

Con el otro lado, $x = 0.135$, sale $w = 0.0907\times 1.86/0.73 = 0.23$ eV. Un
solo $w$ no describe los dos lados. Por eso la figura necesita el término
asimétrico.

{{< /details >}}
