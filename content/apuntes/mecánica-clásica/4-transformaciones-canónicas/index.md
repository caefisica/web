---
title: "Transformaciones canónicas y Hamilton-Jacobi"
description:
  "Las transformaciones que preservan las ecuaciones de Hamilton, las funciones
  generadoras y la ecuación de Hamilton-Jacobi."
lead:
  "Las transformaciones que preservan las ecuaciones de Hamilton, las funciones
  generadoras y la ecuación de Hamilton-Jacobi."
date: 2026-12-31T12:00:00-05:00
draft: false
weight: 40
types: ["física"]
---

Las ecuaciones de Hamilton rara vez se resuelven de frente. La herramienta que
las vuelve útiles es un cambio de variables en el espacio de fases: si el
problema es difícil en $(q,p)$, quizá es trivial en otras coordenadas $(Q,P)$.
El péndulo, el oscilador y hasta el proyectil se vuelven líneas rectas en el
plano correcto.

No vale cualquier cambio. En coordenadas arbitrarias las ecuaciones de Hamilton
pierden su forma, y con ella toda la maquinaria. Las que la conservan se llaman
**transformaciones canónicas**, y son el tema de este capítulo. Su caso extremo
—la transformación que lleva a una hamiltoniana idénticamente nula— es la
ecuación de Hamilton-Jacobi, el método más potente de la mecánica clásica.

## Qué es una transformación canónica

Un cambio de variables en el espacio de fases,

$$
Q=Q(q,p,t),
\qquad
P=P(q,p,t), \tag{1}
$$

es **canónico** si existe una nueva hamiltoniana $K(Q,P,t)$ tal que las
ecuaciones de movimiento en las variables nuevas tienen exactamente la forma de
Hamilton:

$$
\dot Q=\frac{\partial K}{\partial P},
\qquad
\dot P=-\frac{\partial K}{\partial Q}. \tag{2}
$$

Las transformaciones de coordenadas de la mecánica lagrangiana —de cartesianas a
polares, por ejemplo— son un caso particular, porque el cambio de coordenadas
arrastra al momento. Pero las canónicas son mucho más generales: mezclan
coordenadas y momentos. En el ejemplo central de este capítulo la nueva
coordenada es un ángulo y el nuevo momento es proporcional a la energía, una
combinación sin sentido en el espacio de configuración.

¿Cómo se reconoce una canónica? El criterio práctico es el corchete de Poisson.
Para una dimensión, la transformación es canónica si y solo si

$$
\{Q,P\}_{q,p}
=\frac{\partial Q}{\partial q}\frac{\partial P}{\partial p}
-\frac{\partial Q}{\partial p}\frac{\partial P}{\partial q}=1, \tag{3}
$$

es decir, si el cambio de variables preserva el elemento de área del espacio de
fases. Los corchetes de Poisson no dependen de la representación: valen lo mismo
calculados en cualquier sistema canónico.

## Las funciones generadoras

La manera sistemática de construir transformaciones canónicas es partir de una
función que las genera. La más usada es la función generadora de primer tipo,
$F_1(q,Q,t)$, que depende de la coordenada vieja y la nueva. De ella salen las
dos relaciones

$$
\boxed{
p=\frac{\partial F_1}{\partial q},
\qquad
P=-\frac{\partial F_1}{\partial Q}
} \tag{4}
$$

y la hamiltoniana transformada es

$$
K=H+\frac{\partial F_1}{\partial t}. \tag{5}
$$

Cuando $F_1$ no depende explícitamente del tiempo, la hamiltoniana no cambia de
valor: $K=H$, solo reescrita en las variables nuevas.

El procedimiento es siempre el mismo. Se deriva $F_1$ respecto de $q$ y de $Q$,
se obtienen dos ecuaciones que mezclan variables viejas y nuevas, y se despeja.
Existen otros tres tipos de generadoras, según qué par de variables se elija
como independientes, pero la de primer tipo resuelve la mayoría de los
problemas.

## Ejemplo: el oscilador enderezado

Tómese

$$
F_1(q,Q)=\lambda q^2\cot Q, \tag{6}
$$

con $\lambda$ constante. Las relaciones (4) dan

$$
p=\frac{\partial F_1}{\partial q}=2\lambda q\cot Q,
\qquad
P=-\frac{\partial F_1}{\partial Q}=\frac{\lambda q^2}{\sin^2 Q}, \tag{7}
$$

y despejando las variables viejas,

