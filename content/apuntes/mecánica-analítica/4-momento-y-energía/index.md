---
title: "Momento, energía y simetrías"
description:
  "El momento generalizado, el teorema de Noether, la energía, la partícula
  relativista libre, la invariancia de Galileo y el problema de dos cuerpos."
lead:
  "El momento generalizado, el teorema de Noether, la energía, la partícula
  relativista libre, la invariancia de Galileo y el problema de dos cuerpos."
date: 2026-12-22T08:40:00-05:00
draft: false
weight: 40
toc: true
types: ["física"]
source: landi-mc-04
---

Las leyes de conservación no son reglas sueltas. Cada una viene de una simetría,
y las simetrías se leen en el lagrangiano. En este capítulo vas a deducir así la
conservación del momento y la de la energía.

## El momento generalizado

Parte de las ecuaciones de Euler-Lagrange:

$$
\frac{d}{dt} \left( \frac{\partial \mathcal{L}}{\partial \dot{q}_i} \right) = \frac{\partial \mathcal{L}}{\partial q_i}. \tag{1}
$$

A cada coordenada generalizada $q_i$ le corresponde un **momento generalizado**:

$$
\boxed{p_i = \frac{\partial \mathcal{L}}{\partial \dot{q}_i}.} \tag{2}
$$

Con esta definición, la ecuación (1) queda

$$
\frac{dp_i}{dt} = \frac{\partial \mathcal{L}}{\partial q_i}. \tag{3}
$$

En coordenadas cartesianas es el momento de siempre. De

$$
\mathcal{L} = \frac{1}{2} m (\dot{x}^2 + \dot{y}^2 + \dot{z}^2) - U \tag{4}
$$

se obtiene

$$
p_i = \frac{\partial \mathcal{L}}{\partial \dot{x}_i} = m \dot{x}_i, \tag{5}
$$

es decir, $\vec p = m \vec v$. Con otras coordenadas el resultado cambia. Una
partícula en coordenadas esféricas tiene el lagrangiano

$$
\mathcal{L} = \frac{1}{2} m (\dot{r}^2 + r^2 \dot{\theta}^2 + r^2 \dot{\phi}^2 \sin^2\theta) - U, \tag{6}
$$

y sus tres momentos son

$$
\begin{aligned}
p_r &= \frac{\partial \mathcal{L}}{\partial \dot{r}} = m \dot{r}, \\
p_\theta &= \frac{\partial \mathcal{L}}{\partial \dot{\theta}} = m r^2 \dot{\theta}, \\
p_\phi &= \frac{\partial \mathcal{L}}{\partial \dot{\phi}} = m r^2 \dot{\phi} \sin^2\theta.
\end{aligned} \tag{7}
$$

Estas fórmulas no se adivinan. Usa siempre la definición (2).

Las unidades de $p_i$ dependen de las de $q_i$. El producto, en cambio, siempre
tiene las mismas:

$$
[q_i p_i] = \text{energía} \times \text{tiempo} = \text{J} \cdot \text{s}. \tag{8}
$$

Son las unidades de la acción, y también las de $\hbar$.

### Cuándo se conserva

Vuelve a la ecuación (3). Si $\mathcal{L}$ no depende de $q_i$, el lado derecho
es cero:

$$
\frac{dp_i}{dt} = 0. \tag{9}
$$

Es una **ley de conservación**:

$$
\boxed{\frac{\partial \mathcal{L}}{\partial q_i} = 0 \quad \Rightarrow \quad p_i = \text{constante}.} \tag{10}
$$

Es muy fácil de usar, porque basta con mirar $\mathcal{L}$. Una coordenada que
no aparece ahí es una **coordenada cíclica**, y su momento generalizado se
conserva.

Por ejemplo, una partícula bajo la gravedad tiene

$$
\mathcal{L} = \frac{1}{2} m (\dot{x}^2 + \dot{y}^2 + \dot{z}^2) - mgz. \tag{11}
$$

