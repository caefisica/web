---
title: "Física del Estado Sólido I: examen final 2019-II (Vento)"
layout: "exam"
exam: "Examen final (Vento)"
semester: "2019-II"
author: "jaime-francisco-vento-flores"
date: 2026-12-22
draft: false
math: true
---

El examen tiene dos partes: doce preguntas (parte A) y dos problemas (parte B).
Aquí los problemas de la parte B son los números 13 y 14.

## Problema 1

Describir cualitativamente el origen físico de las bandas de energía electrónica
en sólidos.

{{< details "Solución" >}}

En un átomo aislado los electrones tienen niveles de energía discretos. Al
acercar $N$ átomos iguales, las funciones de onda de átomos vecinos se
superponen y el electrón puede pasar de uno a otro. Cada nivel atómico, que
estaba repetido $N$ veces con la misma energía, se separa entonces en $N$
niveles distintos. Como $N \sim 10^{23}$, esos niveles quedan tan juntos que
forman una banda continua. Cuanto mayor es la superposición, más ancha es la
banda: las de los electrones de valencia son anchas y las de los electrones
internos son muy angostas.

La misma conclusión se obtiene desde los electrones libres. El potencial
periódico de los iones difracta las ondas que cumplen la condición de Bragg y
abre intervalos de energía sin estados entre una banda y la siguiente.

{{< /details >}}

## Problema 2

¿Cómo contribuyen los electrones libres del modelo cuántico a la capacidad
calorífica y en qué se diferencia del modelo Drude?

{{< details "Solución" >}}

En el modelo de Drude los electrones son un gas clásico y cada uno aporta
$\frac32k_B$, sin importar la temperatura:

$$
c_v^{\text{Drude}} = \frac32\,nk_B.
$$

En el modelo cuántico (Sommerfeld) el principio de exclusión solo permite que se
exciten los electrones que están a una distancia de unos $k_BT$ del nivel de
Fermi. Son una fracción de orden $T/T_F$ del total, y cada uno gana una energía
de orden $k_BT$. El cálculo completo da

$$
c_v = \frac{\pi^2}{2}\left(\frac{T}{T_F}\right)nk_B = \gamma T.
$$

La contribución es lineal en $T$ y, a temperatura ambiente, unas cien veces
menor que la de Drude, porque $T_F \sim 10^4$ a $10^5\ \text{K}$. Por eso los
metales tienen casi la misma capacidad calorífica que los aislantes, salvo a
pocos kelvin, donde el término $\gamma T$ supera al término $AT^3$ de la red.

{{< /details >}}

## Problema 3

¿Cuál es la forma de la solución general de la ecuación de Schrödinger para un
potencial que tiene la periodicidad de la red?

{{< details "Solución" >}}

La da el teorema de Bloch. Si $U(\vec r + \vec R) = U(\vec r)$ para todo vector
$\vec R$ de la red, las soluciones se pueden escribir como una onda plana por
una función con la periodicidad de la red:

$$
\psi_{n\vec k}(\vec r) = e^{i\vec k\cdot\vec r}\,u_{n\vec k}(\vec r), \qquad u_{n\vec k}(\vec r + \vec R) = u_{n\vec k}(\vec r).
$$

De forma equivalente, $\psi_{n\vec k}(\vec r + \vec R) = e^{i\vec k\cdot\vec
R}\,\psi_{n\vec k}(\vec r)$. El índice $n$ señala la banda y $\vec k$ se puede
tomar en la primera zona de Brillouin.

{{< /details >}}

## Problema 4

¿Cuál es la causa de la existencia de _gaps_ de energía en las bandas
electrónicas en un modelo cuántico?

{{< details "Solución" >}}

La causa es la difracción de los electrones en el potencial periódico de los
iones. En el borde de la zona de Brillouin, $k = \pm\pi/a$ en una dimensión, la
onda cumple la condición de Bragg. Las ondas $e^{i\pi x/a}$ y $e^{-i\pi x/a}$
tienen la misma energía libre y el potencial las mezcla. Las soluciones son dos
ondas estacionarias:

$$
\psi_+ \propto \cos\frac{\pi x}{a}, \qquad \psi_- \propto \operatorname{sen}\frac{\pi x}{a}.
$$

La primera concentra la carga sobre los iones, donde el potencial es más bajo, y
la segunda entre ellos. Sus energías son distintas aunque el número de onda sea
el mismo, y entre las dos no hay ningún estado. Si $U_G$ es la componente de
Fourier del potencial para el vector $\vec G$ de esa difracción, el ancho del
_gap_ es, en primera aproximación,

$$
E_g = 2|U_G|.
$$

{{< /details >}}

## Problema 5

