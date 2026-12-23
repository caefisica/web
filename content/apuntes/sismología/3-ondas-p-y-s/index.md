---
title: "Ondas P y S"
description:
  "La ley de Newton y la de Hooke dan las dos ondas que cruzan la Tierra. Con el
  retraso entre ellas se ubica un sismo."
lead:
  "La ley de Newton y la de Hooke dan las dos ondas que cruzan la Tierra. Con el
  retraso entre ellas se ubica un sismo."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 30
types: ["física"]
---

Ya tenemos las fuerzas y la deformación de la roca. Falta ponerla en movimiento.
El camino es el mismo que en la cuerda: Newton para un trozo pequeño, y luego
buscar qué viaja. Este capítulo sigue las clases 5 a 8.

## La ecuación de movimiento

Toma un cubo de lados $dx$, $dy$ y $dz$ y suma las fuerzas en la dirección $x$.

**Las caras $x$.** La derecha recibe $\sigma_{xx}(x + dx)$ por su área $dy\,dz$.
La izquierda tiene la normal al revés y recibe $-\sigma_{xx}(x)$ por la misma
área. Se suman, y queda

$$
\left[\sigma_{xx}(x + dx) - \sigma_{xx}(x)\right]dy\,dz = \frac{\partial\sigma_{xx}}{\partial x}\,dx\,dy\,dz.
$$

Si el esfuerzo es igual a los dos lados, no hay fuerza neta. Lo que mueve la
roca no es el esfuerzo, sino cómo cambia de un lugar a otro.

**Las otras caras.** Las caras $y$ también tiran en la dirección $x$, con
$\sigma_{xy}$, y las caras $z$, con $\sigma_{xz}$. Cada par deja su derivada.

**Newton.** La masa es $\rho\,dx\,dy\,dz$. Divide entre el volumen:

$$
\rho\frac{\partial^2u_x}{\partial t^2} = \frac{\partial\sigma_{xx}}{\partial x} + \frac{\partial\sigma_{xy}}{\partial y} + \frac{\partial\sigma_{xz}}{\partial z}. \tag{1}
$$

Para $y$ y $z$ es igual. Con índices, las tres caben en una línea: $\rho\,\ddot
u_i = \partial\sigma_{ij}/\partial x_j$. Cada punto encima de $u$ es una
derivada en el tiempo. El peso no aparece porque la roca en reposo ya lo
equilibra, y la onda solo añade un cambio pequeño.

## Dos casos que se resuelven a mano

Antes del caso general, mira una onda que avanza en $x$. Todo depende de $x$ y
$t$, y las derivadas en $y$ y en $z$ son cero.

### Movimiento a lo largo

Supón que la roca se mueve en $x$, la misma dirección en que avanza la onda. La
única deformación es $e_{xx} = \partial u_x/\partial x$, y la dilatación es la
misma. La ley de Hooke da

$$
\sigma_{xx} = \lambda\theta + 2\mu e_{xx} = (\lambda + 2\mu)\frac{\partial u_x}{\partial x}.
$$

Ponlo en (1):

$$
\rho\frac{\partial^2u_x}{\partial t^2} = (\lambda + 2\mu)\frac{\partial^2u_x}{\partial x^2}.
$$

Es la ecuación de la cuerda. Donde estaba $\tau$ hay $\lambda + 2\mu$. La
velocidad es

$$
\alpha = \sqrt{\frac{\lambda + 2\mu}{\rho}}. \tag{2}
$$

Es la **onda P**. Comprime y estira la roca, como el sonido.

### Movimiento de lado

Supón ahora que la roca se mueve en $y$ mientras la onda avanza en $x$. La única
derivada es $\partial u_y/\partial x$. La deformación es la mitad, $e_{xy} =
\frac{1}{2}\partial u_y/\partial x$, y el esfuerzo es $\sigma_{xy} = 2\mu
e_{xy} = \mu\,\partial u_y/\partial x$. La ecuación de movimiento en $y$ queda

$$
\rho\frac{\partial^2u_y}{\partial t^2} = \mu\frac{\partial^2u_y}{\partial x^2}, \qquad \beta = \sqrt{\frac{\mu}{\rho}}. \tag{3}
$$

