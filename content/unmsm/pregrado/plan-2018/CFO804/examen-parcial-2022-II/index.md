---
title: "Geofísica General: examen parcial, 2022-II"
layout: "exam"
exam: "Examen parcial"
semester: "2022-II"
author: "oscar-rolando-baltuano-elias"
original: "https://drive.google.com/file/d/1E-h-9yEeeJS5r1MJKpedpPpXaaooOVhX/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(2 puntos) Si consideramos un planeta Tierra sin movimiento de rotación, la
aceleración de la gravedad no es la misma en el ecuador y en los polos. Explique
por qué y dónde es mayor.

{{< details "Solución" >}}

Es mayor en los polos. La Tierra está achatada: el radio ecuatorial (6378 km)
supera al polar (6357 km) en unos 21 km. Un punto del polo está más cerca del
centro y la atracción es más intensa.

Si toda la masa estuviera en el centro, $g = GM/r^2$ daría 9,864 m/s² en el polo
y 9,798 m/s² en el ecuador. La masa del abultamiento ecuatorial reduce esa
diferencia, porque atrae más a quien está en el ecuador. Al incluirla resultan
9,832 m/s² en el polo y 9,814 m/s² en el ecuador.

En la Tierra real la rotación resta además 0,034 m/s² en el ecuador, y por eso
allí se mide 9,780 m/s².

{{< /details >}}

## Problema 2

(2 puntos) ¿Qué es el geoide? ¿Qué es el elipsoide de referencia? ¿Cómo y por
qué son diferentes?

{{< details "Solución" >}}

- **Geoide:** superficie equipotencial del campo de gravedad que coincide con el
  nivel medio del mar en reposo y se prolonga por debajo de los continentes. La
  plomada es perpendicular a ella en cada punto. Es una superficie física, que
  se determina con mediciones.
- **Elipsoide de referencia:** superficie matemática, un elipsoide de revolución
  achatado en los polos, que aproxima la forma de la Tierra. Se define con pocos
  parámetros. El WGS84 usa un semieje mayor de 6378,137 km y un achatamiento de
  1/298,257.

**Cómo difieren:** el geoide sube y baja respecto del elipsoide. Esa altura,
llamada ondulación del geoide, va desde unos 106 m por debajo, al sur de la
India, hasta unos 85 m por encima, cerca de Nueva Guinea.

**Por qué difieren:** el elipsoide supone una distribución regular de la masa.
En la Tierra real la densidad cambia de un lugar a otro, por las montañas, las
fosas, las placas que se hunden y la convección del manto. Donde sobra masa el
geoide se eleva y donde falta se hunde.

{{< /details >}}

## Problema 3

(3 puntos) La onda plana armónica de la figura está dibujada en $t = 0$ y viaja
en la dirección $x$ a $5\ \text{km/s}$.

(a) Escriba una ecuación para esta onda que describa el desplazamiento $u$ como
una función de $x$ y $t$.

(b) ¿Cuál es la máxima deformación de esta onda?

Asumiendo una onda armónica:

$$
u_x = A\operatorname{sen}(\omega t - kx)
$$

{{< img src="onda.png" alt="Onda armónica del desplazamiento u contra x en t igual a 0. Vale cero en el origen y crece hacia la derecha. La amplitud es 0,04 m, la distancia entre dos crestas es 8 km y la onda viaja hacia la derecha a 5 km/s." >}}

{{< details "Solución" >}}

**(a)** De la figura, $A = 0{,}04\ \text{m}$ y $\lambda = 8\ \text{km}$.
Entonces

$$
k = \frac{2\pi}{\lambda} = \frac{\pi}{4}\ \text{km}^{-1} = 0{,}785\ \text{km}^{-1}
$$

$$
\omega = kv = \frac{5\pi}{4}\ \text{rad/s} = 3{,}93\ \text{rad/s}
$$

En $t = 0$ la onda pasa por cero en el origen y crece con $x$. La forma
sugerida, con amplitud positiva y sin fase, decrecería en ese punto. Hay que
sumarle una fase $\pi$, y eso equivale a cambiar el orden de los términos:

$$
u(x,t) = 0{,}04\operatorname{sen}(\omega t - kx + \pi) = 0{,}04\operatorname{sen}(0{,}785\,x - 3{,}93\,t)
$$

con $u$ en metros, $x$ en kilómetros y $t$ en segundos.

**(b)** La deformación es la derivada del desplazamiento respecto de la
posición:

$$
\varepsilon = \frac{\partial u}{\partial x} = Ak\cos(kx - \omega t)
$$

Su valor máximo es

$$
\varepsilon_{\max} = Ak = (0{,}04\ \text{m})(7{,}85\times 10^{-4}\ \text{m}^{-1}) = 3{,}14\times 10^{-5}
$$

Si el desplazamiento es transversal, esta es la derivada $\partial u/\partial
x$, y la componente del tensor de deformación es la mitad, $1{,}57\times
10^{-5}$.

{{< /details >}}

## Problema 4

(3 puntos) Deducir el modelo de atmósfera estándar internacional (ISA) para la
troposfera:

$$
P_{ISA}(z) = P_0\left(1 - \frac{\delta}{T_0}z\right)^{g/\delta R}
$$

Considerando:

$$
\frac{dP}{dz} = -\rho g, \qquad T = T_0 - \delta z, \qquad P = \rho R_s T
$$

Donde $\rho$ es la densidad y $R_s$ es la constante del aire seco.

{{< details "Solución" >}}

De la ley de gases ideales, $\rho = P/(R_s T)$. La ecuación hidrostática queda

$$
\frac{dP}{P} = -\frac{g}{R_s}\,\frac{dz}{T_0 - \delta z}
$$