La densidad de estados en el nivel de Fermi de un metal, $g(\varepsilon_F)$,
aparece en las ecuaciones que describen muchos fenómenos físicos, tales como la
capacidad calorífica electrónica, el paramagnetismo de Pauli, el
apantallamiento, la superconductividad, y otros. ¿Por qué es así?

{{< details "Solución" >}}

Porque en todos esos fenómenos la perturbación es pequeña comparada con
$\varepsilon_F$. Un electrón que está muy por debajo del nivel de Fermi no puede
responder: los estados a los que pasaría ya están ocupados y el principio de
exclusión lo impide. Solo responden los electrones que están cerca de
$\varepsilon_F$, y su número por unidad de volumen es $g(\varepsilon_F)$ por el
ancho de energía de la perturbación.

Por ejemplo, ese ancho es $k_BT$ para el calor, $\mu_BB$ para un campo magnético
y $e\phi$ para un potencial eléctrico. Así resultan

$$
c_v = \frac{\pi^2}{3}k_B^2T\,g(\varepsilon_F), \qquad \chi_{\text{Pauli}} = \mu_0\mu_B^2\,g(\varepsilon_F),
$$

y, para el apantallamiento de Thomas y Fermi, $k_0^2 =
e^2g(\varepsilon_F)/\varepsilon_0$. En la superconductividad, la temperatura
crítica depende de $g(\varepsilon_F)$ por el número de electrones que pueden
formar pares.

{{< /details >}}

## Problema 6

¿Cuál es la velocidad de los electrones que contribuyen a la corriente eléctrica
en el modelo cuántico? ¿Qué tan alto es comparado con la velocidad en el modelo
de Drude y cómo esto depende de la temperatura?

{{< details "Solución" >}}

Contribuyen los electrones que están en la superficie de Fermi, que se mueven
con la velocidad de Fermi

$$
v_F = \frac{\hbar k_F}{m} = \sqrt{\frac{2\varepsilon_F}{m}} \sim 10^6\ \text{m/s}.
$$

En el modelo de Drude la velocidad es la térmica clásica,

$$
v = \sqrt{\frac{3k_BT}{m}} \approx 1{,}2\times10^5\ \text{m/s}\quad (T = 300\ \text{K}).
$$

La velocidad de Fermi es unas diez veces mayor a temperatura ambiente. Además,
casi no depende de la temperatura, porque $T \ll T_F$, mientras que la de Drude
crece como $\sqrt T$ y se anula en $T = 0$.

No hay que confundir ninguna de las dos con la velocidad de arrastre que produce
el campo, $v_d = eE\tau/m$, que es mucho menor (en un cable común, menos de
$1\ \text{mm/s}$).

{{< /details >}}

## Problema 7

¿Cuál es la interpretación física (o varias interpretaciones) del vector de
onda, $\vec k$, para un estado electrónico en un sólido?

{{< details "Solución" >}}

- Es el número cuántico que clasifica los estados de Bloch según la simetría de
  traslación: al desplazarse un vector $\vec R$ de la red, la función de onda se
  multiplica por la fase $e^{i\vec k\cdot\vec R}$.
- $\hbar\vec k$ es el **momento cristalino**. No es el momento lineal del
  electrón, porque $\psi_{n\vec k}$ no es un estado propio de $\vec p$. En los
  choques con fonones o fotones se conserva salvo un vector $\hbar\vec G$ de la
  red recíproca. Por eso $\vec k$ y $\vec k + \vec G$ describen el mismo estado.
- Bajo fuerzas externas suaves cumple $\hbar\,d\vec k/dt = \vec F$, como si
  fuera un momento, y la velocidad del electrón es $\vec v = \nabla_{\vec
  k}\,\varepsilon_n(\vec k)/\hbar$.
- Para electrones libres sí coincide con $\vec p/\hbar$, y $2\pi/k$ es la
  longitud de onda de De Broglie.

{{< /details >}}

## Problema 8

¿Cuál es la relación de dispersión del fonón, es decir, la frecuencia de
vibración como una función del vector de onda $\omega(k)$, para una cadena
infinita de átomos con un átomo por celda?

{{< details "Solución" >}}

Con átomos de masa $M$, separados una distancia $a$ y unidos a sus primeros
vecinos por resortes de constante $K$,

$$
\omega(k) = 2\sqrt{\frac KM}\,\left|\operatorname{sen}\frac{ka}{2}\right|.
$$

