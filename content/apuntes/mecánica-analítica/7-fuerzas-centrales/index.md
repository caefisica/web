---
title: "Fuerzas centrales"
description:
  "El movimiento en un potencial que solo depende de la distancia: las órbitas
  de Kepler, las reglas de Wilson y Sommerfeld, la semejanza mecánica y el
  teorema del virial."
lead:
  "El movimiento en un potencial que solo depende de la distancia: las órbitas
  de Kepler, las reglas de Wilson y Sommerfeld, la semejanza mecánica y el
  teorema del virial."
date: 2026-12-22T09:10:00-05:00
draft: false
weight: 70
toc: true
types: ["física"]
source: landi-mc-07
---

Uno de los problemas más importantes de la mecánica clásica es el movimiento de
una partícula en un potencial $U(r)$ que solo depende de la distancia a un
centro. Es el **problema de fuerza central**. Los ejemplos clásicos son la
fuerza gravitatoria y la electrostática, donde

$$
U(r) = -\frac{\alpha}{r}. \tag{1}
$$

La constante $\alpha$ es positiva en la gravedad. En electrostática puede tener
cualquier signo.

## De dos cuerpos a uno

El lagrangiano que vas a estudiar es

$$
\mathcal{L} = \frac{1}{2} m v^2 - U(r). \tag{2}
$$

Ya sabes de dónde sale. Empieza con dos cuerpos que interactúan:

$$
\mathcal{L} = \frac{1}{2} m_1 v_1^2 + \frac{1}{2} m_2 v_2^2 - U(|\vec r_1 - \vec r_2|). \tag{3}
$$

Usa la posición del centro de masa,

$$
\vec R = \frac{m_1 \vec r_1 + m_2 \vec r_2}{m_1 + m_2}, \tag{4}
$$

y la posición relativa,

$$
\vec r = \vec r_1 - \vec r_2. \tag{5}
$$

El lagrangiano (3) queda

$$
\mathcal{L} = \frac{1}{2} M \dot{\vec R}^2 + \frac{1}{2} m \dot{\vec r}^2 - U(r), \tag{6}
$$

donde $M$ es la masa total y $m$ la **masa reducida**:

$$
\begin{aligned}
M &= m_1 + m_2, \\
m &= \frac{m_1 m_2}{m_1 + m_2}.
\end{aligned} \tag{7}
$$

Son dos partes que no se hablan entre sí. El centro de masa se mueve por su
cuenta y el movimiento relativo es el lagrangiano (2). Recuerda entonces que la
$m$ de este capítulo es la masa reducida. Cuando un cuerpo es mucho más pesado
que el otro, casi coincide con la masa del más ligero.

## El movimiento ocurre en un plano

El lagrangiano (2) solo contiene escalares, así que es invariante ante
rotaciones y el [momento
angular]({{< relref "/apuntes/mecánica-analítica/6-rotaciones-y-momento-angular" >}})
se conserva:

$$
\vec J = m (\vec r \times \vec v) = \text{constante}. \tag{8}
$$

Por definición, $\vec J$ es perpendicular a $\vec r$ y a $\vec v$. Si $\vec J$
no cambia, el movimiento se queda para siempre en el plano perpendicular a él.
Ese plano lo fijan las condiciones iniciales. Hay una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/AnalyticalMechanics/CentralForce.lean),
revisada por computadora, que vale para cualquier fuerza central.

{{< svg
  src="plano.typ"
  alt="Un plano con la órbita, los vectores r y v dentro de él y el momento angular J perpendicular"
  caption="El momento angular fija el plano de la órbita." >}}

Elige los ejes con $\vec J$ a lo largo de $\hat z$. El movimiento ocurre en el
plano $xy$ y puedes usar coordenadas polares:

$$
\begin{aligned}
x &= r \cos\phi, \\
y &= r \sin\phi.
\end{aligned} \tag{18}
$$

Con ellas,

$$
\mathcal{L} = \frac{1}{2} m (\dot r^2 + r^2 \dot\phi^2) - U(r). \tag{19}
$$

La coordenada $\phi$ es cíclica, así que su momento se conserva:

$$
p_\phi = \frac{\partial \mathcal{L}}{\partial \dot\phi} = m r^2 \dot\phi = \text{constante}. \tag{20}
$$

Es la magnitud del momento angular:

$$
J = J_z = m (x \dot y - y \dot x) = m r^2 \dot\phi = p_\phi. \tag{21}
$$

Tiene sentido. La conservación de $\vec J$ da tres constantes. Fijar el plano
gasta dos, y la que queda es esta:

$$
\boxed{J = m r^2 \dot\phi = \text{constante}.} \tag{22}
$$

### La segunda ley de Kepler

