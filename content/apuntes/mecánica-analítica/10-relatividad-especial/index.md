---
title: "Relatividad especial"
description:
  "La velocidad máxima, el intervalo, las transformaciones de Lorentz, los
  cuadrivectores, la partícula relativista y la ecuación de Dirac."
lead:
  "La velocidad máxima, el intervalo, las transformaciones de Lorentz, los
  cuadrivectores, la partícula relativista y la ecuación de Dirac."
date: 2026-12-22T09:40:00-05:00
draft: false
weight: 100
toc: true
types: ["física"]
source: landi-mc-10
---

## Una velocidad máxima

En física hay una ley que dice:

$$
\text{Nada se mueve más rápido que } c = 299\,792\,458 \text{ m/s.} \tag{1}
$$

Es quizá la ley más fundamental de toda la física. Las teorías modernas se
apoyan en ella, y el acuerdo con los experimentos es notable.

El valor $c \approx 3 \times 10^8$ m/s es también la velocidad de la luz en el
vacío, porque los fotones no tienen masa. Pero la ley no trata del
electromagnetismo. Es una ley de la mecánica.

Nadie sabe por qué la ley (1) es cierta: la naturaleza es así. Aun así, tiene
sentido. Si la velocidad de las partículas tiene un límite, también lo tiene la
velocidad de las **interacciones**. Si alguien sacudiera el Sol, los planetas no
lo notarían en ese instante. La Tierra tardaría unos ocho minutos en enterarse.

### El conflicto con la mecánica clásica

La ley (1) contradice la mecánica clásica. Si aplicas una fuerza constante $F$ a
un cuerpo, su velocidad crece así:

$$
v = v_0 + \frac{F}{m} t. \tag{2}
$$

Basta esperar lo suficiente para que $v$ supere a $c$.

El desacuerdo es más profundo que eso. No está solo en las fuerzas, sino en la
**cinemática**. La mecánica clásica usa la transformación de Galileo. Si el
sistema $K'$ se mueve con velocidad $\vec V$ respecto de $K$, las posiciones de
una partícula en los dos sistemas cumplen

$$
\vec r = \vec r\,' + \vec V t, \tag{3}
$$

y por tanto

$$
\vec v = \vec v\,' + \vec V. \tag{4}
$$

Con $v'$ y $V$ menores que $c$ es fácil obtener $v > c$. Si aceptamos la ley
(1), la ecuación (3) tiene que cambiar. La nueva ley será la **transformación de
Lorentz**, que se reduce a (3) cuando $V \ll c$.

### La velocidad de la luz es la misma para todos

Supón que una partícula se mueve con $v = c$ en $K$. ¿Qué velocidad tiene en
$K'$? No puede ser mayor que $c$. Tampoco puede ser menor: si lo fuera, en $K'$
podría haber otra partícula un poco más rápida que ella, y esa partícula
superaría a $c$ vista desde $K$. Solo queda una opción:

$$
\text{La velocidad } c \text{ es la misma en todo sistema inercial.} \tag{5}
$$

Parece extraño, pero así se comporta la luz. Se propaga con velocidad $c$ en un
laboratorio en la Tierra y también en cualquier otro sistema inercial.

### La simultaneidad es relativa

La afirmación (5) tiene consecuencias profundas. Considera dos sistemas, $K$ y
$K'$. El segundo se mueve con velocidad $V$ a lo largo del eje $x$. En $K'$ hay
tres puntos fijos, $B$, $A$ y $C$, con $A$ justo en el medio.

{{< svg
  src="sistemas.typ"
  alt="Dos sistemas de ejes paralelos, K y K prima. K prima se mueve hacia la derecha con velocidad V. En su eje están los puntos B, A y C, y de A salen dos señales, una hacia B y otra hacia C"
  caption="Desde A salen dos señales de luz a la vez, una hacia B y otra hacia C." >}}

Desde $A$ salen al mismo tiempo dos señales de luz. Para un observador en $K'$,
las dos recorren la misma distancia con la misma velocidad. Llegan a $B$ y a $C$
**al mismo tiempo**.

Para un observador en $K$, las señales también viajan con velocidad $c$, pero
los puntos se mueven hacia la derecha. $B$ va al encuentro de su señal y $C$
huye de la suya. La señal llega **primero a $B$** y después a $C$.

{{< svg
  src="simultaneidad.typ"
  alt="Diagrama con x en el eje horizontal y ct en el vertical. Tres rectas inclinadas y paralelas son las líneas de B, A y C. Desde A salen dos rayos a 45 grados, que cortan la línea de B abajo y la de C más arriba"
  caption="La misma escena vista desde K. Los rayos de luz van a 45 grados. El que va hacia B llega antes que el que va hacia C." >}}

Dos sucesos simultáneos en un sistema no tienen por qué serlo en otro. Entonces
**el tiempo no es absoluto**. El problema no estaba en las leyes de la dinámica,
sino en nuestra idea de espacio y de tiempo. Hay que tratarlos juntos, como
partes de una misma estructura: el **espacio-tiempo**.