Es la **onda S**. Corta la roca sin cambiar su volumen. No existe en un líquido,
porque ahí $\mu = 0$ y nada devuelve el material a su sitio.

{{< svg src="ondas.typ" alt="Dos mallas deformadas por una onda que avanza a la derecha. En la onda P las líneas verticales se juntan y se separan. En la onda S las líneas verticales suben y bajan sin juntarse." caption="Una malla de roca al paso de una onda P y de una onda S. Las dos avanzan a la derecha." >}}

$\alpha$ siempre es mayor que $\beta$, porque $\lambda + 2\mu$ es mayor que
$\mu$. En un sólido de Poisson, $\lambda = \mu$ y $\alpha = \sqrt3\,\beta$.

**Ejemplo.** El granito tiene $\lambda = \mu = 30$ GPa y $\rho = 2700$ kg/m³.
Entonces $\alpha = \sqrt{90\times10^9/2700} = 5.77$ km/s y $\beta = 3.33$ km/s.

## El caso general

¿Habrá otras ondas, con un movimiento más complicado? No. Para verlo, pon la ley
de Hooke completa en (1), con $\lambda$ y $\mu$ iguales en todas partes.

**Paso 1: cada término.** Los tres esfuerzos son

$$
\begin{aligned}
\sigma_{xx} &= \lambda\theta + 2\mu\frac{\partial u_x}{\partial x}, \\
\sigma_{xy} &= \mu\left(\frac{\partial u_x}{\partial y} + \frac{\partial u_y}{\partial x}\right), \\
\sigma_{xz} &= \mu\left(\frac{\partial u_x}{\partial z} + \frac{\partial u_z}{\partial x}\right).
\end{aligned}
$$

**Paso 2: deriva y suma.** Deriva la primera en $x$, la segunda en $y$ y la
tercera en $z$. Junta por un lado las segundas derivadas de $u_x$ y por otro las
mezcladas:

$$
\begin{aligned}
\rho\,\ddot u_x = \lambda\frac{\partial\theta}{\partial x} &+ \mu\frac{\partial}{\partial x}\left(\frac{\partial u_x}{\partial x} + \frac{\partial u_y}{\partial y} + \frac{\partial u_z}{\partial z}\right) \\
&+ \mu\left(\frac{\partial^2u_x}{\partial x^2} + \frac{\partial^2u_x}{\partial y^2} + \frac{\partial^2u_x}{\partial z^2}\right).
\end{aligned}
$$

El primer paréntesis es $\theta$. El segundo es el **laplaciano** de $u_x$,
$\nabla^2u_x$, la suma de sus segundas derivadas. Con las tres componentes
juntas,

$$
\rho\,\ddot{\vec u} = (\lambda + \mu)\nabla\theta + \mu\nabla^2\vec u. \tag{4}
$$

**Paso 3: mira solo el volumen.** Toma la divergencia de (4), es decir, deriva
la ecuación de $x$ en $x$, la de $y$ en $y$, la de $z$ en $z$ y súmalas. La
divergencia de $\vec u$ es $\theta$ y la de $\nabla\theta$ es $\nabla^2\theta$:

$$
\rho\,\ddot\theta = (\lambda + \mu)\nabla^2\theta + \mu\nabla^2\theta = (\lambda + 2\mu)\nabla^2\theta.
$$

Los cambios de volumen viajan con la velocidad $\alpha$, y solo con ella.

**Paso 4: mira solo el giro.** El **rotacional** $\nabla\times\vec u$ mide
cuánto gira cada trozo. El rotacional de un gradiente es siempre cero, porque
las derivadas cruzadas se cancelan. De (4) desaparece el primer término:

$$
\rho\frac{\partial^2}{\partial t^2}(\nabla\times\vec u) = \mu\nabla^2(\nabla\times\vec u).
$$

Los giros viajan con la velocidad $\beta$. Un sólido isótropo no tiene más que
esas dos ondas.

Para las ondas planas, este resultado tiene una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/Seismology/BodyWaves.lean),
revisada por computadora.

### Los potenciales

A veces conviene escribir el desplazamiento como la suma de esas dos partes:

$$
\vec u = \nabla\phi + \nabla\times\vec\psi. \tag{5}
$$