$$
q=\sqrt{\frac{P}{\lambda}}\,\sin Q,
\qquad
p=2\sqrt{\lambda P}\,\cos Q. \tag{8}
$$

¿Qué aspecto tiene el oscilador armónico en estas variables? Su hamiltoniana
$H=p^2/2\mu+\mu\Omega^2q^2/2$ se reescribe con (8):

$$
K=\left(\frac{2\lambda}{\mu}\cos^2 Q+
\frac{\mu\Omega^2}{2\lambda}\sin^2 Q\right)P. \tag{9}
$$

Hasta aquí la transformación no ganó nada. Pero $\lambda$ es libre, y con la
elección

$$
\lambda=\frac{\mu\Omega}{2} \tag{10}
$$

los dos coeficientes se igualan y la hamiltoniana colapsa a

$$
K=\Omega P. \tag{11}
$$

No depende de $Q$: la nueva coordenada es cíclica. Las ecuaciones de Hamilton en
estas variables son triviales,

$$
\dot P=-\frac{\partial K}{\partial Q}=0,
\qquad
\dot Q=\frac{\partial K}{\partial P}=\Omega, \tag{12}
$$

así que $P$ es constante y $Q=\Omega t+Q_0$ avanza uniformemente. El oscilador,
visto en el plano $(Q,P)$, es una partícula libre que recorre una recta
horizontal. Volviendo a (8),

$$
q=\sqrt{\frac{2P}{\mu\Omega}}\sin(\Omega t+Q_0),
\qquad
p=\sqrt{2\mu\Omega P}\cos(\Omega t+Q_0), \tag{13}
$$

la oscilación completa, con la energía $E=\Omega P$.

{{< svg src="transformacion.typ" alt="Dos paneles. A la izquierda, una elipse vertical en el plano q p con una flecha que recorre su parte superior hacia la derecha. A la derecha, una línea horizontal en el plano Q P con una flecha que avanza." caption="La misma trayectoria del oscilador en los dos planos. En $(q,p)$ es la elipse que recorre una y otra vez; en $(Q,P)$ es una recta horizontal que avanza uniformemente." >}}

En el plano $(q,p)$ la trayectoria es la elipse de siempre; en el plano $(Q,P)$
es una recta. La transformación enderezó el movimiento, y eso es exactamente lo
que se busca con una canónica.

## La ecuación de Hamilton-Jacobi

Si transformar a una hamiltoniana simple es útil, ¿por qué no transformar a la
más simple de todas? La ecuación de Hamilton-Jacobi pide que la hamiltoniana
transformada sea idénticamente cero:

$$
K\equiv 0. \tag{14}
$$

Entonces las ecuaciones de Hamilton dan $\dot Q=0$ y $\dot P=0$: las variables
nuevas son todas constantes, y el movimiento está resuelto en el momento en que
se conoce la transformación.

La generadora de esta transformación se llama la **acción** $S$ —la misma acción
del principio de Hamilton— y la condición $K=0$ con la regla (5) es la
**ecuación de Hamilton-Jacobi**,

$$
\boxed{
\frac{\partial S}{\partial t}
+H\left(q,\ \frac{\partial S}{\partial q},\ t\right)=0
} \tag{15}
$$

donde se usó que el momento es $p=\partial S/\partial q$. Es una ecuación en
derivadas parciales para $S(q,t)$. Resolverla es, en general, tan difícil como
resolver el movimiento —pero cuando las variables se separan, el método completo
sale en tres pasos: hallar $S$, derivarla respecto de sus constantes, e
invertir.

## Separación de variables

Cuando $H$ no depende del tiempo, la energía se conserva y la dependencia
temporal de $S$ se separa:

$$
S(q,t)=W(q)-Et, \tag{16}
$$

con $E$ la energía. La ecuación de Hamilton-Jacobi queda para la **función
característica** $W$:

$$
H\left(q,\frac{dW}{dq}\right)=E. \tag{17}
$$

Las constantes de la solución completa —la energía y las que aparezcan al
separar las demás coordenadas— son los nuevos momentos, y sus derivadas

$$
\beta_i=\frac{\partial S}{\partial \alpha_i} \tag{18}
$$

son las nuevas coordenadas, también constantes. Las condiciones iniciales fijan
unas y otras, y las ecuaciones $\beta_i=\text{const}$ son la trayectoria.

## Ejemplo: el proyectil sin fórmulas de cinemática