Ni $x$ ni $y$ aparecen, así que $p_x$ y $p_y$ conservan su valor inicial durante
todo el movimiento. La coordenada $z$ sí aparece, y $p_z$ cambia: la partícula
acelera hacia abajo.

En coordenadas cartesianas, $\partial \mathcal{L} / \partial x_i = F_i$.
Entonces la ecuación (10) dice que el momento se conserva cuando no hay fuerza,
igual que la ley de Newton. La diferencia es que la ecuación (10) vale para
cualquier coordenada generalizada.

## Simetrías y leyes de conservación

La simetría es quizá el concepto más importante de la física, y pesa más cuanto
más avanzada es la teoría. Significa lo siguiente:

> Una **simetría** es una transformación que no cambia las ecuaciones de
> movimiento.

Cuando eso pasa, se dice que el sistema es **invariante** bajo esa
transformación. Una partícula libre es invariante bajo traslaciones: si la
llevas de aquí para allá, sigue siendo una partícula libre. Un oscilador
armónico no lo es, porque al desplazarlo estiras el resorte.

### Lagrangianos equivalentes

¿Cuánto puede cambiar $\mathcal{L}$ sin que cambien las ecuaciones de
movimiento? Un caso sencillo es

$$
\mathcal{L} \rightarrow \mathcal{L}' = \alpha \mathcal{L} + \beta, \tag{12}
$$

con $\alpha \neq 0$ y $\beta$ constantes. Ni un factor ni un término constante
afectan al movimiento. Por eso puedes elegir el cero de $U$ donde quieras.

Hay un cambio más general que tampoco afecta al movimiento:

$$
\boxed{\mathcal{L} \rightarrow \mathcal{L}' = \mathcal{L} + \frac{d}{dt} f(q_1, \ldots, q_N, t),} \tag{13}
$$

donde $f$ es una función cualquiera de las coordenadas y del tiempo. Se puede
demostrar de dos maneras.

**Con la acción.** La acción de $\mathcal{L}'$ es

$$
S' = \int_{t_1}^{t_2} \mathcal{L}' \, dt = \int_{t_1}^{t_2} \mathcal{L} \, dt + \int_{t_1}^{t_2} \frac{df}{dt} \, dt,
$$

y la última integral solo depende de los extremos:

$$
S' = S + f(q_i(t_2), t_2) - f(q_i(t_1), t_1). \tag{14}
$$

Las ecuaciones de Euler-Lagrange salen de variar la acción con los extremos
fijos. Los dos términos nuevos no varían, así que $\delta S' = \delta S$ y las
ecuaciones de movimiento son las mismas. Por esta razón $f$ no puede depender de
$\dot{q}_i$: en los extremos están fijas las coordenadas, pero no sus
velocidades.

**Con las ecuaciones.** Toma una sola coordenada $q$. La derivada total de $f$
es

$$
\frac{df}{dt} = \frac{\partial f}{\partial q} \dot{q} + \frac{\partial f}{\partial t}.
$$

La derivada de $\mathcal{L}'$ respecto a $q$ es entonces

$$
\frac{\partial \mathcal{L}'}{\partial q} = \frac{\partial \mathcal{L}}{\partial q} + \frac{\partial^2 f}{\partial q^2} \dot{q} + \frac{\partial^2 f}{\partial q \, \partial t}.
$$

Respecto a $\dot{q}$,

$$
\frac{\partial \mathcal{L}'}{\partial \dot{q}} = \frac{\partial \mathcal{L}}{\partial \dot{q}} + \frac{\partial f}{\partial q},
$$

y al derivar esto respecto al tiempo,

$$
\frac{d}{dt} \left( \frac{\partial \mathcal{L}'}{\partial \dot{q}} \right) = \frac{d}{dt} \left( \frac{\partial \mathcal{L}}{\partial \dot{q}} \right) + \frac{\partial^2 f}{\partial q^2} \dot{q} + \frac{\partial^2 f}{\partial q \, \partial t}.
$$

Los dos términos con $f$ son iguales en ambas ecuaciones. Al restarlas se
cancelan:

$$
\frac{\partial \mathcal{L}'}{\partial q} - \frac{d}{dt} \left( \frac{\partial \mathcal{L}'}{\partial \dot{q}} \right) = \frac{\partial \mathcal{L}}{\partial q} - \frac{d}{dt} \left( \frac{\partial \mathcal{L}}{\partial \dot{q}} \right).
$$

### El teorema de Noether

Emmy Noether demostró un teorema que une las dos ideas de este capítulo:

> **Teorema de Noether.** A cada simetría continua de un sistema le corresponde
> una cantidad conservada.

**Continua** quiere decir que la transformación se puede hacer tan pequeña como
quieras, como un desplazamiento o un giro. Un reflejo en un espejo no lo es.

Ya viste un ejemplo. Si $\mathcal{L}$ no depende de $q_i$, es invariante bajo
$q_i \rightarrow q_i + \epsilon$, y la cantidad conservada es $p_i$. En otros
casos la cantidad conservada tiene un significado físico profundo:

| Simetría                  | Cantidad conservada |
| ------------------------- | ------------------- |
| Traslación en el tiempo   | Energía             |
| Traslación en el espacio  | Momento lineal      |
| Rotación                  | Momento angular     |
| Transformación de _gauge_ | Carga eléctrica     |

El curso las estudia una por una.

## La energía y las traslaciones en el tiempo

Toma un lagrangiano general:

$$
\mathcal{L} = \mathcal{L}(q_i, \dot{q}_i, t). \tag{15}
$$

Si $\mathcal{L}$ no depende explícitamente de $t$, el sistema es **invariante
bajo traslaciones en el tiempo**: da igual qué instante llames $t = 0$.

Calcula la derivada total de la ecuación (15). Si no recuerdas en qué se
distingue de la derivada parcial, mira el
[apéndice](#la-derivada-total-y-la-derivada-parcial).

$$
\frac{d\mathcal{L}}{dt} = \sum_i \left\{ \frac{\partial \mathcal{L}}{\partial q_i} \dot{q}_i + \frac{\partial \mathcal{L}}{\partial \dot{q}_i} \ddot{q}_i \right\} + \frac{\partial \mathcal{L}}{\partial t}. \tag{16}
$$

Usa la ecuación de Euler-Lagrange para reemplazar $\partial \mathcal{L} /
\partial q_i$. Las llaves se convierten en la derivada de un producto:

$$
\begin{aligned}
\frac{d\mathcal{L}}{dt} &= \sum_i \left\{ \frac{d}{dt} \left( \frac{\partial \mathcal{L}}{\partial \dot{q}_i} \right) \dot{q}_i + \frac{\partial \mathcal{L}}{\partial \dot{q}_i} \ddot{q}_i \right\} + \frac{\partial \mathcal{L}}{\partial t} \\
&= \sum_i \frac{d}{dt} \left( \frac{\partial \mathcal{L}}{\partial \dot{q}_i} \dot{q}_i \right) + \frac{\partial \mathcal{L}}{\partial t}.
\end{aligned}
$$

Junta las derivadas totales en un lado:

$$
\frac{d}{dt} \left( \sum_i \frac{\partial \mathcal{L}}{\partial \dot{q}_i} \dot{q}_i - \mathcal{L} \right) = -\frac{\partial \mathcal{L}}{\partial t}.
$$

Lo que está entre paréntesis es la **energía** del sistema:

$$
\boxed{E = \sum_i p_i \dot{q}_i - \mathcal{L}.} \tag{18}
$$

Cambia con el tiempo según

$$
\frac{dE}{dt} = -\frac{\partial \mathcal{L}}{\partial t}, \tag{19}
$$

y por lo tanto

$$
\boxed{\frac{\partial \mathcal{L}}{\partial t} = 0 \quad \Rightarrow \quad E = \text{constante}.} \tag{20}
$$

Es el teorema de Noether en acción. La simetría es la traslación en el tiempo, y
lo que se conserva es la energía.

### Dos ejemplos

En coordenadas cartesianas, la ecuación (18) da

$$
\begin{aligned}
E &= p_x \dot{x} + p_y \dot{y} + p_z \dot{z} - \mathcal{L} \\
&= m v^2 - \frac{1}{2} m v^2 + U,
\end{aligned}
$$

que es el resultado conocido:

$$
E = T + U = \frac{1}{2} m (\dot{x}^2 + \dot{y}^2 + \dot{z}^2) + U. \tag{21}
$$

En coordenadas esféricas haces lo mismo con los momentos de la ecuación (7), y
llegas otra vez a $T + U$:

$$
E = \frac{1}{2} m (\dot{r}^2 + r^2 \dot{\theta}^2 + r^2 \dot{\phi}^2 \sin^2\theta) + U. \tag{22}
$$

La energía es $T + U$ en la mayoría de los casos, pero hay excepciones. La
partícula relativista es una de ellas. Por eso conviene partir siempre de la
definición (18).

## La partícula relativista libre

Nada viaja más rápido que la luz. La mecánica clásica no lo sabe; la relatividad
especial sí. El lagrangiano de una partícula libre relativista es

$$
\mathcal{L} = -mc^2 \sqrt{1 - v^2/c^2}, \tag{23}
$$

con

$$
v^2 = v_x^2 + v_y^2 + v_z^2. \tag{24}
$$

Primero comprueba qué pasa cuando $v \ll c$. Con la aproximación $\sqrt{1 - x^2}
\simeq 1 - \frac{1}{2} x^2$ obtienes

$$
\mathcal{L} \simeq -mc^2 + \frac{1}{2} m v^2. \tag{25}
$$

El primer término es constante y no afecta al movimiento. El segundo es la
energía cinética de siempre. A velocidades bajas recuperas la mecánica clásica.

### Momento

Deriva respecto a cada velocidad:

$$
p_i = \frac{\partial \mathcal{L}}{\partial \dot{x}_i} = -mc^2 \cdot \frac{1}{2} \cdot \frac{-2 v_i / c^2}{\sqrt{1 - v^2/c^2}}.
$$

Al simplificar,

$$
\boxed{p_i = \frac{m v_i}{\sqrt{1 - v^2/c^2}}.} \tag{26}
$$

El momento se parece a $m v_i$ solo cuando $v \ll c$. Cerca de la velocidad de
la luz crece sin límite.

{{< svg
  src="momento.typ"
  alt="Gráfica del momento p contra la rapidez v. La curva parte del origen pegada a la recta p igual a mv y luego sube sin límite al acercarse a la vertical v igual a c."
  caption="El momento relativista. La recta discontinua es el resultado clásico, p = mv." >}}

### Energía

Sustituye el momento en la ecuación (18):

$$
\begin{aligned}
E &= \sum_i p_i v_i - \mathcal{L} \\
&= \frac{m v^2}{\sqrt{1 - v^2/c^2}} + mc^2 \sqrt{1 - v^2/c^2} \\
&= \frac{m v^2 + mc^2 (1 - v^2/c^2)}{\sqrt{1 - v^2/c^2}}.
\end{aligned}
$$

Los términos con $v^2$ del numerador se cancelan:

$$
\boxed{E = \frac{mc^2}{\sqrt{1 - v^2/c^2}}.} \tag{27}
$$

En reposo la energía no es cero:

$$
E = mc^2. \tag{28}
$$

Es la fórmula más famosa de Einstein. Para $v \ll c$, la expansión da

$$
E \simeq mc^2 + \frac{1}{2} m v^2, \tag{29}
$$

que es el resultado clásico más una constante. La **energía cinética** es lo que
queda al restar la energía en reposo:

$$
T = E - mc^2 = mc^2 \left[ \frac{1}{\sqrt{1 - v^2/c^2}} - 1 \right]. \tag{30}
$$

### Un límite que se puede medir

Despeja $v^2$ en la ecuación (30):

$$
v^2 = c^2 \, \frac{T (T + 2mc^2)}{(T + mc^2)^2}. \tag{31}
$$

La energía cinética se controla en el laboratorio: basta con acelerar la
partícula con una diferencia de potencial. La ecuación (31) predice que, por
mucha energía que le des, la rapidez se acerca a $c$ y nunca la supera. Estos
son datos medidos con electrones:

| $T$ (MeV) | $v^2$ ($10^{16}$ m²/s²) |
| --------- | ----------------------- |
| 0.5       | 6.8                     |
| 1.0       | 7.5                     |
| 1.5       | 8.3                     |
| 4.5       | 8.8                     |
| 15        | 9.0                     |

{{< svg
  src="electrones.typ"
  alt="Gráfica de la rapidez al cuadrado contra la energía cinética. La curva teórica sube rápido y se aplana debajo de la horizontal c al cuadrado. Los cinco datos medidos caen cerca de la curva."
  caption="La ecuación (31) para electrones, con mc² = 0.511 MeV, y los datos de la tabla." >}}

Los datos siguen la curva y se detienen en $c^2 \simeq 9 \times 10^{16}$ m²/s².

### Energía y momento

Al eliminar $v$ entre las ecuaciones (26) y (27) aparece una relación muy útil:

$$
\boxed{E = \sqrt{m^2 c^4 + p^2 c^2}.} \tag{32}
$$

Compruébala: eleva al cuadrado las dos ecuaciones y resta.

{{< svg
  src="energia-momento.typ"
  alt="Gráfica de la energía E contra el momento p. La curva con masa empieza en m c al cuadrado y se acerca a la recta E igual a pc, que pasa por el origen."
  caption="Con masa hay una brecha de tamaño mc² en p = 0. Sin masa, la energía es una recta." >}}

En $p = 0$ hay una **brecha** entre $E = 0$ y $E = mc^2$, que se cierra cuando
$m \rightarrow 0$. Partiste de una partícula con masa, y aun así la ecuación
(32) admite partículas con $m = 0$. Su energía es

$$
E = pc. \tag{33}
$$

Son los **fotones**, las partículas de la luz.

## El momento y las traslaciones en el espacio

Piensa ahora en $N$ partículas aisladas del resto del mundo que interactúan
entre sí. Puede ser una galaxia, donde cada partícula es una estrella.

Si mueves todas las partículas la misma distancia y en la misma dirección, la
física no cambia, porque la interacción solo depende de las distancias entre
ellas. El sistema es **invariante bajo traslaciones en el espacio**.

Sea $\vec r_a$ la posición de la partícula $a$, con $a = 1, \ldots, N$. El
lagrangiano es

$$
\mathcal{L} = \frac{1}{2} \sum_a m_a v_a^2 - U(\vec r_1, \ldots, \vec r_N), \tag{34}
$$

y el potencial suele tener la forma

$$
U = \frac{1}{2} \sum_{a, \, b \neq a} V_{ab}(\vec r_a - \vec r_b). \tag{35}
$$

El factor $1/2$ evita contar dos veces cada pareja. En la gravitación, por
ejemplo,

$$
V_{ab}(\vec r_a - \vec r_b) = -\frac{G m_a m_b}{|\vec r_a - \vec r_b|}. \tag{36}
$$

El argumento no depende del potencial. Solo pide que el lagrangiano sea
invariante cuando trasladas todas las partículas a la vez:

$$
\vec r_a \rightarrow \vec r_a' = \vec r_a + \vec \epsilon, \tag{37}
$$

donde $\vec \epsilon$ es un vector constante. Basta con estudiar una traslación
**infinitesimal**, porque cualquier traslación se compone de muchas muy
pequeñas. Este truco se usa todo el tiempo. A primer orden en $\vec \epsilon$,

$$
\mathcal{L}' = \mathcal{L} + \sum_a \frac{\partial \mathcal{L}}{\partial \vec r_a} \cdot \vec \epsilon. \tag{38}
$$

El término nuevo debe ser cero para cualquier $\vec \epsilon$, y eso exige

$$
\boxed{\sum_a \frac{\partial \mathcal{L}}{\partial \vec r_a} = 0.} \tag{39}
$$

Como $\partial \mathcal{L} / \partial \vec r_a$ es la fuerza sobre la partícula
$a$, esto dice que

$$
\boxed{\sum_a \vec F_a = 0.} \tag{40}
$$

Con solo dos partículas es la **tercera ley de Newton**, la de acción y
reacción:

$$
\vec F_1 + \vec F_2 = 0. \tag{41}
$$

Ahora usa la segunda ley, $\vec F_a = d(m_a \vec v_a)/dt$, y define el **momento
total**:

$$
\boxed{\vec P = \sum_a m_a \vec v_a.} \tag{42}
$$

La ecuación (40) se convierte en

$$
\boxed{\frac{d\vec P}{dt} = 0.} \tag{43}
$$

La invariancia bajo traslaciones en el espacio implica que el momento total se
conserva. Es otra vez el teorema de Noether.

## Las transformaciones de Galileo

Un **sistema de referencia inercial** es aquel donde una partícula libre se
mueve con velocidad constante. Dos sistemas inerciales se mueven entonces uno
respecto al otro con velocidad constante. Llámalos $F$ y $F'$.

{{< svg
  src="galileo.typ"
  alt="Dos sistemas de ejes, F y F prima. El origen de F prima está desplazado V t respecto al de F. Una misma partícula tiene posición r en F y r prima en F prima."
  caption="F' se mueve con velocidad V respecto a F. La misma partícula está en r para uno y en r' para el otro." >}}

Si los dos orígenes coinciden en $t = 0$, las posiciones de una partícula en $F$
y en $F'$ se relacionan así:

$$
\boxed{\vec r = \vec r' + \vec V t.} \tag{44}
$$

Es la **transformación de Galileo**. La mecánica clásica postula que las leyes
de la física son invariantes bajo estas transformaciones. Al derivar obtienes la
suma de velocidades:

$$
\boxed{\vec v = \vec v' + \vec V.} \tag{45}
$$

Aquí se ve por qué la relatividad especial las reemplaza: con $\vec v'$ y $\vec
V$ bastante grandes, $\vec v$ puede superar a $c$. Las ecuaciones (44) y (45)
solo valen a velocidades bajas.

### Por qué la energía cinética va como v²

En el [capítulo
2]({{< relref "/apuntes/mecánica-analítica/2-mecánica-en-tres-dimensiones" >}})
quedó una pregunta abierta. El lagrangiano de una partícula libre solo puede
depender del módulo de $\vec v$, pero ¿de qué forma? Escríbelo como
$\mathcal{L}(v^2)$ y pasa de un sistema a otro:

$$
\mathcal{L}(v^2) = \mathcal{L}(v'^2 + 2 \vec v' \cdot \vec V + V^2).
$$

Si $\vec V$ es infinitesimal,

$$
\mathcal{L}(v^2) \simeq \mathcal{L}(v'^2) + \frac{\partial \mathcal{L}}{\partial v'^2} \, 2 \vec v' \cdot \vec V. \tag{46}
$$

Para que la física sea la misma, los dos lagrangianos pueden diferir a lo sumo
en la derivada total de una función de la posición y del tiempo, como en la
ecuación (13). El término nuevo ya contiene $\vec v' = d\vec r'/dt$. Solo es una
derivada total si el factor que lo acompaña no depende de la velocidad:

$$
\frac{\partial \mathcal{L}}{\partial v'^2} = \text{constante}.
$$

Por lo tanto, $\mathcal{L} \propto v^2$. La constante de proporcionalidad,
$m/2$, viene de la experiencia. Que la energía cinética sea proporcional a $v^2$
es, en cambio, una consecuencia de la invariancia de Galileo.

Comprueba que también funciona cuando $\vec V$ no es pequeña:

$$
\begin{aligned}
\frac{1}{2} m v^2 &= \frac{1}{2} m (v'^2 + 2 \vec v' \cdot \vec V + V^2) \\
&= \frac{1}{2} m v'^2 + \frac{d}{dt} \left[ m \vec r' \cdot \vec V + \frac{1}{2} m V^2 t \right].
\end{aligned}
$$

### El centro de masa

El momento total también cambia de un sistema a otro. Sustituye la ecuación (45)
en la (42):

$$
\vec P = \sum_a m_a \vec v_a' + \sum_a m_a \vec V.
$$

Con la masa total

$$
M = \sum_a m_a, \tag{47}
$$

queda

$$
\boxed{\vec P = \vec P' + M \vec V.} \tag{48}
$$

Siempre hay un sistema $F'$ donde el conjunto está en reposo, es decir, donde
$\vec P' = 0$. Su velocidad es

$$
\boxed{\vec V = \frac{\vec P}{M} = \frac{\sum_a m_a \vec v_a}{\sum_a m_a}.} \tag{49}
$$

Es la velocidad con que se mueve el sistema como un todo. La relación entre
$\vec P$ y $\vec V$ es la de una sola partícula de masa $M$: las masas se suman.
Esto es cierto en la mecánica clásica, pero no en la relatividad.

La velocidad $\vec V$ es la derivada de la posición

$$
\boxed{\vec R = \frac{\sum_a m_a \vec r_a}{\sum_a m_a},} \tag{50}
$$

que se llama **centro de masa**. Como $\vec P$ se conserva, el centro de masa de
un sistema aislado se mueve con velocidad constante.

## El problema de dos cuerpos

Dos partículas interactúan con un potencial que solo depende de la distancia
entre ellas. Es el caso del Sol y un planeta, o del protón y el electrón. El
lagrangiano es

$$
\mathcal{L} = \frac{1}{2} m_1 \dot{\vec r}_1^2 + \frac{1}{2} m_2 \dot{\vec r}_2^2 - U(|\vec r_1 - \vec r_2|). \tag{51}
$$

{{< svg
  src="dos-cuerpos.typ"
  alt="Dos masas m1 y m2 con posiciones r1 y r2 desde el origen O. El vector r va de m2 a m1, y el centro de masa R está sobre la línea que las une, más cerca de la masa mayor."
  caption="Las posiciones r₁ y r₂ se cambian por la posición relativa r y el centro de masa R." >}}

La forma de $U$ sugiere la primera coordenada generalizada, la **posición
relativa**:

$$
\vec r = \vec r_1 - \vec r_2. \tag{52}
$$

La otra es el centro de masa:

$$
\vec R = \frac{m_1 \vec r_1 + m_2 \vec r_2}{m_1 + m_2}. \tag{53}
$$

Para despejar $\vec r_2$, resta a $\vec R$ una parte de $\vec r$:

$$
\vec R - \frac{m_1 \vec r}{m_1 + m_2} = \frac{m_1 \vec r_1 + m_2 \vec r_2 - m_1 \vec r_1 + m_1 \vec r_2}{m_1 + m_2} = \vec r_2.
$$

Con $\vec r_1$ se procede igual, y resulta

$$
\boxed{\begin{aligned}
\vec r_1 &= \vec R + \frac{m_2}{m_1 + m_2} \, \vec r, \\
\vec r_2 &= \vec R - \frac{m_1}{m_1 + m_2} \, \vec r.
\end{aligned}} \tag{54}
$$

Deriva y eleva al cuadrado:

$$
\begin{aligned}
\dot{\vec r}_1^2 &= \dot{\vec R}^2 + \left( \frac{m_2}{m_1 + m_2} \right)^2 \dot{\vec r}^2 + \frac{2 m_2}{m_1 + m_2} \dot{\vec R} \cdot \dot{\vec r}, \\
\dot{\vec r}_2^2 &= \dot{\vec R}^2 + \left( \frac{m_1}{m_1 + m_2} \right)^2 \dot{\vec r}^2 - \frac{2 m_1}{m_1 + m_2} \dot{\vec R} \cdot \dot{\vec r}.
\end{aligned}
$$

Al multiplicar por las masas y sumar, los términos cruzados se cancelan. Quedan
dos «masas». Una es la masa total,

$$
M = m_1 + m_2, \tag{55}
$$

y la otra es la **masa reducida**,

$$
\mu = \frac{m_1 m_2^2 + m_2 m_1^2}{(m_1 + m_2)^2} = \frac{m_1 m_2}{m_1 + m_2}. \tag{56}
$$

El lagrangiano se escribe con ellas:

$$
\boxed{\mathcal{L} = \frac{1}{2} M \dot{\vec R}^2 + \frac{1}{2} \mu \dot{\vec r}^2 - U(r).} \tag{57}
$$

El problema se separó en dos, porque la ecuación de $\vec R$ no contiene a $\vec
r$. Además, $\vec R$ es cíclica, y su momento se conserva:

$$
\vec P = \frac{\partial \mathcal{L}}{\partial \dot{\vec R}} = M \dot{\vec R} = m_1 \dot{\vec r}_1 + m_2 \dot{\vec r}_2. \tag{58}
$$

Es el momento total de la ecuación (42). Entonces el problema de dos cuerpos son
dos problemas independientes:

- un cuerpo de masa $M$ que se traslada con velocidad constante;
- una «partícula» de masa $\mu$ que se mueve en un campo central $U(r)$.

Si $m_1 \gg m_2$, como en el Sol y la Tierra, el centro de masa está muy cerca
de $\vec r_1$, y

$$
\mu = \frac{m_1 m_2}{m_1 + m_2} \approx \frac{m_1 m_2}{m_1} = m_2.
$$

La Tierra gira alrededor del Sol con una masa reducida que es casi la suya.

## Apéndice

### La derivada total y la derivada parcial

En este capítulo aparecen $\frac{d}{dt}$ y $\frac{\partial}{\partial t}$, y no
significan lo mismo.

La derivada parcial deriva respecto a una variable y deja fijas todas las demás.
En $\mathcal{L}(q, \dot{q}, t)$, la derivada $\partial \mathcal{L} / \partial t$
solo ve la $t$ que aparece escrita. Si $\mathcal{L}$ no depende explícitamente
de $t$, vale cero.

Pero $\mathcal{L}$ también cambia porque $q(t)$ y $\dot{q}(t)$ cambian. La
derivada total mide toda la variación:

$$
\boxed{\frac{d\mathcal{L}}{dt} = \lim_{\Delta t \to 0} \frac{\mathcal{L}(t + \Delta t) - \mathcal{L}(t)}{\Delta t},} \tag{A.1}
$$

donde $\mathcal{L}(t)$ abrevia $\mathcal{L}(q(t), \dot{q}(t), t)$. Para
calcularla, expande a primer orden:

$$
\begin{aligned}
q(t + \Delta t) &\simeq q + \dot{q} \, \Delta t, \\
\dot{q}(t + \Delta t) &\simeq \dot{q} + \ddot{q} \, \Delta t.
\end{aligned}
$$

El lagrangiano cambia entonces en

$$
\mathcal{L}(t + \Delta t) - \mathcal{L}(t) \simeq \left( \frac{\partial \mathcal{L}}{\partial q} \dot{q} + \frac{\partial \mathcal{L}}{\partial \dot{q}} \ddot{q} + \frac{\partial \mathcal{L}}{\partial t} \right) \Delta t,
$$

y al dividir entre $\Delta t$,

$$
\boxed{\frac{d\mathcal{L}}{dt} = \frac{\partial \mathcal{L}}{\partial q} \dot{q} + \frac{\partial \mathcal{L}}{\partial \dot{q}} \ddot{q} + \frac{\partial \mathcal{L}}{\partial t}.} \tag{A.2}
$$

Con varias coordenadas se suma sobre todas:

$$
\boxed{\frac{d\mathcal{L}}{dt} = \sum_i \left\{ \frac{\partial \mathcal{L}}{\partial q_i} \dot{q}_i + \frac{\partial \mathcal{L}}{\partial \dot{q}_i} \ddot{q}_i \right\} + \frac{\partial \mathcal{L}}{\partial t}.} \tag{A.3}
$$
