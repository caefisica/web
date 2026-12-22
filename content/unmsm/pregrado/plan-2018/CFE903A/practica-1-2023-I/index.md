---
title: "Teoría General de la Relatividad: práctica calificada 1, 2023-I"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2023-I"
original: "https://drive.google.com/file/d/15NdidQVq1gyBWLo1BqL1pwEro_PiUpj5/view"
date: 2026-12-22
draft: false
math: true
---

Se pueden usar libros y apuntes. Puntaje total: 20 puntos.

## Problema 1

Obtenga la matriz de rotación de Euler en el espacio euclidiano de tres
dimensiones (1 punto) y demuestre que es una transformación de Lorentz (3
puntos).

{{< details "Solución" >}}

**Matriz de Euler.** Una rotación general se compone de tres giros sucesivos de
los ejes: un ángulo $\phi$ alrededor de $z$, un ángulo $\theta$ alrededor del
nuevo eje $x$ y un ángulo $\psi$ alrededor del nuevo eje $z$. Las matrices de
los giros son

$$
R_z(\phi) = \begin{pmatrix} \cos\phi & \sin\phi & 0 \\ -\sin\phi & \cos\phi & 0 \\ 0 & 0 & 1 \end{pmatrix}
$$

$$
R_x(\theta) = \begin{pmatrix} 1 & 0 & 0 \\ 0 & \cos\theta & \sin\theta \\ 0 & -\sin\theta & \cos\theta \end{pmatrix}
$$

El producto $R = R_z(\psi)R_x(\theta)R_z(\phi)$ tiene las filas

$$
R_{1j} = (\cos\psi\cos\phi - \cos\theta\sin\phi\sin\psi,\; \cos\psi\sin\phi + \cos\theta\cos\phi\sin\psi,\; \sin\psi\sin\theta)
$$

$$
R_{2j} = (-\sin\psi\cos\phi - \cos\theta\sin\phi\cos\psi,\; -\sin\psi\sin\phi + \cos\theta\cos\phi\cos\psi,\; \cos\psi\sin\theta)
$$

$$
R_{3j} = (\sin\theta\sin\phi,\; -\sin\theta\cos\phi,\; \cos\theta)
$$

**Es de Lorentz.** Una transformación $x' = \Lambda x$ es de Lorentz si conserva
el intervalo, es decir, si $\Lambda^T\eta\Lambda = \eta$ con $\eta =
\operatorname{diag}(1,-1,-1,-1)$. La rotación no cambia el tiempo, así que

$$
\Lambda = \begin{pmatrix} 1 & 0 \\ 0 & R \end{pmatrix}, \qquad \Lambda^T\eta\Lambda = \begin{pmatrix} 1 & 0 \\ 0 & -R^TR \end{pmatrix}
$$

Cada giro cumple $R_z^TR_z = I$ y $R_x^TR_x = I$, porque $\cos^2 + \sin^2 = 1$.
Entonces

$$
R^TR = R_z(\phi)^T R_x(\theta)^T R_z(\psi)^T R_z(\psi) R_x(\theta) R_z(\phi) = I
$$

y $\Lambda^T\eta\Lambda = \eta$. Además $\det\Lambda = \det R = 1$ y
$\Lambda^0{}_0 = 1$, de modo que las rotaciones pertenecen al grupo de Lorentz
propio y ortocrono.

{{< /details >}}

## Problema 2

Formule y resuelva la paradoja de los mellizos en el marco de la relatividad
especial. (2 puntos)

{{< details "Solución" >}}

**Formulación.** El mellizo A se queda en la Tierra. El mellizo B viaja con
rapidez $v$ hasta una estrella a distancia $L$ y regresa con la misma rapidez.
Para A, el reloj de B marcha lento y B vuelve más joven. Pero, visto desde B, es
A quien se mueve, y parecería que A debe ser el más joven. Las dos conclusiones
no pueden ser ciertas cuando se reencuentran.

**Solución.** Las dos situaciones no son simétricas. A permanece siempre en un
mismo sistema inercial. B cambia de sistema inercial al dar la vuelta, y por eso
no puede aplicar la dilatación del tiempo como si todo el viaje ocurriera en uno
solo.

En el sistema de A el viaje dura $T_A = 2L/v$. El tiempo propio de B es la
longitud de su línea de mundo:

$$
T_B = \int\sqrt{1 - \frac{v^2}{c^2}}\,dt = T_A\sqrt{1 - \frac{v^2}{c^2}}
$$

de modo que B regresa más joven.

