---
title: "Rotaciones y momento angular"
description:
  "Las rotaciones en dos y tres dimensiones, la velocidad angular, qué es un
  vector, y la conservación del momento angular como consecuencia de una
  simetría."
lead:
  "Las rotaciones en dos y tres dimensiones, la velocidad angular, qué es un
  vector, y la conservación del momento angular como consecuencia de una
  simetría."
date: 2026-12-22T09:00:00-05:00
draft: false
weight: 60
toc: true
types: ["física"]
source: landi-mc-06
---

En el [capítulo
4]({{< relref "/apuntes/mecánica-analítica/4-momento-y-energía" >}}) viste que
la invariancia ante traslaciones en el tiempo conserva la energía, y que la
invariancia ante traslaciones en el espacio conserva el momento lineal. Falta la
tercera simetría: la invariancia ante **rotaciones**, que conserva el **momento
angular**.

Las rotaciones son algo más complicadas que las traslaciones. Por eso conviene
estudiarlas primero con calma.

## Rotaciones en dos dimensiones

Toma un vector del plano, $\vec r = (x, y)$. Sus componentes se escriben con su
longitud $r$ y su ángulo $\phi$:

$$
\begin{aligned}
x &= r \cos\phi, \\
y &= r \sin\phi.
\end{aligned} \tag{1}
$$

Ahora gira el vector un ángulo $\theta$ en sentido antihorario. Obtienes un
vector nuevo, $\vec r' = (x', y')$.

{{< svg
  src="rotacion.typ"
  alt="Vector r a un ángulo phi del eje x y vector r prima de igual longitud, girado un ángulo theta más"
  caption="El vector gira, su longitud no cambia." >}}

Lo que define a una rotación es que no cambia la longitud:

$$
{x'}^2 + {y'}^2 = x^2 + y^2. \tag{2}
$$

El vector nuevo tiene la misma longitud $r$ y su ángulo es $\phi + \theta$:

$$
\begin{aligned}
x' &= r \cos(\phi + \theta), \\
y' &= r \sin(\phi + \theta).
\end{aligned} \tag{3}
$$

Desarrolla el coseno y el seno de la suma, y reconoce $x$ e $y$ de la ecuación
(1):

$$
\boxed{\begin{aligned}
x' &= x \cos\theta - y \sin\theta, \\
y' &= x \sin\theta + y \cos\theta.
\end{aligned}} \tag{4}
$$

Esto es una **rotación activa**: fuiste tú quien giró el vector. Por convención,
$\theta > 0$ cuando el giro es antihorario.

¿Cómo se vuelve de $\vec r'$ a $\vec r$? No hace falta resolver el sistema.
Basta con girar un ángulo $-\theta$. Como el coseno es par y el seno impar,

$$
\begin{aligned}
x &= x' \cos\theta + y' \sin\theta, \\
y &= -x' \sin\theta + y' \cos\theta.
\end{aligned} \tag{5}
$$

### La matriz de rotación

Las ecuaciones (4) y (5) son lineales, así que se escriben mejor con matrices.
Trata a los vectores como columnas:

$$
\vec r = \begin{pmatrix} x \\ y \end{pmatrix}, \qquad
\vec r' = \begin{pmatrix} x' \\ y' \end{pmatrix}. \tag{6}
$$

Entonces (4) es