## El intervalo

Un **suceso** es algo que ocurre en un lugar y en un instante. Para describirlo
usamos cuatro números. Como primera coordenada conviene tomar $ct$, que tiene
unidades de longitud como las otras tres:

$$
\text{suceso} = (ct, x, y, z). \tag{6}
$$

La sucesión de sucesos por los que pasa una partícula es su **línea de
universo**. El espacio de cuatro dimensiones donde se dibuja es el **espacio de
Minkowski**.

Una señal de luz sale del suceso $(ct_1, x_1, y_1, z_1)$ y llega al suceso
$(ct_2, x_2, y_2, z_2)$. Como viaja con velocidad $c$,

$$
c^2 (t_2 - t_1)^2 - (x_2 - x_1)^2 - (y_2 - y_1)^2 - (z_2 - z_1)^2 = 0. \tag{7}
$$

En otro sistema inercial $K'$ la señal también viaja con velocidad $c$, así que

$$
c^2 (t_2' - t_1')^2 - (x_2' - x_1')^2 - (y_2' - y_1')^2 - (z_2' - z_1')^2 = 0. \tag{8}
$$

Esta combinación de tiempo y espacio aparece en toda la teoría. Se llama
**intervalo**:

$$
\boxed{s_{12}^2 = c^2 (t_2 - t_1)^2 - (x_2 - x_1)^2 - (y_2 - y_1)^2 - (z_2 - z_1)^2.} \tag{9}
$$

Para dos sucesos unidos por una señal de luz,

$$
s_{12} = s_{12}' = 0. \tag{10}
$$

Si los une una partícula con $v < c$, entonces $s_{12}^2 > 0$. Si para unirlos
hiciera falta ir más rápido que $c$, entonces $s_{12}^2 < 0$.

Entre dos sucesos muy cercanos el intervalo es

$$
\boxed{ds^2 = c^2 dt^2 - dx^2 - dy^2 - dz^2.} \tag{11}
$$

Es una especie de distancia en cuatro dimensiones. La diferencia con la
distancia euclidiana son los signos negativos de la parte espacial.

### El intervalo es invariante

Ya sabemos que

$$
s = 0 \text{ en } K \quad \Leftrightarrow \quad s' = 0 \text{ en } K'. \tag{12}
$$

Ahora veremos algo mucho más fuerte, de donde sale todo lo demás:

$$
\boxed{s = s'} \tag{13}
$$

para dos sistemas inerciales cualesquiera y dos sucesos cualesquiera. Una
cantidad que vale lo mismo en todos los sistemas inerciales se llama
**invariante**. En una teoría donde tantas cosas son relativas, los invariantes
son lo más valioso.

Para demostrarlo, toma dos sistemas $K_a$ y $K_b$ con velocidad relativa $\vec
V_{ab}$. Los intervalos $ds_a^2$ y $ds_b^2$ entre los mismos dos sucesos son
infinitésimos del mismo orden, y cuando uno es cero el otro también. Tienen que
ser proporcionales:

$$
ds_a^2 = f(V_{ab}) \, ds_b^2. \tag{14}
$$

La función $f$ no puede depender de las coordenadas ni del tiempo, porque el
espacio y el tiempo son homogéneos. Tampoco puede depender de la dirección de
$\vec V_{ab}$, porque el espacio es isótropo. Solo queda la magnitud $V_{ab}$.

Añade un tercer sistema $K_c$:

$$
\begin{aligned}
ds_a^2 &= f(V_{ac}) \, ds_c^2, \\
ds_b^2 &= f(V_{bc}) \, ds_c^2.
\end{aligned} \tag{15}
$$

De (14) y (15) resulta $ds_a^2 = f(V_{ab}) f(V_{bc}) \, ds_c^2$. Al comparar con
la primera línea de (15),

$$
f(V_{ac}) = f(V_{ab}) \, f(V_{bc}). \tag{16}
$$

Ahora piensa en cómo se combinan las velocidades. $V_{ac}$ no depende solo de
las magnitudes $V_{ab}$ y $V_{bc}$: también depende del **ángulo** entre $\vec
V_{ab}$ y $\vec V_{bc}$. Pero ese ángulo no aparece en el lado derecho de (16).
La única salida es que $f$ sea una constante. Entonces (16) dice que $f = f^2$,
y por tanto $f = 1$:

$$
\boxed{ds = ds'.} \tag{17}
$$

Al integrar se obtiene (13) para intervalos finitos.

## El tiempo propio

El **tiempo propio** es el que marca un reloj que viaja con la partícula. Para
calcularlo, escribe la invariancia del intervalo:

$$
c^2 dt^2 - dx^2 - dy^2 - dz^2 = c^2 dt'^2 - dx'^2 - dy'^2 - dz'^2. \tag{18}
$$

Si $K'$ se mueve con la partícula, $dx' = dy' = dz' = 0$. Además, $dx^2 + dy^2 +
dz^2 = V^2 dt^2$, donde $V$ es la velocidad de la partícula. Queda

$$
\boxed{dt' = \frac{ds}{c} = dt \sqrt{1 - V^2/c^2}.} \tag{19}
$$

Para un tiempo finito,

$$
\Delta t' = \int_{t_1}^{t_2} \sqrt{1 - V^2/c^2} \, dt, \tag{20}
$$

y si la velocidad es constante,

$$
\Delta t' = \Delta t \sqrt{1 - V^2/c^2}. \tag{21}
$$

Como $V < c$,

$$
\sqrt{1 - V^2/c^2} < 1, \tag{22}
$$

y por tanto

$$
\Delta t' < \Delta t. \tag{23}
$$

El reloj en movimiento avanza más despacio. Es la **dilatación del tiempo**.

### Los muones de la atmósfera

Los rayos cósmicos producen muones en la atmósfera, a unos 15 km de altura. Un
muón en reposo vive en promedio $2{,}2$ microsegundos. En ese tiempo la luz
recorre unos 660 m. Sin dilatación del tiempo, casi ningún muón llegaría al
suelo.

Pero para muones con $V/c \approx 0{,}994$,

$$
\frac{1}{\sqrt{1 - V^2/c^2}} \approx 9{,}14.
$$

Vistos desde la Tierra, viven unas 9 veces más y recorren en promedio unos 6 km.
La fracción que llega al suelo es $e^{-15/6} \approx 0{,}08$, cerca del 8 %. Sin
dilatación sería $e^{-23} \approx 10^{-10}$. Los muones llegan, y los
detectamos.

## La transformación de Lorentz

Busquemos la ley completa que relaciona dos sistemas inerciales. $K'$ se mueve
con velocidad $V$ a lo largo del eje $x$ de $K$, y los orígenes coinciden en
$t = t' = 0$. Las direcciones perpendiculares al movimiento no cambian:

$$
\begin{aligned}
y &= y', \\
z &= z'.
\end{aligned} \tag{24}
$$

La invariancia del intervalo pide entonces

$$
c^2 t^2 - x^2 = c^2 t'^2 - x'^2. \tag{25}
$$

Se parece a algo conocido. Las
[rotaciones]({{< relref "/apuntes/mecánica-analítica/6-rotaciones-y-momento-angular" >}})
del plano dejan igual $x^2 + y^2$ y se escriben con senos y cosenos. Aquí hay un
signo menos, así que usamos funciones **hiperbólicas**:

$$
\begin{aligned}
x &= x' \cosh\phi + ct' \sinh\phi, \\
ct &= x' \sinh\phi + ct' \cosh\phi.
\end{aligned} \tag{26}
$$

Puedes comprobarlo. Los términos cruzados se cancelan, y con $\cosh^2\phi -
\sinh^2\phi = 1$ queda

$$
\begin{aligned}
(ct)^2 - x^2 &= (ct')^2 (\cosh^2\phi - \sinh^2\phi) + x'^2 (\sinh^2\phi - \cosh^2\phi) \\
&= (ct')^2 - x'^2.
\end{aligned}
$$

Falta conocer $\phi$. Sigue el movimiento del origen de $K'$, donde $x' = 0$.
Las dos líneas de (26) dan $x = ct' \sinh\phi$ y $ct = ct' \cosh\phi$. Su
cociente es $x/(ct) = \tanh\phi$. Pero $x/t$ es la velocidad $V$ de $K'$, así
que

$$
\boxed{\tanh\phi = \frac{V}{c}.} \tag{27}
$$

El número $\phi$ se llama **rapidez**. De (27) salen

$$
\sinh\phi = \frac{V/c}{\sqrt{1 - V^2/c^2}}, \qquad \cosh\phi = \frac{1}{\sqrt{1 - V^2/c^2}}. \tag{28}
$$

Con la abreviatura

$$
\gamma = \frac{1}{\sqrt{1 - V^2/c^2}} \geq 1, \tag{29}
$$

la ecuación (26) se convierte en la **transformación de Lorentz**:

$$
\boxed{\begin{aligned}
x &= \gamma \, (x' + V t'), \\
t &= \gamma \left( t' + \frac{V x'}{c^2} \right).
\end{aligned}} \tag{30}
$$

Es la única transformación lineal que conserva el intervalo (25) sin invertir
los ejes. Lo prueba esta
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/AnalyticalMechanics/LorentzTransformation.lean),
revisada por computadora.

Comprueba que respeta la ley de la que partimos. Si en $K'$ una señal cumple
$x' = ct'$, entonces $x = \gamma (c + V) t'$ y $t = \gamma (1 + V/c) t'$, y

$$
x' = ct' \quad \Rightarrow \quad x = ct. \tag{31}
$$

Cuando $V \ll c$, $\gamma \approx 1$ y queda

$$
\begin{aligned}
x &\approx x' + V t', \\
t &\approx t',
\end{aligned} \tag{32}
$$

que es la transformación de Galileo. La mecánica clásica vale a velocidades
bajas.

Para invertir (30) no hace falta despejar. Si $K'$ se mueve con velocidad $V$
respecto de $K$, entonces $K$ se mueve con velocidad $-V$ respecto de $K'$.
Basta cambiar el signo de $V$:

$$
\begin{aligned}
x' &= \gamma \, (x - V t), \\
t' &= \gamma \left( t - \frac{V x}{c^2} \right).
\end{aligned} \tag{33}
$$

{{< svg
  src="minkowski.typ"
  alt="Diagrama de Minkowski con los ejes x y ct perpendiculares. Los ejes x prima y ct prima están inclinados hacia la recta de la luz, a 45 grados. Una hipérbola corta los ejes ct y ct prima en los puntos 1 de cada sistema, y otra corta los ejes x y x prima"
  caption="Los dos sistemas en un mismo diagrama. Los ejes de K' se cierran hacia el rayo de luz. Las hipérbolas marcan la unidad en cada eje, porque sobre ellas el intervalo es constante." >}}

### La contracción de las longitudes

Una varilla está en reposo en $K'$, y ahí mide $\Delta x'$. Es su **longitud
propia**. Para medirla desde $K$ hay que anotar la posición de los dos extremos
**en el mismo instante $t$**. Con $\Delta t = 0$, la primera línea de (33) da
$\Delta x' = \gamma \, \Delta x$, es decir,

$$
\Delta x = \Delta x' \sqrt{1 - V^2/c^2}. \tag{34}
$$

La varilla en movimiento es más corta que en reposo.

### La suma de velocidades

Las velocidades en los dos sistemas son

$$
v_x = \frac{dx}{dt}, \qquad v_x' = \frac{dx'}{dt'}. \tag{35}
$$

La versión infinitesimal de (30) es

$$
\begin{aligned}
dx &= \gamma \, (dx' + V dt'), \\
dt &= \gamma \left( dt' + \frac{V}{c^2} dx' \right).
\end{aligned} \tag{36}
$$

Divide una entre otra y luego divide arriba y abajo por $dt'$:

$$
\boxed{v_x = \frac{v_x' + V}{1 + V v_x'/c^2}.} \tag{37}
$$

En las otras direcciones $dy = dy'$, pero el tiempo sí cambia:

$$
\boxed{v_y = \frac{v_y' \sqrt{1 - V^2/c^2}}{1 + V v_x'/c^2}.} \tag{38}
$$

Para $v_z$ vale lo mismo. Prueba (37) con $v_x' = c$: el resultado es $v_x = c$,
sin importar $V$. Y si $v_x' = V = c/2$, la suma no es $c$, sino $4c/5$. Dos
velocidades menores que $c$ siempre suman menos que $c$, y eso también está en
la demostración en Lean.

La rapidez hace todo esto más sencillo. La ecuación (37) es la fórmula de la
tangente hiperbólica de una suma. Las velocidades no se suman, pero **las
rapideces sí**: $\phi_{\text{total}} = \phi_1 + \phi_2$.

## Cuadrivectores

Un punto del espacio-tiempo se describe con cuatro componentes $x^\mu$, con
$\mu = 0, 1, 2, 3$:

$$
x^0 = ct, \qquad x^1 = x, \qquad x^2 = y, \qquad x^3 = z. \tag{39}
$$

También escribimos

$$
x^\mu = (ct, \vec r), \tag{40}
$$

con la parte temporal primero y la espacial después. El intervalo desde el
origen,

$$
s^2 = (x^0)^2 - (x^1)^2 - (x^2)^2 - (x^3)^2, \tag{41}
$$

es el mismo en todo sistema inercial. El tiempo y el espacio entran con signos
distintos. Para manejar esos signos se define otro objeto con el índice abajo:

$$
x_\mu = (ct, -\vec r). \tag{42}
$$

Es decir,

$$
x_0 = x^0, \qquad x_i = -x^i, \quad i = 1, 2, 3. \tag{43}
$$

Los índices griegos ($\mu, \nu, \ldots$) van de 0 a 3. Los latinos ($i, j,
\ldots$) van de 1 a 3. Las componentes $x^\mu$ se llaman **contravariantes** y
las $x_\mu$ se llaman **covariantes**.

Con esta notación, la transformación (33) es

$$
\begin{aligned}
x'^0 &= \gamma \left( x^0 - \frac{V}{c} x^1 \right), \\
x'^1 &= \gamma \left( x^1 - \frac{V}{c} x^0 \right), \\
x'^2 &= x^2, \\
x'^3 &= x^3.
\end{aligned} \tag{44}
$$

Para las componentes covariantes, cambia el signo de la parte espacial:

$$
\begin{aligned}
x_0' &= \gamma \left( x_0 + \frac{V}{c} x_1 \right), \\
x_1' &= \gamma \left( x_1 + \frac{V}{c} x_0 \right), \\
x_2' &= x_2, \\
x_3' &= x_3.
\end{aligned} \tag{45}
$$

### La regla de la suma

Con las dos clases de componentes, el intervalo es

$$
s^2 = \sum_{\mu=0}^{3} x_\mu x^\mu = (x^0)^2 - (x^1)^2 - (x^2)^2 - (x^3)^2. \tag{46}
$$

Por la **regla de la suma de Einstein**, un índice repetido, uno arriba y otro
abajo, se suma siempre. El símbolo de suma ya no se escribe:

$$
s^2 = x_\mu x^\mu. \tag{47}
$$

Esta operación se llama **contracción**. La invariancia del intervalo queda así:

$$
x_\mu' x'^\mu = x_\nu x^\nu. \tag{48}
$$

Al estudiar las rotaciones dijimos que un vector no es cualquier lista de tres
números, sino una que se transforma bien al rotar. Aquí ocurre lo mismo. Cuatro
cantidades $A^\mu$ forman un **cuadrivector** si se transforman como $x^\mu$:

$$
\begin{aligned}
A'^0 &= \gamma \left( A^0 - \frac{V}{c} A^1 \right), \\
A'^1 &= \gamma \left( A^1 - \frac{V}{c} A^0 \right), \\
A'^2 &= A^2, \\
A'^3 &= A^3.
\end{aligned} \tag{49}
$$

El **producto escalar** de dos cuadrivectores es

$$
A^\mu B_\mu = A^0 B_0 + A^1 B_1 + A^2 B_2 + A^3 B_3. \tag{50}
$$

Da igual cuál lleva el índice arriba, porque los signos se compensan:

$$
A^\mu B_\mu = A_\mu B^\mu. \tag{51}
$$

El resultado es un **escalar**: vale lo mismo en todos los sistemas inerciales.

### Tensores y métrica

Un objeto con varios índices es un **tensor** si cada índice se transforma como
el de un cuadrivector. El número de índices es su **rango**. Los índices suben y
bajan con la misma regla: cada vez que se mueve un índice espacial, cambia el
signo. Por ejemplo,

$$
\begin{aligned}
A^{00} &= A^0{}_0 = A_0{}^0 = A_{00}, \\
A^{01} &= -A^0{}_1 = A_0{}^1 = -A_{01}, \\
A^{12} &= -A^1{}_2 = -A_1{}^2 = A_{12}.
\end{aligned}
$$

El orden de los índices importa. $A^\mu{}_\nu$ y $A_\nu{}^\mu$ son cosas
distintas.

El tensor más importante es la **métrica**:

$$
\eta^{00} = 1, \qquad \eta^{11} = \eta^{22} = \eta^{33} = -1. \tag{52}
$$

Sus demás componentes son cero. Como matriz,

$$
\eta^{\mu\nu} = \begin{pmatrix} 1 & 0 & 0 & 0 \\ 0 & -1 & 0 & 0 \\ 0 & 0 & -1 & 0 \\ 0 & 0 & 0 & -1 \end{pmatrix}, \tag{53}
$$

o, más corto,

$$
\eta^{\mu\nu} = \text{diag}(1, -1, -1, -1). \tag{54}
$$

Si bajas un índice, los signos desaparecen y queda la **delta de Kronecker**:

$$
\eta^\mu{}_\nu = \delta^\mu{}_\nu = \begin{cases} 1 & \text{si } \mu = \nu, \\ 0 & \text{si } \mu \neq \nu. \end{cases} \tag{55}
$$

Si bajas los dos, nada cambia:

$$
\eta_{\mu\nu} = \eta^{\mu\nu}. \tag{56}
$$

La métrica sirve para subir y bajar índices:

$$
\boxed{x^\mu = \eta^{\mu\nu} x_\nu.} \tag{57}
$$

Esta fórmula son cuatro ecuaciones. Con $\mu = 0$ da $x^0 = x_0$, y con $\mu =
1$ da $x^1 = -x_1$. Mira cómo están puestos los índices, porque siempre se
cumplen dos reglas:

1. Los índices repetidos van uno arriba y otro abajo, y se suman. Aquí es $\nu$.
2. Los índices libres están a la misma altura en los dos lados. Aquí es $\mu$.

Úsalas para detectar errores. Por ejemplo, $x^\mu = \eta^\mu{}_\nu x^\nu$ está
bien escrita, pero $x^\mu = \eta^\mu{}_\nu x_\nu$ no, porque los dos $\nu$ están
abajo.

Con la métrica, el producto escalar es $A^\mu B_\mu = \eta_{\mu\nu} A^\mu
B^\nu$. Con los tensores funciona igual:

$$
A^\mu{}_\nu = \eta_{\nu\alpha} A^{\mu\alpha}, \qquad A^{\mu\nu} = \eta^{\mu\alpha} \eta^{\nu\beta} A_{\alpha\beta}.
$$

Para practicar, busca el error en esta fórmula:

$$
A^{\alpha\beta\gamma} = x^\alpha \eta_{\mu\nu} C^{\mu\beta} \Gamma^\nu{}_\omega \Psi_\omega{}^\gamma.
$$

El índice $\omega$ está repetido, pero las dos veces abajo.

## Transformaciones de Lorentz en general

La transformación (44) se llama **boost** en la dirección $x$. Con la rapidez se
escribe

$$
\begin{aligned}
x'^0 &= x^0 \cosh\phi - x^1 \sinh\phi, \\
x'^1 &= -x^0 \sinh\phi + x^1 \cosh\phi, \\
x'^2 &= x^2, \\
x'^3 &= x^3.
\end{aligned} \tag{58}
$$

Es una transformación lineal, así que tiene la forma

$$
\boxed{x'^\mu = \Lambda^\mu{}_\nu \, x^\nu,} \tag{59}
$$

con la matriz

$$
\Lambda^\mu{}_\nu = \begin{pmatrix} \cosh\phi & -\sinh\phi & 0 & 0 \\ -\sinh\phi & \cosh\phi & 0 & 0 \\ 0 & 0 & 1 & 0 \\ 0 & 0 & 0 & 1 \end{pmatrix}. \tag{60}
$$

Ahora al revés: ¿qué transformaciones lineales dejan igual el intervalo? La más
general es

$$
\boxed{x'^\mu = \Lambda^\mu{}_\nu \, x^\nu + a^\mu.} \tag{61}
$$

El cuadrivector $a^\mu$ es una **traslación** en el espacio-tiempo. No cambia el
intervalo entre dos sucesos, porque se cancela al restar. Podemos tomar $a^\mu =
0$:

$$
x'^\mu = \Lambda^\mu{}_\nu \, x^\nu. \tag{62}
$$

Escribe el intervalo en el sistema nuevo y reemplaza:

$$
x'^\alpha x_\alpha' = \eta_{\alpha\beta} \, x'^\alpha x'^\beta = \left( \eta_{\alpha\beta} \Lambda^\alpha{}_\mu \Lambda^\beta{}_\nu \right) x^\mu x^\nu.
$$

Debe ser igual a $\eta_{\mu\nu} x^\mu x^\nu$ para todo $x^\mu$. Entonces

$$
\boxed{\eta_{\alpha\beta} \Lambda^\alpha{}_\mu \Lambda^\beta{}_\nu = \eta_{\mu\nu}.} \tag{63}
$$

Si $\eta$ y $\Lambda$ son las matrices con elementos $\eta_{\mu\nu}$ y
$\Lambda^\mu{}_\nu$, la condición es

$$
\boxed{\Lambda^T \eta \, \Lambda = \eta.} \tag{64}
$$

Compárala con la condición de las rotaciones, $R^T R = 1$. La métrica ocupa el
lugar de la identidad.

Toda transformación continua de este tipo combina seis: tres rotaciones, en los
planos $xy$, $xz$ y $yz$, y tres boosts, en los planos $tx$, $ty$ y $tz$. Los
boosts son rotaciones hiperbólicas.

Estas son las fórmulas generales. Aquí todos los índices espaciales se escriben
sin cuidar la altura. Una **rotación** de ángulo $\theta$ alrededor del vector
unitario $\hat n$ es

$$
\begin{aligned}
\Lambda^0{}_0 &= 1, \qquad \Lambda^0{}_i = \Lambda^i{}_0 = 0, \\
\Lambda^i{}_j &= \cos\theta \, \delta_{ij} + (1 - \cos\theta) \, n_i n_j - \sin\theta \, \epsilon_{ijk} n_k.
\end{aligned} \tag{65}
$$

Un **boost** con velocidad $V = c \tanh\phi$ en la dirección $\hat n$ es

$$
\begin{aligned}
\Lambda^0{}_0 &= \cosh\phi, \qquad \Lambda^0{}_i = \Lambda^i{}_0 = -n_i \sinh\phi, \\
\Lambda^i{}_j &= \delta_{ij} + (\cosh\phi - 1) \, n_i n_j.
\end{aligned} \tag{66}
$$

Con $\hat n = (1, 0, 0)$ se recupera (60).

## La cuadrivelocidad

La velocidad $\vec v = d\vec r/dt$ se transforma de forma complicada, como
muestran (37) y (38). El motivo es que cambian a la vez $\vec r$ y $t$. Para
tener algo parecido a una velocidad que sí sea un cuadrivector, dividimos entre
un invariante:

$$
\boxed{u^\mu = \frac{dx^\mu}{ds}.} \tag{67}
$$

Es la **cuadrivelocidad**. $dx^\mu$ es un cuadrivector y $ds$ es un escalar, así
que $u^\mu$ es un cuadrivector. No tiene unidades. Es tangente a la línea de
universo de la partícula.

De (19),

$$
ds = c \, dt \sqrt{1 - v^2/c^2}, \tag{68}
$$

y por tanto

$$
u^\mu = \left( \frac{1}{\sqrt{1 - v^2/c^2}}, \; \frac{\vec v/c}{\sqrt{1 - v^2/c^2}} \right). \tag{69}
$$

Sus cuatro componentes no son independientes, porque

$$
u_\mu u^\mu = \frac{1 - v^2/c^2}{1 - v^2/c^2} = 1. \tag{70}
$$

## La partícula libre relativista

Hasta aquí solo hay cinemática. Ahora buscamos las leyes del movimiento, y basta
con la simetría. Es la misma partícula que apareció en el [capítulo sobre el
momento y la
energía]({{< relref "/apuntes/mecánica-analítica/4-momento-y-energía" >}}), pero
ahora podemos deducir su lagrangiana.

La acción es

$$
S = \int_{t_a}^{t_b} \mathcal{L} \, dt. \tag{71}
$$

Las leyes de la física son las mismas en todo sistema inercial, así que pedimos
que $S$ sea un invariante de Lorentz. Con (68),

$$
S = \int_a^b F \, ds, \qquad F = \frac{\mathcal{L}}{c \sqrt{1 - v^2/c^2}}.
$$

Como $ds$ es invariante, $F$ también debe serlo. Con la posición y la velocidad
solo se forman tres escalares: $x_\mu x^\mu$, $x_\mu u^\mu$ y $u_\mu u^\mu$.
Otros incluirían aceleraciones, y las ecuaciones de movimiento tendrían
derivadas de orden mayor que dos.

La partícula es libre y el espacio-tiempo es homogéneo, así que $F$ no puede
depender de $x^\mu$. Eso descarta los dos primeros. El tercero siempre vale 1.
Solo queda que $F$ sea una **constante**:

$$
\mathcal{L} = cF \sqrt{1 - v^2/c^2}.
$$

Para hallar $F$, mira el caso $v \ll c$:

$$
\mathcal{L} \simeq cF - \frac{F v^2}{2c}.
$$

El segundo término debe ser $\frac{1}{2} m v^2$, de donde $F = -mc$. Resulta

$$
\boxed{\mathcal{L} = -mc^2 \sqrt{1 - v^2/c^2}} \tag{72}
$$

y

$$
S = -mc \int_a^b ds = -mc^2 \int_{t_a}^{t_b} \sqrt{1 - v^2/c^2} \, dt. \tag{73}
$$

La acción es, salvo un factor, el tiempo propio de la trayectoria. Como tiene un
signo menos, la partícula libre sigue el camino de **mayor** tiempo propio.

### Momento y energía

El momento generalizado es

$$
\boxed{\vec p = \frac{\partial \mathcal{L}}{\partial \vec v} = \frac{m \vec v}{\sqrt{1 - v^2/c^2}},} \tag{74}
$$

y la energía, $E = \vec v \cdot \vec p - \mathcal{L}$, es

$$
\boxed{E = \frac{mc^2}{\sqrt{1 - v^2/c^2}}.} \tag{75}
$$

En reposo queda

$$
E = mc^2. \tag{76}
$$

El momento (74) resuelve el problema del comienzo. Con una fuerza constante y
partiendo del reposo, $p = Ft$. Al despejar la velocidad,

$$
v = \frac{Ft/m}{\sqrt{1 + (Ft/mc)^2}}.
$$

Al principio es $Ft/m$, como en (2). Después se acerca a $c$ y nunca la alcanza.

### El cuadrimomento

Compara (74) y (75) con la cuadrivelocidad (69):

$$
p^i = mc \, u^i, \tag{77a}
$$

$$
E = mc^2 u^0. \tag{77b}
$$

La energía y el momento son las partes de un mismo cuadrivector, el
**cuadrimomento**:

$$
\boxed{p^\mu = (E/c, \vec p\,),} \tag{78}
$$

que cumple

$$
p^\mu = mc \, u^\mu. \tag{79}
$$

La energía y el momento se combinan igual que el tiempo y el espacio. Es
natural: la energía se conserva por la homogeneidad del tiempo, y el momento,
por la del espacio. Como $u_\mu u^\mu = 1$,

$$
p_\mu p^\mu = \frac{E^2}{c^2} - p^2 = m^2 c^2, \tag{79'}
$$

es decir,

$$
\boxed{E^2 = m^2 c^4 + p^2 c^2.} \tag{80}
$$

Con la energía en función del momento tenemos el hamiltoniano:

$$
\boxed{H = \sqrt{m^2 c^4 + p^2 c^2}.} \tag{81}
$$

Para una partícula sin masa, como el fotón, (80) da $E = pc$.

## La ecuación de Dirac

En los comienzos de la mecánica cuántica costó mucho unir las ideas de
Schrödinger con la relatividad. Para una partícula libre no relativista,

$$
H = \frac{p^2}{2m}. \tag{82}
$$

La receta de Schrödinger es reemplazar

$$
\begin{aligned}
H &\to i\hbar \frac{\partial}{\partial t}, \\
\vec p &\to -i\hbar \nabla,
\end{aligned} \tag{83}
$$

y aplicar el resultado a una función $\psi$:

$$
i\hbar \frac{\partial \psi}{\partial t} = -\frac{\hbar^2}{2m} \nabla^2 \psi. \tag{84}
$$

Esta ecuación tiene una gran propiedad: la integral de $|\psi|^2$ se conserva.
Por eso $|\psi|^2$ puede ser la densidad de probabilidad de hallar la partícula
en un lugar. Eso ocurre porque (84) solo tiene la primera derivada en el tiempo.
Y una ecuación de ondas de primer orden en el tiempo necesita números complejos.

### La ecuación de Klein-Gordon

¿Qué pasa si aplicamos la receta al caso relativista? La raíz cuadrada de (81)
estorba, así que usamos $H^2 = m^2 c^4 + p^2 c^2$:

$$
{-\hbar^2} \frac{\partial^2 \psi}{\partial t^2} = m^2 c^4 \psi - \hbar^2 c^2 \nabla^2 \psi. \tag{85}
$$

Es la **ecuación de Klein-Gordon**. Schrödinger la encontró antes que (84). Pero
aquí la integral de $|\psi|^2$ no se conserva. Hay una cantidad conservada
parecida, pero su densidad puede ser negativa, y no sirve como probabilidad.

Hoy sabemos que (85) es correcta. Describe partículas de espín 0, y el electrón
tiene espín 1/2.

### La idea de Dirac

Dirac partió de (79'):

$$
p_\mu p^\mu - m^2 c^2 = 0. \tag{86}
$$

Se preguntó si era posible factorizarla como una diferencia de cuadrados:

$$
p_\mu p^\mu - m^2 c^2 = (\gamma^\alpha p_\alpha - mc)(\gamma^\beta p_\beta + mc). \tag{87}
$$

Si se puede, basta aplicar la receta (83) a un solo factor, que es de primer
orden:

$$
\gamma^\alpha p_\alpha - mc = 0. \tag{88}
$$

Al multiplicar (87), los términos lineales en $mc$ se cancelan. Queda la
condición

$$
p_\mu p^\mu = \gamma^\alpha \gamma^\beta p_\alpha p_\beta. \tag{89}
$$

Escríbela por componentes:

$$
\begin{aligned}
p_0^2 - p_1^2 - p_2^2 - p_3^2 &= (\gamma^0)^2 p_0^2 + (\gamma^1)^2 p_1^2 + (\gamma^2)^2 p_2^2 + (\gamma^3)^2 p_3^2 \\
&\quad + (\gamma^0 \gamma^1 + \gamma^1 \gamma^0) \, p_0 p_1 + (\gamma^0 \gamma^2 + \gamma^2 \gamma^0) \, p_0 p_2 + \cdots
\end{aligned}
$$

Con números es imposible. $\gamma^0 = 1$ y $\gamma^j = i$ arreglan los
cuadrados, pero los términos cruzados no desaparecen.

La idea brillante de Dirac fue que las $\gamma^\mu$ sean **matrices**. Las
matrices no conmutan, y pueden cumplir

$$
(\gamma^0)^2 = 1, \qquad (\gamma^i)^2 = -1, \qquad \gamma^\mu \gamma^\nu + \gamma^\nu \gamma^\mu = 0 \quad (\mu \neq \nu).
$$

Todo cabe en una sola relación:

$$
\boxed{\{\gamma^\mu, \gamma^\nu\} = 2 \eta^{\mu\nu},} \tag{90}
$$

donde $\{A, B\} = AB + BA$ es el **anticonmutador**. No es el [corchete de
Poisson]({{< relref "/apuntes/mecánica-analítica/9-mecánica-hamiltoniana" >}}),
aunque use las mismas llaves.

Las matrices más pequeñas que cumplen (90) son de $4 \times 4$. En bloques de $2
\times 2$, una elección es

$$
\gamma^0 = \begin{pmatrix} 1 & 0 \\ 0 & -1 \end{pmatrix}, \qquad \gamma^i = \begin{pmatrix} 0 & \sigma_i \\ -\sigma_i & 0 \end{pmatrix},
$$

donde las $\sigma_i$ son las matrices de Pauli. La receta (83) equivale a $p_\mu
\to i\hbar \, \partial/\partial x^\mu$. Aplicada a (88), da la **ecuación de
Dirac**:

$$
\boxed{\left( i\hbar \, \gamma^\mu \frac{\partial}{\partial x^\mu} - mc \right) \psi = 0.}
$$

Como las matrices son de $4 \times 4$, $\psi$ tiene cuatro componentes. Dos se
esperaban, porque el electrón tiene espín 1/2. Las otras dos fueron una
sorpresa. Hoy sabemos que están relacionadas con las **antipartículas**.