La ecuación (22) tiene una lectura geométrica. En un tiempo muy corto el radio
barre un triángulo delgado, de lados $r$ y $r \, d\phi$.

{{< svg
  src="areas.typ"
  alt="Sector delgado entre dos radios de la trayectoria, con ángulo d phi y arco r d phi"
  caption="El área barrida es casi la de un triángulo." >}}

Su área es $dA = \frac{1}{2} r \cdot r \, d\phi$. De modo que

$$
J = 2 m \dot A, \qquad \dot A = \frac{1}{2} r^2 \dot\phi. \tag{23}
$$

La cantidad $\dot A$ es la **velocidad areolar**. Como $J$ es constante, $\dot
A$ también lo es.

> **Segunda ley de Kepler.** El radio barre áreas iguales en tiempos iguales.

Fíjate en que no se usó la forma de $U(r)$. Esta ley vale para cualquier fuerza
central, no solo para la gravedad.

## El potencial efectivo

La energía también se conserva. Del lagrangiano (19),

$$
E = \frac{1}{2} m (\dot r^2 + r^2 \dot\phi^2) + U(r). \tag{24}
$$

Como $J$ es constante, puedes eliminar $\dot\phi$:

$$
\dot\phi = \frac{J}{m r^2}. \tag{25}
$$

La energía queda en función de $r$ solamente:

$$
\boxed{E = \frac{1}{2} m \dot r^2 + \frac{J^2}{2 m r^2} + U(r).} \tag{26}
$$

Es la energía de una partícula en una dimensión que se mueve en el **potencial
efectivo**

$$
\boxed{U_\text{ef}(r) = \frac{J^2}{2 m r^2} + U(r).} \tag{27}
$$

El término $J^2 / 2 m r^2$ se llama **energía centrífuga**. Crece mucho cerca
del origen, así que aleja a la partícula del centro. Cuanto mayor es $J$, más la
aleja.

Para la gravedad,

$$
U_\text{ef} = \frac{J^2}{2 m r^2} - \frac{\alpha}{r}. \tag{28}
$$

{{< svg
  src="efectivo.typ"
  alt="El potencial efectivo cae desde valores altos, tiene un mínimo negativo en r cero y sube despacio hacia cero"
  caption="El potencial efectivo de la gravedad y sus dos términos." >}}

La gravedad tira hacia el centro y el término centrífugo empuja hacia afuera. De
esa competencia sale un mínimo, de valor