Un proyectil de masa $m$ sale del origen con velocidad $v_0$ y ángulo $\alpha$
en el campo uniforme $g$. La hamiltoniana

$$
H=\frac{p_x^2+p_y^2}{2m}+mgy \tag{19}
$$

no depende de $t$ ni de $x$. La primera independencia separa el tiempo,
$S=W(x,y)-Et$; la segunda dice que $x$ es cíclica y su momento se conserva, así
que se separa también:

$$
S=-Et+\alpha_x x+W(y). \tag{20}
$$

La ecuación de Hamilton-Jacobi es entonces una ecuación ordinaria para $W(y)$:

$$
\frac{1}{2m}\left[\alpha_x^2+\left(\frac{dW}{dy}\right)^2\right]+mgy=E,
\qquad
\frac{dW}{dy}=\sqrt{2mE-\alpha_x^2-2m^2gy}, \tag{21}
$$

que no hay ni que integrar: lo que se necesita es $dW/dy$, el momento $p_y$. Las
constantes $\alpha_x$ y $E$ son los momentos nuevos, y las coordenadas nuevas
son sus derivadas:

$$
\beta_1=\frac{\partial S}{\partial E}=-t+\frac{\partial W}{\partial E},
\qquad
\beta_2=\frac{\partial S}{\partial\alpha_x}=x+\frac{\partial W}{\partial\alpha_x}. \tag{22}
$$

De (21), $W$ es la integral de $p_y$ respecto de $y$, y sus derivadas respecto
de los parámetros se calculan bajo el signo integral; aquí salen en forma
cerrada. Las condiciones iniciales fijan $\alpha_x=mv_0\cos\alpha$ y
$E=mv_0^2/2$, y las ecuaciones $\beta_1$ y $\beta_2$ constantes devuelven, tras
el álgebra,

$$
x(t)=v_0\cos\alpha\;t,
\qquad
y(t)=v_0\sin\alpha\;t-\tfrac12gt^2. \tag{23}
$$

El resultado es el de siempre, pero el camino no usó ni una vez la segunda ley
de Newton ni las fórmulas de la cinemática: solo separación de variables y
derivadas parciales. El método escala donde la cinemática no llega —fuerzas
dependientes del tiempo, coordenadas curvas, campos centrales— y es la puerta a
la mecánica cuántica: la misma función $S$ es la fase de la función de onda en
el límite semiclásico, y la ecuación de Schrödinger se reduce a la de
Hamilton-Jacobi cuando $\hbar\to0$.

## Problemas de práctica

- [Examen final
  2021-I]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2021-I#problema-2" >}}),
  problema 2: la transformación generada por $F=\lambda q^2\cot Q$ y el valor de
  $\lambda$ que independiza la hamiltoniana de $Q$.
- [Examen final
  2021-I]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2021-I#problema-3" >}}),
  problema 3: una lagrangiana inusual resuelta por completo con la generadora
  $F=-Q/q$, incluida la verificación por corchetes de Poisson.
- [Examen final
  2021-I]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2021-I#problema-4" >}}),
  problema 4: Hamilton-Jacobi con una hamiltoniana dependiente del tiempo.
- [Examen final
  2021-I]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2021-I#problema-5" >}}),
  problema 5: el proyectil completo por Hamilton-Jacobi, con una aceleración
  horizontal añadida.
- [Examen final
  2022-I]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2022-I#problema-3" >}}),
  problema 3: la misma lagrangiana inusual del año anterior, para resolverla
  completa sin mirar la solución.

## Preguntas

**1.** Una transformación de coordenadas cartesianas a polares, ¿es canónica?
¿Qué papel juegan los momentos?

**2.** ¿Por qué el corchete $\{Q,P\}=1$ dice que la transformación preserva el
área del espacio de fases?

**3.** En el ejemplo del oscilador, ¿qué representa geométricamente la constante
$Q$ y qué la constante $P$?

**4.** ¿Por qué pedir $K=0$ no es pedir demasiado? ¿Cuántas funciones
arbitrarias entran en la solución de una ecuación en derivadas parciales?

**5.** Si la hamiltoniana depende explícitamente del tiempo, ¿se conserva la
energía? ¿Cambia algo en el método de separación?

**6.** En la ecuación de Hamilton-Jacobi las superficies de $S$ constante se
propagan por el espacio de configuración como frentes, con las trayectorias como
sus rayos. ¿Qué sugiere esa geometría sobre la relación entre la mecánica de
partículas y una teoría de ondas?