**La cuenta desde B.** En cada tramo B mide una distancia $L/\gamma$ y tarda
$L/(\gamma v)$. Durante ese tiempo atribuye al reloj de A, que se mueve, un
avance $L/(\gamma^2 v)$. En los dos tramos suma

$$
\frac{2L}{v}\left(1 - \frac{v^2}{c^2}\right)
$$

Al dar la vuelta cambia su línea de simultaneidad. Justo antes, el suceso de A
simultáneo con el giro ocurre en $t = L/v - vL/c^2$; justo después, en $t =
L/v + vL/c^2$. El salto es $2vL/c^2$. El total es

$$
\frac{2L}{v}\left(1 - \frac{v^2}{c^2}\right) + \frac{2vL}{c^2} = \frac{2L}{v} = T_A
$$

Los dos mellizos están de acuerdo: A envejece $T_A$ y B envejece $T_A/\gamma$.
No hay paradoja.

{{< /details >}}

## Problema 3

Obtenga los efectos Doppler clásico y relativista. (2 puntos)

{{< details "Solución" >}}

**Clásico.** La onda viaja con rapidez $v$ respecto del medio. La fuente emite
con periodo $T$ y se aleja del observador con rapidez $v_f$. Entre dos crestas
la fuente retrocede $v_fT$, así que la longitud de onda es $\lambda = (v +
v_f)T$. Si el observador se aleja de la fuente con rapidez $v_o$, las crestas se
le acercan con rapidez $v - v_o$. Entonces

$$
f' = \frac{v - v_o}{\lambda} = f\,\frac{v - v_o}{v + v_f}
$$

Si se acercan, se cambia el signo de la velocidad correspondiente. El resultado
depende por separado de $v_o$ y $v_f$, porque existe un medio.

**Relativista.** La luz no necesita medio y solo cuenta la velocidad relativa.
En el sistema del observador, la fuente se aleja con rapidez $v = \beta c$.
Emite con periodo propio $T_0$, que en ese sistema dura $\gamma T_0$. Entre dos
crestas la fuente se aleja $v\gamma T_0$, y la segunda cresta llega con ese
retraso adicional:

$$
T' = \gamma T_0 + \frac{v\gamma T_0}{c} = \gamma(1 + \beta)T_0
$$

$$
f' = \frac{f_0}{\gamma(1 + \beta)} = f_0\sqrt{\frac{1 - \beta}{1 + \beta}}
$$

Si la fuente se acerca, se cambia $\beta$ por $-\beta$. Si su velocidad forma un
ángulo $\theta$ con la dirección de la fuente al observador, la distancia cambia
en $-v\cos\theta\,\gamma T_0$ y

$$
f' = \frac{f_0}{\gamma(1 - \beta\cos\theta)}
$$

Para $\theta = 90^\circ$ queda $f' = f_0/\gamma$. Este **Doppler transversal**
proviene solo de la dilatación del tiempo y no existe en la teoría clásica. Para
$\beta \ll 1$ las dos expresiones se reducen a $f' \approx f_0(1 +
\beta\cos\theta)$.

{{< /details >}}

## Problema 4

Obtenga las ecuaciones de aberración de la luz clásica y relativista. Explique
en detalle el procedimiento seguido. (2 puntos)

{{< details "Solución" >}}

Una estrella se ve en la dirección que forma un ángulo $\theta$ con el eje $x$
en el sistema $S$. Un observador en $S'$ se mueve con velocidad $v = \beta c$ a
lo largo de $x$. La luz viaja desde la estrella hacia el observador, así que en
$S$ su velocidad es

$$
u_x = -c\cos\theta, \qquad u_y = -c\sin\theta
$$

Buscamos el ángulo $\theta'$ con el que la ve el observador en movimiento, dado
por $\tan\theta' = u'_y/u'_x$.

**Clásica.** Con la transformación de Galileo, $u'_x = u_x - v$ y $u'_y = u_y$.
Por tanto

$$
\tan\theta' = \frac{\sin\theta}{\cos\theta + \beta}
$$

**Relativista.** Con la composición relativista de velocidades:

$$
u'_x = \frac{u_x - v}{1 - u_xv/c^2} = -c\,\frac{\cos\theta + \beta}{1 + \beta\cos\theta}
$$

$$
u'_y = \frac{u_y}{\gamma(1 - u_xv/c^2)} = -\frac{c\sin\theta}{\gamma(1 + \beta\cos\theta)}
$$

La rapidez de la luz sigue siendo $c$ en $S'$, así que $u'_x = -c\cos\theta'$ y
$u'_y = -c\sin\theta'$. Resulta

