---
title: "Esfuerzo y deformación"
description:
  "Cómo se describen las fuerzas dentro de una roca, cuánto se deforma y qué ley
  une las dos cosas."
lead:
  "Cómo se describen las fuerzas dentro de una roca, cuánto se deforma y qué ley
  une las dos cosas."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 20
types: ["física"]
---

En la cuerda bastaba una fuerza, la tensión, y una medida de forma, la
pendiente. En la roca hay fuerzas en todas las direcciones. Este capítulo busca
qué ocupa el lugar de la tensión, que es el **esfuerzo**, y qué ocupa el de la
pendiente, que es la **deformación**. Este capítulo sigue las clases 3 y 4.

## La tracción

Sobre un trozo de roca actúan dos clases de fuerza. Las de **volumen**, como el
peso, actúan en cada punto de adentro. Las de **superficie** son las que el
material vecino ejerce a través del contacto.

Imagina un corte plano dentro de la roca. El corte tiene un área $\Delta A$ y
una **normal** $\hat n$, el vector de longitud 1 perpendicular al plano. El
material del lado al que apunta $\hat n$ empuja o jala al otro con una fuerza
$\Delta\vec F$. La **tracción** es esa fuerza por unidad de área:

$$
\vec T = \frac{\Delta\vec F}{\Delta A}.
$$

Se mide en pascales, 1 Pa = 1 N/m². La tracción no tiene por qué ser
perpendicular al corte. Se separa en una parte **normal**, que aprieta o abre el
corte, y una parte **cortante**, que hace resbalar un lado sobre el otro.

{{< svg src="corte.typ" alt="Un cuerpo partido por un plano inclinado. Sobre el corte se dibuja la normal, la tracción y sus dos partes, una perpendicular al plano y otra a lo largo de él." caption="La tracción sobre un corte y sus dos partes. La normal es perpendicular al plano y la cortante va a lo largo de él." >}}

Aquí la **tensión es positiva** y la compresión, negativa. Muchos textos de
geología usan el signo contrario.

## El tensor de esfuerzos

La tracción depende de la orientación del corte. Por un mismo punto pasan
infinitos planos, y cada uno tiene la suya. Por suerte basta conocer tres.

Dibuja un cubo pequeño con caras perpendiculares a los ejes. Llama $\sigma_{ij}$
a la fuerza por área en la dirección $i$ sobre la cara cuya normal es $j$:

- $\sigma_{xx}$ es normal: jala la cara $x$ hacia $x$.
- $\sigma_{yx}$ es cortante: arrastra la cara $x$ hacia $y$.

Son tres direcciones en tres caras, nueve números. Forman el **tensor de
esfuerzos**.

{{< svg src="cubo.typ" alt="Un cuadrado visto de frente. En cada cara hay una flecha perpendicular, sigma xx o sigma yy, y otra a lo largo, sigma xy o sigma yx. En caras opuestas las flechas apuntan al revés." caption="El cubo visto de frente. En caras opuestas las fuerzas apuntan al revés, porque la normal también cambia de sentido." >}}

### De tres planos a cualquier plano

Trabaja en dos dimensiones para que se vea en el dibujo. Toma una cuña con una
cara vertical, una horizontal y una inclinada de área $\Delta A$ y normal $\hat
n = (n_x, n_y)$.

{{< svg src="cuña.typ" alt="Una cuña triangular con una cara vertical a la izquierda, una horizontal abajo y una inclinada. En la inclinada se dibujan la normal y la tracción. En las otras dos, las componentes horizontales del esfuerzo." caption="Una cuña de roca. Las fuerzas de las caras recta y horizontal tienen que equilibrar la tracción de la inclinada." >}}

**Paso 1: las áreas.** La cara vertical es la sombra de la inclinada sobre el
eje $y$, y mide $n_x\Delta A$. La horizontal mide $n_y\Delta A$.