$$
U_\text{ef,mín} = -\frac{m \alpha^2}{2 J^2}, \tag{28'}
$$

que está en

$$
r_0 = \frac{J^2}{m \alpha}. \tag{28''}
$$

### Tipos de movimiento

Ahora todo se analiza como en el [movimiento en una
dimensión]({{< relref "/apuntes/mecánica-analítica/5-movimiento-en-una-dimensión" >}}).
Los puntos de retorno son aquellos donde $\dot r = 0$:

$$
E = U_\text{ef}(r). \tag{29}
$$

En ellos la velocidad radial es cero, pero la partícula no se detiene. Sigue
girando, porque $\dot\phi$ nunca se anula.

{{< svg
  src="energias.typ"
  alt="Con energía positiva la recta E corta al potencial efectivo una vez; con energía negativa lo corta dos veces"
  caption="Un punto de retorno o dos, según el signo de la energía." >}}

- Si hay un solo punto de retorno, $r_\text{mín}$, el movimiento es
  **infinito**. La partícula llega de lejos, pasa cerca del centro y se va. Así
  se mueven los cometas que visitan el sistema solar una sola vez.
- Si hay dos, $r_\text{mín}$ y $r_\text{máx}$, el movimiento es **finito** y la
  partícula queda ligada.

## La solución formal

Parte de la energía (26):

$$
E = \frac{1}{2} m \dot r^2 + U_\text{ef}(r). \tag{30}
$$

Despeja $dt$, en un tramo donde $r$ crece:

$$
dt = \frac{dr}{\sqrt{\frac{2}{m} [E - U_\text{ef}(r)]}}. \tag{31}
$$

Al integrar obtienes $t(r)$:

$$
t = \int \frac{dr}{\sqrt{\frac{2}{m} [E - U_\text{ef}(r)]}} + \text{constante}. \tag{32}
$$

Para la forma de la trayectoria usa la ecuación (22),

$$
d\phi = \frac{J}{m r^2} \, dt, \tag{33}
$$

y elimina $dt$ con (31):

$$
d\phi = \frac{J}{m r^2} \frac{dr}{\sqrt{\frac{2}{m} [E - U_\text{ef}(r)]}}. \tag{34}
$$

Integra:

$$
\boxed{\phi = \int \frac{J}{m r^2} \frac{dr}{\sqrt{\frac{2}{m} [E - U_\text{ef}(r)]}} + \text{constante}.} \tag{35}
$$

Esta es la solución formal de la **trayectoria**. Como $\dot\phi = J / m r^2 >
0$, el ángulo siempre crece con el tiempo. La constante se suele tomar igual a
cero.

## Las trayectorias en la gravedad

Aplica (35) a $U = -\alpha / r$, con $\alpha > 0$:

$$
\phi = \frac{J}{m} \int \frac{dr / r^2}{\sqrt{\frac{2}{m} \left[ E - \frac{J^2}{2 m r^2} + \frac{\alpha}{r} \right]}}. \tag{36}
$$

Antes de integrar, limpia la expresión. La cantidad

$$
p = \frac{J^2}{m \alpha} \tag{37}
$$

tiene unidades de longitud (es el mismo $r_0$ de antes). Sirve para definir una
variable sin unidades:

$$
x = \frac{r}{p}. \tag{38}
$$

Entonces

$$
E - \frac{J^2}{2 m r^2} + \frac{\alpha}{r} = \frac{\alpha}{p} \left[ \eta - \frac{1}{2 x^2} + \frac{1}{x} \right],
$$

donde

$$
\eta = \frac{E p}{\alpha} = \frac{J^2 E}{m \alpha^2} \tag{39}
$$

puede ser positiva o negativa. La constante que queda delante de la integral es
$\sqrt{J^2 / (2 \alpha m p)} = 1 / \sqrt{2}$, así que

$$
\phi = \frac{1}{\sqrt{2}} \int \frac{dx / x^2}{\sqrt{\eta - \frac{1}{2 x^2} + \frac{1}{x}}}.
$$

Ahora completa el cuadrado:

$$
\eta - \frac{1}{2 x^2} + \frac{1}{x} = \eta + \frac{1}{2} - \frac{1}{2} \left( \frac{1}{x} - 1 \right)^2.
$$

Cambia de variable a $y = 1/x - 1$, con $dy = -dx / x^2$:

$$
\phi = -\frac{1}{\sqrt{2}} \int \frac{dy}{\sqrt{\frac{1}{2} + \eta - \frac{y^2}{2}}} = -\int \frac{dy}{\sqrt{1 + 2\eta - y^2}}.
$$

Esta integral es conocida, porque la derivada de $\arccos z$ es $-1 / \sqrt{1 -
z^2}$. Resulta

$$
\phi = \arccos\left( \frac{y}{\sqrt{1 + 2\eta}} \right).
$$

Define

$$
\boxed{\epsilon = \sqrt{1 + 2\eta} = \sqrt{1 + \frac{2 J^2 E}{m \alpha^2}}.} \tag{40}
$$

Entonces $\epsilon \cos\phi = y = p/r - 1$, es decir,

$$
\boxed{\frac{p}{r} = 1 + \epsilon \cos\phi.} \tag{41}
$$

Esta es la trayectoria. Depende de dos números:

- $p = J^2 / m \alpha$, el **semilado recto**, que sale del momento angular;
- $\epsilon$, la **excentricidad**, que depende también de la energía.

Con $r(\phi)$ tienes las coordenadas:

$$
\begin{aligned}
x &= r \cos\phi, \\
y &= r \sin\phi.
\end{aligned} \tag{42}
$$

(Desde aquí $x$ e $y$ vuelven a ser las coordenadas de la partícula).

La ecuación (41) describe una **sección cónica**, la curva que resulta de cortar
un cono con un plano. Cuál de ellas es depende de $\epsilon$:

| Excentricidad      | Energía                       | Trayectoria |
| ------------------ | ----------------------------- | ----------- |
| $\epsilon = 0$     | $E = -m \alpha^2 / 2 J^2$     | círculo     |
| $0 < \epsilon < 1$ | $-m \alpha^2 / 2 J^2 < E < 0$ | elipse      |
| $\epsilon = 1$     | $E = 0$                       | parábola    |
| $\epsilon > 1$     | $E > 0$                       | hipérbola   |

{{< svg
  src="conicas.typ"
  alt="Un círculo, una elipse, una parábola y una hipérbola que comparten el foco en el origen"
  caption="Cuatro trayectorias con el mismo p y distinta excentricidad. El centro de fuerza está en el origen." >}}

## Movimiento finito: la elipse

Si $E < 0$ hay dos puntos de retorno. Salen de $E = U_\text{ef}(r)$, que con
$r = p x$ y la definición (39) se escribe

$$
\eta x^2 + x - \frac{1}{2} = 0.
$$

Las soluciones son

$$
x = \frac{-1 \pm \sqrt{1 + 2\eta}}{2\eta} = \frac{1 \mp \epsilon}{2 |\eta|},
$$

porque $\eta = -|\eta|$. Multiplica por $p$ y usa $|\eta| = |E| p / \alpha$:

$$
\boxed{r_\text{mín} = \frac{\alpha}{2 |E|} (1 - \epsilon), \qquad r_\text{máx} = \frac{\alpha}{2 |E|} (1 + \epsilon).} \tag{43}
$$

La partícula se mueve en el anillo que hay entre esos dos radios.

Veamos la curva en coordenadas cartesianas. Como $\cos\phi = x/r$, la ecuación
(41) da $p - \epsilon x = r$. Eleva al cuadrado:

$$
p^2 - 2 p \epsilon x + \epsilon^2 x^2 = x^2 + y^2.
$$

Reordena y divide entre $1 - \epsilon^2$:

$$
x^2 + \frac{2 p \epsilon}{1 - \epsilon^2} x + \frac{y^2}{1 - \epsilon^2} = \frac{p^2}{1 - \epsilon^2}.
$$

Completa el cuadrado en $x$ con

$$
x_0 = \frac{p \epsilon}{1 - \epsilon^2}. \tag{44}
$$

El lado derecho se simplifica y queda

$$
(x + x_0)^2 + \frac{y^2}{1 - \epsilon^2} = \frac{p^2}{(1 - \epsilon^2)^2}.
$$

Define los semiejes

$$
\boxed{\begin{aligned}
a &= \frac{p}{1 - \epsilon^2} = \frac{\alpha}{2 |E|}, \\
b &= \frac{p}{\sqrt{1 - \epsilon^2}} = \frac{J}{\sqrt{2 m |E|}}.
\end{aligned}} \tag{45}
$$

Llegas a

$$
\boxed{\frac{(x + x_0)^2}{a^2} + \frac{y^2}{b^2} = 1,} \tag{46}
$$

que es la ecuación de una elipse. Su centro no está en el origen, sino en
$(-x_0, 0)$. El centro de fuerza ocupa uno de los focos.

{{< svg
  src="elipse.typ"
  alt="Una elipse de semiejes a y b que toca por dentro al círculo de radio r máximo y por fuera al de radio r mínimo"
  caption="La elipse vive entre los dos círculos y toca a cada uno en un punto." >}}

> **Primera ley de Kepler.** Los planetas se mueven en elipses, con el Sol en
> uno de los focos.

Del dibujo se leen los puntos de retorno, $a - x_0$ y $a + x_0$. Como $x_0 = a
\epsilon$,

$$
r_\text{mín} = a (1 - \epsilon), \qquad r_\text{máx} = a (1 + \epsilon), \tag{47}
$$

igual que en (43). En una órbita alrededor del Sol, el punto más cercano se
llama **perihelio** y el más lejano, **afelio**.

## El periodo de la órbita

El **periodo** $T$ es el tiempo en que $\phi$ avanza $2\pi$. No hace falta
ninguna integral difícil. De la ecuación (23),

$$
dt = \frac{2m}{J} \, dA. \tag{48}
$$

Integra en una vuelta entera. A la izquierda queda $T$ y a la derecha el área de
la elipse, $A = \pi a b$:

$$
T = \frac{2m}{J} \, \pi a b. \tag{49}
$$

Reemplaza $a = \alpha / 2|E|$ y $b = J / \sqrt{2 m |E|}$. El momento angular se
cancela:

$$
\boxed{T = \pi \alpha \sqrt{\frac{m}{2 |E|^3}}.} \tag{50}
$$

El periodo depende solo de la energía. Crece sin límite cuando $|E| \to 0$,
porque la órbita deja de ser cerrada.

Para un $J$ dado, la energía más baja posible es la del mínimo (28'), $|E| = m
\alpha^2 / 2 J^2$. Ahí $|E|$ es máximo y el periodo es el menor de todos:

$$
T_\text{mín} = \frac{2\pi J^3}{m \alpha^2}. \tag{51}
$$

Es decir, entre las órbitas con el mismo momento angular, la circular es la más
rápida en cerrar.

### La tercera ley de Kepler

Escribe (50) en función del semieje mayor, con $|E| = \alpha / 2a$:

$$
\boxed{T = 2\pi a^{3/2} \sqrt{\frac{m}{\alpha}}.} \tag{52}
$$

Entonces

$$
\boxed{\frac{T^2}{a^3} = \text{constante}.} \tag{53}
$$

Es la **tercera ley de Kepler**. La constante vale

$$
\frac{T^2}{a^3} = (2\pi)^2 \frac{m}{\alpha}. \tag{54}
$$

Escríbela con las masas verdaderas. Si $M$ es la masa del Sol y $m_0$ la del
planeta, $\alpha = G M m_0$. Pero cuidado: la $m$ de (54) no es $m_0$, sino la
masa reducida, $m = m_0 M / (m_0 + M)$. Por eso

$$
\frac{T^2}{a^3} = 4\pi^2 \, \frac{m_0 M}{m_0 + M} \, \frac{1}{G M m_0},
$$

o sea,

$$
\boxed{\frac{T^2}{a^3} = \frac{4\pi^2}{G (m_0 + M)}.} \tag{55}
$$

En el sistema solar $m_0 \ll M$, y el resultado es casi el mismo para todos los
planetas:

$$
\boxed{\frac{T^2}{a^3} \approx \frac{4\pi^2}{G M}.} \tag{56}
$$

Con esta fórmula estimas el periodo de un planeta a partir de su distancia al
Sol.

## Movimiento infinito: parábola e hipérbola

Si $E \geq 0$ hay un solo punto de retorno. La partícula se acerca, se desvía y
vuelve al infinito. Al revés también vale: muy lejos del centro el potencial es
cero y la energía es $\frac{1}{2} m \dot r^2 \geq 0$, así que un cuerpo que
viene del infinito no puede quedar ligado.

La solución (41) sigue siendo válida:

$$
\frac{p}{r} = 1 + \epsilon \cos\phi, \tag{57}
$$

con

$$
p = \frac{J^2}{m \alpha}, \qquad \epsilon = \sqrt{1 + \frac{2 J^2 E}{m \alpha^2}}. \tag{58}
$$

Ahora $\epsilon \geq 1$. Si despejas $r$,

$$
r = \frac{p}{1 + \epsilon \cos\phi}, \tag{59}
$$

verás que el denominador se anula para algún ángulo, y ahí $r \to \infty$. Como
$r$ debe ser positivo, solo valen los ángulos entre $-\phi^\ast$ y $\phi^\ast$,
con

$$
\phi^\ast = \arccos(-1/\epsilon). \tag{60}
$$

{{< svg
  src="hiperbola.typ"
  alt="Rama de hipérbola que rodea el origen entre dos asíntotas, con el ángulo phi asterisco y el punto más cercano r mínimo"
  caption="La partícula entra por una asíntota y sale por la otra." >}}

El punto más cercano al centro corresponde a $\phi = 0$:

$$
r_\text{mín} = \frac{p}{1 + \epsilon}. \tag{61}
$$

Para la hipérbola conviene definir, en analogía con (45),

$$
a = \frac{p}{\epsilon^2 - 1} = \frac{\alpha}{2E}. \tag{62}
$$

Entonces

$$
r_\text{mín} = a (\epsilon - 1). \tag{63}
$$

### La posición en función del tiempo

Toma $E > 0$. La ecuación (32) se escribe

$$
t = \sqrt{\frac{m}{2E}} \int \frac{r \, dr}{\sqrt{r^2 + \frac{\alpha}{E} r - \frac{p \alpha}{2E}}}.
$$

Usa $\alpha / E = 2a$ y completa el cuadrado: $r^2 + 2 a r = (r + a)^2 - a^2$.
La constante que queda es

$$
a^2 + p a = a^2 + a^2 (\epsilon^2 - 1) = a^2 \epsilon^2.
$$

Por lo tanto,

$$
t = \sqrt{\frac{m a}{\alpha}} \int \frac{r \, dr}{\sqrt{(r + a)^2 - a^2 \epsilon^2}}. \tag{64}
$$

La raíz pide un coseno hiperbólico:

$$
\begin{aligned}
r + a &= a \epsilon \cosh\xi, \\
dr &= a \epsilon \sinh\xi \, d\xi.
\end{aligned} \tag{65}
$$

La raíz se cancela con el $\sinh\xi$ de $dr$ y la integral es inmediata:

$$
t = \sqrt{\frac{m a^3}{\alpha}} \int (\epsilon \cosh\xi - 1) \, d\xi = \sqrt{\frac{m a^3}{\alpha}} \, (\epsilon \sinh\xi - \xi). \tag{66}
$$

Tienes $r$ y $t$ en función de un parámetro $\xi$:

$$
\boxed{\begin{aligned}
t &= \tau_0 (\epsilon \sinh\xi - \xi), \\
r &= a (\epsilon \cosh\xi - 1), \\
\tau_0 &= \sqrt{\frac{m a^3}{\alpha}}.
\end{aligned}} \tag{67}
$$

Faltan $x$ e $y$. De (57), $\epsilon x = p - r$. Con $p = a (\epsilon^2 - 1)$,

$$
x = a (\epsilon - \cosh\xi).
$$

Y de $y^2 = r^2 - x^2$,

$$
\begin{aligned}
y^2 &= a^2 \left[ (\epsilon \cosh\xi - 1)^2 - (\epsilon - \cosh\xi)^2 \right] \\
&= a^2 (\epsilon^2 - 1)(\cosh^2\xi - 1).
\end{aligned}
$$

En resumen,

$$
\boxed{\begin{aligned}
x &= a (\epsilon - \cosh\xi), \\
y &= a \sqrt{\epsilon^2 - 1} \, \sinh\xi, \\
t &= \tau_0 (\epsilon \sinh\xi - \xi),
\end{aligned}} \qquad -\infty < \xi < \infty. \tag{68}
$$

El instante $t = 0$ corresponde a $\xi = 0$, el punto más cercano al centro,
donde $x = a (\epsilon - 1) = r_\text{mín}$.

## Las reglas de Wilson y Sommerfeld

En 1915, once años antes de la ecuación de Schrödinger, W. Wilson y A.
Sommerfeld encontraron por separado una forma de cuantizar las órbitas cerradas.

**Regla de Wilson y Sommerfeld.** De todas las órbitas periódicas, solo se
permiten las que cumplen, para cada coordenada $q_i$ y su momento $p_i$,

$$
\oint p_i \, dq_i = 2\pi n_i \hbar, \tag{69}
$$

donde $n_i$ es un entero y la integral recorre un periodo.

Una integral así se llama **integral de acción**.

### El oscilador armónico

Para

$$
\mathcal{L} = \frac{1}{2} m \dot x^2 - \frac{1}{2} m \omega^2 x^2
$$

la solución es

$$
\begin{aligned}
x(t) &= A \cos(\omega t - \delta), \\
p(t) &= m \dot x = -m \omega A \sin(\omega t - \delta).
\end{aligned}
$$

La integral de acción es

$$
\oint p \, dx = \int_0^{2\pi/\omega} p \, \dot x \, dt = m \omega^2 A^2 \int_0^{2\pi/\omega} \sin^2(\omega t - \delta) \, dt = \pi m \omega A^2.
$$

La regla (69) exige $\pi m \omega A^2 = 2\pi n \hbar$, o sea, $m \omega^2 A^2 =
2 n \hbar \omega$. La energía del oscilador es $E = \frac{1}{2} m \omega^2 A^2$,
así que

$$
\boxed{E = n \hbar \omega, \qquad n = 0, 1, 2, \ldots}
$$

La separación entre niveles es la correcta. A la mecánica cuántica completa le
corresponde $E = (n + \frac{1}{2}) \hbar \omega$: la regla no ve la energía de
punto cero, $\frac{1}{2} \hbar \omega$.

### El átomo de hidrógeno

La fuerza electrostática tiene la misma forma que la gravitatoria. Vale todo lo
anterior con $U = -e^2 / (4\pi\epsilon_0 r)$, es decir, con

$$
\alpha = \frac{e^2}{4\pi\epsilon_0}. \tag{70}
$$

(No confundas $\epsilon_0$, la permitividad del vacío, con la excentricidad
$\epsilon$).

Los momentos son $p_r = m \dot r$ y $p_\phi = m r^2 \dot\phi = J$. Hay dos
condiciones:

$$
\oint p_r \, dr = 2\pi n_r \hbar, \tag{71a}
$$

$$
\oint p_\phi \, d\phi = 2\pi n_\phi \hbar. \tag{71b}
$$

La segunda es fácil, porque $p_\phi = J$ es constante y la integral vale $2\pi
J$. Por costumbre, $n_\phi$ se escribe $\ell$:

$$
\boxed{J = \ell \hbar, \qquad \ell = 1, 2, 3, \ldots} \tag{72}
$$

No hay valores negativos, porque elegiste los ejes de modo que $J > 0$. El valor
$\ell = 0$ se descarta: sería una órbita recta que atraviesa el núcleo.

Para la primera necesitas $p_r$. De la energía (26), con $E < 0$, $a = \alpha /
2|E|$ y $p = J^2 / m \alpha = a (1 - \epsilon^2)$,

$$
\begin{aligned}
\dot r^2 &= \frac{2}{m} \left[ E - \frac{J^2}{2 m r^2} + \frac{\alpha}{r} \right] \\
&= \frac{2 |E|}{m} \, \frac{-r^2 + 2 a r - p a}{r^2} \\
&= \frac{2 |E|}{m} \, \frac{a^2 \epsilon^2 - (r - a)^2}{r^2}.
\end{aligned}
$$

En el tramo donde $r$ crece,

$$
p_r = \sqrt{2 m |E|} \, \frac{\sqrt{a^2 \epsilon^2 - (r - a)^2}}{r}. \tag{73}
$$

Un periodo va de $r_\text{mín}$ a $r_\text{máx}$ y vuelve. Las dos mitades
aportan lo mismo, así que basta con duplicar la primera. Sommerfeld calculó la
integral:

$$
\oint p_r \, dr = 2 \int_{r_\text{mín}}^{r_\text{máx}} p_r \, dr = 2\pi a \sqrt{2 m |E|} \left( 1 - \sqrt{1 - \epsilon^2} \right). \tag{74}
$$

Llama $X = \sqrt{2 |E| / m \alpha^2}$. Entonces $a \sqrt{2 m |E|} = 1/X$ y
$\sqrt{1 - \epsilon^2} = J X$. La condición (71a) dice

$$
\frac{1 - J X}{X} = n_r \hbar,
$$

de donde

$$
X = \frac{1}{n_r \hbar + J} = \frac{1}{\hbar (n_r + \ell)}.
$$

Define un número cuántico nuevo,

$$
n = n_r + \ell, \tag{75}
$$

y despeja la energía:

$$
\boxed{E_n = -\frac{m \alpha^2}{2 \hbar^2} \frac{1}{n^2} = -\frac{m e^4}{2 (4\pi\epsilon_0)^2 \hbar^2} \frac{1}{n^2}, \qquad n = 1, 2, 3, \ldots}
$$

Son los famosos **niveles de Bohr** del átomo de hidrógeno.

## Funciones homogéneas

Antes de seguir necesitas un teorema de Euler. Una función $f(x, y)$ es
**homogénea de grado** $n$ si, para todo $\lambda > 0$,

$$
f(\lambda x, \lambda y) = \lambda^n f(x, y). \tag{76}
$$

Por ejemplo, $x^2 + y^2 + 7xy$ es homogénea de grado 2, y $1/x + 2/y$ es
homogénea de grado $-1$. En cambio, $x^2 + 2y$ no es homogénea.

Deriva los dos lados de (76) respecto de $\lambda$:

$$
x \, \frac{\partial f(\lambda x, \lambda y)}{\partial (\lambda x)} + y \, \frac{\partial f(\lambda x, \lambda y)}{\partial (\lambda y)} = n \lambda^{n-1} f(x, y).
$$

Haz $\lambda = 1$:

$$
x \, \frac{\partial f}{\partial x} + y \, \frac{\partial f}{\partial y} = n f. \tag{77}
$$

Con más variables es igual.

**Teorema de Euler.** Si $f$ es homogénea de grado $n$,

$$
\sum_i x_i \, \frac{\partial f}{\partial x_i} = n f. \tag{78}
$$

Un ejemplo conocido es la energía cinética, $T = \frac{1}{2} (a_1 \dot q_1^2 +
a_2 \dot q_2^2 + a_3 \dot q_3^2)$, homogénea de grado 2 en las velocidades. El
teorema da

$$
\sum_i \dot q_i \, \frac{\partial T}{\partial \dot q_i} = \sum_i \dot q_i p_i = 2T.
$$

Por eso, si $\mathcal{L} = T - U$ y $U$ no depende de las velocidades,

$$
E = \sum_i \dot q_i p_i - \mathcal{L} = 2T - (T - U) = T + U.
$$

Siempre que $T$ sea homogénea de grado 2 en las velocidades, la energía es la
fórmula de siempre, $T + U$.

## Semejanza mecánica

El teorema permite sacar información de un sistema sin resolverlo. Recuerda que
$\mathcal{L}$ y $c \, \mathcal{L}$, con $c$ constante, dan las mismas ecuaciones
de movimiento.

Supón que $U$ es homogénea de grado $n$ en las posiciones:

$$
U(\lambda \vec r_1, \lambda \vec r_2, \ldots) = \lambda^n \, U(\vec r_1, \vec r_2, \ldots). \tag{79}
$$

Cambia la escala de las longitudes y la del tiempo:

$$
\begin{aligned}
\vec r_i &\to \lambda \vec r_i, \\
t &\to \beta t.
\end{aligned} \tag{80}
$$

Las velocidades se multiplican por $\lambda / \beta$, y las energías cambian
así:

$$
T \to \frac{\lambda^2}{\beta^2} \, T, \qquad U \to \lambda^n \, U.
$$

Si eliges $\beta$ para que los dos factores sean iguales,

$$
\beta = \lambda^{1 - n/2}, \tag{81}
$$

todo el lagrangiano queda multiplicado por $\lambda^n$ y las ecuaciones de
movimiento no cambian.

¿Qué significa? Si una trayectoria es posible, también lo es la misma
trayectoria ampliada por un factor $\lambda$, recorrida a otro ritmo. Si $\ell$
y $\ell'$ son dos longitudes correspondientes, y $t$ y $t'$ los tiempos,

$$
\boxed{\frac{t}{t'} = \left( \frac{\ell}{\ell'} \right)^{1 - n/2}.} \tag{82}
$$

Con las demás cantidades pasa algo parecido. Para la velocidad,

$$
\boxed{\frac{v}{v'} = \left( \frac{\ell}{\ell'} \right)^{n/2}.} \tag{83}
$$