$\phi$ y $\vec\psi$ se llaman **potenciales**. El primero no gira y da la onda
P. El segundo no cambia el volumen y da la S. Cada uno cumple su propia
ecuación:

$$
\nabla^2\phi = \frac{1}{\alpha^2}\ddot\phi, \qquad \nabla^2\vec\psi = \frac{1}{\beta^2}\ddot{\vec\psi}.
$$

Los usaremos cuando la P y la S se mezclen en la superficie.

## A qué distancia fue el sismo

La P llega primero. Si las dos ondas siguen el mismo camino de longitud $d$,
tardan $d/\alpha$ y $d/\beta$. El retraso de la S es

$$
\Delta t = d\left(\frac{1}{\beta} - \frac{1}{\alpha}\right). \tag{6}
$$

{{< svg src="distancia.typ" alt="Tiempo de llegada contra distancia. La recta de la onda S es más empinada que la de la P. A 197 kilómetros la separación vertical entre las dos es de 24 segundos." caption="Los tiempos de la P y de la S en la corteza. La separación crece con la distancia." >}}

No hace falta saber a qué hora ocurrió el sismo: se resta y desaparece.

**Ejemplo.** En la corteza, con $\alpha = 6$ km/s y $\beta = \alpha/\sqrt3 =
3.46$ km/s, el paréntesis vale $0.289 - 0.167 = 0.122$ s/km. Al despejar, $d =
8.2\,\Delta t$, con $d$ en kilómetros y $\Delta t$ en segundos. Un retraso de 24
s pone el sismo a 197 km.

Una estación da una distancia, no una dirección. El sismo está en algún punto de
un círculo. Con tres estaciones, los tres círculos se cruzan cerca del
epicentro.

## Ondas planas

Lejos de la fuente, el frente de una onda se ve plano, como el horizonte. Una
onda armónica plana es

$$
u = A\,e^{i(\omega t - \vec k\cdot\vec x)}, \qquad \vec k\cdot\vec x = k_xx + k_yy + k_zz. \tag{7}
$$

La fase es la misma en todos los puntos con igual $\vec k\cdot\vec x$, y esos
puntos forman un plano perpendicular a $\vec k$. El **vector de onda** $\vec k$
apunta hacia donde avanza la onda. Su módulo es $k = 2\pi/\Lambda = \omega/v$,
como en la cuerda.

- En la P, la roca se mueve a lo largo de $\vec k$.
- En la S, se mueve en el plano perpendicular a $\vec k$. Ahí hay dos
  direcciones independientes, y por eso hay dos ondas S.

El vector **lentitud** $\vec s = \vec k/\omega$ tiene la misma dirección y su
módulo es $1/v$. Dice cuántos segundos tarda la onda por kilómetro. No depende
de la frecuencia, y por eso sirve para seguir rayos.

## Ondas esféricas

Cerca de una fuente pequeña los frentes son esferas. La energía que sale cada
segundo se reparte en un área $4\pi r^2$, así que el flujo baja como $1/r^2$. El
flujo va como la amplitud al cuadrado. Por tanto, la amplitud baja como $1/r$:

$$
\phi(r,t) = \frac{f(t - r/v)}{r}. \tag{8}
$$

Al doble de distancia, la amplitud es la mitad. Esto se llama **expansión
geométrica**. La energía no se pierde. Solo se reparte.

## La energía de una onda sísmica

Repite la cuenta de la cuerda para una S, $u_y = A\cos(\omega t - kx)$. La
energía cinética por volumen es $\frac{1}{2}\rho\,\dot u_y^2$ y su promedio,
$\frac{1}{4}\rho\omega^2A^2$. La elástica es $\frac{1}{2}\sigma_{ij}e_{ij}$. Los
términos $xy$ y $yx$ suman $\frac{1}{2}\mu(\partial u_y/\partial x)^2$, con
promedio $\frac{1}{4}\mu k^2A^2$. Como $\mu k^2 = \rho\beta^2k^2 =
\rho\omega^2$, las dos son iguales. Para la P pasa lo mismo con $\lambda + 2\mu$
y $\alpha$.

$$
\bar{\mathcal E} = \frac{1}{2}\rho A^2\omega^2, \qquad \bar F = \frac{1}{2}\rho v A^2\omega^2. \tag{9}
$$

