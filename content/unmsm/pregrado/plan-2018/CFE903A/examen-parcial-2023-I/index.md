---
title: "Teoría General de la Relatividad: examen parcial 2023-I"
layout: "exam"
exam: "Examen parcial"
semester: "2023-I"
original: "https://drive.google.com/file/d/1ZTIrM2mV_AGGSmWPFfIW4Dr3_RDs3YjA/view"
date: 2026-12-22
draft: false
math: true
---

El examen tiene un cuestionario teórico de 14 preguntas (problemas 1 a 14) y uno
práctico (problemas 15 a 22). En el original, la numeración del segundo vuelve a
empezar en 1.

## Problema 1

Explique qué es un sistema de referencia inercial. (0,5 puntos)

{{< details "Solución" >}}

Es un sistema de referencia en el que se cumple la primera ley de Newton: una
partícula sobre la que no actúa ninguna fuerza permanece en reposo o se mueve en
línea recta con velocidad constante. Todo sistema que se mueve con velocidad
constante respecto de uno inercial también es inercial.

{{< /details >}}

## Problema 2

Formule el principio de relatividad de Galileo-Newton. (0,5 puntos)

{{< details "Solución" >}}

Las leyes de la mecánica tienen la misma forma en todos los sistemas inerciales.
Ningún experimento mecánico permite distinguir si un sistema inercial está en
reposo o en movimiento uniforme. Las coordenadas se relacionan por $\vec{r}\,' =
\vec{r} - \vec{V}t$, con un tiempo absoluto $t' = t$.

{{< /details >}}

## Problema 3

Formule el principio de relatividad de Einstein. (0,5 puntos)

{{< details "Solución" >}}

**Todas** las leyes de la física, no solo las de la mecánica, tienen la misma
forma en todos los sistemas inerciales. Incluye al electromagnetismo, cuyas
ecuaciones no son invariantes ante las transformaciones de Galileo, pero sí ante
las de Lorentz.

{{< /details >}}

## Problema 4

Formule los postulados de la relatividad especial. (0,5 puntos)

{{< details "Solución" >}}

1. **Principio de relatividad.** Las leyes de la física tienen la misma forma en
   todos los sistemas inerciales.
2. **Constancia de la velocidad de la luz.** La luz se propaga en el vacío con
   la misma rapidez $c$ en todos los sistemas inerciales, sin importar el
   movimiento de la fuente ni el del observador.

{{< /details >}}

## Problema 5

En el diagrama del espacio-tiempo de Minkowski, grafique la línea de mundo de (1
punto):

- a) Una partícula en reposo.
- b) Una partícula sin masa.
- c) Una partícula masiva.
- d) Una partícula hipotética taquión.

{{< details "Solución" >}}

{{< svg src="lineas-de-mundo.typ" alt="Diagrama de Minkowski con cuatro líneas de mundo desde el origen: vertical para la partícula en reposo, a 45 grados para la partícula sin masa, entre ambas para la partícula masiva y por debajo de 45 grados para el taquión" >}}

- a) En reposo, $x$ no cambia: la línea es vertical.
- b) Sin masa, $v = c$: la línea forma 45° con los ejes.
- c) Con masa, $v \lt c$: la línea queda dentro del cono de luz. En cada punto
  forma con el eje $ct$ un ángulo menor que 45°.
- d) El taquión tendría $v \gt c$: su línea queda fuera del cono de luz, a más
  de 45° del eje $ct$.

{{< /details >}}

## Problema 6

Se tiene un evento P en el origen de coordenadas del espacio-tiempo de
Minkowski. Grafique el cono de luz correspondiente e indique los eventos del
pasado y del futuro causalmente conectados al evento P. (0,5 puntos)

{{< details "Solución" >}}

{{< svg src="cono-de-luz.typ" alt="Cono de luz del evento P: el futuro causal es la región superior entre las rectas a 45 grados, el pasado causal la inferior, y a los lados quedan los eventos sin conexión causal" >}}