Para la energía,

$$
\boxed{\frac{E}{E'} = \left( \frac{\ell}{\ell'} \right)^n.} \tag{84}
$$

Si eliminas las longitudes entre (82) y (84), tienes el tiempo en función de la
energía:

$$
\boxed{\frac{t}{t'} = \left( \frac{E}{E'} \right)^{\frac{1}{n} - \frac{1}{2}}.} \tag{85}
$$

Y como $\vec J = m \vec r \times \vec v$,

$$
\frac{J}{J'} = \left( \frac{\ell}{\ell'} \right)^{1 + n/2}. \tag{86}
$$

### Cuatro ejemplos

**Oscilador armónico.** El potencial $U = \frac{1}{2} k x^2$ tiene $n = 2$. La
ecuación (85) da $t/t' = 1$: el periodo no depende de la amplitud. Lo mismo vale
para cualquier potencial cuadrático, $U = \frac{1}{2} \sum_{ij} A_{ij} x_i x_j$.

**Potencial** $|x|^n$**.** En el capítulo 5 calculaste el periodo para $U =
k |x|^n / n!$ y encontraste que es proporcional a $E^{1/n - 1/2}$. Es la
ecuación (85), ahora sin hacer ninguna integral.

**Caída libre.** El potencial $U = m g x$ tiene $n = 1$. La ecuación (82) da