**Paso 2: las fuerzas en $x$.** La cara inclinada recibe $T_x\Delta A$. Las
otras dos tienen normales que apuntan hacia $-x$ y $-y$, así que reciben
$-\sigma_{xx}n_x\Delta A$ y $-\sigma_{xy}n_y\Delta A$.

**Paso 3: Newton.** La suma es la masa por la aceleración. Achica la cuña a la
mitad: las áreas bajan a un cuarto y la masa, a un octavo. En una cuña muy
pequeña la masa ya no cuenta y las fuerzas de superficie se equilibran solas:

$$
T_x = \sigma_{xx}n_x + \sigma_{xy}n_y.
$$

Lo mismo sale para $T_y$ y, en tres dimensiones, para las tres componentes:

$$
T_i = \sum_{j}\sigma_{ij}n_j. \tag{1}
$$

De aquí en adelante no escribiremos la suma. Un índice repetido, como $j$ en
$\sigma_{ij}n_j$, se suma siempre. Con los nueve números de $\sigma$ tienes la
tracción en cualquier plano.

### Seis números y no nueve

Mira los cortantes del cubo, de lado $L$. Los de las caras $x$ lo hacen girar en
un sentido con un torque $\sigma_{yx}L^2\cdot L$, la fuerza por el brazo. Los de
las caras $y$ lo hacen girar al revés con $\sigma_{xy}L^3$. El torque neto es
$(\sigma_{yx} - \sigma_{xy})L^3$.

El momento de inercia es la masa por una distancia al cuadrado y baja como
$L^5$. Si el torque neto no fuera cero, la aceleración angular crecería como
$1/L^2$ y un cubo diminuto giraría sin límite. Por eso

$$
\sigma_{ij} = \sigma_{ji}. \tag{2}
$$

Quedan seis números: tres normales y tres cortantes.

## Los ejes principales

¿Hay algún plano sin cortante? En él la tracción es paralela a la normal, $T_i =
\sigma n_i$. Con (1), eso pide

$$
\sigma_{ij}n_j = \sigma n_i. \tag{3}
$$

Es un problema de vectores y valores propios. Como el tensor es simétrico,
siempre hay tres soluciones con normales perpendiculares entre sí. Son los
**ejes principales**, y sus valores $\sigma_1$, $\sigma_2$ y $\sigma_3$ son los
**esfuerzos principales**.

**Ejemplo.** En un punto de la corteza, en megapascales y en dos dimensiones,

$$
\sigma = \begin{pmatrix} -50 & 20 \\ 20 & -20 \end{pmatrix}.
$$

**Paso 1.** Para que (3) tenga una solución distinta de cero, el determinante
tiene que anularse:

$$
(-50 - \sigma)(-20 - \sigma) - 20^2 = 0 \quad\Rightarrow\quad \sigma^2 + 70\sigma + 600 = 0.
$$

**Paso 2.** Las raíces son $-10$ y $-60$ MPa. Las dos son compresiones.

**Paso 3.** Para $\sigma = -10$, la primera fila de (3) da $-40n_x + 20n_y = 0$,
o sea $n_y = 2n_x$. Ese eje forma 63.4° con $x$. El otro es perpendicular.

En esos ejes el tensor solo tiene la diagonal. La roca es la misma y el esfuerzo
también. Solo cambió desde dónde lo miramos.

### El cortante máximo

Usa los ejes principales y un plano cuya normal forma un ángulo $\theta$ con el
primero, $\hat n = (\cos\theta, \text{sen}\,\theta)$. La tracción es
$(\sigma_1\cos\theta, \sigma_2\,\text{sen}\,\theta)$. Su parte a lo largo del
plano se obtiene al proyectarla sobre $(-\text{sen}\,\theta, \cos\theta)$:

$$
T_s = (\sigma_2 - \sigma_1)\,\text{sen}\,\theta\cos\theta = \frac{\sigma_2 - \sigma_1}{2}\,\text{sen}\,2\theta. \tag{4}
$$

