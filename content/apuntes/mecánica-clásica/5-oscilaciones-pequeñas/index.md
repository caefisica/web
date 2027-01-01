---
title: "Oscilaciones pequeñas"
description:
  "Las oscilaciones alrededor del equilibrio, la aproximación cuadrática, los
  modos normales y las coordenadas normales de un sistema acoplado."
lead:
  "Las oscilaciones alrededor del equilibrio, la aproximación cuadrática, los
  modos normales y las coordenadas normales de un sistema acoplado."
date: 2026-12-31T12:00:00-05:00
draft: false
weight: 50
types: ["física"]
---

Casi todo lo que está quieto oscila un poco. Un edificio, una molécula, un
puente, un átomo en un cristal: cada uno descansa en un equilibrio, y cualquier
perturbación pequeña lo pone a vibrar alrededor de él. La razón de tanta
uniformidad es matemática, no física —cerca de un mínimo, todo potencial se
parece a una parábola, y un sistema cerca del equilibrio se parece a un
oscilador.

Con varios grados de libertad la oscilación se reparte entre ellos de maneras
complicadas, pero hay una descomposición exacta: el movimiento es siempre una
suma de **modos normales**, oscilaciones colectivas en las que todas las partes
laten con una misma frecuencia. Encontrarlos es un problema de álgebra lineal, y
es el tema de este capítulo.

## La aproximación cuadrática

Un punto de equilibrio $q_0$ es una configuración donde el sistema puede
quedarse quieto: allí la fuerza generalizada se anula,

$$
\left.\frac{\partial U}{\partial q_i}\right|_{q_0}=0. \tag{1}
$$

Midiendo los desplazamientos desde el equilibrio, $x_i=q_i-q_{0i}$, el potencial
se desarrolla en serie:

$$
U=U(q_0)+\sum_i\left.\frac{\partial U}{\partial q_i}\right|_{q_0}x_i
+\frac12\sum_{i,j}\left.\frac{\partial^2 U}{\partial q_i\partial q_j}\right|_{q_0}x_ix_j+\dots \tag{2}
$$

El primer término es una constante que no cambia ninguna ecuación de movimiento,
y el segundo se anula por la condición de equilibrio. Sobrevive el término
cuadrático: para desplazamientos pequeños,

$$
U\approx\frac12\sum_{i,j}K_{ij}x_ix_j,
\qquad
K_{ij}=\left.\frac{\partial^2 U}{\partial q_i\partial q_j}\right|_{q_0}. \tag{3}
$$

La energía cinética es en general cuadrática en las velocidades, con
coeficientes que pueden depender de las coordenadas. Como las desviaciones son
pequeñas, basta evaluar esos coeficientes en el equilibrio:

$$
T\approx\frac12\sum_{i,j}M_{ij}\dot x_i\dot x_j. \tag{4}
$$

El lagrangiano de las oscilaciones pequeñas es entonces una forma cuadrática
exacta,

$$
\boxed{
L=\frac12\,\dot x^TM\dot x-\frac12\,x^TKx
} \tag{5}
$$

con $M$ y $K$ simétricas y constantes. Todo el problema físico —el sistema de
resortes, la molécula, el péndulo doble— quedó reducido a dos matrices.

## Las ecuaciones de movimiento

Las ecuaciones de Lagrange de (5) son lineales:

$$
M\ddot x=-Kx. \tag{6}
$$

Un sistema lineal con coeficientes constantes tiene soluciones exponenciales, y
en un equilibrio estable son oscilatorias. Se buscan las soluciones en las que
**todos los grados de libertad oscilan con la misma frecuencia**,

$$
x(t)=a\cos(\omega t+\varphi), \tag{7}
$$

con una amplitud vectorial $a$. Al sustituir, el coseno se cancela y queda un
problema algebraico:

$$
(K-\omega^2M)\,a=0. \tag{8}
$$

Es un problema de valores propios generalizado. Tiene solución no trivial solo
si

$$
\boxed{
\det(K-\omega^2M)=0
} \tag{9}
$$

la **ecuación secular**: un polinomio de grado $n$ en $\omega^2$ para $n$ grados
de libertad. Cada raíz $\omega_r^2$ da una **frecuencia propia**, y al volver a
(8) se obtiene su vector propio $a_r$, la forma del modo: en qué proporción
participa cada coordenada. La oscilación colectiva de frecuencia $\omega_r$ es
el **modo normal** $r$-ésimo, y el movimiento general es la superposición de
todos:

$$
x(t)=\sum_r A_r\,a_r\cos(\omega_r t+\varphi_r), \tag{10}
$$

con las $2n$ constantes $A_r$ y $\varphi_r$ fijadas por las condiciones
iniciales.

## Ejemplo: dos masas y tres resortes

Dos masas iguales $m$ descansan entre dos paredes, unidas por tres resortes
iguales de constante $k$ y longitud natural ajustada al equilibrio. Sus
desplazamientos desde el equilibrio son $x_1$ y $x_2$.

{{< svg src="resortes.typ" alt="Dos bloques en una mesa horizontal. El primero cuelga de un resorte anclado a la pared izquierda, un segundo resorte une los dos bloques y un tercero une el segundo bloque con la pared derecha." caption="Dos masas iguales unidas por tres resortes iguales. El modo lento oscilan juntas en la misma dirección; en el modo rápido se mueven en direcciones opuestas." >}}

El resorte central se estira $x_2-x_1$ y los externos $x_1$ y $x_2$, así que

$$
L=\frac12m\left(\dot x_1^2+\dot x_2^2\right)
-\frac12k\left[x_1^2+(x_2-x_1)^2+x_2^2\right], \tag{11}
$$

de donde

$$
M=\begin{pmatrix}m&0\\0&m\end{pmatrix},
\qquad
K=\begin{pmatrix}2k&-k\\-k&2k\end{pmatrix}. \tag{12}
$$

La ecuación secular es

$$
\det\begin{pmatrix}2k-\omega^2m&-k\\-k&2k-\omega^2m\end{pmatrix}
=(2k-\omega^2m)^2-k^2=0, \tag{13}
$$

así que $2k-\omega^2m=\pm k$ y las dos frecuencias propias son

$$
\omega_1^2=\frac{k}{m},
\qquad
\omega_2^2=\frac{3k}{m}. \tag{14}
$$

¿Qué forma tiene cada modo? Para $\omega_1$, la ecuación (8) da $ka_1-ka_2=0$:
las amplitudes son iguales, $a^{(1)}\propto(1,1)$. Las dos masas se mueven
juntas en la misma dirección y el resorte central ni se estira —por eso el modo
es lento, cada masa siente solo su resorte externo. Para $\omega_2$ sale
$-ka_1-ka_2=0$: amplitudes opuestas, $a^{(2)}\propto(1,-1)$. Las masas se mueven
en direcciones contrarias, el resorte central se estira el doble y la
restauración es mayor —el modo rápido.

El movimiento general es la suma de ambos,

$$
\begin{aligned}
x_1&=A\cos(\omega_1t+\varphi_1)+B\cos(\omega_2t+\varphi_2),\\
x_2&=A\cos(\omega_1t+\varphi_1)-B\cos(\omega_2t+\varphi_2),
\end{aligned} \tag{15}
$$

y puede ser tan irregular como se quiera —pero siempre es exactamente dos
osciladores independientes disfrazados. Si el arranque excita un solo modo, la
oscilación es colectiva y periódica; si excita los dos, el movimiento se
transfiere de una masa a la otra y vuelve, el latido característico de los
sistemas acoplados.

## Las coordenadas normales

Hay una manera de ver el resultado sin resolver nada más. Las combinaciones

$$
Q_1=x_1+x_2,
\qquad
Q_2=x_1-x_2 \tag{16}
$$

miden exactamente el contenido de cada modo: $Q_1$ es el movimiento colectivo y
$Q_2$ el relativo. En estas variables el lagrangiano se separa,

$$
L=\frac m4\left(\dot Q_1^2+\dot Q_2^2\right)
-\frac k4\left(Q_1^2+3Q_2^2\right), \tag{17}
$$

en dos osciladores independientes de frecuencias $\sqrt{k/m}$ y $\sqrt{3k/m}$.
Ese es el teorema general: siempre existen **coordenadas normales** —una
combinación lineal de las originales— en las que el lagrangiano es una suma de
osciladores independientes, uno por modo. Encontrar los modos normales y
encontrar las coordenadas normales es el mismo problema: cada coordenada normal
oscila con su frecuencia propia y no le habla a las demás.

En el ejemplo la simetría las delataba. En general no hay simetría y toca
resolver la ecuación secular —pero el resultado es el mismo: $n$ raíces, $n$
vectores propios, $n$ osciladores independientes escondidos en el sistema.

## Cuando el equilibrio no es evidente

En los problemas interesantes el lagrangiano no viene dado en forma cuadrática:
hay que encontrar el equilibrio y expandir. El procedimiento es siempre el mismo
y vale un ejemplo. Tómese