Con la misma amplitud, una onda de 1 Hz lleva cien veces más energía que una de
0.1 Hz.

## Los tres componentes

Un sismómetro registra el movimiento vertical, el norte-sur y el este-oeste. Los
puntos cardinales no tienen nada que ver con la onda. Conviene girar los dos
horizontales:

- **Radial**: sobre la línea que va de la fuente a la estación.
- **Transversal**: horizontal y perpendicular a esa línea.

{{< svg src="componentes.typ" alt="Vista desde arriba. Una línea va de la fuente a la estación con un ángulo zeta medido desde el norte. En la estación se dibujan los ejes norte y este, y los ejes radial y transversal girados." caption="Vista desde arriba. El eje radial sigue la dirección en que avanza la onda, que forma un ángulo ζ con el norte." >}}

Si la onda avanza con un ángulo $\zeta$ medido desde el norte hacia el este, se
proyecta cada componente sobre los ejes nuevos:

$$
\begin{aligned}
u_R &= u_N\cos\zeta + u_E\,\text{sen}\,\zeta, \\
u_T &= -u_N\,\text{sen}\,\zeta + u_E\cos\zeta.
\end{aligned} \tag{10}
$$

**Ejemplo.** Con $\zeta = 60°$, $u_N = 2$ mm y $u_E = 3$ mm, resulta $u_R =
3.60$ mm y $u_T = -0.23$ mm. Casi todo el movimiento es radial. Eso no se veía
en los dos registros originales.

Así se separan las dos ondas S. La **SV** se mueve en el plano vertical del rayo
y aparece en el vertical y el radial, igual que la P. La **SH** se mueve en
horizontal y solo aparece en el transversal.

## Preguntas

**1.** Una onda P armónica viaja a 10 km/s y su deformación máxima es $10^{-8}$.
Halla la amplitud del desplazamiento para periodos de 1, 10 y 100 s.

{{< details "Solución" >}}

Con $u = A\cos(\omega t - kx)$, la deformación máxima es $kA$. Como $k =
2\pi/(\alpha T)$,

$$
A = \frac{10^{-8}\alpha T}{2\pi}.
$$

Son 16 µm, 0.16 mm y 1.6 mm. Para la misma deformación, una onda de periodo
largo mueve más el suelo.

{{< /details >}}

**2.** Una onda S viaja en $x$ con $u_y = A\,\text{sen}(\omega t - kx)$. Halla
la dilatación y los esfuerzos.

{{< details "Solución" >}}

Solo $\partial u_y/\partial x$ es distinta de cero, así que $e_{xy} = e_{yx} =
-\frac{1}{2}kA\cos(\omega t - kx)$ y $\theta = 0$. La ley de Hooke da

$$
\sigma_{xy} = \sigma_{yx} = -\mu kA\cos(\omega t - kx),
$$

y los demás son cero. La onda S no cambia el volumen.

{{< /details >}}

**3.** Para la onda P $u_x = A\,\text{sen}(\omega t - kx)$, ¿hay esfuerzo en $y$
y en $z$, aunque nada se mueve en esas direcciones?

{{< details "Solución" >}}

Sí. La única deformación es $e_{xx} = \theta = -kA\cos(\omega t - kx)$, y la ley
de Hooke da

$$
\sigma_{xx} = (\lambda + 2\mu)e_{xx}, \qquad \sigma_{yy} = \sigma_{zz} = \lambda e_{xx}.
$$

La roca vecina impide que el material se expanda hacia los lados, y eso cuesta
un esfuerzo. Por eso $\alpha$ lleva $\lambda + 2\mu$ en vez de $E$.

{{< /details >}}

**4.** La densidad está en el denominador de $\alpha$. ¿Por qué entonces las
rocas más densas suelen ser más rápidas?

{{< details "Solución" >}}

Porque al apretar una roca o cambiar sus minerales, las constantes elásticas
suelen crecer más que la densidad. Entre la corteza y el manto, la densidad sube
de unos 2.8 a 3.3 g/cm³, un 18 %. El módulo $\rho\alpha^2$ sube mucho más, y
$\alpha$ pasa de unos 6.8 a 8.1 km/s.

{{< /details >}}