Su tamaño es máximo cuando $2\theta = 90°$. El cortante más grande está en los
planos a 45° de los ejes principales y vale la mitad de la diferencia. En el
ejemplo son 25 MPa.

Que siempre existen los tres ejes y que ningún plano tiene más cortante que ese
tiene una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/Seismology/PrincipalStress.lean),
revisada por computadora.

Una roca se rompe por cortante. Por eso las fallas aparecen inclinadas respecto
de los esfuerzos principales. La fricción aparta el ángulo de 45°: en la
práctica, la falla queda más cerca del eje de mayor compresión, a unos 30°.

La superficie de la Tierra no recibe cortante, porque encima solo hay aire o
agua. Cerca de ella, un eje principal es casi vertical, y según cuál sea sale un
tipo de falla:

| Eje vertical           | Qué pasa                  | Falla    |
| ---------------------- | ------------------------- | -------- |
| La mayor compresión    | La corteza se estira      | Normal   |
| La menor compresión    | La corteza se acorta      | Inversa  |
| El esfuerzo intermedio | Un bloque resbala de lado | De rumbo |

### La presión y lo que sobra

El promedio de los tres esfuerzos normales es el mismo en cualquier juego de
ejes. La **presión** es ese promedio con el signo cambiado:

$$
p = -\frac{\sigma_{xx} + \sigma_{yy} + \sigma_{zz}}{3}.
$$

Lo que queda al quitarla es el **esfuerzo desviador**, el que cambia la forma y
rompe la roca.

**Ejemplo.** El peso de una columna de roca de altura $z$ da una presión $\rho
gz$. Con $\rho = 2700$ kg/m³, cada kilómetro añade 26.5 MPa. A 10 km hay 265
MPa. El cortante que suelta un sismo es de unos pocos megapascales. La presión
es enorme, pero por sí sola no mueve ninguna falla.

## La deformación

Si toda la roca se corre un metro al norte, nada se deforma. Para que haya
deformación, dos puntos vecinos tienen que moverse distinto.

Llama $\vec u$ al **desplazamiento** de un punto. Un vecino a una distancia $dx$
se desplaza $\vec u$ más un cambio. En una dimensión, un trozo de largo $dx$
pasa a medir

$$
dx + \frac{\partial u_x}{\partial x}dx.
$$

La derivada $\partial u_x/\partial x$ es el alargamiento por unidad de largo. No
tiene unidades. Vale $10^{-3}$ si un metro de roca crece un milímetro.

En tres dimensiones hay nueve derivadas, $\partial u_i/\partial x_j$. Las
cruzadas describen lados que giran. Mira $\partial u_y/\partial x$: el extremo
de un lado horizontal sube más que su comienzo, y el lado gira un ángulo pequeño
igual a esa derivada.

{{< svg src="deformacion.typ" alt="Tres cuadrados punteados con su forma final encima. El primero se alarga en x. El segundo se vuelve un rombo, porque los dos lados se cierran. El tercero gira sin cambiar de forma." caption="Alargamiento, corte y rotación. En el corte los dos lados giran en sentidos opuestos. En la rotación giran juntos." >}}

Si los dos lados se acercan uno al otro, el cuadrado se vuelve un rombo: hay
corte. Si los dos giran en el mismo sentido y lo mismo, el cuadrado solo rotó.
La suma de las derivadas cruzadas mide lo primero y la resta, lo segundo. Por
eso se separan:

$$
\frac{\partial u_i}{\partial x_j} = \underbrace{\frac{1}{2}\left(\frac{\partial u_i}{\partial x_j} + \frac{\partial u_j}{\partial x_i}\right)}_{e_{ij}} + \underbrace{\frac{1}{2}\left(\frac{\partial u_i}{\partial x_j} - \frac{\partial u_j}{\partial x_i}\right)}_{\text{rotación}}. \tag{5}
$$