Con $s^2 = c^2t^2 - x^2 - y^2 - z^2$:

- **Futuro de P:** eventos con $s^2 \ge 0$ y $t \gt 0$. P puede influir en
  ellos.
- **Pasado de P:** eventos con $s^2 \ge 0$ y $t \lt 0$. Ellos pueden influir en
  P.
- **Fuera del cono:** eventos con $s^2 \lt 0$. No tienen conexión causal con P,
  y su orden temporal respecto de P depende del observador.

Los eventos con $s^2 = 0$ forman el cono y se conectan con P solo mediante
señales que viajan a la velocidad de la luz.

{{< /details >}}

## Problema 7

Explique qué es un boost de Lorentz e indique en qué se diferencia de una
rotación espacial. (0,5 puntos)

{{< details "Solución" >}}

Un boost es la transformación de Lorentz entre dos sistemas inerciales con ejes
paralelos que se mueven uno respecto del otro con velocidad constante. A lo
largo de $x$, con $\tanh\zeta = v/c$:

$$
ct' = ct\cosh\zeta - x\sinh\zeta, \qquad x' = x\cosh\zeta - ct\sinh\zeta
$$

Se diferencia de una rotación en que:

- El boost mezcla el tiempo con una coordenada espacial. La rotación solo mezcla
  coordenadas espaciales y no cambia $t$.
- El boost conserva $c^2t^2 - x^2$ y usa funciones hiperbólicas. La rotación
  conserva $x^2 + y^2$ y usa funciones trigonométricas.
- El parámetro $\zeta$ va de $-\infty$ a $\infty$. El ángulo de una rotación es
  periódico.
- Dos rotaciones sucesivas forman siempre otra rotación. Dos boosts en
  direcciones distintas forman un boost más una rotación.

{{< /details >}}

## Problema 8

En el espacio-tiempo de Minkowski, grafique las trayectorias de

- a) Una partícula que se mueve con velocidad constante. (1 punto)
- b) Una partícula que se mueve con aceleración constante. (1 punto)

{{< details "Solución" >}}

{{< svg src="trayectorias.typ" alt="A la izquierda, línea de mundo recta de una partícula con velocidad constante; a la derecha, hipérbola de una partícula con aceleración propia constante, que tiende a la recta ct = x" >}}

**a)** Con velocidad constante la línea de mundo es una recta, $x = x_0 + vt$,
inclinada menos de 45° respecto del eje $ct$.

**b)** Con aceleración propia constante $\alpha$, y si parte del reposo en $x =
c^2/\alpha$, la línea de mundo es una hipérbola:

$$
x^2 - c^2t^2 = \left(\frac{c^2}{\alpha}\right)^2
$$

Su velocidad crece, pero nunca llega a $c$: la curva tiende a la recta $ct = x$.

{{< /details >}}

## Problema 9

Explique por qué aparece el horizonte de eventos en la relatividad especial.
(0,5 puntos)

{{< details "Solución" >}}

Aparece para un observador con aceleración propia constante. Su línea de mundo
es la hipérbola $x^2 - c^2t^2 = (c^2/\alpha)^2$, que se acerca a la recta $ct =
x$ sin tocarla.

Un rayo de luz emitido desde $x = 0$ en $t = 0$ viaja justo por esa recta y
nunca lo alcanza. Tampoco lo alcanza ninguna señal emitida desde la región $ct
\ge x$. Mientras siga acelerando, esa región está oculta para él, y la recta
$ct = x$ es su **horizonte de eventos**, a una distancia $c^2/\alpha$ detrás de
él.

No es una propiedad del espacio-tiempo, que es plano, sino del movimiento del
observador. Si deja de acelerar, el horizonte desaparece.

{{< /details >}}

## Problema 10

Defina qué es una variedad y presente una gráfica ilustrativa. (1 punto)

{{< details "Solución" >}}