$$
\cos\theta' = \frac{\cos\theta + \beta}{1 + \beta\cos\theta}, \qquad \sin\theta' = \frac{\sin\theta}{\gamma(1 + \beta\cos\theta)}
$$

$$
\tan\theta' = \frac{\sin\theta}{\gamma(\cos\theta + \beta)}
$$

La diferencia con el resultado clásico es el factor $\gamma$, un efecto de orden
$\beta^2$. En ambos casos $\theta' \lt \theta$: la estrella parece desplazada
hacia la dirección del movimiento. Para una estrella en $\theta = 90^\circ$ el
desvío es $\sin\alpha = \beta$ en la relatividad y $\tan\alpha = \beta$ en la
teoría clásica. Con la velocidad orbital de la Tierra, $\beta \approx 10^{-4}$,
equivale a unos 20,5 segundos de arco.

{{< /details >}}

## Problema 5

La figura muestra un tren de longitud en reposo $L$ desplazarse con rapidez $V$
en la dirección positiva del eje X. Dentro del tren, otra persona está de pie
observando un niño correr hacia ella con rapidez $u$.

{{< img src="tren.png" alt="Tren que avanza hacia la derecha con rapidez V respecto de un observador en tierra; dentro, un niño corre hacia la derecha con rapidez u hacia una persona de pie" >}}

- a) Si la persona de pie dentro del tren observa que el niño se cansa y se
  detiene luego de un tiempo $\Delta t$, determine cuánto tiempo demora el niño
  en detenerse con respecto a un observador en reposo fuera del tren. (0,5
  puntos)
- b) Determine la longitud del tren con respecto a un observador en reposo fuera
  del tren. (0,5 puntos)
- c) Determine la velocidad del niño con respecto a un observador en reposo
  fuera del tren. (0,5 puntos)
- d) Si un observador en reposo fuera del tren observa que el niño corre durante
  un tiempo $\Delta T$, determine el tiempo propio transcurrido para el niño
  durante todo su recorrido. (0,5 puntos)

{{< details "Solución" >}}

Sea $\gamma_V = 1/\sqrt{1 - V^2/c^2}$. La rapidez $u$ es la que mide la persona
dentro del tren.

**a)** En el sistema del tren el niño corre durante $\Delta t$ y avanza $\Delta
x = u\,\Delta t$. Empezar y detenerse son dos sucesos en lugares distintos del
tren, así que no basta con multiplicar por $\gamma_V$. La transformación de
Lorentz da

$$
\Delta T = \gamma_V\left(\Delta t + \frac{V\Delta x}{c^2}\right) = \frac{1 + uV/c^2}{\sqrt{1 - V^2/c^2}}\,\Delta t
$$

**b)** El tren se ve contraído:

$$
L' = L\sqrt{1 - \frac{V^2}{c^2}}
$$

**c)** Por la composición de velocidades, el niño se mueve hacia la derecha con

$$
w = \frac{u + V}{1 + uV/c^2}
$$

**d)** El tiempo propio del niño es $\Delta\tau = \Delta T\sqrt{1 - w^2/c^2}$.
Al reemplazar $w$ se obtiene

$$
\Delta\tau = \Delta T\,\frac{\sqrt{1 - u^2/c^2}\,\sqrt{1 - V^2/c^2}}{1 + uV/c^2}
$$

Es consistente con a): si $\Delta T$ es el tiempo hallado allí, queda
$\Delta\tau = \Delta t\sqrt{1 - u^2/c^2}$, la dilatación que mide la persona
dentro del tren.

{{< /details >}}

## Problema 6

Demuestre que la segunda ley de Newton es invariante ante transformaciones de
Galileo (0,5 puntos), mientras que la ecuación de onda no es invariante por
Galileo, pero es invariante ante transformaciones de Lorentz (2,5 puntos).

{{< details "Solución" >}}

**Newton y Galileo.** La transformación es $x' = x - Vt$, $y' = y$, $z' = z$,
$t' = t$. Al derivar dos veces, con $V$ constante,

$$
\frac{d^2\vec{r}\,'}{dt'^2} = \frac{d^2\vec{r}}{dt^2}
$$

En la mecánica clásica la masa no cambia y las fuerzas entre partículas dependen
de las posiciones relativas, que tampoco cambian. Entonces $\vec{F} = m\vec{a}$
implica $\vec{F}\,' = m\vec{a}\,'$.

**Onda y Galileo.** Partimos de

$$
\frac{\partial^2\phi}{\partial x^2} - \frac{1}{c^2}\frac{\partial^2\phi}{\partial t^2} = 0
$$