$e_{ij}$ es el **tensor de deformación**. También es simétrico y tiene seis
números. La rotación no estira ningún resorte, así que no produce esfuerzo.

### El cambio de volumen

Un cubo de lado 1 pasa a tener lados $1 + e_{xx}$, $1 + e_{yy}$ y $1 + e_{zz}$.
Multiplica y descarta los productos de números pequeños:

$$
\theta = \frac{\Delta V}{V} = e_{xx} + e_{yy} + e_{zz} = \nabla\cdot\vec u. \tag{6}
$$

$\theta$ es la **dilatación**. El corte no cambia el volumen.

### Qué tan pequeña es

Una onda de amplitud $A$ y longitud $\Lambda$ tiene una deformación máxima de
$kA = 2\pi A/\Lambda$. Con 0.1 mm de amplitud y 16 km de longitud, son
$3.9\times10^{-8}$. La roca responde como un resorte hasta deformaciones de unos
$10^{-4}$. Lejos de la falla, las ondas sísmicas están muy por debajo de ese
límite.

## La ley de Hooke

En un resorte la fuerza es proporcional al estiramiento. En la roca cada uno de
los seis esfuerzos puede depender de cada una de las seis deformaciones. Son 36
constantes. Como la energía elástica no depende del orden en que se deforma la
roca, quedan 21.

Muchas rocas tienen sus cristales orientados al azar y responden igual en todas
las direcciones. Son **isótropas**, y entonces bastan dos constantes, las de
Lamé:

$$
\sigma_{ij} = \lambda\theta\,\delta_{ij} + 2\mu e_{ij}. \tag{7}
$$

El símbolo $\delta_{ij}$ vale 1 si $i = j$ y 0 si no. Escrita por partes:

$$
\sigma_{xx} = \lambda\theta + 2\mu e_{xx}, \qquad \sigma_{xy} = 2\mu e_{xy}.
$$

En la primera, los esfuerzos normales dependen de los tres alargamientos, por
$\theta$. En la segunda, cada cortante depende solo de su propio corte. $\mu$ es
la **rigidez**, la resistencia al corte. Un fluido no resiste el corte y tiene
$\mu = 0$.

$\lambda$ no se mide sola. Las constantes que salen de un ensayo son otras tres,
y todas se deducen de (7).

**Módulo de volumen.** Aplica una presión $p$ igual por todos lados:
$\sigma_{xx} = \sigma_{yy} = \sigma_{zz} = -p$. Suma las tres ecuaciones:

$$
-3p = 3\lambda\theta + 2\mu(e_{xx} + e_{yy} + e_{zz}) = (3\lambda + 2\mu)\theta.
$$

La razón entre la presión y la reducción de volumen es $K = -p/\theta =
\lambda + \frac{2}{3}\mu$.

**Módulo de Young y razón de Poisson.** Estira una barra en $x$ con los lados
libres, de modo que $\sigma_{yy} = \sigma_{zz} = 0$. Por simetría $e_{yy} =
e_{zz}$. La ecuación de $\sigma_{yy}$ es

$$
0 = \lambda(e_{xx} + 2e_{yy}) + 2\mu e_{yy} \quad\Rightarrow\quad e_{yy} = -\frac{\lambda}{2(\lambda + \mu)}e_{xx}.
$$

La barra se adelgaza al estirarse. Pon ese resultado en la ecuación de
$\sigma_{xx}$ y divide entre $e_{xx}$ para tener la rigidez de la barra.

| Constante              | Qué mide                                 | Fórmula                                       |
| ---------------------- | ---------------------------------------- | --------------------------------------------- |
| Módulo de volumen $K$  | Presión para reducir el volumen          | $\lambda + \frac{2}{3}\mu$                    |
| Módulo de Young $E$    | Tensión para estirar una barra           | $\dfrac{\mu(3\lambda + 2\mu)}{\lambda + \mu}$ |
| Razón de Poisson $\nu$ | Cuánto se adelgaza la barra al estirarla | $\dfrac{\lambda}{2(\lambda + \mu)}$           |