Hay una sola rama, acústica. Para $ka \ll 1$ es lineal, $\omega =
a\sqrt{K/M}\,|k|$, como en el sonido, y en el borde de la zona, $k = \pm\pi/a$,
llega a su máximo $2\sqrt{K/M}$. La deducción está en el
[problema 14](#problema-14).

{{< /details >}}

## Problema 9

¿Cuál es la relación de dispersión del fonón para una red unidimensional con dos
átomos por celda unitaria? ¿Por qué se habla de ramas ópticas y ramas acústicas?

{{< details "Solución" >}}

Sean $M_1$ y $M_2$ las masas, $K$ la constante de los resortes entre primeros
vecinos y $a$ el lado de la celda. Hay dos frecuencias para cada $k$:

$$
\omega_\pm^2 = K\left(\frac{1}{M_1}+\frac{1}{M_2}\right) \pm K\sqrt{\Delta},
$$

$$
\Delta = \left(\frac{1}{M_1}+\frac{1}{M_2}\right)^2 - \frac{4}{M_1M_2}\operatorname{sen}^2\frac{ka}{2}.
$$

- **Rama acústica** ($\omega_-$). Se anula en $k = 0$ y es lineal para $k$
  pequeño, como una onda de sonido. Los dos átomos de la celda se mueven juntos,
  en el mismo sentido.
- **Rama óptica** ($\omega_+$). En $k = 0$ tiene una frecuencia finita,
  $\omega^2 = 2K(1/M_1 + 1/M_2)$, y los dos átomos se mueven en sentidos
  opuestos. En un cristal iónico esos átomos tienen cargas opuestas, así que la
  vibración crea un dipolo oscilante que se acopla con la luz, sobre todo en el
  infrarrojo. De ahí viene su nombre.

Entre las dos ramas hay un intervalo de frecuencias prohibidas si $M_1 \neq
M_2$.

{{< /details >}}

## Problema 10

¿Por qué el movimiento de los átomos en la cadena es el mismo cuando se añaden
múltiplos de $2\pi/a$, o se restan, al vector de onda?

{{< details "Solución" >}}

Porque la onda solo tiene sentido en las posiciones de los átomos, $x = na$. El
desplazamiento del átomo $n$ es $u_n = A\,e^{i(kna-\omega t)}$. Si se cambia $k$
por $k + 2\pi m/a$, con $m$ entero,

$$
e^{i(k+2\pi m/a)na} = e^{ikna}\,e^{2\pi imn} = e^{ikna},
$$

porque $mn$ es entero. Todos los átomos se mueven igual que antes, y $\omega$
también es la misma. La diferencia entre las dos ondas está solo en los puntos
entre átomos, donde no hay nada que vibre. Por eso bastan los valores de $k$ de
la primera zona de Brillouin, $-\pi/a \lt k \le \pi/a$.

{{< /details >}}

## Problema 11

Explique el significado y el uso de las condiciones de frontera periódicas para
describir las propiedades de los sólidos finitos.

{{< details "Solución" >}}

Consisten en pedir que la función de onda, o el desplazamiento de los átomos, se
repita al recorrer todo el cristal: $\psi(\vec r + N_i\vec a_i) = \psi(\vec r)$
para $i = 1, 2, 3$. En una dimensión equivale a unir los extremos de la cadena y
formar un anillo.

- **Significado.** Un sólido real tiene superficies, pero los átomos que están
  en ellas son una fracción muy pequeña, de orden $N^{-1/3}$. Las propiedades de
  volumen, como la capacidad calorífica o la conductividad, no dependen de lo
  que ocurre en el borde. Se puede elegir entonces la condición más cómoda, que
  elimina las superficies y conserva la simetría de traslación.
- **Uso.** Con ellas los estados son ondas viajeras y $\vec k$ toma valores
  discretos: en una dimensión, $k = 2\pi m/(Na)$. En la primera zona de
  Brillouin hay tantos valores de $\vec k$ como celdas tiene el cristal. Esto
  permite contar estados y cambiar las sumas por integrales, $\sum_{\vec k} \to
  V\int d^3k/(2\pi)^3$.

No sirven para estudiar fenómenos de superficie ni sólidos de pocos átomos.

{{< /details >}}

## Problema 12

¿Qué predicciones hace la llamada ley Dulong-Petit sobre la capacidad calorífica
de un sólido y su dependencia de la temperatura (y por qué)? ¿Cómo se compara
con el experimento?

{{< details "Solución" >}}

Predice que la capacidad calorífica molar es la misma para todos los sólidos
simples y no depende de la temperatura:

$$
C_V = 3N_Ak_B = 3R \approx 24{,}9\ \text{J/(mol K)}.
$$

La razón es el teorema clásico de equipartición. Cada átomo es un oscilador en
tres dimensiones, con tres términos cuadráticos de energía cinética y tres de
potencial. Cada término aporta $\frac12k_BT$, así que la energía por mol es $U =
3RT$.

El experimento coincide con la ley a temperaturas altas, mayores que la de Debye
$\Theta_D$. A temperatura ambiente se cumple bien en el plomo o el cobre, pero
falla en el diamante, cuya $\Theta_D$ es de unos $2000\ \text{K}$. Al bajar la
temperatura, $C_V$ disminuye y tiende a cero, como $T^3$ en los aislantes. La
explicación es cuántica: la energía de cada modo de vibración viene en cuantos
$\hbar\omega$, y los modos con $\hbar\omega \gg k_BT$ casi no se excitan.

{{< /details >}}

## Problema 13

Considere una red de Bravais cuadrada simple (2D) de parámetro de red $a$.

- a) Demuestre que la energía cinética de un electrón libre en una esquina de la
  primera zona de Brillouin es mayor, en un factor de 2, que la energía de un
  electrón en el punto medio de una cara lateral de la zona.