La regla de la cadena da

$$
\frac{\partial}{\partial x} = \frac{\partial}{\partial x'}, \qquad \frac{\partial}{\partial t} = \frac{\partial}{\partial t'} - V\frac{\partial}{\partial x'}
$$

y la ecuación se convierte en

$$
\left(1 - \frac{V^2}{c^2}\right)\frac{\partial^2\phi}{\partial x'^2} + \frac{2V}{c^2}\frac{\partial^2\phi}{\partial x'\partial t'} - \frac{1}{c^2}\frac{\partial^2\phi}{\partial t'^2} = 0
$$

Aparecen un término cruzado y un factor distinto, así que la forma no se
conserva.

**Onda y Lorentz.** Ahora $x' = \gamma(x - Vt)$ y $t' = \gamma(t - Vx/c^2)$, de
donde

$$
\frac{\partial}{\partial x} = \gamma\left(\frac{\partial}{\partial x'} - \frac{V}{c^2}\frac{\partial}{\partial t'}\right), \qquad \frac{\partial}{\partial t} = \gamma\left(\frac{\partial}{\partial t'} - V\frac{\partial}{\partial x'}\right)
$$

Al elevar al cuadrado y restar, los términos cruzados se cancelan:

$$
\frac{\partial^2}{\partial x^2} - \frac{1}{c^2}\frac{\partial^2}{\partial t^2} = \gamma^2\left(1 - \frac{V^2}{c^2}\right)\left(\frac{\partial^2}{\partial x'^2} - \frac{1}{c^2}\frac{\partial^2}{\partial t'^2}\right)
$$

Como $\gamma^2(1 - V^2/c^2) = 1$, la ecuación tiene la misma forma en los dos
sistemas. Las derivadas respecto de $y$ y $z$ no cambian, así que el resultado
vale en tres dimensiones.

{{< /details >}}

## Problema 7

Justifique por qué el grupo de rotaciones en 3 dimensiones es compacto, mientras
que el grupo de Lorentz no lo es. (1 punto)

{{< details "Solución" >}}

Un grupo de matrices es un subconjunto de $\mathbb{R}^{n^2}$. Es compacto si y
solo si es cerrado y acotado.

**Rotaciones.** El conjunto está definido por las ecuaciones $R^TR = I$ y $\det
R = 1$. Son condiciones continuas, así que es cerrado. La diagonal de $R^TR = I$
dice que

$$
\sum_i R_{ij}^2 = 1 \quad \text{para cada } j
$$

y por eso $|R_{ij}| \le 1$: es acotado. Entonces $SO(3)$ es compacto. Sus
parámetros son ángulos, que recorren intervalos finitos y cerrados.

**Lorentz.** El grupo contiene los boosts, por ejemplo con $\Lambda^0{}_0 =
\gamma = \cosh\zeta$, donde la rapidez hiperbólica $\zeta$ recorre todos los
reales. Cuando $v \to c$, $\gamma \to \infty$, y los elementos de la matriz
crecen sin límite. El grupo no es acotado y, por tanto, no es compacto.

En términos de la velocidad, el parámetro $v$ recorre el intervalo abierto $(-c,
c)$. El extremo $v = c$ no corresponde a ninguna transformación del grupo.

{{< /details >}}

## Problema 8

Obtener las componentes de la aceleración en relatividad especial y mostrar que
son cantidades absolutas. (2 puntos)

{{< details "Solución" >}}

Sea $S'$ un sistema que se mueve con velocidad $V$ a lo largo de $x$ respecto de
$S$. Definimos $D = 1 - u_xV/c^2$ y $\gamma = 1/\sqrt{1 - V^2/c^2}$. Las
velocidades se transforman según

$$
u'_x = \frac{u_x - V}{D}, \qquad u'_y = \frac{u_y}{\gamma D}, \qquad u'_z = \frac{u_z}{\gamma D}
$$

y el tiempo según $dt' = \gamma D\,dt$. Derivamos $u'_x$:

$$
\frac{du'_x}{dt} = \frac{a_xD + (u_x - V)a_xV/c^2}{D^2} = \frac{a_x(1 - V^2/c^2)}{D^2}
$$

Al dividir por $dt'/dt = \gamma D$ se obtiene la componente paralela:

$$
a'_x = \frac{a_x}{\gamma^3D^3}
$$

Del mismo modo, para las transversales:

$$
a'_y = \frac{1}{\gamma^2D^2}\left(a_y + \frac{u_yV}{c^2D}\,a_x\right)
$$

$$
a'_z = \frac{1}{\gamma^2D^2}\left(a_z + \frac{u_zV}{c^2D}\,a_x\right)
$$

**En qué sentido es absoluta.** Las componentes sí cambian de valor de un
sistema inercial a otro. Pero las fórmulas son lineales en $\vec{a}$ y no
contienen términos independientes. Por eso, si $\vec{a} = 0$ en un sistema
inercial, $\vec{a}\,' = 0$ en todos. Lo contrario también vale, porque la
transformación se puede invertir. Todos los observadores inerciales coinciden en
si una partícula acelera o no, algo que no ocurre con la velocidad.

Además, la aceleración propia $\alpha$, que es la que mide la partícula en su
sistema instantáneo de reposo, tiene el mismo valor para todos. Es el módulo de
la cuadriaceleración, que se calcula en el [problema 10](#problema-10).

{{< /details >}}

## Problema 9

Derive la ley de composición de la velocidad relativista usando la
representación matricial de transformaciones de Lorentz. (1 punto)

{{< details "Solución" >}}

Un boost a lo largo de $x$ con velocidad $v = \beta c$ actúa sobre $(ct, x)$ con
la matriz

$$
\Lambda(\beta) = \gamma\begin{pmatrix} 1 & -\beta \\ -\beta & 1 \end{pmatrix}
$$

Aplicamos primero el boost $\beta_1$ y luego el boost $\beta_2$:

$$
\Lambda(\beta_2)\Lambda(\beta_1) = \gamma_1\gamma_2\begin{pmatrix} 1 + \beta_1\beta_2 & -(\beta_1 + \beta_2) \\ -(\beta_1 + \beta_2) & 1 + \beta_1\beta_2 \end{pmatrix}
$$

El producto debe ser otro boost $\Lambda(\beta)$. Al comparar los elementos:

$$
\gamma = \gamma_1\gamma_2(1 + \beta_1\beta_2), \qquad \gamma\beta = \gamma_1\gamma_2(\beta_1 + \beta_2)
$$

El cociente de las dos igualdades es la ley de composición:

$$
\beta = \frac{\beta_1 + \beta_2}{1 + \beta_1\beta_2} \quad\Longrightarrow\quad v = \frac{v_1 + v_2}{1 + v_1v_2/c^2}
$$

Con $\beta = \tanh\zeta$ la misma ley dice que las rapideces hiperbólicas se
suman: $\zeta = \zeta_1 + \zeta_2$.

{{< /details >}}

## Problema 10

Obtener el producto escalar de dos cuadriaceleraciones. (1 punto)

{{< details "Solución" >}}

La cuadrivelocidad es $U^\mu = \gamma(c, \vec{u})$. Como $d\gamma/dt =
\gamma^3(\vec{u}\cdot\vec{a})/c^2$, la cuadriaceleración $A^\mu = dU^\mu/d\tau =
\gamma\,dU^\mu/dt$ resulta

$$
A^\mu = \left(\gamma^4\frac{\vec{u}\cdot\vec{a}}{c},\; \gamma^2\vec{a} + \gamma^4\frac{\vec{u}\cdot\vec{a}}{c^2}\,\vec{u}\right)
$$

Usamos la signatura $(+,-,-,-)$. Para dos partículas, 1 y 2, el producto es
$A_1\cdot A_2 = A_1^0A_2^0 - \vec{A}_1\cdot\vec{A}_2$. Con $k_i =
\gamma_i^2(\vec{u}_i\cdot\vec{a}_i)/c^2$,

$$
A_1\cdot A_2 = \gamma_1^2\gamma_2^2\left[c^2k_1k_2 - (\vec{a}_1 + k_1\vec{u}_1)\cdot(\vec{a}_2 + k_2\vec{u}_2)\right]
$$

Para el producto de una cuadriaceleración consigo misma, los términos se agrupan
en

$$
A\cdot A = -\gamma^4\left[a^2 + \gamma^2\frac{(\vec{u}\cdot\vec{a})^2}{c^2}\right]
$$

En el sistema instantáneo de reposo, $\vec{u} = 0$ y $A\cdot A = -\alpha^2$,
donde $\alpha$ es la aceleración propia. El producto es un escalar de Lorentz,
así que

$$
\alpha = \gamma^2\sqrt{a^2 + \gamma^2\frac{(\vec{u}\cdot\vec{a})^2}{c^2}}
$$

vale lo mismo en todos los sistemas inerciales. Si la velocidad y la aceleración
son paralelas, $\alpha = \gamma^3a$; si son perpendiculares, $\alpha =
\gamma^2a$.

{{< /details >}}
