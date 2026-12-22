---
title: "Sistemas no inerciales"
description:
  "Qué fuerzas aparecen cuando mides desde un sistema que acelera o que gira: el
  ascensor, la fuerza centrífuga, la fuerza de Coriolis y el péndulo de
  Foucault."
lead:
  "Qué fuerzas aparecen cuando mides desde un sistema que acelera o que gira: el
  ascensor, la fuerza centrífuga, la fuerza de Coriolis y el péndulo de
  Foucault."
date: 2026-12-22T09:20:00-05:00
draft: false
weight: 80
toc: true
types: ["física"]
source: landi-mc-08
---

Hasta ahora has medido todo desde sistemas inerciales. Pero la Tierra gira, los
ascensores aceleran y los aviones también. En este capítulo describes el
movimiento desde un sistema de referencia acelerado. El método no cambia:
escribes el lagrangiano en las coordenadas nuevas y aplicas las ecuaciones de
Euler-Lagrange.

## Sistemas que aceleran en línea recta

Empieza con el lagrangiano de siempre,

$$
\mathcal{L} = \frac{1}{2} m v^2 - U(\vec r), \tag{1}
$$

donde $\vec r$ y $\vec v = \dot{\vec r}$ se miden desde un sistema inercial $K$.
Considera otro sistema $K'$, que se mueve respecto de $K$ de cualquier manera,
sin girar. Su origen está en $\vec R(t)$.

{{< svg
  src="marcos.typ"
  alt="Los ejes de K y de K prima, el vector R entre sus orígenes y los vectores r y r prima hacia la misma partícula"
  caption="La misma partícula, vista desde los dos sistemas." >}}

Del dibujo se lee

$$
\vec r = \vec r' + \vec R(t). \tag{2}
$$

La función $\vec R(t)$ es conocida. Si $K'$ también fuera inercial, tendrías

$$
\vec V = \dot{\vec R} = \text{constante}. \tag{3}
$$

Aquí interesa el caso contrario, en el que $K'$ acelera. Reemplaza $\vec v =
\vec v' + \vec V$ en el lagrangiano:

$$
\mathcal{L} = \frac{1}{2} m (v'^2 + 2 \vec v' \cdot \vec V + V^2) - U(\vec r' + \vec R).
$$

El término $\frac{1}{2} m V^2$ solo depende del tiempo y no afecta las
ecuaciones de movimiento. Sin él,

$$
\mathcal{L} = \frac{1}{2} m v'^2 + m \vec v' \cdot \vec V - U(\vec r' + \vec R). \tag{4}
$$

Las coordenadas generalizadas son ahora las de $\vec r'$. Calcula:

$$
\begin{aligned}
\frac{\partial \mathcal{L}}{\partial \vec v'} &= m \vec v' + m \vec V, \\
\frac{d}{dt} \left( \frac{\partial \mathcal{L}}{\partial \vec v'} \right) &= m \dot{\vec v}' + m \dot{\vec V}.
\end{aligned}
$$

Llama $\vec F'$ a la fuerza escrita en función de $\vec r'$:

$$
\vec F' = -\frac{\partial U}{\partial \vec r'}. \tag{5}
$$

La ecuación de movimiento es

$$
\boxed{m \frac{d \vec v'}{dt} = \vec F' - m \vec A,} \tag{6}
$$

donde $\vec A = \dot{\vec V} = \ddot{\vec R}$ es la aceleración del sistema
$K'$.

Aparece un término nuevo, $-m \vec A$. Se llama **fuerza ficticia**. Ningún
cuerpo la produce: sale de medir desde un sistema no inercial.

### El ascensor

El ejemplo clásico es la caída bajo la gravedad. Toma el sentido positivo hacia
abajo:

$$
m \frac{dv'}{dt} = m g - m A.
$$

Desde $K'$, la partícula parece caer con una aceleración $g - A$. Si $A = g$,

$$
m \frac{dv'}{dt} = 0.
$$

En un sistema que cae con aceleración $g$, es como si la gravedad no existiera.
Por eso flota quien va dentro de un ascensor en caída libre.

Ahora súbete a una balanza dentro del ascensor. No te mueves respecto de él, así
que la fuerza normal de la balanza equilibra a las otras:

$$
N = m (g - A).
$$

- Si el ascensor acelera hacia arriba, $A < 0$ y $N > m g$. Te sientes más
  pesado.
- Si acelera hacia abajo, $A > 0$ y $N < m g$. Te sientes más ligero.

Lo que cuenta es la aceleración, no la velocidad. Un ascensor que sube a
velocidad constante no cambia lo que marca la balanza.

Una persona en el suelo, en el sistema inercial $K$, llega a lo mismo por otro
camino. Para ella no hay fuerza ficticia, pero tú sí aceleras:

$$
m \frac{dv}{dt} = m g - N.
$$

Con $\dot v = A$ sale otra vez $N = m (g - A)$.

## Sistemas que giran

Supón ahora que $K'$ gira con velocidad angular $\omega$ alrededor del eje $z$,
y que los dos sistemas comparten el origen. Es una [rotación
pasiva]({{< relref "/apuntes/mecánica-analítica/6-rotaciones-y-momento-angular" >}}):
giran los ejes, no la partícula. Las coordenadas se relacionan así:

$$
\begin{aligned}
x' &= x \cos \omega t + y \sin \omega t, \\
y' &= -x \sin \omega t + y \cos \omega t, \\
z' &= z.
\end{aligned} \tag{7}
$$

El lagrangiano en $K$ es

$$
\mathcal{L} = \frac{1}{2} m v^2 - U. \tag{8}
$$

Para escribirlo con las coordenadas de $K'$, invierte (7). Basta con cambiar
$\omega t$ por $-\omega t$:

$$
\begin{aligned}
x &= x' \cos \omega t - y' \sin \omega t, \\
y &= x' \sin \omega t + y' \cos \omega t, \\
z &= z'.
\end{aligned} \tag{9}
$$

Deriva y agrupa:

$$
\begin{aligned}
\dot x &= (\dot x' - \omega y') \cos \omega t - (\dot y' + \omega x') \sin \omega t, \\
\dot y &= (\dot x' - \omega y') \sin \omega t + (\dot y' + \omega x') \cos \omega t.
\end{aligned}
$$

Al sumar los cuadrados, los productos cruzados se cancelan:

$$
\dot x^2 + \dot y^2 = (\dot x' - \omega y')^2 + (\dot y' + \omega x')^2.
$$

Con el vector $\vec\omega = (0, 0, \omega)$, todo cabe en una línea:

$$
\dot x^2 + \dot y^2 + \dot z^2 = (\dot{\vec r}' + \vec\omega \times \vec r')^2. \tag{10}
$$

El lagrangiano es

$$
\boxed{\mathcal{L} = \frac{1}{2} m (\dot{\vec r}' + \vec\omega \times \vec r')^2 - U(\vec r', t).} \tag{11}
$$

El potencial puede depender ahora del tiempo, porque la transformación (9)
contiene a $t$.

### Las ecuaciones de movimiento

Desarrolla el cuadrado:

$$
\mathcal{L} = \frac{1}{2} m \dot{\vec r}'^2 + m \dot{\vec r}' \cdot (\vec\omega \times \vec r') + \frac{1}{2} m (\vec\omega \times \vec r')^2 - U. \tag{12}
$$

Las derivadas respecto de la velocidad son

$$
\begin{aligned}
\frac{\partial \mathcal{L}}{\partial \dot{\vec r}'} &= m \dot{\vec r}' + m (\vec\omega \times \vec r'), \\
\frac{d}{dt} \left( \frac{\partial \mathcal{L}}{\partial \dot{\vec r}'} \right) &= m \ddot{\vec r}' + m (\vec\omega \times \dot{\vec r}').
\end{aligned} \tag{13}
$$

En la segunda línea se usó que $\vec\omega$ es constante. Si no lo fuera, habría
un término más, $m (\dot{\vec\omega} \times \vec r')$.

Falta la derivada respecto de la posición:

$$
\frac{\partial \mathcal{L}}{\partial \vec r'} = -\frac{\partial U}{\partial \vec r'} + \frac{\partial}{\partial \vec r'} \left[ m \dot{\vec r}' \cdot (\vec\omega \times \vec r') + \frac{1}{2} m (\vec\omega \times \vec r')^2 \right]. \tag{14}
$$

Son dos términos. En el primero usa la propiedad cíclica del producto mixto,

$$
\dot{\vec r}' \cdot (\vec\omega \times \vec r') = \vec r' \cdot (\dot{\vec r}' \times \vec\omega),
$$

y la derivada es inmediata:

$$
\frac{\partial}{\partial \vec r'} \left[ m \vec r' \cdot (\dot{\vec r}' \times \vec\omega) \right] = m \dot{\vec r}' \times \vec\omega.
$$

En el segundo usa

$$
(\vec\omega \times \vec r')^2 = \omega^2 r'^2 - (\vec\omega \cdot \vec r')^2.
$$

Entonces

$$
\frac{\partial}{\partial \vec r'} \left[ \frac{1}{2} m (\vec\omega \times \vec r')^2 \right] = m \omega^2 \vec r' - m (\vec\omega \cdot \vec r') \, \vec\omega.
$$

El lado derecho es un doble producto vectorial, porque

$$
\vec\omega \times (\vec\omega \times \vec r') = \vec\omega (\vec\omega \cdot \vec r') - \omega^2 \vec r'.
$$

Al juntar los dos términos,

$$
\frac{\partial \mathcal{L}}{\partial \vec r'} = -\frac{\partial U}{\partial \vec r'} + m \left[ \dot{\vec r}' \times \vec\omega - \vec\omega \times (\vec\omega \times \vec r') \right]. \tag{15}
$$

Iguala (13) con (15) y escribe $\dot{\vec r}' = \vec v'$. Hay un $\vec\omega
\times \vec v'$ en cada lado, y se suman:

$$
\boxed{m \ddot{\vec r}' = \vec F' - 2m \, \vec\omega \times \vec v' - m \, \vec\omega \times (\vec\omega \times \vec r').} \tag{16}
$$

Girar agrega dos fuerzas ficticias, y las dos tienen nombre:

$$
\boxed{\begin{aligned}
\text{fuerza centrífuga:} \quad & {-m} \, \vec\omega \times (\vec\omega \times \vec r') \\
\text{fuerza de Coriolis:} \quad & {-2m} \, \vec\omega \times \vec v'
\end{aligned}} \tag{17}
$$

## La fuerza centrífuga

La **fuerza centrífuga** siempre apunta hacia afuera, perpendicular al eje de
giro.

{{< svg
  src="centrifuga.typ"
  alt="El vector omega sobre el eje, el vector r prima inclinado y la fuerza centrífuga que se aleja del eje"
  caption="La fuerza centrífuga aleja del eje, no del origen." >}}

Es lo que sientes en un auto que toma una curva. Si $\vec\omega$ es
perpendicular a $\vec r'$, su magnitud es

$$
|m \, \vec\omega \times (\vec\omega \times \vec r')| = m \omega^2 r'. \tag{18}
$$

No la confundas con la fuerza **centrípeta**. Esa palabra viene del latín
_centrum_ y _petere_, «buscar el centro», y nombra a cualquier fuerza real que
tire hacia el centro. En una órbita, la gravedad es una fuerza centrípeta. La
centrífuga, en cambio, es ficticia y solo existe en el sistema que gira.

### La gravedad aparente

La Tierra gira, así que todo experimento hecho en ella ocurre en un sistema no
inercial. Su velocidad angular es

$$
\omega = 7{,}292 \times 10^{-5} \ \text{rad/s}, \tag{19}
$$

y su periodo,

$$
T = \frac{2\pi}{\omega} \approx 86\,165 \ \text{s} \approx 23 \ \text{h} \ 56 \ \text{min}. \tag{20}
$$

Es el **día sidéreo**: el tiempo de una vuelta respecto de las estrellas
lejanas. No llega a 24 horas porque la Tierra también avanza alrededor del Sol.
Después de una vuelta completa, todavía le falta girar un poco para volver a
mirar al Sol. El día de 24 horas incluye ese resto.

{{< svg
  src="sideral.typ"
  alt="La Tierra en dos puntos de su órbita; en el segundo ha dado una vuelta completa pero la flecha aún no apunta al Sol"
  caption="Entre 1 y 2 la Tierra dio una vuelta exacta. El avance en la órbita está muy exagerado." >}}

Aplica la ecuación (16) a un cuerpo que cae:

$$
m \ddot{\vec r}' = m \vec g - 2m \, \vec\omega \times \vec v' - m \, \vec\omega \times (\vec\omega \times \vec r'). \tag{21}
$$

Olvida por ahora la fuerza de Coriolis, que depende de la velocidad. Lo que
queda es una **gravedad aparente**:

$$
\vec g^\ast = \vec g - \vec\omega \times (\vec\omega \times \vec r'). \tag{22}
$$

{{< svg
  src="gravedad.typ"
  alt="La Tierra con el eje omega; en un punto a un ángulo theta del polo, g apunta al centro y el término centrífugo se aleja del eje"
  caption="La gravedad aparente es la suma de g y el término centrífugo, dibujado aquí mucho más grande de lo que es." >}}

Sea $\theta$ el ángulo medido desde el polo norte, la **colatitud**, y $R$ el
radio de la Tierra. La distancia al eje es $R \sin\theta$, de modo que

$$
|\vec\omega \times (\vec\omega \times \vec r')| = \omega^2 R \sin\theta. \tag{23}
$$

Este vector tiene una parte vertical y otra horizontal:

$$
-\vec\omega \times (\vec\omega \times \vec r') = \omega^2 R \sin\theta \left[ \sin\theta \, \hat r + \cos\theta \, \hat\theta \right].
$$

La parte vertical le quita peso al cuerpo. La horizontal lo empuja hacia el
ecuador:

$$
\begin{aligned}
g_v^\ast &= g - \omega^2 R \sin^2\theta, \\
g_h^\ast &= \omega^2 R \sin\theta \cos\theta.
\end{aligned} \tag{24}
$$

Con $R = 6371$ km,

$$
\omega^2 R \approx 34 \ \text{mm/s}^2. \tag{25}
$$

En los polos no hay ningún efecto. En el ecuador, $g_v^\ast$ es $34$ mm/s²
menor, una parte en 300. Según esta cuenta, esa es la diferencia entre el polo y
el ecuador.

La diferencia medida es de $52$ mm/s². El resto se debe a que la Tierra no es
una esfera, sino que está achatada en los polos. Por eso la gravedad ya sería
mayor en los polos aunque la Tierra no girara.

## La fuerza de Coriolis

La **fuerza de Coriolis**, $-2m \, \vec\omega \times \vec v'$, solo actúa sobre
cuerpos que se mueven respecto de la Tierra. Es perpendicular a la velocidad,
así que desvía al cuerpo sin cambiar su rapidez.

Supón que caminas hacia el norte.

- En el hemisferio norte, la fuerza apunta al este, a tu **derecha**.
- En el ecuador, $\vec v'$ es paralela a $\vec\omega$ y la fuerza es cero.
- En el hemisferio sur, la fuerza apunta al oeste, a tu **izquierda**.

La regla vale para cualquier dirección horizontal. La componente horizontal de
la fuerza desvía hacia la derecha en el hemisferio norte y hacia la izquierda en
el hemisferio sur.

{{< svg
  src="coriolis.typ"
  alt="Dos trayectorias vistas desde arriba: en el hemisferio norte se curva a la derecha y en el sur a la izquierda"
  caption="Vista desde arriba. En rojo, la fuerza de Coriolis." >}}

El efecto se ve en los ciclones. El aire corre hacia el centro, donde la presión
es baja, y se desvía en el camino. Por eso los ciclones giran en sentido
antihorario en el hemisferio norte y en sentido horario en el hemisferio sur.

Se suele decir que lo mismo decide hacia dónde gira el agua al vaciar un
inodoro. No es así. A esa escala la fuerza de Coriolis es muy débil, y pesan más
la forma del recipiente y cómo entra el agua.

## El péndulo de Foucault

En 1851, Léon Foucault mostró con un experimento que la Tierra gira. Su péndulo
es muy largo, para que oscile durante mucho tiempo, y muy simétrico, para que el
periodo sea el mismo en todas las direcciones.

Elige los ejes en el lugar del experimento: $\hat i$ hacia el este, $\hat j$
hacia el norte y $\hat k$ hacia arriba.

{{< svg
  src="foucault.typ"
  alt="La Tierra con el eje omega y, en un punto de colatitud theta, los ejes i hacia el este, j hacia el norte y k hacia arriba"
  caption="Los ejes del laboratorio. El este entra en el papel." >}}

En estos ejes la velocidad angular de la Tierra es

$$
\vec\omega = (0, \ \omega \sin\theta, \ \omega \cos\theta). \tag{26}
$$

La fuerza centrífuga solo cambia $\vec g$ por $\vec g^\ast$. La parte horizontal
es muy pequeña, así que la ignoras y escribes $g$ en lugar de $g_v^\ast$. Queda
la fuerza de Coriolis:

$$
\vec\omega \times \vec v' = \begin{vmatrix}
\hat i & \hat j & \hat k \\
0 & \omega \sin\theta & \omega \cos\theta \\
v_x' & v_y' & v_z'
\end{vmatrix}.
$$

Sus componentes son

$$
\begin{aligned}
(\vec\omega \times \vec v')_x &= \omega \sin\theta \, v_z' - \omega \cos\theta \, v_y', \\
(\vec\omega \times \vec v')_y &= \omega \cos\theta \, v_x', \\
(\vec\omega \times \vec v')_z &= -\omega \sin\theta \, v_x'.
\end{aligned}
$$

Si las oscilaciones son pequeñas, $v_z'$ es despreciable y el péndulo es un
oscilador armónico en el plano horizontal. Sin las primas,

$$
\begin{aligned}
\ddot x &= -\frac{g}{\ell} x + 2 \omega \cos\theta \, \dot y, \\
\ddot y &= -\frac{g}{\ell} y - 2 \omega \cos\theta \, \dot x.
\end{aligned} \tag{27}
$$

### Un truco con números complejos

Las dos ecuaciones están acopladas. Landau solía juntarlas en una sola con una
variable compleja:

$$
z(t) = x + i y. \tag{28}
$$

(Esta $z$ no es la altura). Multiplica la segunda ecuación por $i$ y súmala a la
primera. Como $\dot y - i \dot x = -i (\dot x + i \dot y) = -i \dot z$,

$$
\ddot z = -\frac{g}{\ell} z - 2 i \omega \cos\theta \, \dot z. \tag{29}
$$

Define

$$
\omega_0^2 = \frac{g}{\ell}, \qquad \Omega = \omega \cos\theta. \tag{30}
$$

Entonces

$$
\ddot z + 2 i \Omega \dot z + \omega_0^2 z = 0. \tag{31}
$$

Se parece a la ecuación del oscilador amortiguado, pero con un coeficiente
imaginario. Prueba con

$$
z = A e^{pt}. \tag{32}
$$

Resulta $p^2 + 2 i \Omega p + \omega_0^2 = 0$, cuyas soluciones son

$$
p = -i \Omega \pm i \Omega_1, \qquad \Omega_1^2 = \Omega^2 + \omega_0^2. \tag{33}
$$

La solución general es

$$
z(t) = A e^{-i (\Omega + \Omega_1) t} + B e^{-i (\Omega - \Omega_1) t}, \tag{34}
$$

donde las constantes complejas $A$ y $B$ salen de las condiciones iniciales.
Toma el caso $A = B = a/2$. Es casi lo mismo que soltar el péndulo desde el
reposo en $(a, 0)$. Queda

$$
z = a e^{-i \Omega t} \cos \Omega_1 t,
$$

y, al separar la parte real y la imaginaria,

$$
\boxed{\begin{aligned}
x(t) &= a \cos \Omega t \, \cos \Omega_1 t, \\
y(t) &= -a \sin \Omega t \, \cos \Omega_1 t.
\end{aligned}} \tag{35}
$$

### Qué se ve

Compara las dos frecuencias. Un péndulo de $\ell = 2$ m tiene

$$
\omega_0 = \sqrt{\frac{g}{\ell}} \approx 2{,}21 \ \text{rad/s}, \tag{36}
$$

mientras que $\Omega$ es menor que $10^{-4}$ rad/s. Por lo tanto $\Omega \ll
\omega_0$ y $\Omega_1 \approx \omega_0$. El péndulo oscila con su frecuencia de
siempre, y el plano en el que oscila gira muy despacio, con velocidad angular
$\Omega$.

{{< svg
  src="precesion.typ"
  alt="La trayectoria del péndulo vista desde arriba: cada oscilación pasa por el centro y el plano gira en sentido horario"
  caption="El péndulo visto desde arriba, en el hemisferio norte. En un péndulo real cada oscilación gira muchísimo menos." >}}

El plano da una vuelta completa en un tiempo

$$
\frac{2\pi}{|\Omega|} = \frac{23 \ \text{h} \ 56 \ \text{min}}{|\cos\theta|}.
$$

- En el polo tarda un día sidéreo. Ahí es fácil de entender: el plano se queda
  quieto respecto de las estrellas y la Tierra gira debajo.
- En París, donde Foucault hizo el experimento, tarda unas 32 horas.
- En Lima, a 12° de latitud sur, tarda unas 115 horas, casi cinco días. Como
  $\cos\theta < 0$, gira en sentido contrario: antihorario visto desde arriba.
- En el ecuador no gira.

Con un péndulo y un reloj puedes medir tu latitud sin mirar al cielo.