Integramos desde el suelo hasta la altura $z$, con $g$ constante:

$$
\ln\frac{P}{P_0} = \frac{g}{\delta R_s}\,\ln\left(1 - \frac{\delta z}{T_0}\right)
$$

Por lo tanto

$$
P_{ISA}(z) = P_0\left(1 - \frac{\delta}{T_0}z\right)^{g/\delta R_s}
$$

La $R$ del exponente en el enunciado es la constante $R_s$ del aire seco.

{{< /details >}}

## Problema 5

(3 puntos) Considerando el modelo de atmósfera estándar internacional (ISA) para
la troposfera, determinar a qué altitud la presión y la densidad se hacen la
mitad del valor en el suelo ($P_0 = 101\ \text{kPa}$, $\delta =
6{,}5\ \text{K/km}$, $T_0 = 288\ \text{K}$, $R_s = 287{,}06\ \text{J/(kg·K)}$).

{{< details "Solución" >}}

Con $g = 9{,}81\ \text{m/s}^2$:

$$
n = \frac{g}{\delta R_s} = \frac{9{,}81}{(0{,}0065)(287{,}06)} = 5{,}26, \qquad \frac{T_0}{\delta} = 44{,}3\ \text{km}
$$

**Presión.** De $(1 - \delta z/T_0)^n = 1/2$:

$$
z_P = \frac{T_0}{\delta}\left(1 - 2^{-1/n}\right) = 5{,}47\ \text{km}
$$

**Densidad.** Como $\rho = P/(R_s T)$, se tiene $\rho/\rho_0 = (1 - \delta
z/T_0)^{n-1}$. Entonces

$$
z_\rho = \frac{T_0}{\delta}\left(1 - 2^{-1/(n-1)}\right) = 6{,}66\ \text{km}
$$

Las dos altitudes están dentro de la troposfera, que llega a unos 11 km, así que
el modelo es válido. El valor de $P_0$ no influye en el resultado.

{{< /details >}}

## Problema 6

(3 puntos) Considerando el modelo de atmósfera estándar internacional, estimar
la masa total de la atmósfera.

{{< details "Solución" >}}

La presión en el suelo sostiene el peso de toda la columna de aire:

$$
P_0 = \int_0^{\infty}\rho g\,dz
$$

El espesor de la atmósfera es mucho menor que el radio terrestre. Tomamos
constantes $g$ y el área, con $R = 6{,}37\times 10^6\ \text{m}$:

$$
M = \frac{4\pi R^2 P_0}{g} = \frac{4\pi(6{,}37\times 10^6)^2(1{,}01\times 10^5)}{9{,}81} \approx 5{,}2\times 10^{18}\ \text{kg}
$$

La fórmula de la troposfera permite saber qué parte está debajo de los 11 km. A
esa altura la presión es

$$
P(11\ \text{km}) = 101\left(1 - \frac{11}{44{,}3}\right)^{5{,}26} \approx 22{,}5\ \text{kPa}
$$

La troposfera contiene entonces $1 - 22{,}5/101 \approx 78\,\%$ de la masa, unos
$4{,}1\times 10^{18}\ \text{kg}$.

{{< /details >}}

## Problema 7

(2 puntos) Si consideramos que un tsunami se traslada de altamar ($h_0 =
4000\ \text{m}$) hacia la costa ($h = 5\ \text{m}$), y que la ola en altamar
tiene una amplitud de $A_0 = 8\ \text{m}$, calcular cuál será el tamaño de la
ola en la costa si además consideramos que la disipación de energía de la ola es
despreciable.

{{< details "Solución" >}}

La longitud de onda de un tsunami es mucho mayor que la profundidad, así que se
comporta como una onda de aguas someras, con velocidad $v = \sqrt{gh}$. La
energía por unidad de área es proporcional a $A^2$. Sin disipación, el flujo de
energía se conserva:

$$
A^2\sqrt{gh} = A_0^2\sqrt{gh_0}
$$

De aquí sale la ley de Green:

$$
A = A_0\left(\frac{h_0}{h}\right)^{1/4} = 8\left(\frac{4000}{5}\right)^{1/4} = 8\,(5{,}32) \approx 42{,}5\ \text{m}
$$

Es un límite ideal. La ley supone una amplitud pequeña frente a la profundidad,
y con solo 5 m de agua la ola real rompe antes de alcanzar ese tamaño.

{{< /details >}}

## Problema 8

(2 puntos) Como resultado de la actividad de las placas, los continentes se
mueven a velocidades de cm/año. Explique usted qué efectos observables en la
superficie nos indican la existencia de las placas y su continua actividad.

{{< details "Solución" >}}

- **Sismos:** se concentran en franjas angostas que dibujan los bordes de las
  placas. En una zona de subducción, como la costa del Perú, son más profundos
  tierra adentro, porque siguen a la placa que se hunde.
- **Volcanes:** forman cadenas paralelas a las fosas, como el Cinturón de Fuego
  del Pacífico y el sur de los Andes peruanos.
- **Relieve:** hay cordilleras donde las placas convergen, fosas oceánicas donde
  una se hunde y dorsales donde se separan.
- **Fondo oceánico:** su edad aumenta al alejarse de la dorsal, y sus bandas
  magnéticas son simétricas a ambos lados. Eso registra la creación continua de
  corteza.
- **Mediciones con GPS:** las estaciones se desplazan algunos centímetros por
  año. La placa de Nazca y la Sudamericana se acercan entre 6 y 7 cm por año.
- **Continentes que encajan:** los bordes de Sudamérica y África, junto con sus
  fósiles y rocas, muestran que estuvieron unidos.

Los sismos, las erupciones y el movimiento medido con GPS prueban que la
actividad continúa hoy.

{{< /details >}}