Una variedad de dimensión $n$ es un espacio topológico $M$ que localmente se
parece a $\mathbb{R}^n$. Cada punto tiene una vecindad abierta $U$ y un
homeomorfismo $\varphi : U \to \mathbb{R}^n$ sobre un abierto, llamado
**carta**, que asigna coordenadas a los puntos de $U$. Se pide además que el
espacio sea de Hausdorff y tenga una base numerable de abiertos.

La variedad es **diferenciable** si, donde dos cartas se superponen, el cambio
de coordenadas $\varphi_2 \circ \varphi_1^{-1}$ es una función diferenciable.

{{< svg src="variedad.typ" alt="Variedad M con dos vecindades U1 y U2 que se superponen; cada una se proyecta mediante una carta sobre un abierto del plano, y una función de transición relaciona las dos cartas" >}}

La esfera es un ejemplo: cada región pequeña se puede representar en un mapa
plano, pero ningún mapa plano la cubre toda sin cortes. En relatividad general
el espacio-tiempo es una variedad de cuatro dimensiones.

{{< /details >}}

## Problema 11

Explique la diferencia entre un tensor y una matriz. (0,5 puntos)

{{< details "Solución" >}}

Una **matriz** es un arreglo de números en filas y columnas. No dice nada sobre
lo que ocurre al cambiar de coordenadas.

Un **tensor** es un objeto geométrico que no depende de las coordenadas. Sus
componentes cambian de un sistema a otro con una regla fija, por ejemplo

