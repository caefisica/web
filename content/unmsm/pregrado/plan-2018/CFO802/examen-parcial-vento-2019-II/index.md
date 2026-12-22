---
title: "Física del Estado Sólido I: examen parcial 2019-II (Vento)"
layout: "exam"
exam: "Examen parcial (Vento)"
semester: "2019-II"
author: "jaime-francisco-vento-flores"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

En el modelo de Drude, la probabilidad de que un electrón sufra una colisión en
cualquier intervalo infinitesimal $dt$ es exactamente $dt/\tau$.

- (a) Demostrar que un electrón elegido al azar en un momento dado no colisiona
  durante los $t$ segundos precedentes con probabilidad $e^{-t/\tau}$. Demostrar
  que no debe tener colisión durante los siguientes $t$ segundos con la misma
  probabilidad.
- (b) Demostrar que la probabilidad de que el intervalo de tiempo entre dos
  colisiones sucesivas de un electrón caiga en el intervalo entre $t$ y $t+dt$
  es $(dt/\tau)e^{-t/\tau}$.
- (c) Demostrar, como una consecuencia de (a), que en cualquier momento el
  tiempo medio anterior a la última colisión (o a la siguiente colisión),
  promediado sobre todos los electrones, es $\tau$.

{{< details "Solución" >}}

**(a)** Sea $P(t)$ la probabilidad de que el electrón no choque durante los $t$
segundos siguientes. Para llegar sin choques hasta $t+dt$ tiene que llegar hasta
$t$ y no chocar en el intervalo $dt$, y lo que ocurre en $dt$ no depende del
pasado:

$$
P(t+dt) = P(t)\left(1-\frac{dt}{\tau}\right) \quad\Rightarrow\quad \frac{dP}{dt} = -\frac{P}{\tau}.
$$

Con $P(0) = 1$ resulta $P(t) = e^{-t/\tau}$.

Para los $t$ segundos anteriores el razonamiento es el mismo. Se dividen esos
$t$ segundos en $N$ intervalos de duración $t/N$. En cada uno la probabilidad de
no haber chocado es $1 - t/(N\tau)$, sin importar los demás, y

$$
\lim_{N\to\infty}\left(1-\frac{t}{N\tau}\right)^N = e^{-t/\tau}.
$$

**(b)** El electrón acaba de chocar en $t = 0$. Para que el choque siguiente
ocurra entre $t$ y $t+dt$ no debe chocar durante $t$ segundos, con probabilidad
$e^{-t/\tau}$, y debe chocar en el intervalo $dt$, con probabilidad $dt/\tau$.
Los dos sucesos son independientes, así que la probabilidad es el producto

$$
p(t)\,dt = \frac{dt}{\tau}\,e^{-t/\tau}.
$$

**(c)** Por (a), si se elige un electrón en un momento cualquiera, el tiempo que
falta para su siguiente choque queda entre $t$ y $t+dt$ con probabilidad
$e^{-t/\tau}\,dt/\tau$. Para el tiempo transcurrido desde el último choque vale
la misma distribución. El promedio es

$$
\langle t\rangle = \int_0^\infty t\,e^{-t/\tau}\,\frac{dt}{\tau} = \tau\int_0^\infty x\,e^{-x}\,dx = \tau.
$$

Entonces el tiempo medio entre el último choque y el siguiente, visto desde un
momento cualquiera, es $2\tau$, aunque por (b) el tiempo medio entre dos choques
sucesivos es $\tau$. No hay contradicción: al elegir un momento al azar es más
probable caer dentro de un intervalo largo que dentro de uno corto.

{{< /details >}}

## Problema 2

Los estados permitidos del gas de electrones libres, confinados dentro de un
cubo de arista $L$, son discretos.

- (a) Demostrar que el volumen en el espacio $k$ por estado permitido, $\vec k$,
  es $(2\pi/L)^3$.
- (b) Demostrar que el número de vectores de onda, $\vec k$, permitidos por
  unidad de volumen en el espacio $k$ (conocido, también, como densidad de
  niveles en el espacio $k$) es $V/(2\pi)^3$.

{{< details "Solución" >}}

**(a)** Las soluciones de la ecuación de Schrödinger libre son ondas planas,

$$
\psi_{\vec k}(\vec r) = \frac{1}{\sqrt V}\,e^{i\vec k\cdot\vec r}, \qquad V = L^3.
$$

Con condiciones de frontera periódicas, $\psi(x+L, y, z) = \psi(x, y, z)$ y lo
mismo en $y$ y en $z$. Esto exige