En muchas rocas $\lambda\approx\mu$. Con la igualdad exacta el material se llama
**sólido de Poisson** y tiene $\nu = 0.25$.

**Ejemplo.** Un granito tiene $\lambda = \mu = 30$ GPa. Entonces $K = 50$ GPa y
$E = 75$ GPa. Bajo un kilómetro de roca, con 26.5 MPa, su volumen se reduce
$26.5/50000$, un 0.053 %.

## La energía guardada

Un resorte estirado guarda la mitad de la fuerza por el estiramiento. La roca
guarda, por unidad de volumen,

$$
W = \frac{1}{2}\sigma_{ij}e_{ij}, \tag{8}
$$

con la suma sobre los dos índices, nueve productos.

**Ejemplo.** Un cortante de 3 MPa en granito da $e_{xy} = \sigma_{xy}/2\mu =
5\times10^{-5}$. En la suma entran $xy$ y $yx$, así que $W = \sigma_{xy}e_{xy} =
150$ J por metro cúbico. Es poco, pero una falla grande descarga miles de
kilómetros cúbicos. Un kilómetro cúbico son $10^9$ m³ y guarda
$1.5\times10^{11}$ J.

## Preguntas

**1.** Con el tensor del ejemplo de los ejes principales, halla la tracción
sobre un plano cuya normal forma 30° con $x$. Sepárala en normal y cortante.

{{< details "Solución" >}}

La normal es $\hat n = (0.866, 0.5)$. De (1),

$$
T_x = -50(0.866) + 20(0.5) = -33.3, \qquad T_y = 20(0.866) - 20(0.5) = 7.3 \text{ MPa}.
$$

La parte normal es $\vec T\cdot\hat n = -25.2$ MPa, una compresión. La cortante
sale por Pitágoras: $\sqrt{T^2 - 25.2^2} = 23.0$ MPa. Queda por debajo del
máximo de 25 MPa, como debe ser.

{{< /details >}}

**2.** Un trozo de granito se desplaza $u_x = (3x + 4y)\times10^{-4}$ y $u_y =
-y\times10^{-4}$. Halla la deformación, la dilatación y los esfuerzos.

{{< details "Solución" >}}

**Deformación.** $e_{xx} = 3\times10^{-4}$ y $e_{yy} = -1\times10^{-4}$. La
cruzada es la mitad de $4\times10^{-4} + 0$, $e_{xy} = 2\times10^{-4}$.

**Dilatación.** $\theta = 2\times10^{-4}$, y $\lambda\theta = 6$ MPa.

**Esfuerzos.** De (7), $\sigma_{xx} = 6 + 18 = 24$ MPa, $\sigma_{yy} = 6 - 6 =
0$, $\sigma_{zz} = 6$ MPa y $\sigma_{xy} = 12$ MPa. En $z$ hay esfuerzo aunque
nada se mueva en esa dirección.

{{< /details >}}

**3.** ¿Cómo queda (7) en el agua?

{{< details "Solución" >}}

Con $\mu = 0$, $\sigma_{ij} = \lambda\theta\,\delta_{ij}$. No hay cortantes y
los tres esfuerzos normales son iguales. Eso es una presión, $p =
-\lambda\theta$, y el módulo de volumen es $K = \lambda$.

{{< /details >}}

**4.** Los esfuerzos principales en un punto son iguales. ¿Dónde está el
cortante máximo?

{{< details "Solución" >}}

En ningún lado. Con $\sigma_1 = \sigma_2$, (4) da cero para todo ángulo, y todo
eje es principal. Así está un punto de un líquido en reposo.

{{< /details >}}