$$
\begin{pmatrix} x' \\ y' \end{pmatrix} =
\begin{pmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{pmatrix}
\begin{pmatrix} x \\ y \end{pmatrix}. \tag{7}
$$

La matriz que aparece es la **matriz de rotación**:

$$
\boxed{R(\theta) = \begin{pmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{pmatrix}.} \tag{8}
$$

Con ella la rotación se escribe de forma compacta,

$$
\vec r' = R(\theta) \, \vec r, \tag{9}
$$

o por componentes,

$$
x_i' = \sum_j R_{ij}(\theta) \, x_j. \tag{10}
$$

Las ecuaciones (4), (7), (9) y (10) dicen exactamente lo mismo.

La transformación inversa es

$$
\vec r = R(-\theta) \, \vec r'. \tag{11}
$$

Si reemplazas aquí la ecuación (9),

$$
\vec r = R(-\theta) \, R(\theta) \, \vec r, \tag{12}
$$

y como esto vale para cualquier $\vec r$,

$$
R(-\theta) \, R(\theta) = I = \begin{pmatrix} 1 & 0 \\ 0 & 1 \end{pmatrix}. \tag{13}
$$

Girar $\theta$ y luego $-\theta$ te deja donde empezaste. Es decir, $R(-\theta)$
es la inversa de $R(\theta)$. Pero mira la definición (8): al cambiar el signo
de $\theta$ solo cambian de signo los senos, y eso equivale a intercambiar filas
y columnas:

$$
R(-\theta) = \begin{pmatrix} \cos\theta & \sin\theta \\ -\sin\theta & \cos\theta \end{pmatrix} = R(\theta)^T. \tag{14}
$$

Por lo tanto,

$$
\boxed{R(\theta)^{-1} = R(\theta)^T.} \tag{15}
$$

Una matriz cuya inversa es su transpuesta se llama **matriz ortogonal**. Todas
las rotaciones, también en tres dimensiones, son matrices ortogonales.

### Por qué importan las matrices ortogonales

La transpuesta de un vector columna es un vector fila:

$$
\vec r^{\,T} = \begin{pmatrix} x & y \end{pmatrix}. \tag{16}
$$

Con ella el producto escalar es un producto de matrices:

$$
\vec r \cdot \vec r = \vec r^{\,T} \vec r. \tag{17}
$$

Compruébalo:

$$
\vec r^{\,T} \vec r = \begin{pmatrix} x & y \end{pmatrix} \begin{pmatrix} x \\ y \end{pmatrix} = x^2 + y^2. \tag{18}
$$

Recuerda que $(AB)^T = B^T A^T$. Entonces

$$
{\vec r'}^{\,T} \vec r' = (R \vec r)^T (R \vec r) = \vec r^{\,T} R^T R \, \vec r = \vec r^{\,T} \vec r. \tag{19}
$$

Las matrices ortogonales conservan la longitud de los vectores. Por eso
describen las rotaciones.

No toda matriz ortogonal es una rotación. Una reflexión en un espejo también
conserva las longitudes. Las rotaciones son las matrices ortogonales de
determinante $1$; las que incluyen una reflexión tienen determinante $-1$.

### Componer rotaciones

Si giras primero $\theta_1$ y después $\theta_2$, el resultado es un solo giro
de $\theta_1 + \theta_2$. Las matrices deben respetarlo:

$$
R(\theta_1) \, R(\theta_2) = R(\theta_1 + \theta_2). \tag{20}
$$

Multiplica las dos matrices y lo verás. El primer elemento, por ejemplo, es
$\cos\theta_1 \cos\theta_2 - \sin\theta_1 \sin\theta_2 = \cos(\theta_1 +
\theta_2)$.

De ahí se sigue que el orden no importa:

$$
R(\theta_1) \, R(\theta_2) = R(\theta_2) \, R(\theta_1). \tag{21}
$$

Se dice que las dos matrices **conmutan**. Es una propiedad especial de las
rotaciones en dos dimensiones. En tres deja de ser cierta.

### Rotaciones infinitesimales

Como los giros se componen, puedes armar uno grande con muchos giros muy
pequeños. Y con los pequeños es más fácil trabajar. Para un ángulo pequeño
$\delta\theta$, a primer orden, $\sin\delta\theta \simeq \delta\theta$ y
$\cos\delta\theta \simeq 1$:

$$
R(\delta\theta) = \begin{pmatrix} 1 & -\delta\theta \\ \delta\theta & 1 \end{pmatrix} + \mathcal{O}(\delta\theta^2). \tag{22}
$$

La transformación (4) queda

$$
\begin{aligned}
x' &\simeq x - y \, \delta\theta, \\
y' &\simeq y + x \, \delta\theta,
\end{aligned} \tag{23}
$$

y los cambios de las coordenadas son

$$
\begin{aligned}
\delta x &= -y \, \delta\theta, \\
\delta y &= x \, \delta\theta.
\end{aligned} \tag{24}
$$

La respuesta es proporcional al estímulo, como siempre a primer orden.

## Rotaciones en tres dimensiones

En tres dimensiones hay que decir además alrededor de qué eje giras. El eje
puede ser $\hat x$, $\hat y$, $\hat z$ o cualquier otra dirección, dada por un
vector unitario $\hat n$. Una rotación necesita entonces **tres parámetros**:
dos para la dirección $\hat n$ y uno para el ángulo $\theta$.

También puedes contarlos por planos. En tres dimensiones hay tres planos
coordenados, $xy$, $yz$ y $xz$, y tres parámetros. En cuatro dimensiones hay
seis planos y harían falta seis. No es un juego: la relatividad trabaja en
cuatro dimensiones.

### Girar alrededor de z

La rotación en el plano $xy$ es una rotación alrededor del eje $z$. La
componente $z$ no cambia, y las otras dos cambian como en (4):

$$
\boxed{\begin{aligned}
x' &= x \cos\theta - y \sin\theta, \\
y' &= x \sin\theta + y \cos\theta, \\
z' &= z.
\end{aligned}} \tag{25}
$$

Su versión infinitesimal es

$$
\begin{aligned}
x' &= x - y \, \delta\theta, \\
y' &= y + x \, \delta\theta, \\
z' &= z.
\end{aligned} \tag{26}
$$

Esto se puede escribir con vectores, y ahí está la clave para girar alrededor de
otros ejes. Se usa el producto vectorial:

$$
\vec r' = \vec r + \delta\theta \, (\hat z \times \vec r). \tag{27}
$$

Compruébalo: $\hat z \times \vec r = (-y, \, x, \, 0)$, que es justo lo que pide
la ecuación (26).

La fórmula se lee sola. Contiene $\delta\theta$, cuánto giras, y $\hat z$,
alrededor de qué giras.

### Girar alrededor de los otros ejes

Para girar alrededor de $x$ cambia $\hat z$ por $\hat x$:

$$
\vec r' = \vec r + \delta\theta \, (\hat x \times \vec r). \tag{28}
$$

Como $\hat x \times \vec r = (0, \, -z, \, y)$,

$$
\begin{aligned}
x' &= x, \\
y' &= y - z \, \delta\theta, \\
z' &= z + y \, \delta\theta.
\end{aligned} \tag{29}
$$

Compara con (25) y (26). La rotación finita tiene que ser

$$
\begin{aligned}
x' &= x, \\
y' &= y \cos\theta - z \sin\theta, \\
z' &= y \sin\theta + z \cos\theta.
\end{aligned} \tag{30}
$$

Hay otra forma de llegar. Un giro alrededor de $x$ es igual a un giro alrededor
de $z$ con los ejes renombrados:

$$
x \to y, \qquad y \to z, \qquad z \to x. \tag{31}
$$

Esto es una **permutación cíclica**: cada letra pasa a la siguiente y la última
vuelve a la primera. Aplícala a (25) y obtienes (30). Siempre puedes pasar así
de un eje a otro, pero la permutación tiene que ser cíclica.

Falta el eje $y$. Como $\hat y \times \vec r = (z, \, 0, \, -x)$,

$$
\begin{aligned}
x' &= x + z \, \delta\theta, \\
y' &= y, \\
z' &= z - x \, \delta\theta,
\end{aligned} \tag{32}
$$

y la rotación finita es

$$
\begin{aligned}
x' &= x \cos\theta + z \sin\theta, \\
y' &= y, \\
z' &= -x \sin\theta + z \cos\theta.
\end{aligned} \tag{33}
$$

Si permutas las letras en (30) llegas a lo mismo. Las permutaciones cíclicas
ahorran trabajo y sirven para revisar cuentas.

### Las tres matrices

De (25), (30) y (33) salen las matrices de las rotaciones básicas:

$$
R_z(\theta) = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \\ \sin\theta & \cos\theta & 0 \\ 0 & 0 & 1 \end{pmatrix}, \tag{34}
$$

$$
R_x(\theta) = \begin{pmatrix} 1 & 0 & 0 \\ 0 & \cos\theta & -\sin\theta \\ 0 & \sin\theta & \cos\theta \end{pmatrix}, \tag{35}
$$

$$
R_y(\theta) = \begin{pmatrix} \cos\theta & 0 & \sin\theta \\ 0 & 1 & 0 \\ -\sin\theta & 0 & \cos\theta \end{pmatrix}. \tag{36}
$$

En las dos primeras se reconoce el bloque de la matriz (8). En $R_y$ el signo
menos está en la otra esquina. No es una errata: viene del orden cíclico.

### El orden importa

Las rotaciones alrededor de ejes distintos **no conmutan**:

$$
R_z(\theta_1) \, R_y(\theta_2) \neq R_y(\theta_2) \, R_z(\theta_1).
$$

Un ejemplo basta. Toma un vector a lo largo de $z$ y gíralo $\pi/2$ alrededor de
$y$ y $\pi/2$ alrededor de $z$. Si empiezas por $y$, el vector pasa a $x$ y
luego a $y$. Si empiezas por $z$, el primer giro no le hace nada y el segundo lo
lleva a $x$.

{{< svg
  src="orden.typ"
  alt="Arriba, el vector pasa de z a x y luego a y. Abajo, con los giros en el otro orden, se queda en z y luego pasa a x"
  caption="Los mismos dos giros, en distinto orden, terminan en lugares distintos." >}}

### Giro infinitesimal alrededor de cualquier eje

Los ejes cartesianos no tienen nada de especial. Para una dirección cualquiera
$\hat n$,

$$
\vec r' = \vec r + \delta\theta \, (\hat n \times \vec r). \tag{37}
$$

Conviene juntar el ángulo y la dirección en un solo vector:

$$
\delta\vec\theta = \delta\theta \, \hat n. \tag{38}
$$

Su dirección es el eje de giro y su magnitud, el ángulo girado. Entonces

$$
\boxed{\vec r' = \vec r + \delta\vec\theta \times \vec r,} \tag{39}
$$

es decir, el vector cambia en

$$
\boxed{\delta\vec r = \delta\vec\theta \times \vec r.} \tag{40}
$$

También se puede ver con geometría pura.

{{< svg
  src="giro.typ"
  alt="El vector r forma un ángulo alfa con el eje de giro y su punta avanza delta r sobre un círculo alrededor del eje"
  caption="La punta de r recorre un arco de radio r sen α." >}}

La punta del vector se mueve sobre un círculo de radio $r \sin\alpha$, donde
$\alpha$ es el ángulo entre $\vec r$ y el eje. El desplazamiento $\delta\vec r$
es perpendicular a $\vec r$ y al eje, y mide

$$
|\delta\vec r| = r \sin\alpha \, \delta\theta. \tag{41}
$$

Son justo la dirección y la magnitud de $\delta\vec\theta \times \vec r$.

### Los giros infinitesimales sí conmutan

Aplica dos giros seguidos, $\delta\vec\theta_1$ y luego $\delta\vec\theta_2$:

$$
\vec r'' = (\vec r + \delta\vec\theta_1 \times \vec r) + \delta\vec\theta_2 \times (\vec r + \delta\vec\theta_1 \times \vec r).
$$

El término $\delta\vec\theta_2 \times (\delta\vec\theta_1 \times \vec r)$ es de
segundo orden y se desprecia, porque la fórmula de partida ya era de primer
orden. Queda

$$
\vec r'' = \vec r + (\delta\vec\theta_1 + \delta\vec\theta_2) \times \vec r. \tag{42}
$$

La suma no depende del orden. Por eso tiene sentido tratar a $\delta\vec\theta$
como un vector, cosa que no se puede hacer con un giro finito.

## Velocidad angular

En un movimiento circular de radio $R$, el ángulo $\theta$ cambia con el tiempo.
La **velocidad angular** es

$$
\omega = \frac{d\theta}{dt} = \dot\theta, \tag{43}
$$

y se mide en rad/s. Cuando el ángulo cambia $d\theta$, la partícula avanza $R \,
d\theta$. Entonces

$$
v = R \, \dot\theta = R \omega. \tag{44}
$$

La ecuación (40) permite escribirlo con vectores. Divide entre $\delta t$ y
define

$$
\boxed{\vec\omega = \frac{\delta\vec\theta}{\delta t}.} \tag{45}
$$

Obtienes

$$
\boxed{\vec v = \vec\omega \times \vec r.} \tag{46}
$$

El vector $\vec\omega$ apunta a lo largo del eje de giro y puede cambiar de un
instante a otro.

La ecuación (46) da siempre una velocidad perpendicular a $\vec r$. Vale cuando
la distancia al origen no cambia, como en los puntos de un cuerpo rígido que
gira alrededor de un punto fijo. Si $r$ también cambia, falta sumar la parte de
la velocidad que va a lo largo de $\vec r$.

## Rotaciones pasivas

Hasta aquí giraste el vector. También puedes dejar quieto el vector y girar los
ejes. Eso es una **rotación pasiva**.

{{< svg
  src="pasiva.typ"
  alt="Un vector fijo r y dos sistemas de ejes, con los ejes prima girados en sentido antihorario a la izquierda y horario a la derecha"
  caption="El vector es el mismo. Lo que gira son los ejes." >}}

Ya no hay dos vectores, $\vec r$ y $\vec r'$. Hay uno solo, con componentes $(x,
y, z)$ en el sistema $K$ y $(x', y', z')$ en el sistema $K'$.

Esta diferencia es muy importante. El vector es un **objeto geométrico**: apunta
en una dirección del espacio y no necesita ejes para existir. Sus componentes,
en cambio, dependen de los ejes que elijas.

Mira el dibujo de la derecha. Si los ejes giran en sentido horario, el vector
queda más lejos de $x'$, igual que si lo hubieras girado a él en sentido
antihorario. De modo que girar los ejes un ángulo $\theta$ equivale a girar el
vector un ángulo $-\theta$.

Para ejes que giran en sentido antihorario, el dibujo de la izquierda,

$$
\boxed{\begin{aligned}
x' &= x \cos\theta + y \sin\theta, \\
y' &= -x \sin\theta + y \cos\theta, \\
z' &= z.
\end{aligned}} \tag{47}
$$

Es la ecuación (4) con $-\theta$ en lugar de $\theta$. La inversa es

$$
\begin{aligned}
x &= x' \cos\theta - y' \sin\theta, \\
y &= x' \sin\theta + y' \cos\theta.
\end{aligned} \tag{47'}
$$

## Qué es un vector

En matemáticas basta con tres números, $(a, b, c)$. En física se pide más. Esos
números son componentes, y al girar los ejes tienen que cambiar según la
ecuación (47). Si no lo hacen, no describen un vector.

Piensa en la fuerza

$$
\vec F = -\nabla U. \tag{48}
$$

Damos por hecho que es un vector porque escribimos el gradiente como si lo
fuera:

$$
\nabla U = \left( \frac{\partial U}{\partial x}, \, \frac{\partial U}{\partial y}, \, \frac{\partial U}{\partial z} \right). \tag{49}
$$

Pero no toda lista de tres cantidades sirve. Esta, por ejemplo, no es un vector:

$$
I = \left( \frac{\partial U}{\partial x}, \, \frac{\partial U}{\partial x}, \, \frac{\partial U}{\partial x} \right). \tag{50}
$$

Veamos primero el gradiente. Con la regla de la cadena y la ecuación (47'),

$$
\begin{aligned}
\frac{\partial U}{\partial x'} &= \frac{\partial U}{\partial x} \frac{\partial x}{\partial x'} + \frac{\partial U}{\partial y} \frac{\partial y}{\partial x'} = \frac{\partial U}{\partial x} \cos\theta + \frac{\partial U}{\partial y} \sin\theta, \\
\frac{\partial U}{\partial y'} &= \frac{\partial U}{\partial x} \frac{\partial x}{\partial y'} + \frac{\partial U}{\partial y} \frac{\partial y}{\partial y'} = -\frac{\partial U}{\partial x} \sin\theta + \frac{\partial U}{\partial y} \cos\theta.
\end{aligned}
$$

Las componentes de $\nabla U$ cambian exactamente como en (47). Es un vector, y
$\vec F$ también.

Ahora $I$. Su primera componente en los ejes nuevos sería

$$
I_{x'} = \frac{\partial U}{\partial x'} = \frac{\partial U}{\partial x} \cos\theta + \frac{\partial U}{\partial y} \sin\theta,
$$

pero $\partial U / \partial y$ ni siquiera aparece en $I$. No hay forma de
escribirla con las componentes viejas, así que $I$ no es un vector.

Como el gradiente cambia bien para cualquier función, se dice que

$$
\nabla = \left( \frac{\partial}{\partial x}, \, \frac{\partial}{\partial y}, \, \frac{\partial}{\partial z} \right) \tag{51}
$$

es un **operador vectorial**.

### Escalares

Una cantidad que no cambia al rotar es un **escalar**. El producto de dos
vectores lo es:

$$
\vec A \cdot \vec B = \text{escalar}. \tag{52}
$$

Para verlo usa (47) en las componentes de los dos vectores:

$$
\begin{aligned}
A_x' B_x' &= A_x B_x \cos^2\theta + A_y B_y \sin^2\theta + (A_x B_y + A_y B_x) \sin\theta \cos\theta, \\
A_y' B_y' &= A_x B_x \sin^2\theta + A_y B_y \cos^2\theta - (A_x B_y + A_y B_x) \sin\theta \cos\theta, \\
A_z' B_z' &= A_z B_z.
\end{aligned}
$$

Al sumar, los términos cruzados se cancelan y queda $A_x B_x + A_y B_y + A_z
B_z$. El valor es el mismo en los dos sistemas.

Como $\nabla$ es un vector, la divergencia de un campo $\vec E$ también es un
escalar:

$$
\nabla \cdot \vec E = \text{escalar}. \tag{53}
$$

### El producto vectorial

Toma ahora

$$
\vec C = \vec A \times \vec B, \tag{54}
$$

con componentes

$$
\begin{aligned}
C_x &= A_y B_z - A_z B_y, \\
C_y &= A_z B_x - A_x B_z, \\
C_z &= A_x B_y - A_y B_x.
\end{aligned} \tag{55}
$$

La primera componente en los ejes nuevos es

$$
\begin{aligned}
C_x' &= A_y' B_z' - A_z' B_y' \\
&= (-A_x \sin\theta + A_y \cos\theta) B_z - A_z (-B_x \sin\theta + B_y \cos\theta) \\
&= C_x \cos\theta + C_y \sin\theta,
\end{aligned}
$$

que es la regla correcta. Las otras dos se comprueban igual. Ante rotaciones,
$\vec A \times \vec B$ se comporta como un vector.

Hay una diferencia, y aparece con la **inversión**, que cambia el signo de todas
las componentes:

$$
\vec A \to -\vec A. \tag{56}
$$

Una inversión no es un giro de $180^\circ$. Un giro puede cambiar el signo de
$x$ y de $y$, pero nunca el de las tres componentes a la vez.

Al invertir, los vectores $\vec A$ y $\vec B$ cambian de signo. Su producto
vectorial no:

$$
\vec C \to (-\vec A) \times (-\vec B) = \vec C.
$$

Por eso se le llama **pseudovector** o **vector axial**.

Con los escalares pasa algo parecido. Al invertir, $\vec A \cdot \vec B$ no
cambia, pero el producto triple sí:

$$
\vec G \cdot (\vec A \times \vec B) \to -\vec G \cdot (\vec A \times \vec B).
$$

Es un **pseudoescalar**. Estas cantidades aparecen en la teoría de la
interacción electrodébil.

## Momento angular

Ya puedes estudiar la simetría que faltaba. Considera $N$ partículas que
interactúan:

$$
\mathcal{L} = \sum_a \frac{1}{2} m_a v_a^2 - U(\vec r_1, \ldots, \vec r_N). \tag{57}
$$

¿Qué pasa si giras todo el sistema un ángulo infinitesimal? Cada posición cambia
según (40):

$$
\begin{aligned}
\vec r_a' &= \vec r_a + \delta\vec r_a, \\
\delta\vec r_a &= \delta\vec\theta \times \vec r_a.
\end{aligned} \tag{58}
$$

Las velocidades giran igual: $\delta\vec v_a = \delta\vec\theta \times \vec
v_a$. El lagrangiano nuevo es

$$
\mathcal{L}' \simeq \mathcal{L} + \sum_a \left\{ \frac{\partial \mathcal{L}}{\partial \vec r_a} \cdot \delta\vec r_a + \frac{\partial \mathcal{L}}{\partial \vec v_a} \cdot \delta\vec v_a \right\}. \tag{59}
$$

El sistema es invariante si $\mathcal{L}' = \mathcal{L}$, es decir, si

$$
\delta\mathcal{L} = \sum_a \left\{ \frac{\partial \mathcal{L}}{\partial \vec r_a} \cdot \delta\vec r_a + \frac{\partial \mathcal{L}}{\partial \vec v_a} \cdot \delta\vec v_a \right\} = 0. \tag{60}
$$

Usa las ecuaciones de Euler-Lagrange, $\partial \mathcal{L} / \partial \vec
r_a = \dot{\vec p}_a$, y la definición del momento, $\partial \mathcal{L} /
\partial \vec v_a = \vec p_a$. Los dos términos se juntan en una sola derivada:

$$
\begin{aligned}
\delta\mathcal{L} &= \sum_a \left\{ \dot{\vec p}_a \cdot (\delta\vec\theta \times \vec r_a) + \vec p_a \cdot (\delta\vec\theta \times \dot{\vec r}_a) \right\} \\
&= \frac{d}{dt} \sum_a \vec p_a \cdot (\delta\vec\theta \times \vec r_a).
\end{aligned} \tag{61}
$$

El producto triple no cambia al permutar sus vectores de forma cíclica, $\vec A
\cdot (\vec B \times \vec C) = \vec B \cdot (\vec C \times \vec A)$. Así puedes
sacar $\delta\vec\theta$:

$$
\delta\mathcal{L} = \delta\vec\theta \cdot \frac{d}{dt} \sum_a \vec r_a \times \vec p_a. \tag{62}
$$

La suma que aparece es el **momento angular**:

$$
\boxed{\vec J = \sum_a \vec r_a \times \vec p_a.} \tag{63}
$$

Con él,

$$
\delta\mathcal{L} = \delta\vec\theta \cdot \frac{d\vec J}{dt} = 0. \tag{64}
$$

Como esto vale para cualquier $\delta\vec\theta$, la derivada de $\vec J$ es
cero.

**Conservación del momento angular.** Si un sistema es invariante ante
rotaciones, su momento angular es constante:

$$
\vec J = \sum_a \vec r_a \times \vec p_a = \text{constante}. \tag{65}
$$

### Ejemplo: fuerza central

Para una partícula en un potencial que solo depende de la distancia,

$$
\mathcal{L} = \frac{1}{2} m v^2 - U(r).
$$

Tanto $r$ como $v$ son escalares, así que $\mathcal{L}$ no cambia al rotar y
$\vec J$ se conserva. De esto trata el [capítulo
siguiente]({{< relref "/apuntes/mecánica-analítica/7-fuerzas-centrales" >}}).

### Ejemplo: sistema aislado

En un sistema aislado el potencial solo depende de las distancias entre las
partículas:

$$
U = \frac{1}{2} \sum_{i \neq j} \Phi(|\vec r_i - \vec r_j|). \tag{66}
$$

Las distancias son escalares, así que $\vec J$ se conserva, igual que la energía
$E$ y el momento lineal $\vec P$. Las tres cantidades son **aditivas**. Si
juntas dos sistemas independientes,

$$
\begin{aligned}
E &= E_1 + E_2, \\
\vec P &= \vec P_1 + \vec P_2, \\
\vec J &= \vec J_1 + \vec J_2.
\end{aligned} \tag{67}
$$

En un sistema aislado cualquiera, estas son las cantidades aditivas que se
conservan sin que el tiempo aparezca en ellas. Son siete números: uno de la
energía, tres del momento lineal y tres del momento angular.

## El torque

Compara este resultado con la mecánica de Newton. Para una sola partícula,

$$
\frac{d\vec p}{dt} = \vec F. \tag{68}
$$

Multiplica los dos lados por $\vec r \times$:

$$
\vec r \times \frac{d\vec p}{dt} = \vec r \times \vec F. \tag{69}
$$

El lado izquierdo es la derivada de $\vec J = \vec r \times \vec p$, porque el
otro término, $\dot{\vec r} \times \vec p$, es cero: la velocidad y el momento
son paralelos. El lado derecho es el **torque**:

$$
\vec T = \vec r \times \vec F. \tag{70}
$$

Entonces

$$
\boxed{\frac{d\vec J}{dt} = \vec T.} \tag{71}
$$

La ley de conservación se puede decir de otra manera: si el torque es cero, el
momento angular se conserva.

¿Qué tiene que ver un torque nulo con la invariancia ante rotaciones? Vuelve a
la ecuación (60) con una sola partícula. El término de la velocidad es cero,
porque $\vec p$ es paralelo a $\vec v$. Y como $\partial \mathcal{L} / \partial
\vec r = \vec F$,

$$
\delta\mathcal{L} = \vec F \cdot (\delta\vec\theta \times \vec r) = \delta\vec\theta \cdot (\vec r \times \vec F),
$$

es decir,

$$
\boxed{\delta\mathcal{L} = \delta\vec\theta \cdot \vec T.} \tag{72}
$$

El torque mide cuánto responde el lagrangiano a un giro. Si es cero, el
lagrangiano no se entera del giro.

## Espín y momento angular orbital

¿Cómo cambia el momento angular entre dos sistemas inerciales? Parte de

$$
\vec J = \sum_a m_a \, \vec r_a \times \vec v_a. \tag{73}
$$

Si el sistema $K'$ se mueve con velocidad $\vec V$,

$$
\begin{aligned}
\vec r_a' &= \vec r_a - \vec V t, \\
\vec v_a' &= \vec v_a - \vec V.
\end{aligned} \tag{74}
$$

Reemplaza y desarrolla el producto:

$$
\begin{aligned}
\vec J' &= \sum_a m_a (\vec r_a - \vec V t) \times (\vec v_a - \vec V) \\
&= \vec J - \left( \sum_a m_a \vec r_a \right) \times \vec V - t \, \vec V \times \left( \sum_a m_a \vec v_a \right).
\end{aligned}
$$

La primera suma es $M \vec R$, con $M$ la masa total y $\vec R$ la posición del
centro de masa. La segunda es el momento total $\vec P$. Entonces

$$
\vec J' = \vec J - M \vec R \times \vec V - t \, \vec V \times \vec P. \tag{75}
$$

Elige ahora el sistema donde el conjunto está en reposo, $\vec P' = 0$. Ya viste
que su velocidad es $\vec V = \vec P / M$. El último término se anula y queda

$$
\boxed{\vec J = \vec J' + \vec R \times \vec P.} \tag{76}
$$

El primer término es el **momento angular intrínseco** o **espín**: el que tiene
el sistema aunque no vaya a ninguna parte. El segundo es el **momento angular
orbital**, que describe el movimiento del conjunto.

{{< svg
  src="espin.typ"
  alt="Un cuerpo en órbita con su espín inclinado y el momento orbital R por P perpendicular al plano de la órbita"
  caption="La Tierra gira sobre su eje y alrededor del Sol." >}}

La Tierra tiene los dos: $\vec J'$ por girar sobre su eje y $\vec R \times \vec
P$ por su órbita alrededor del Sol.

En 1925 se propuso que el electrón también tiene espín, y fue uno de los grandes
descubrimientos de la física. El electrón no es una bolita que gira. Su espín es
una propiedad fundamental, como su masa o su carga.