$$
e^{ik_xL} = e^{ik_yL} = e^{ik_zL} = 1,
$$

es decir,

$$
k_x = \frac{2\pi}{L}n_x, \qquad k_y = \frac{2\pi}{L}n_y, \qquad k_z = \frac{2\pi}{L}n_z,
$$

con $n_x$, $n_y$ y $n_z$ enteros. Los valores permitidos forman una red cúbica
simple en el espacio $k$, con distancia $2\pi/L$ entre puntos vecinos. A cada
punto le corresponde un cubo de esa arista, de volumen

$$
\Delta^3k = \left(\frac{2\pi}{L}\right)^3 = \frac{(2\pi)^3}{V}.
$$

**(b)** Una región de volumen $\Omega$ del espacio $k$, grande comparada con
$\Delta^3k$, contiene

$$
N = \frac{\Omega}{(2\pi)^3/V} = \frac{\Omega V}{(2\pi)^3}
$$

vectores de onda permitidos. Por unidad de volumen son $N/\Omega = V/(2\pi)^3$.
Si se cuenta el espín, cada $\vec k$ admite dos electrones y la densidad de
estados se duplica.

{{< /details >}}

## Problema 3

Considere un gas de electrones libres e independientes contenidos en un alambre
(un sistema unidimensional) de longitud $L$.

- a) ¿Cuál es la relación entre $n$ y $k_F$ en una dimensión?
- b) ¿Cuál es la relación entre $k_F$ y $r_S$ en una dimensión?
- c) Calcular la densidad de niveles de electrones libres, $g(\varepsilon)$, en
  una dimensión.

{{< details "Solución" >}}

**a)** Los valores permitidos son $k = 2\pi m/L$, con $m$ entero, y cada uno
admite dos electrones por el espín. En el estado fundamental se ocupan los que
cumplen $-k_F \lt k \lt k_F$:

$$
N = 2\,\frac{2k_F}{2\pi/L} = \frac{2k_FL}{\pi} \quad\Rightarrow\quad n = \frac{N}{L} = \frac{2k_F}{\pi}.
$$

**b)** En una dimensión, $r_S$ es la mitad de la longitud que le toca a cada
electrón, porque la «esfera» de radio $r_S$ es un segmento de longitud $2r_S$:

$$
2r_S = \frac{1}{n} \quad\Rightarrow\quad r_S = \frac{1}{2n} = \frac{\pi}{4k_F}, \qquad k_F = \frac{\pi}{4r_S}.
$$

**c)** El número de electrones por unidad de longitud con energía menor que
$\varepsilon = \hbar^2k^2/2m$ es

$$
n(\varepsilon) = \frac{2k}{\pi} = \frac{2}{\pi}\sqrt{\frac{2m\varepsilon}{\hbar^2}}.
$$

Al derivar se obtiene la densidad de niveles por unidad de longitud, con los dos
espines incluidos:

$$
g(\varepsilon) = \frac{dn}{d\varepsilon} = \frac{1}{\pi\hbar}\sqrt{\frac{2m}{\varepsilon}}, \qquad \varepsilon \gt 0,
$$

y $g(\varepsilon) = 0$ para $\varepsilon \lt 0$. A diferencia del caso de tres
dimensiones, $g$ diverge cuando $\varepsilon \to 0$. En el nivel de Fermi se
puede escribir $g(\varepsilon_F) = n/(2\varepsilon_F)$.

{{< /details >}}

## Problema 4

El cristal en dos dimensiones, 2D, mostrado en la figura, tiene tres tipos de
átomos. Encontrar:

- (a) la red de Bravais, la celda primitiva y la base correspondiente;
- (b) calcular los vectores primitivos de la red recíproca y mostrar la zona de
  Brillouin.

{{< img src="cristal.png" alt="Red cuadrada de lado a con tres tipos de átomos: en una fila se alternan B y A, y en la siguiente A y C" >}}

{{< details "Solución" >}}

**(a)** Al avanzar una distancia $a$ se pasa de un átomo B a uno A, así que
$a\,\hat x$ no es una traslación de la red. Tampoco lo es $a\,\hat x + a\,\hat
y$, que lleva de B a C. Las traslaciones más cortas que dejan igual al cristal
son $2a$ en cada dirección. La red de Bravais es cuadrada, de lado $2a$, con
vectores primitivos

$$
\vec a_1 = 2a\,\hat x, \qquad \vec a_2 = 2a\,\hat y.
$$

La celda primitiva es un cuadrado de área $4a^2$. La base tiene cuatro átomos:
uno B, dos A y uno C, en