$$
T'^{\mu\nu} = \frac{\partial x'^\mu}{\partial x^\alpha}\frac{\partial x'^\nu}{\partial x^\beta}T^{\alpha\beta}
$$

En un sistema dado, las componentes de un tensor de rango 2 se pueden escribir
como una matriz. Pero no toda matriz representa un tensor: la matriz de un
cambio de coordenadas, $\partial x'^\mu/\partial x^\alpha$, no lo es. Además, un
tensor puede tener un solo índice, tres o más, y una matriz siempre tiene dos.

{{< /details >}}

## Problema 12

Defina el transporte paralelo de un vector y presente su gráfico sobre un
triángulo en el plano y sobre una esfera. (1 punto)

{{< details "Solución" >}}

Transportar un vector $A^\mu$ en paralelo a lo largo de una curva
$x^\mu(\lambda)$ es moverlo de modo que su derivada absoluta sea cero:

$$
\frac{DA^\mu}{d\lambda} = \frac{dA^\mu}{d\lambda} + \Gamma^\mu_{\alpha\beta}\frac{dx^\alpha}{d\lambda}A^\beta = 0
$$

En cada paso infinitesimal el vector se mantiene paralelo a sí mismo.

{{< svg src="transporte-paralelo.typ" alt="Transporte paralelo de un vector: en un triángulo plano el vector regresa con la misma dirección; en un triángulo sobre la esfera, formado por el ecuador y dos meridianos, regresa girado 90 grados" >}}

- **En el plano**, el vector vuelve al punto de partida con la misma dirección.
- **En la esfera**, vuelve girado. En un triángulo con tres ángulos rectos,
  desde el polo hasta el ecuador, a lo largo de un cuarto del ecuador y de
  regreso al polo, el giro es de 90°. El ángulo es igual al área del triángulo
  dividida entre $R^2$, y mide la curvatura.

{{< /details >}}

## Problema 13

Escriba la ecuación de la derivada covariante y presente su interpretación
geométrica. (0,5 puntos)

{{< details "Solución" >}}

$$
\nabla_\nu A^\mu = \partial_\nu A^\mu + \Gamma^\mu_{\nu\lambda}A^\lambda, \qquad \nabla_\nu A_\mu = \partial_\nu A_\mu - \Gamma^\lambda_{\nu\mu}A_\lambda
$$

Para derivar un campo vectorial hay que restar sus valores en dos puntos
vecinos. Esos vectores pertenecen a espacios tangentes distintos y no se pueden
restar de manera directa. Primero se transporta uno en paralelo hasta el otro
punto y luego se restan. La derivada covariante es esa diferencia por unidad de
desplazamiento.

El término $\partial_\nu A^\mu$ mide el cambio de las componentes, y
$\Gamma^\mu_{\nu\lambda}A^\lambda$ corrige el cambio que se debe solo a la
variación de los vectores de la base. El resultado es un tensor.

{{< /details >}}

## Problema 14

Escriba la ecuación de la derivada absoluta y presente su interpretación
geométrica. (0,5 puntos)

{{< details "Solución" >}}

$$
\frac{DA^\mu}{d\lambda} = \frac{dx^\nu}{d\lambda}\nabla_\nu A^\mu = \frac{dA^\mu}{d\lambda} + \Gamma^\mu_{\nu\sigma}\frac{dx^\nu}{d\lambda}A^\sigma
$$

Es la derivada covariante proyectada sobre la tangente de una curva
$x^\nu(\lambda)$. Mide cuánto se aparta el vector $A^\mu$ del transporte
paralelo cuando avanzamos por la curva. Basta que el vector esté definido sobre
ella.

Si $DA^\mu/d\lambda = 0$, el vector se transporta en paralelo. Si además
$A^\mu = dx^\mu/d\lambda$, la curva transporta en paralelo su propia tangente:
es una geodésica.

{{< /details >}}

## Problema 15

Demuestre que para cubrir una circunferencia es necesario utilizar por lo menos
dos vecindades abiertas. (1 punto)

{{< details "Solución" >}}

Cada vecindad debe ser el dominio de una carta: un homeomorfismo $\varphi$ sobre
un abierto de $\mathbb{R}$.

**Una no basta.** Supongamos que una sola carta $\varphi : S^1 \to V \subset
\mathbb{R}$ cubre toda la circunferencia, con $V$ abierto. La circunferencia es
un conjunto cerrado y acotado del plano, es decir, compacto. La imagen de un
compacto por una función continua es compacta, así que $V$ sería abierto y
compacto a la vez. En $\mathbb{R}$ el único conjunto con las dos propiedades es
el vacío, y $V$ no es vacío. Contradicción.

De otra forma: el ángulo $\theta$ necesita un intervalo abierto. En $(0, 2\pi)$
falta un punto; si el intervalo se agranda, algún punto recibe dos valores de
$\theta$ y la función deja de ser uno a uno.

**Dos bastan.** Tomamos

- $U_1 = S^1 \setminus \{(1,0)\}$, con $\theta_1 \in (0, 2\pi)$;
- $U_2 = S^1 \setminus \{(-1,0)\}$, con $\theta_2 \in (-\pi, \pi)$.

Las dos son abiertas y su unión es toda la circunferencia. En la intersección,
$\theta_2 = \theta_1$ en la mitad superior y $\theta_2 = \theta_1 - 2\pi$ en la
inferior, funciones diferenciables. El mínimo es, por tanto, dos.

{{< /details >}}

## Problema 16

Explique el origen físico del tensor de permeabilidad magnética y muestre su
regla de transformación. (1 punto)

{{< details "Solución" >}}

**Origen.** En un medio isótropo la magnetización responde igual en todas las
direcciones, y $\vec{B} = \mu\vec{H}$ con $\mu$ un número. En un medio
**anisótropo**, como un cristal magnético, hay direcciones en las que el
material se magnetiza con más facilidad. También ocurre en una ferrita o un
plasma dentro de un campo magnético constante. Entonces $\vec{B}$ no es paralelo
a $\vec{H}$, y cada componente de $\vec{B}$ depende de las tres de $\vec{H}$:

$$
B_i = \mu_{ij}H_j
$$

Los nueve coeficientes $\mu_{ij}$ forman el tensor de permeabilidad.

**Transformación.** Ante una rotación $x'_i = R_{ij}x_j$, los campos cambian
como $B'_i = R_{ik}B_k$ y $H'_l = R_{lj}H_j$, de donde $H_j = R_{lj}H'_l$.
Entonces

$$
B'_i = R_{ik}\mu_{kj}H_j = R_{ik}R_{lj}\mu_{kj}H'_l
$$

Al comparar con $B'_i = \mu'_{il}H'_l$:

$$
\mu'_{il} = R_{ik}R_{lj}\,\mu_{kj}
$$

que es la regla de un tensor de rango 2. En forma matricial, $\mu' = R\mu R^T$.

{{< /details >}}

## Problema 17

Exprese la regla de transformación de un tensor de rango (m,n). (2 puntos)

{{< details "Solución" >}}

Un tensor con $m$ índices contravariantes y $n$ covariantes lleva un factor
$\partial x'/\partial x$ por cada índice superior y un factor $\partial
x/\partial x'$ por cada índice inferior:

$$
T'^{\mu_1\cdots\mu_m}{}_{\nu_1\cdots\nu_n} = \frac{\partial x'^{\mu_1}}{\partial x^{\alpha_1}}\cdots\frac{\partial x'^{\mu_m}}{\partial x^{\alpha_m}}\;\frac{\partial x^{\beta_1}}{\partial x'^{\nu_1}}\cdots\frac{\partial x^{\beta_n}}{\partial x'^{\nu_n}}\;T^{\alpha_1\cdots\alpha_m}{}_{\beta_1\cdots\beta_n}
$$

con suma sobre todos los índices $\alpha_i$ y $\beta_j$.

{{< /details >}}

## Problema 18

Obtenga la regla de transformación de un tensor de rango (3,3). (0,5 puntos)

{{< details "Solución" >}}

Es la regla del [problema 17](#problema-17) con $m = n = 3$:

$$
T'^{\mu\nu\rho}{}_{\sigma\tau\omega} = \frac{\partial x'^\mu}{\partial x^\alpha}\frac{\partial x'^\nu}{\partial x^\beta}\frac{\partial x'^\rho}{\partial x^\gamma}\;\frac{\partial x^\kappa}{\partial x'^\sigma}\frac{\partial x^\lambda}{\partial x'^\tau}\frac{\partial x^\eta}{\partial x'^\omega}\;T^{\alpha\beta\gamma}{}_{\kappa\lambda\eta}
$$

{{< /details >}}

## Problema 19

Determine el número de componentes independientes del tensor simétrico de rango
2 en $n$ dimensiones. (1 punto)

{{< details "Solución" >}}

El tensor tiene $n^2$ componentes. Las $n$ de la diagonal son independientes.
Las otras $n^2 - n$ forman pares iguales, $S_{\mu\nu} = S_{\nu\mu}$, y solo la
mitad es independiente:

$$
n + \frac{n^2 - n}{2} = \frac{n(n + 1)}{2}
$$

En $n = 4$ son 10, como en el tensor métrico.

{{< /details >}}

## Problema 20

Determine el número de componentes independientes del tensor antisimétrico de
rango 2 en $n$ dimensiones. (1 punto)

{{< details "Solución" >}}

De $A_{\mu\nu} = -A_{\nu\mu}$ se sigue que las $n$ componentes de la diagonal
son cero. Las otras $n^2 - n$ forman pares de signo opuesto, y la mitad es
independiente:

$$
\frac{n^2 - n}{2} = \frac{n(n - 1)}{2}
$$

En $n = 4$ son 6, como en el tensor electromagnético: tres componentes de
$\vec{E}$ y tres de $\vec{B}$.

{{< /details >}}

## Problema 21

Demuestre que $\displaystyle\sum_\mu D^{\mu\mu}$ y $\displaystyle\sum_\mu
D_{\mu\mu}$ no son invariantes ante transformaciones de coordenadas, pero que
$\displaystyle\sum_\mu D_\mu{}^\mu$ sí lo es. Considere que $D_{\mu\nu}$ son las
componentes de un tensor. (1,5 puntos)

{{< details "Solución" >}}

**La traza mixta.** Con la regla de transformación:

$$
\sum_\mu D'_\mu{}^\mu = \sum_\mu\frac{\partial x^\alpha}{\partial x'^\mu}\frac{\partial x'^\mu}{\partial x^\beta}D_\alpha{}^\beta = \delta^\alpha_\beta D_\alpha{}^\beta = \sum_\alpha D_\alpha{}^\alpha
$$

Las dos matrices son inversas una de la otra y se cancelan: es invariante.

**Las otras dos.** En los demás casos aparecen dos factores del mismo tipo:

$$
\sum_\mu D'^{\mu\mu} = \left(\sum_\mu\frac{\partial x'^\mu}{\partial x^\alpha}\frac{\partial x'^\mu}{\partial x^\beta}\right)D^{\alpha\beta}
$$

$$
\sum_\mu D'_{\mu\mu} = \left(\sum_\mu\frac{\partial x^\alpha}{\partial x'^\mu}\frac{\partial x^\beta}{\partial x'^\mu}\right)D_{\alpha\beta}
$$

Los paréntesis solo son iguales a $\delta_{\alpha\beta}$ o
$\delta^{\alpha\beta}$ si la transformación es ortogonal. En general las sumas
cambian.

**Contraejemplo.** Tomamos $D_{\mu\nu} = g_{\mu\nu}$ en el plano. En cartesianas
$D_{\mu\nu} = D^{\mu\nu} = \operatorname{diag}(1, 1)$ y las tres sumas valen 2.
En polares, $D_{\mu\nu} = \operatorname{diag}(1, r^2)$ y $D^{\mu\nu} =
\operatorname{diag}(1, 1/r^2)$:

$$
\sum_\mu D'_{\mu\mu} = 1 + r^2, \qquad \sum_\mu D'^{\mu\mu} = 1 + \frac{1}{r^2}, \qquad \sum_\mu D'_\mu{}^\mu = 2
$$

Solo la traza mixta conserva su valor.

{{< /details >}}

## Problema 22

Las componentes en coordenadas cartesianas del tensor métrico y del tensor de
Ricci en el espacio-tiempo plano de Friedmann están dadas por

$$
g_{\mu\nu} = \begin{pmatrix} -1 & 0 & 0 & 0 \\ 0 & a(t)^2 & 0 & 0 \\ 0 & 0 & a(t)^2 & 0 \\ 0 & 0 & 0 & a(t)^2 \end{pmatrix}
$$

$$
R_{\mu\nu} = \begin{pmatrix} -3\frac{\ddot{a}}{a} & 0 & 0 & 0 \\ 0 & c^{-2}(a\ddot{a} + 2\dot{a}^2) & 0 & 0 \\ 0 & 0 & c^{-2}(a\ddot{a} + 2\dot{a}^2) & 0 \\ 0 & 0 & 0 & c^{-2}(a\ddot{a} + 2\dot{a}^2) \end{pmatrix},
$$

donde $a(t)$ es una función del tiempo conocida como factor de escala.
Utilizando las reglas para subir y bajar índices en relatividad general:

- a) Determine la componente $R^{11}$ del tensor de Ricci. (1 punto)
- b) Utilizando el resultado anterior, determine la componente $R^1{}_1$ del
  tensor de Ricci. (1 punto)

{{< details "Solución" >}}

**a)** La métrica es diagonal y su inversa tiene $g^{11} = 1/a^2$. En la suma
sobre $\alpha$ y $\beta$ sobrevive un solo término:

$$
R^{11} = g^{1\alpha}g^{1\beta}R_{\alpha\beta} = (g^{11})^2R_{11} = \frac{a\ddot{a} + 2\dot{a}^2}{c^2a^4}
$$

**b)** Bajamos el segundo índice:

$$
R^1{}_1 = R^{1\alpha}g_{\alpha1} = R^{11}g_{11} = \frac{a\ddot{a} + 2\dot{a}^2}{c^2a^2} = \frac{1}{c^2}\left(\frac{\ddot{a}}{a} + \frac{2\dot{a}^2}{a^2}\right)
$$

El mismo valor resulta de subir un índice de $R_{11}$: $R^1{}_1 = g^{11}R_{11}$.

{{< /details >}}
