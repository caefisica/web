---
title: "Física del Estado Sólido I: práctica dirigida 5, 2022-II (Landauro)"
layout: "exam"
exam: "Práctica dirigida 5 (Landauro)"
semester: "2022-II"
author: "carlos-vladimir-landauro-saenz"
original: "https://drive.google.com/file/d/1XLSRsU0SvV5n0hv3m-Fl6mN2oBqMcC8l/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Para un gas de electrones libres con un número fijo de electrones que ocupan un
volumen $V$ y con la energía de Fermi $E_F$, muestre que:

- (a) $\partial E_F/\partial V = -2E_F/(3V)$.
- (b) La energía cinética promedio de los electrones es $3E_F/5$.
- (c) La presión del gas de electrones es $2E_T/(3V)$, donde $E_T$ es la energía
  cinética electrónica total.
- (d) El módulo _bulk_ del gas de electrones es $10E_T/(9V)$.

{{< details "Solución" >}}

Es el mismo enunciado del
[problema 6 de la práctica dirigida 2](../practica-dirigida-2-landauro-2022-ii/#problema-6),
que está resuelto allí.

{{< /details >}}

## Problema 2

Un gas de electrones libres (en tres dimensiones) con densidad de portadores de
carga $n$ posee, a $T = 0\ \text{K}$, el vector de onda de Fermi $k_F =
(3\pi^2n)^{1/3}$.

(a) Muestre que la energía de Fermi $E_F = (\hbar k_F)^2/(2m)$ y la temperatura
de Fermi $T_F = E_F/k_B$ de un gas de electrones libres también pueden ser
obtenidas por medio de las siguientes relaciones:

$$
E_F = 7{,}86\ \text{eV}\cdot\left(\frac{n}{10^{23}\ \text{cm}^{-3}}\right)^{2/3}, \qquad T_F = 9{,}12\cdot 10^4\ \text{K}\cdot\left(\frac{n}{10^{23}\ \text{cm}^{-3}}\right)^{2/3}.
$$

(b) El aluminio posee la masa molar $m_{\text{mol}} = 26{,}98\ \text{g/mol}$ y
una densidad de $\rho = 2{,}70\ \text{g/cm}^3$. Calcule la densidad de
portadores de carga $n$ del aluminio bajo la suposición de que cada átomo de
aluminio tiene tres electrones (de las últimas capas) para ofrecer. ¿Cuál es la
energía y la temperatura de Fermi que se obtiene de dicho $n$?

{{< details "Solución" >}}

**(a)** Se escribe $n = 10^{23}\ \text{cm}^{-3}\cdot x =
10^{29}\ \text{m}^{-3}\cdot x$, donde $x = n/(10^{23}\ \text{cm}^{-3})$.
Entonces

$$
E_F = \frac{\hbar^2}{2m}(3\pi^2n)^{2/3} = \frac{\hbar^2}{2m}\left(3\pi^2\cdot 10^{29}\ \text{m}^{-3}\right)^{2/3}x^{2/3}.
$$

Con $\hbar^2/(2m) = 3{,}810\times 10^{-20}\ \text{eV m}^2$ y $(3\pi^2\cdot
10^{29})^{2/3} = 2{,}062\times 10^{20}$ en $\text{m}^{-2}$, el coeficiente es
$7{,}86\ \text{eV}$. Al dividir entre $k_B = 8{,}617\times 10^{-5}\ \text{eV/K}$
resulta

$$
T_F = \frac{7{,}86\ \text{eV}}{8{,}617\times 10^{-5}\ \text{eV/K}}\,x^{2/3} = 9{,}12\times 10^4\ \text{K}\;x^{2/3}.
$$

**(b)** Cada átomo aporta tres electrones:

$$
n = 3\,\frac{\rho N_A}{m_{\text{mol}}} = 3\cdot\frac{(2{,}70)(6{,}022\times 10^{23})}{26{,}98}\ \text{cm}^{-3} = 1{,}81\times 10^{23}\ \text{cm}^{-3}.
$$

Con una cifra más en $x$ se obtiene $x \approx 1{,}808$ y $x^{2/3} \approx
1{,}484$. Por tanto,

$$
E_F = 11{,}7\ \text{eV}, \qquad T_F = 1{,}35\times 10^5\ \text{K}.
$$

{{< /details >}}

## Problema 3

Considere un potencial periódico unidimensional formado por un arreglo periódico
de funciones delta

$$
V(x) = U_0\sum_{n=-\infty}^{+\infty}\delta(x-na),
$$

donde $a$ es la distancia entre átomos. Un electrón en una red cristalina
(unidimensional) puede ser descrito empleando este tipo de potenciales
(periódicos).

(a) Encuentre la solución $\psi(x)$ a la ecuación de Schrödinger (ES) y la
condición para obtener las energías permitidas (valores propios). Sugerencias:

- (i) Recuerde que en la región $0 \lt x \lt a$ el potencial es cero (¿cómo debe
  ser $\psi(x)$ en esta región?).
- (ii) Aplique la condición de continuidad para $u_k(x)$ en las posiciones de la
  red, es decir, $u_k(\epsilon)-u_k(-\epsilon)\to 0$ cuando $\epsilon\to 0$.
- (iii) Integre la ES en las posiciones de la red. Es decir, aplique
  $\int_{-\epsilon}^{\epsilon}dx$ a la ES y luego $\epsilon\to 0$.

(b) Grafique las bandas de energía ($E$ versus $k$) para el rango de valores
$-\pi/2 \lt k \lt \pi/2$. ¿Está el espectro de energías formado por bandas y
_gaps_ (regiones prohibidas de energía)? ¿Se puede explicar dentro de este
modelo cuándo un cristal se comporta como un aislante y cuándo como un metal?
Sugerencia: use el concepto de bandas completamente llenas y bandas parcialmente
llenas.

**Nota:** en (b) el rango debe ser $-\pi/a \lt k \lt \pi/a$, que es la primera
zona de Brillouin de una red de periodo $a$. La gráfica de la solución usa ese
rango.

{{< details "Solución" >}}

**(a)** Entre dos deltas el electrón es libre. Con $\alpha = \sqrt{2mE}/\hbar$,

$$
\psi(x) = A\operatorname{sen}\alpha x+B\cos\alpha x, \qquad 0 \lt x \lt a.
$$

El teorema de Bloch, $\psi(x+a) = e^{ika}\psi(x)$, da la función en la celda
anterior:

$$
\psi(x) = e^{-ika}\left[A\operatorname{sen}\alpha(x+a)+B\cos\alpha(x+a)\right], \qquad -a \lt x \lt 0.
$$

Como $\psi = e^{ikx}u_k$, la continuidad de $u_k$ en $x = 0$ equivale a la de
$\psi$:

$$
B = e^{-ika}\left(A\operatorname{sen}\alpha a+B\cos\alpha a\right).
$$

Al integrar la ecuación de Schrödinger entre $-\epsilon$ y $\epsilon$, el
término con $E$ se anula cuando $\epsilon\to 0$ y la delta deja un salto en la
derivada:

$$
\psi'(0^+)-\psi'(0^-) = \frac{2mU_0}{\hbar^2}\,\psi(0).
$$

Es decir,

$$
\alpha A-\alpha e^{-ika}\left(A\cos\alpha a-B\operatorname{sen}\alpha a\right) = \frac{2mU_0}{\hbar^2}\,B.
$$

De la continuidad, $A\operatorname{sen}\alpha a = B\,(e^{ika}-\cos\alpha a)$. Se
multiplica la condición del salto por $\operatorname{sen}\alpha a$, se reemplaza
y se divide entre $\alpha B$:

$$
(e^{ika}-\cos\alpha a)(1-e^{-ika}\cos\alpha a)+e^{-ika}\operatorname{sen}^2\alpha a = \frac{2mU_0}{\hbar^2\alpha}\operatorname{sen}\alpha a.
$$

El lado izquierdo es $e^{ika}+e^{-ika}-2\cos\alpha a$. La condición para las
energías permitidas es

$$
\cos ka = \cos\alpha a+\frac{mU_0}{\hbar^2\alpha}\operatorname{sen}\alpha a.
$$

La función de onda queda determinada, salvo normalización, por

$$
\psi(x) = B\left[\cos\alpha x+\frac{e^{ika}-\cos\alpha a}{\operatorname{sen}\alpha a}\operatorname{sen}\alpha x\right].
$$

**(b)** Como $|\cos ka|\le 1$, solo se permiten las energías para las que el
lado derecho está entre $-1$ y $1$. La figura usa $mU_0a/\hbar^2 = 3$.

{{< svg src="kronig-penney.typ" alt="Las tres primeras bandas de energía contra k, entre menos pi sobre a y pi sobre a. Dos franjas sombreadas marcan las brechas: una entre la primera y la segunda banda, en los bordes de la zona, y otra entre la segunda y la tercera, en el centro." >}}

En unidades de $\hbar^2/(2ma^2)$, la primera banda va de $3{,}91$ a $\pi^2 =
9{,}87$, la segunda de $18{,}92$ a $4\pi^2 = 39{,}48$ y la tercera empieza en
$50{,}19$. Entre ellas hay _gaps_. El espectro sí está formado por bandas y
regiones prohibidas.

Una cadena de $N$ celdas tiene $N$ valores de $k$ por banda, y cada uno admite
dos espines. Caben $2N$ electrones por banda.

- **Aislante:** si cada celda aporta un número par de electrones, las bandas
  ocupadas quedan completamente llenas. Para mover un electrón hay que darle una
  energía mayor que el _gap_.
- **Metal:** si aporta un número impar, la última banda queda a medio llenar.
  Hay estados vacíos con energía muy próxima y un campo pequeño produce
  corriente.

En dos y tres dimensiones las bandas pueden traslaparse, y por eso hay metales
con un número par de electrones por celda.

{{< /details >}}

## Problema 4

En el modelo de Drude, un electrón choca con un ion a una cierta temperatura
$T$. Encuentre la probabilidad de que el electrón tenga una rapidez mayor que
$v_m = \sqrt{2k_BT/m}$. Considere la función de distribución de velocidades de
Maxwell, que establece que la probabilidad de que un electrón tenga una rapidez
entre $v$ y $v+dv$ está dada por:

$$
f_M(v)\,dv = 4\pi\left(\frac{m}{2\pi k_BT}\right)^{3/2}e^{-mv^2/2k_BT}\,v^2\,dv.
$$

{{< details "Solución" >}}

Con $x = v/v_m$ se tiene $mv^2/(2k_BT) = x^2$, y la distribución queda

$$
f_M(v)\,dv = \frac{4}{\sqrt{\pi}}\,x^2e^{-x^2}\,dx.
$$

La probabilidad pedida es

$$
P(v \gt v_m) = \frac{4}{\sqrt{\pi}}\int_1^{\infty}x^2e^{-x^2}\,dx.
$$

Se integra por partes, con $x\cdot xe^{-x^2}$:

$$
\int_1^{\infty}x^2e^{-x^2}\,dx = \frac{e^{-1}}{2}+\frac{1}{2}\int_1^{\infty}e^{-x^2}\,dx = \frac{e^{-1}}{2}+\frac{\sqrt{\pi}}{4}\operatorname{erfc}(1).
$$

Por tanto,

$$
P(v \gt v_m) = \frac{2}{e\sqrt{\pi}}+\operatorname{erfc}(1) = 0{,}415+0{,}157 = 0{,}572.
$$

La probabilidad es $57{,}2\,\%$ y no depende de la temperatura.

{{< /details >}}

## Problema 5

Al considerar un electrón cualquiera en un metal al tiempo $t = 0$, la función
de densidad de probabilidad para que un electrón de conducción colisione con un
ion en el tiempo $t$ está dada por

$$
p(t) = \frac{1}{\tau}\,e^{-t/\tau}.
$$

- (a) Evalúe el tiempo promedio en el cual el electrón tendrá la siguiente
  colisión.
- (b) Evalúe el cuadrado del tiempo promedio en el cual el electrón tendrá la
  siguiente colisión.
- (c) Evalúe la desviación estándar del tiempo promedio en el cual el electrón
  tendrá la siguiente colisión.
- (d) Tomando la desviación estándar del tiempo promedio (obtenida en el ítem
  anterior) como la incertidumbre en el tiempo, use la relación de incertidumbre
  energía-tiempo (de la mecánica cuántica) para determinar la incertidumbre en
  la energía. Compare ese resultado con el valor clásico $\Delta E_c =
  \sqrt{3/2}\,k_BT$ para $T = 273\ \text{K}$ y $\tau\sim
  10^{-15}\ \text{s}^{-1}$.

**Nota:** $\tau$ es un tiempo, así que su unidad es el segundo: $\tau\sim
10^{-15}\ \text{s}$. En (b) se calcula el promedio del cuadrado del tiempo,
$\langle t^2\rangle$, que es lo que necesita la desviación estándar de (c).

{{< details "Solución" >}}

Se usa $\int_0^{\infty}s^ne^{-s}\,ds = n!$ con $s = t/\tau$.

**(a)** El tiempo promedio es

$$
\langle t\rangle = \int_0^{\infty}\frac{t}{\tau}\,e^{-t/\tau}\,dt = \tau.
$$

**(b)** El promedio del cuadrado es

$$
\langle t^2\rangle = \int_0^{\infty}\frac{t^2}{\tau}\,e^{-t/\tau}\,dt = 2\tau^2.
$$

**(c)** La desviación estándar es

$$
\Delta t = \sqrt{\langle t^2\rangle-\langle t\rangle^2} = \sqrt{2\tau^2-\tau^2} = \tau.
$$

**(d)** De $\Delta E\,\Delta t\ge\hbar/2$, la incertidumbre mínima es

$$
\Delta E = \frac{\hbar}{2\tau} = \frac{6{,}582\times 10^{-16}\ \text{eV s}}{2\times 10^{-15}\ \text{s}} = 0{,}33\ \text{eV}.
$$

El valor clásico es

$$
\Delta E_c = \sqrt{\tfrac{3}{2}}\,(8{,}617\times 10^{-5}\ \text{eV/K})(273\ \text{K}) = 0{,}029\ \text{eV}.
$$

La incertidumbre cuántica es unas once veces mayor que la dispersión térmica
clásica. Con un tiempo de colisión tan corto, la energía de un electrón no puede
definirse con la precisión que supone la estadística clásica del modelo de
Drude.

{{< /details >}}

## Problema 6

Considere el gas de electrones en dos dimensiones.

- (a) Encuentre la relación entre el vector de onda de Fermi $k_F$ y la densidad
  numérica de electrones $n$, donde $n$ es el número de electrones por unidad de
  área.
- (b) Calcule la densidad de estados electrónicos $g(E)$ para este caso
  bidimensional.
- (c) Demuestre que el potencial químico en el gas de electrones bidimensional
  está dado por $\mu(T) = k_BT\ln\left[e^{\pi n\hbar^2/mk_BT}-1\right]$.

{{< details "Solución" >}}

**(a)** En un área $A$ cada estado ocupa $(2\pi)^2/A$ en el espacio $k$, y
admite dos espines. A $T = 0$ se llena el círculo de radio $k_F$:

$$
N = 2\,\frac{\pi k_F^2}{(2\pi)^2/A} \quad\Rightarrow\quad n = \frac{k_F^2}{2\pi}, \qquad k_F = \sqrt{2\pi n}.
$$

**(b)** El número de estados por unidad de área con energía menor que $E =
\hbar^2k^2/(2m)$ es $k^2/(2\pi) = mE/(\pi\hbar^2)$. Su derivada es

$$
g(E) = \frac{m}{\pi\hbar^2}, \qquad E \gt 0,
$$

una constante por unidad de área y de energía.

**(c)** La densidad fija el potencial químico:

$$
n = \int_0^{\infty}\frac{g(E)\,dE}{e^{(E-\mu)/k_BT}+1} = \frac{m}{\pi\hbar^2}\int_0^{\infty}\frac{e^{-(E-\mu)/k_BT}}{1+e^{-(E-\mu)/k_BT}}\,dE.
$$

La integral es inmediata:

$$
n = \frac{mk_BT}{\pi\hbar^2}\left[-\ln\left(1+e^{-(E-\mu)/k_BT}\right)\right]_0^{\infty} = \frac{mk_BT}{\pi\hbar^2}\ln\left(1+e^{\mu/k_BT}\right).
$$

Al despejar,

$$
e^{\mu/k_BT} = e^{\pi n\hbar^2/mk_BT}-1 \quad\Rightarrow\quad \mu(T) = k_BT\ln\left[e^{\pi n\hbar^2/mk_BT}-1\right].
$$

Cuando $T\to 0$ se recupera $\mu = \pi n\hbar^2/m = E_F$.

{{< /details >}}

## Problema 7

Considerando el modelo del electrón libre en un cristal bidimensional (red
cuadrada simple) formado por átomos metálicos bivalentes, construya la
superficie de Fermi ubicada entre la primera y segunda zonas de Brillouin.
Encuentre el número de electrones de valencia por átomo para una superficie de
Fermi que toca justo la tercera zona de Brillouin.

{{< details "Solución" >}}

Con un átomo por celda y dos electrones por átomo, $n = 2/a^2$. En dos
dimensiones $k_F = \sqrt{2\pi n}$, así que

$$
k_F = \frac{\sqrt{4\pi}}{a} = 1{,}128\,\frac{\pi}{a}.
$$

El borde de la primera zona está a $\pi/a$ del centro y su esquina a
$\sqrt{2}\,\pi/a = 1{,}414\,\pi/a$. El círculo de Fermi sale por los lados y no
llega a las esquinas.

{{< svg src="superficie-de-fermi.typ" alt="Primeras tres zonas de Brillouin de la red cuadrada con el círculo de Fermi. El círculo sobresale por los cuatro lados de la primera zona, que es un cuadrado, y deja vacías sus cuatro esquinas." >}}

En la primera zona quedan vacías las cuatro esquinas. Los electrones que faltan
allí ocupan cuatro casquetes en la segunda zona, uno sobre cada lado del
cuadrado. El área del círculo, $4\pi^2/a^2$, es igual a la de una zona, por lo
que las esquinas vacías y los casquetes suman la misma área.

**Contacto con la tercera zona.** Los puntos de la tercera zona más cercanos al
origen son las esquinas de la primera, donde se juntan las tres zonas. El
círculo la toca cuando

$$
k_F = \frac{\sqrt{2}\,\pi}{a}.
$$

El número de electrones por átomo es

$$
na^2 = \frac{k_F^2a^2}{2\pi} = \frac{2\pi^2}{2\pi} = \pi\approx 3{,}14.
$$

{{< /details >}}

## Problema 8

La relación de dispersión (relación energía-momentum) para una cadena de átomos
infinita sujeta a una distorsión periódica (distorsión de Peierls) está dada
por:

$$
E_{\pm}(k) = \pm\left[(\beta_1-\beta_2)^2+4\beta_1\beta_2\cos^2(ka)\right]^{1/2},
$$

donde $\beta_1$, $\beta_2$ son dos parámetros _hopping_ diferentes debido a dos
distancias diferentes entre los átomos vecinos.

- (a) Identifique la primera zona de Brillouin.
- (b) Grafique la estructura de bandas (la relación $E(k)$).
- (c) Muestre que la velocidad de grupo de un electrón, $v_g =
  \frac{1}{\hbar}\frac{\partial E_{\pm}(k)}{\partial k}$, es cero en la frontera
  de la primera zona de Brillouin.

{{< details "Solución" >}}

**(a)** La distorsión duplica la celda: ahora contiene dos átomos y mide $2a$.
El vector recíproco más corto es $2\pi/(2a) = \pi/a$, que es también el periodo
de $\cos^2(ka)$. La primera zona de Brillouin es

$$
-\frac{\pi}{2a} \lt k\le\frac{\pi}{2a}.
$$

**(b)** En $k = 0$ las energías son $\pm|\beta_1+\beta_2|$ y en la frontera son
$\pm|\beta_1-\beta_2|$. Si $\beta_1\beta_2 > 0$, la separación mínima ocurre en
la frontera y la brecha es $2|\beta_1-\beta_2|$. La figura muestra este caso con
$\beta_2 = \beta_1/2$.

{{< svg src="peierls.typ" alt="Dos bandas simétricas contra k entre menos pi sobre 2a y pi sobre 2a. En el centro valen más y menos 1,5 beta 1; en los bordes se acercan hasta más y menos 0,5 beta 1, con una brecha entre ellas." >}}

En este caso, con un electrón por átomo hay dos por celda. La banda inferior se
llena, la superior queda vacía y la cadena es aislante. Si $\beta_1 = \beta_2$
la brecha desaparece.

Si $\beta_1\beta_2 \lt 0$, la separación mínima ocurre en el centro de la zona y
la brecha es $2|\beta_1+\beta_2|$.

**(c)** Se deriva $E_{\pm}^2 = (\beta_1-\beta_2)^2+4\beta_1\beta_2\cos^2(ka)$:

$$
2E_{\pm}\,\frac{\partial E_{\pm}}{\partial k} = -4a\beta_1\beta_2\operatorname{sen}(2ka) \quad\Rightarrow\quad v_g = -\frac{2a\beta_1\beta_2}{\hbar E_{\pm}(k)}\operatorname{sen}(2ka).
$$

En la frontera $k = \pm\pi/(2a)$ se tiene $\operatorname{sen}(\pm\pi) = 0$,
mientras que $E_{\pm} = \pm|\beta_1-\beta_2|$ no es cero porque
$\beta_1\ne\beta_2$. Entonces $v_g = 0$.

{{< /details >}}

## Problema 9

Calcule la densidad de estados electrónicos, $g(E)$, para las bandas de energía
unidimensional siguiente:

$$
E_k = E_0-2t\cos(ka).
$$

{{< details "Solución" >}}

En una cadena de longitud $L$ los valores de $k$ están separados $2\pi/L$. Se
cuentan dos espines y los dos signos de $k$, que tienen la misma energía. Por
unidad de longitud,

$$
g(E) = 2\cdot 2\cdot\frac{1}{2\pi}\left|\frac{dk}{dE}\right| = \frac{2}{\pi}\,\frac{1}{|dE/dk|}.
$$

La derivada es $dE/dk = 2ta\operatorname{sen}(ka)$. Para $t\ne 0$, con
$\cos(ka) = (E_0-E)/(2t)$,

$$
2|t|\,|\operatorname{sen}(ka)| = \sqrt{4t^2-(E-E_0)^2}.
$$

Por tanto,

$$
g(E) = \frac{2}{\pi a}\,\frac{1}{\sqrt{4t^2-(E-E_0)^2}}, \qquad |E-E_0| \lt 2|t|,
$$

y $g(E) = 0$ fuera de la banda. Diverge en los dos bordes, $E = E_0\pm 2|t|$,
donde la pendiente se anula.

Con $u = (E-E_0)/(2|t|)$ se comprueba que hay dos estados por átomo:

$$
\int g(E)\,dE = \frac{2}{\pi a}\int_{-1}^{1}\frac{du}{\sqrt{1-u^2}} = \frac{2}{a}.
$$

Si $t = 0$, todos los estados tienen energía $E_0$ y $g(E) =
(2/a)\,\delta(E-E_0)$.

{{< /details >}}

## Problema 10

Un metal bidimensional cristaliza en una red cuadrada. Asumiendo que el modelo
del electrón libre es aplicable, muestre que la energía cinética de un electrón
en la esquina (vértice) de la frontera de la primera zona de Brillouin es dos
veces mayor que la de un electrón en el centro de una zona fronteriza.

{{< details "Solución" >}}

La primera zona de una red cuadrada de lado $a$ es el cuadrado
$|k_x|,|k_y|\le\pi/a$. El centro de un lado es $\vec{k}_X = (\pi/a,0)$ y la
esquina es $\vec{k}_M = (\pi/a,\pi/a)$. Con $E = \hbar^2k^2/(2m)$,

$$
E_X = \frac{\hbar^2}{2m}\,\frac{\pi^2}{a^2}, \qquad E_M = \frac{\hbar^2}{2m}\left(\frac{\pi^2}{a^2}+\frac{\pi^2}{a^2}\right) = 2E_X.
$$

La energía en la esquina es el doble que en el centro del lado.

{{< /details >}}

## Problema 11

Determine el intervalo de energía en eV entre la banda más baja y la siguiente
más baja en el centro de la primera zona de Brillouin para el aluminio
(constante de red de $0{,}405\ \text{nm}$), asumiendo el modelo del electrón
libre.

{{< details "Solución" >}}

En el esquema de zona reducida, las energías en $\vec{k} = 0$ son $E =
\hbar^2G^2/(2m)$, donde $\vec{G}$ recorre la red recíproca. La banda más baja
corresponde a $\vec{G} = 0$, con $E = 0$.

El aluminio es FCC. Su red recíproca es BCC y los vectores más cortos distintos
de cero son los ocho $\frac{2\pi}{a}(\pm 1,\pm 1,\pm 1)$, con

$$
G^2 = 3\left(\frac{2\pi}{a}\right)^2 = 3\left(\frac{2\pi}{0{,}405\times 10^{-9}\ \text{m}}\right)^2 = 7{,}22\times 10^{20}\ \text{m}^{-2}.
$$

El intervalo es

$$
\Delta E = \frac{\hbar^2G^2}{2m} = (3{,}810\times 10^{-20}\ \text{eV m}^2)(7{,}22\times 10^{20}\ \text{m}^{-2}) = 27{,}5\ \text{eV}.
$$

{{< /details >}}

## Problema 12

Considere electrones en una red cuadrada en dos dimensiones. El potencial
periódico está dado por

$$
U(x,y) = 4U\cos\left(\frac{2\pi x}{a}\right)\cos\left(\frac{2\pi y}{a}\right),
$$

con $a$ la constante de red. Encuentre (en forma aproximada) el **_gap_ de
energía** (energía prohibida) en el punto $M$ de la primera zona de Brillouin,
con $\vec{k}_M = \frac{\pi}{a}(\hat{e}_x+\hat{e}_y)$. (Basta con resolver la
ecuación correspondiente a un sistema de ecuaciones bidimensionales; es decir,
el determinante de una matriz $2\times 2$).

{{< details "Solución" >}}

Al escribir los cosenos con exponenciales,

$$
U(x,y) = U\sum_{\pm,\pm}e^{i\frac{2\pi}{a}(\pm x\pm y)}.
$$

El potencial solo tiene cuatro componentes de Fourier, $\vec{G} =
\frac{2\pi}{a}(\pm 1,\pm 1)$, todas iguales a $U$.

En $M$ hay cuatro ondas planas con la misma energía libre, las de $\vec{k} =
\frac{\pi}{a}(\pm 1,\pm 1)$:

$$
E_0 = \frac{\hbar^2}{2m}\cdot 2\left(\frac{\pi}{a}\right)^2 = \frac{\hbar^2\pi^2}{ma^2}.
$$

El potencial une $\frac{\pi}{a}(1,1)$ con $\frac{\pi}{a}(-1,-1)$, porque
difieren en $\frac{2\pi}{a}(1,1)$. Para ese par,

$$
\begin{vmatrix}E_0-E & U\\ U & E_0-E\end{vmatrix} = 0 \quad\Rightarrow\quad (E_0-E)^2 = U^2.
$$

Las energías son

$$
E_{\pm} = \frac{\hbar^2\pi^2}{ma^2}\pm|U|,
$$

y el _gap_ en $M$ es

$$
E_g = E_+-E_- = 2|U|.
$$

El otro par, $\frac{\pi}{a}(1,-1)$ y $\frac{\pi}{a}(-1,1)$, da la misma
ecuación. Los dos pares no se mezclan, porque difieren en vectores como
$\frac{2\pi}{a}(1,0)$, que el potencial no contiene. Cada nivel es doblemente
degenerado y el resultado no cambia.

{{< /details >}}