$$
\frac{\ell}{\ell'} = \left( \frac{t}{t'} \right)^2. \tag{87}
$$

La distancia recorrida desde el reposo crece como $t^2$.

**Gravedad.** El potencial $U = -\alpha / r$ tiene $n = -1$. La ecuación (82) da

$$
\frac{t}{t'} = \left( \frac{\ell}{\ell'} \right)^{3/2}, \tag{88}
$$

que es la tercera ley de Kepler. Y la ecuación (86) da $\ell / \ell' =
(J/J')^2$, como en $p = J^2 / m \alpha$.

## El teorema del virial

Supón ahora que el movimiento ocurre en una región finita del espacio, y que las
velocidades también están acotadas. Entonces puedes decir algo sobre los
promedios en el tiempo.

La energía cinética es homogénea de grado 2 en las velocidades, así que

$$
2T = \sum_i \vec v_i \cdot \vec p_i = \frac{d}{dt} \sum_i \vec r_i \cdot \vec p_i - \sum_i \vec r_i \cdot \dot{\vec p}_i.
$$

El **promedio en el tiempo** de una función $f(t)$ es

$$
\overline{f} = \lim_{\tau \to \infty} \frac{1}{\tau} \int_0^\tau f(t) \, dt.
$$

Toma el promedio de $2T$. El primer término es una derivada total, y su promedio
es cero, porque $\vec r_i \cdot \vec p_i$ está acotado y se divide entre un
$\tau$ que crece sin límite:

$$
\lim_{\tau \to \infty} \frac{1}{\tau} \Big[ \vec r_i \cdot \vec p_i \Big]_0^\tau = 0.
$$

En el segundo reemplaza $\dot{\vec p}_i$ por la fuerza, $-\partial U / \partial
\vec r_i$. Queda

$$
\boxed{2 \overline{T} = \overline{\sum_i \vec r_i \cdot \frac{\partial U}{\partial \vec r_i}}.} \tag{89}
$$

Si además $U$ es homogénea de grado $n$, el teorema de Euler convierte la suma
en $n U$:

**Teorema del virial.** En un movimiento finito con un potencial homogéneo de
grado $n$,

$$
2 \overline{T} = n \overline{U}. \tag{90}
$$

El nombre viene del latín _vis_, que significa «fuerza». Lo demostró Clausius
en 1870.

Como $\overline{T} + \overline{U} = E$, basta con conocer la energía para tener
los dos promedios:

$$
\boxed{\begin{aligned}
\overline{U} &= \frac{2E}{n + 2}, \\
\overline{T} &= \frac{n E}{n + 2}.
\end{aligned}} \tag{91}
$$

- En el oscilador armónico, $n = 2$, y $\overline{T} = \overline{U}$. La energía
  se reparte por igual.
- En la gravedad, $n = -1$, y $\overline{U} = 2E$, $\overline{T} = -E$. Es
  coherente: el movimiento solo es finito si $E < 0$, y entonces $\overline{T}$
  es positiva.