- b) ¿Cuál es el factor correspondiente en el caso de una red cúbica simple
  (3D)?

{{< details "Solución" >}}

**a)** La primera zona de Brillouin es el cuadrado $|k_x| \le \pi/a$, $|k_y| \le
\pi/a$. La esquina es $\vec k_e = (\pi/a, \pi/a)$ y el punto medio de un lado es
$\vec k_m = (\pi/a, 0)$. Con $\varepsilon = \hbar^2k^2/2m$,

$$
\varepsilon_e = \frac{\hbar^2}{2m}\left(\frac{\pi^2}{a^2}+\frac{\pi^2}{a^2}\right) = \frac{\hbar^2\pi^2}{ma^2},
$$

$$
\varepsilon_m = \frac{\hbar^2}{2m}\,\frac{\pi^2}{a^2} = \frac{\hbar^2\pi^2}{2ma^2}.
$$

Entonces $\varepsilon_e = 2\,\varepsilon_m$.

**b)** La zona es un cubo de lado $2\pi/a$. La esquina es $(\pi/a)(1, 1, 1)$ y
el centro de una cara es $(\pi/a)(1, 0, 0)$. Los cuadrados de sus módulos son
$3\pi^2/a^2$ y $\pi^2/a^2$, así que el factor es **3**.

{{< /details >}}

## Problema 14

Para una red unidimensional monoatómica donde se consideran solamente
interacciones entre primeros vecinos, la energía potencial viene dada por

$$
U^{\text{armo}} = \frac12K\sum_n\big\{u(na)-u[(n+1)a]\big\}^2, \qquad (1)
$$

donde $\phi_{xx}(a) = \phi_{xx}(-a) = K$. Demuestre que la relación de
dispersión de una red monoatómica unidimensional de parámetro de red $a$ viene
dada por

$$
\omega = \left(\frac{4K}{M}\right)^{1/2}\left|\operatorname{sen}\left(\frac{qa}{2}\right)\right|. \qquad (2)
$$

Haga un gráfico de la relación de dispersión. Calcule y grafique la velocidad de
grupo.

{{< details "Solución" >}}

**Relación de dispersión.** El desplazamiento $u(na)$ aparece en dos términos de
la suma, el de $n$ y el de $n-1$. La ecuación de movimiento del átomo $n$ es

$$
M\ddot u(na) = -\frac{\partial U^{\text{armo}}}{\partial u(na)},
$$

$$
M\ddot u(na) = -K\big\{2u(na)-u[(n-1)a]-u[(n+1)a]\big\}.
$$

Se prueba una onda, $u(na, t) = A\,e^{i(qna-\omega t)}$. Al dividir entre el
factor común queda

$$
M\omega^2 = K\left(2-e^{-iqa}-e^{iqa}\right) = 2K(1-\cos qa) = 4K\operatorname{sen}^2\frac{qa}{2}.
$$

Como $\omega \ge 0$,

$$
\omega = \left(\frac{4K}{M}\right)^{1/2}\left|\operatorname{sen}\frac{qa}{2}\right|.
$$

{{< img src="dispersion.png" alt="Relación de dispersión: omega contra q entre menos pi sobre a y pi sobre a, con máximo en los bordes de la zona" >}}

**Velocidad de grupo.** Para $0 \lt q \le \pi/a$,

$$
v_g = \frac{d\omega}{dq} = a\sqrt{\frac KM}\,\cos\frac{qa}{2},
$$

y para $q \lt 0$ tiene el signo contrario, porque $\omega$ es una función par.

{{< img src="velocidad.png" alt="Velocidad de grupo contra q: positiva y decreciente para q mayor que cero, negativa para q menor que cero, nula en los bordes" >}}

Cerca de $q = 0$ la velocidad de grupo es la del sonido, $a\sqrt{K/M}$, y
coincide con la de fase. En el borde de la zona, $q = \pm\pi/a$, es cero: los
átomos vecinos se mueven en oposición y la onda es estacionaria, así que no
transporta energía.

{{< /details >}}