$$
\text{B}: \vec 0, \qquad \text{A}: a\,\hat x, \qquad \text{A}: a\,\hat y, \qquad \text{C}: a\,\hat x + a\,\hat y.
$$

La fórmula del cristal es $\text{A}_2\text{BC}$.

{{< img src="celda.png" alt="Celda primitiva cuadrada de lado 2a con los vectores a1 y a2 desde un átomo B" >}}

**(b)** Los vectores de la red recíproca cumplen $\vec a_i\cdot\vec b_j =
2\pi\delta_{ij}$:

$$
\vec b_1 = \frac{\pi}{a}\,\hat x, \qquad \vec b_2 = \frac{\pi}{a}\,\hat y.
$$

La red recíproca también es cuadrada, de lado $\pi/a$. Las mediatrices de los
cuatro vectores más cortos, $\pm\vec b_1$ y $\pm\vec b_2$, limitan la primera
zona de Brillouin. Es el cuadrado

$$
-\frac{\pi}{2a} \le k_x \le \frac{\pi}{2a}, \qquad -\frac{\pi}{2a} \le k_y \le \frac{\pi}{2a}.
$$

Su área, $\pi^2/a^2$, es igual a $(2\pi)^2/(4a^2)$, como debe ser.

{{< img src="brillouin.png" alt="Red recíproca cuadrada de lado pi/a y primera zona de Brillouin, un cuadrado centrado en el origen" >}}

{{< /details >}}

## Problema 5

El $\text{SrTiO}_3$ cristaliza en la estructura de la perovskita, con el
estroncio, Sr, en los vértices del cubo de lado $a$, el titanio, Ti, en el
centro del cubo, y el oxígeno, O, en el centro de las caras del cubo.

{{< img src="perovskita.png" alt="Cubo de la perovskita: estroncio en los vértices, titanio en el centro y oxígeno en el centro de cada cara" >}}

- (a) Identificar la red de Bravais y la base para este cristal.
- (b) Escriba un conjunto de vectores primitivos para esta red.
- (c) Encuentre los vectores primitivos de la red recíproca.
- (d) Encuentre la zona de Brillouin.

{{< details "Solución" >}}

**(a)** Los vértices, el centro y las caras tienen átomos distintos, así que
ninguna traslación más corta que la arista deja igual al cristal. La red de
Bravais es **cúbica simple**, de lado $a$. El cubo tiene $8\times\frac18 = 1$
átomo de Sr, 1 de Ti y $6\times\frac12 = 3$ de O, lo que coincide con la
fórmula. La base tiene cinco átomos:

| Átomo | Posición                             |
| ----- | ------------------------------------ |
| Sr    | $\vec 0$                             |
| Ti    | $\frac a2(\hat x + \hat y + \hat z)$ |
| O     | $\frac a2(\hat x + \hat y)$          |
| O     | $\frac a2(\hat y + \hat z)$          |
| O     | $\frac a2(\hat x + \hat z)$          |

**(b)** Un conjunto de vectores primitivos es

$$
\vec a_1 = a\,\hat x, \qquad \vec a_2 = a\,\hat y, \qquad \vec a_3 = a\,\hat z.
$$

**(c)** El volumen de la celda es $\vec a_1\cdot(\vec a_2\times\vec a_3) = a^3$,
y

$$
\vec b_1 = 2\pi\,\frac{\vec a_2\times\vec a_3}{a^3} = \frac{2\pi}{a}\,\hat x.
$$

Del mismo modo, $\vec b_2 = (2\pi/a)\,\hat y$ y $\vec b_3 = (2\pi/a)\,\hat z$.
La red recíproca es cúbica simple, de lado $2\pi/a$.

**(d)** Los planos que cortan por la mitad y en ángulo recto a los seis vectores
más cortos, $\pm\vec b_1$, $\pm\vec b_2$ y $\pm\vec b_3$, limitan la primera
zona de Brillouin. Es un cubo de lado $2\pi/a$ centrado en el origen:

$$
|k_x| \le \frac{\pi}{a}, \qquad |k_y| \le \frac{\pi}{a}, \qquad |k_z| \le \frac{\pi}{a}.
$$

Su volumen es $(2\pi/a)^3 = (2\pi)^3/a^3$. Los puntos de alta simetría son
$\Gamma = (0, 0, 0)$, $X = (\pi/a)(1, 0, 0)$, $M = (\pi/a)(1, 1, 0)$ y $R =
(\pi/a)(1, 1, 1)$.

{{< /details >}}