$$
L=\left(q_2\dot q_1^2+q_1\dot q_2^2\right)
-\left(\frac{1}{q_1q_2}+q_1+q_2\right). \tag{18}
$$

Primero el equilibrio: donde las derivadas del potencial se anulan,

$$
\frac{\partial U}{\partial q_1}=-\frac{1}{q_1^2q_2}+1=0,
\qquad
\frac{\partial U}{\partial q_2}=-\frac{1}{q_1q_2^2}+1=0, \tag{19}
$$

cuya única solución es $q_1=q_2=1$. Se escribe $q_i=1+x_i$ y se expande cada
término hasta segundo orden en los $x$ y sus velocidades —los términos
constantes se tiran, y aquí no hay términos lineales porque el punto es de
equilibrio:

$$
L\approx\dot x_1^2+\dot x_2^2-\left(x_1^2+x_2^2+x_1x_2\right). \tag{20}
$$

De aquí en adelante es el problema resuelto: $M$ proporcional a la identidad y
$K=\begin{pmatrix}2&1\\1&2\end{pmatrix}$. Los modos son otra vez la suma y la
diferencia,

$$
\omega_1^2=\frac32,
\qquad
\omega_2^2=\frac12, \tag{21}
$$

la oscilación simétrica rápida y la antisimétrica lenta. El trabajo de la
mecánica fue solo llegar a (20); el resto es álgebra lineal.

## Modos cero, degenerados y estabilidad

Tres cosas finas pueden pasar con las raíces de la ecuación secular.

**Una raíz nula**, $\omega^2=0$, no es una oscilación: la coordenada normal
correspondiente crece uniformemente con el tiempo. Señala una dirección en la
que el sistema puede desplazarse sin costo de energía —una translación o
rotación libre que el potencial no nota.

**Raíces repetidas** dan modos degenerados: cualquier combinación lineal de
ellos oscila con la misma frecuencia, y hay libertad para elegir la base.

**Una raíz negativa** es el fin de la aproximación: la solución crece
exponencialmente y el equilibrio era inestable. Por eso la condición de
estabilidad es que la forma cuadrática del potencial sea definida positiva en el
punto de equilibrio —un mínimo de verdad, no una silla. En sistemas con
acoplamientos cruzados aparecen condiciones explícitas: un acoplamiento
demasiado fuerte entre dos osciladores estables por separado puede
desestabilizar el conjunto.

## Problemas de práctica

- [Examen final
  2018-II]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2018-II#problema-25" >}}),
  problemas 25 y 26: frecuencias propias por la ecuación secular.
- [Examen final
  2018-II]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2018-II#problema-27" >}}),
  problema 27: tres grados de libertad con una frecuencia doble.
- [Examen final
  2018-II]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2018-II#problema-28" >}}),
  problemas 28 y 29: el equilibrio no es evidente; hay que encontrarlo y
  expandir, y el segundo tiene la razón áurea por punto de equilibrio.
- [Examen final
  2018-II]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2018-II#problema-30" >}}),
  problema 30: la ley de movimiento completa con condiciones iniciales.
- [Examen final
  2018-II]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2018-II#problema-31" >}}),
  problema 31: coordenadas normales por completar cuadrados, con un modo de
  frecuencia nula.
- [Examen final
  2018-II]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2018-II#problema-32" >}}),
  problemas 32 y 33: acoplamiento en el potencial y en la energía cinética, con
  sus condiciones de estabilidad.

## Preguntas

**1.** ¿Por qué el término lineal del desarrollo de $U$ se anula exactamente en
el equilibrio, y qué pasaría con las oscilaciones si no se anulara?

**2.** ¿Por qué las matrices $M$ y $K$ pueden tomarse simétricas sin perder
nada?

**3.** En el ejemplo de las dos masas, ¿por qué el modo en fase no nota el
resorte central? ¿Qué pasaría con su frecuencia si el resorte central fuera
mucho más blando que los externos?

**4.** Dos osciladores idénticos débilmente acoplados intercambian energía de
uno al otro. ¿Cómo se entiende ese latido como una superposición de los dos
modos normales?

**5.** ¿Por qué una raíz $\omega^2$ negativa no significa una frecuencia
imaginaria misteriosa sino el final de la aproximación?

**6.** Las coordenadas normales no son únicas cuando hay degeneración. ¿Qué
libertad exacta queda, y cómo se parece a la de los vectores propios degenerados
de una matriz simétrica?
