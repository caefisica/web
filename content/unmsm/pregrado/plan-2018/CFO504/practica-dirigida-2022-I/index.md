---
title: "Física Matemática III: práctica dirigida 2022-I"
layout: "exam"
exam: "Práctica dirigida"
semester: "2022-I"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/1KIDOHydMKy8rOCk5qyXo9gvMJYAAo3Gl/view"
date: 2026-12-22
draft: false
math: true
---

Lista del 28 de julio de 2022. Los problemas 1 al 13 tratan de funciones de
Green, los problemas 14 al 34 de cálculo variacional y los problemas 35 al 45 de
álgebra vectorial y tensorial.

Las derivadas se escriben con la notación de Leibniz, $dy/dx$, o con primas,
$y'$, $y''$. Los puntos indican derivadas respecto del tiempo $t$. En las
soluciones, $x_<$ es el menor de $x$ y $x'$, y $x_>$ es el mayor.

## Problema 1

**Valores no nulos en la frontera.** Resolver

$$
y'' + y = 1, \qquad y(0) = 5, \qquad y(1) = -10
$$

{{< details "Solución" >}}

La solución general es $y = 1 + A\cos x + B\operatorname{sen}x$. La condición en
$x = 0$ da $A = 4$ y la condición en $x = 1$ da $B$:

$$
y(x) = 1 + 4\cos x - \frac{11+4\cos1}{\operatorname{sen}1}\operatorname{sen}x
$$

{{< /details >}}

## Problema 2

**Tres problemas en la frontera.** Encontrar una solución del problema de
valores en la frontera dado.

- $y'' + y = 1$, con $y(0) = 0$, $y(1) = 0$.
- $y'' - 2y' + 2y = e^x$, con $y(0) = 0$, $y(1) = 0$.
- $x^2y'' + xy' = 1$, con $y(e^{-1}) = 0$, $y(1) = 0$.

{{< details "Solución" >}}

**Primera ecuación.** La función de Green es

$$
G(x,x') = \frac{\operatorname{sen}x_<\operatorname{sen}(x_>-1)}{\operatorname{sen}1}
$$

Al integrarla con $f = 1$,

$$
y(x) = 1 - \cos x - \frac{1-\cos1}{\operatorname{sen}1}\operatorname{sen}x
$$

**Segunda ecuación.** Es el
[problema 2 del examen parcial](../examen-parcial-2022-i/#problema-2):

$$
y(x) = e^x\left[1 - \cos x - \frac{1-\cos1}{\operatorname{sen}1}\operatorname{sen}x\right]
$$

**Tercera ecuación.** Al dividir entre $x$ queda $(xy')' = 1/x$. Las soluciones
homogéneas que se anulan en $e^{-1}$ y en $1$ son $1+\ln x$ y $\ln x$, y

$$
G(x,x') = (1+\ln x_<)\ln x_>
$$

Al integrarla con $1/x'$,

$$
y(x) = \frac{1}{2}\ln x\,(1+\ln x)
$$

{{< /details >}}

## Problema 3

**Fuente constante.** Encuentre una solución del PVF

$$
y'' = f(x), \qquad y(0) = 0, \qquad y(1) = 0
$$

cuando $f(x) = 1$.

{{< details "Solución" >}}

La función de Green es $G(x,x') = x_<(x_>-1)$. Entonces

$$
y(x) = (x-1)\int_0^xx'\,dx' + x\int_x^1(x'-1)\,dx' = \frac{x(x-1)}{2}
$$

{{< /details >}}

## Problema 4

**Ecuación con término negativo.** Usando funciones de Green resuelva, en $0 < x
< 1$:

- $u'' - u = -f(x)$, con $u(0) = 0$, $u(1) = 0$.
- $u'' - u = -f(x)$, con $u'(0) = 0$, $u'(1) = 0$.
- $u'' - u = e^x$, con $u(0) = 0$, $u'(1) = 0$.

{{< details "Solución" >}}

En las dos primeras, $u(x) = \int_0^1G(x,x')f(x')\,dx'$ con $G'' - G =
-\delta(x-x')$. Para los extremos fijos,

$$
G(x,x') = \frac{\operatorname{senh}x_<\operatorname{senh}(1-x_>)}{\operatorname{senh}1}
$$

Para las derivadas nulas,

$$
G(x,x') = \frac{\cosh x_<\cosh(1-x_>)}{\operatorname{senh}1}
$$

La tercera es el
[problema 4 de la primera práctica](../practica-1-2022-i/#problema-4):

$$
u(x) = \frac{xe^x}{2} - \frac{e\operatorname{senh}x}{\cosh1}
$$

{{< /details >}}

## Problema 5

**Caso unidimensional.** A partir de la ecuación básica

$$
(z+\nabla_r^2)\,G(\vec{r},\vec{r}\,';z) = \delta(\vec{r}-\vec{r}\,')
$$

desarrolle dicha ecuación para el caso unidimensional. Analice su resultado.

{{< details "Solución" >}}

Para $x \neq x'$ las soluciones son exponenciales $e^{\pm i\sqrt{z}x}$. Con
$\operatorname{Im}\sqrt{z} > 0$, la que se anula en los dos infinitos es
$Ce^{i\sqrt{z}|x-x'|}$. El salto unitario de la derivada da $2i\sqrt{z}\,C = 1$:

$$
G(x,x';z) = \frac{e^{i\sqrt{z}|x-x'|}}{2i\sqrt{z}}
$$

Si $z$ no es un real positivo, $G$ decae con la distancia. Si $z$ se acerca a un
real positivo $\lambda$, el límite depende del lado: desde arriba se obtiene una
onda saliente, $e^{i\sqrt{\lambda}|x-x'|}/2i\sqrt{\lambda}$, y desde abajo una
onda entrante, $-e^{-i\sqrt{\lambda}|x-x'|}/2i\sqrt{\lambda}$. Por eso $G$ tiene
un corte en el espectro continuo $\lambda > 0$. En una dimensión $G$ es finita
en $x = x'$, a diferencia del caso de tres dimensiones.

{{< /details >}}

## Problema 6

**Notación de Dirac.** Haciendo uso de la notación de Dirac, demuestre

$$
G(\vec{r},\vec{r}\,';z) = \langle\vec{r}|G(z)|\vec{r}\,'\rangle
$$

{{< details "Solución" >}}

Sea $L$ el operador hermítico de la ecuación
$[z-L(\vec{r})]\,G(\vec{r},\vec{r}\,';z) = \delta(\vec{r}-\vec{r}\,')$. En la
representación de coordenadas, $\langle\vec{r}|L|\psi\rangle =
L(\vec{r})\langle\vec{r}|\psi\rangle$. Se define el operador $G(z)$ con

$$
(z-L)\,G(z) = 1
$$

Al tomar el elemento de matriz entre $\langle\vec{r}|$ y $|\vec{r}\,'\rangle$,

$$
[z-L(\vec{r})]\,\langle\vec{r}|G(z)|\vec{r}\,'\rangle = \langle\vec{r}|\vec{r}\,'\rangle = \delta(\vec{r}-\vec{r}\,')
$$

Es la misma ecuación que define a $G(\vec{r},\vec{r}\,';z)$, con las mismas
condiciones de contorno, y su solución es única si $z$ no es un autovalor de
$L$.

{{< /details >}}

## Problema 7

**Conjugación.** Demuestre

$$
G^\ast(\vec{r},\vec{r}\,';z) = G(\vec{r}\,',\vec{r};z^\ast)
$$

$$
G^-(\vec{r},\vec{r}\,';\lambda) = [G^+(\vec{r}\,',\vec{r};\lambda)]^\ast
$$

{{< details "Solución" >}}

Como $L$ es hermítico, $G(z)^\dagger = [(z-L)^{-1}]^\dagger = (z^\ast-L)^{-1} =
G(z^\ast)$. Entonces

$$
\langle\vec{r}|G(z)|\vec{r}\,'\rangle^\ast = \langle\vec{r}\,'|G(z)^\dagger|\vec{r}\rangle = \langle\vec{r}\,'|G(z^\ast)|\vec{r}\rangle
$$

Los límites laterales son $G^\pm(\lambda) = \lim_{s\to0^+}G(\lambda \pm is)$. Se
aplica lo anterior con $z = \lambda + is$, se intercambian $\vec{r}$ y
$\vec{r}\,'$ y se toma el límite: el conjugado de
$G^+(\vec{r}\,',\vec{r};\lambda)$ es $G^-(\vec{r},\vec{r}\,';\lambda)$.

{{< /details >}}

## Problema 8

**Derivada respecto del parámetro.** Demuestre que

$$
\frac{dG(\vec{r},\vec{r};\lambda)}{d\lambda} = -\langle\vec{r}|(\lambda-L)^{-2}|\vec{r}\rangle
$$

{{< details "Solución" >}}

Se deriva $(\lambda-L)\,G(\lambda) = 1$ respecto de $\lambda$:

$$
G + (\lambda-L)\frac{dG}{d\lambda} = 0 \quad\Rightarrow\quad \frac{dG}{d\lambda} = -(\lambda-L)^{-1}G = -(\lambda-L)^{-2}
$$

El elemento de matriz diagonal en $\vec{r}$ da el resultado.

{{< /details >}}

## Problema 9

**Discontinuidad.** Exprese la discontinuidad de la función de Green
$\tilde{G}(\lambda)$ en la representación de coordenadas $\vec{r}$,
$\vec{r}\,'$.

{{< details "Solución" >}}

La discontinuidad es $\tilde{G}(\lambda) = G^+(\lambda) - G^-(\lambda)$. Con la
identidad

$$
\lim_{s\to0^+}\frac{1}{x \pm is} = P\frac{1}{x} \mp i\pi\delta(x)
$$

resulta $\tilde{G}(\lambda) = -2\pi i\,\delta(\lambda-L)$. Con las autofunciones
$L\phi_n = \lambda_n\phi_n$,

$$
\tilde{G}(\vec{r},\vec{r}\,';\lambda) = -2\pi i\sum_n\delta(\lambda-\lambda_n)\,\phi_n(\vec{r})\,\phi_n^\ast(\vec{r}\,')
$$

En el espectro continuo la suma se cambia por una integral.

{{< /details >}}

## Problema 10

**Función de Green del espacio libre.** Si $\vec{\varrho}$ es la diferencia
$\vec{r}-\vec{r}\,'$ y $\theta$ es el ángulo entre $\vec{k}$ y $\vec{\varrho}$,
evalúe la función de Green

$$
G(\vec{r},\vec{r}\,';z) = \frac{1}{4\pi^2}\int_0^\infty\frac{k^2\,dk}{z-k^2}\int_0^\pi d\theta\operatorname{sen}\theta\,e^{ik\varrho\cos\theta}
$$

La solución está en el
[problema 1 del examen parcial](../examen-parcial-2022-i/#problema-1).

## Problema 11

**Intervalo semiinfinito.** Encuentre la función de Green del problema

$$
\frac{d}{dx}\left[e^{-kx}y'(x)\right] = f(x), \qquad 0 < k < 1, \qquad 0 \leq x
$$

con las condiciones $y(0) = 0$, $y(\infty)$ finito. Halle $y(x)$ si $f(x) =
e^{-x}$.

{{< details "Solución" >}}

Las soluciones homogéneas son $1$ y $e^{kx}$. La que se anula en $x = 0$ es
$e^{kx}-1$ y la que queda finita es la constante. Con el salto $e^{-kx'}\,\Delta
G' = 1$,

$$
G(x,x') = \frac{1-e^{kx_<}}{k}
$$

Para $f = e^{-x}$ conviene integrar una vez: $e^{-kx}y' = C - e^{-x}$. Para que
$y$ quede finita, $C = 0$. Entonces $y' = -e^{-(1-k)x}$ y

$$
y(x) = -\frac{1-e^{-(1-k)x}}{1-k}
$$

{{< /details >}}

## Problema 12

**Sistema perturbado.** Demuestre que la función de Green independiente del
tiempo de un sistema perturbado en la representación de coordenada es:

$$
G(\vec{r},\vec{r}\,';z) = G_0(\vec{r},\vec{r}\,';z) + \int d\vec{r}_1\,d\vec{r}_2\,G_0(\vec{r},\vec{r}_1;z)\,H_1(\vec{r}_1,\vec{r}_2)\,G(\vec{r}_2,\vec{r}\,';z)
$$

{{< details "Solución" >}}

Sea $H = H_0 + H_1$, con $G_0 = (z-H_0)^{-1}$ y $G = (z-H)^{-1}$. De la
definición de $G$,

$$
(z-H_0)\,G = 1 + H_1G
$$

Se multiplica por $G_0$ desde la izquierda:

$$
G = G_0 + G_0H_1G
$$

Se toma el elemento entre $\langle\vec{r}|$ y $|\vec{r}\,'\rangle$ y se inserta
la identidad $\int d\vec{r}_i\,|\vec{r}_i\rangle\langle\vec{r}_i| = 1$ a cada
lado de $H_1$. El resultado es la ecuación pedida.

{{< /details >}}

## Problema 13

**Ecuación de Poisson.** Hallar la función de Green para la ecuación de Poisson

$$
\nabla^2\phi = -\frac{\rho(\vec{r})}{\varepsilon}
$$

¿Cuál es la interpretación física de $G(\vec{r},\vec{r}\,')$ en este caso?

{{< details "Solución" >}}

En el espacio libre se busca la solución de $\nabla^2G =
-\delta(\vec{r}-\vec{r}\,')/\varepsilon$ que se anula en el infinito. Como
$\nabla^2(1/|\vec{r}-\vec{r}\,'|) = -4\pi\delta(\vec{r}-\vec{r}\,')$,

$$
G(\vec{r},\vec{r}\,') = \frac{1}{4\pi\varepsilon|\vec{r}-\vec{r}\,'|}, \qquad \phi(\vec{r}) = \int G(\vec{r},\vec{r}\,')\rho(\vec{r}\,')\,d^3r'
$$

$G$ es el potencial en $\vec{r}$ de una carga puntual unitaria puesta en
$\vec{r}\,'$. La integral suma los potenciales de todas las cargas.

{{< /details >}}

## Problema 14

**Derivada total.** Sea $f(y,y',x)$, demuestre que

$$
\frac{df}{dx} = \frac{\partial f}{\partial x} + y'\frac{\partial f}{\partial y} + y''\frac{\partial f}{\partial y'}
$$

{{< details "Solución" >}}

A lo largo de la curva $y = y(x)$ la función depende de $x$ de manera directa y
a través de $y(x)$ y de $y'(x)$. La regla de la cadena da

$$
\frac{df}{dx} = \frac{\partial f}{\partial x} + \frac{\partial f}{\partial y}\frac{dy}{dx} + \frac{\partial f}{\partial y'}\frac{dy'}{dx}
$$

con $dy/dx = y'$ y $dy'/dx = y''$.

{{< /details >}}

## Problema 15

**Distancia más corta en el plano.** Estudie la distancia más corta entre dos
puntos en un plano X-Y.

{{< details "Solución" >}}

La longitud es $s = \int\sqrt{1+y'^2}\,dx$. El integrando no depende de $y$, así
que

$$
\frac{y'}{\sqrt{1+y'^2}} = c
$$

Entonces $y'$ es constante e $y = mx + b$: la recta que une los dos puntos.

{{< /details >}}

## Problema 16

**Superficie mínima.** Encuentre la curva tal que al rotar se genere una
superficie mínima de revolución.

La solución está en el
[problema 3 del examen parcial](../examen-parcial-2022-i/#problema-3).

## Problema 17

**Braquistócrona.** El problema original que motivó interés de los Bernoullis y
que llevó al desarrollo del cálculo de variaciones en su forma actual fue el
problema **braquistocrónico** (o de tiempo más corto). Una partícula se desliza
libremente sobre una curva desde $(x_1,y_1)$ hasta el origen bajo la acción de
un campo gravitacional uniforme. Queremos hallar la curva para la cual el tiempo
de descenso es mínimo. El tiempo de descenso $T$ está dado por:

$$
T = \int_0^{(x_1,y_1)}\frac{ds}{u}
$$

donde $u$ representa la velocidad.

{{< details "Solución" >}}

La partícula parte del reposo, así que $u = \sqrt{2g(y_1-y)}$. Con $\eta =
y_1-y$, la profundidad bajo el punto de partida,

$$
T = \frac{1}{\sqrt{2g}}\int\sqrt{\frac{1+\eta'^2}{\eta}}\,dx
$$

El integrando no depende de $x$. La cantidad conservada da

$$
\eta\,(1+\eta'^2) = 2R
$$

con $R$ constante. Se propone $\eta = R(1-\cos\varphi)$. Entonces $\eta' =
\cot(\varphi/2)$ y $dx = R(1-\cos\varphi)\,d\varphi$ en valor absoluto:

$$
|x-x_1| = R(\varphi-\operatorname{sen}\varphi), \qquad y_1-y = R(1-\cos\varphi)
$$

Es una cicloide con una cúspide en el punto de partida. $R$ se fija al pedir que
pase por el origen.

{{< /details >}}

## Problema 18

**Tiempo en la cicloide.** Demuestre que el tiempo que se demora una partícula
para deslizarse sin fricción a lo largo de un cicloide desde un punto inicial
$(x_2,y_2)$ hasta el vértice es

$$
T = \pi\sqrt{\frac{y_1}{2g}}
$$

{{< details "Solución" >}}

En la cicloide del problema 17 el vértice está en $\varphi = \pi$, a una
profundidad $y_1 = 2R$. El arco es $ds =
2R\operatorname{sen}(\varphi/2)\,d\varphi$. Si la partícula parte del reposo en
$\varphi_2$, su velocidad es

$$
u = \sqrt{2gR(\cos\varphi_2-\cos\varphi)} = 2\sqrt{gR}\sqrt{\cos^2\frac{\varphi_2}{2}-\cos^2\frac{\varphi}{2}}
$$

Con $c = \cos(\varphi/2)$ y $c_2 = \cos(\varphi_2/2)$,

$$
T = \int_{\varphi_2}^{\pi}\frac{ds}{u} = 2\sqrt{\frac{R}{g}}\int_0^{c_2}\frac{dc}{\sqrt{c_2^2-c^2}} = \pi\sqrt{\frac{R}{g}} = \pi\sqrt{\frac{y_1}{2g}}
$$

El tiempo no depende del punto inicial $(x_2,y_2)$.

{{< /details >}}

## Problema 19

**Geodésica en la esfera.** Halle la geodésica sobre una esfera de radio $R$.

La solución está en el
[problema 2 del examen final](../examen-final-2022-i/#problema-2).

## Problema 20

**Geodésica en el cilindro.** Halle la geodésica sobre un cilindro circular.

{{< details "Solución" >}}

En un cilindro de radio $R$, $ds^2 = R^2d\varphi^2 + dz^2$. Con $z =
z(\varphi)$,

$$
s = \int\sqrt{R^2+z'^2}\,d\varphi
$$

El integrando no depende de $z$, por lo que $z'$ es constante:

$$
z = A\varphi + B
$$

Es una hélice. Si los dos puntos tienen la misma altura es una circunferencia, y
si tienen el mismo ángulo es una recta vertical.

{{< /details >}}

## Problema 21

**Principio de Fermat.** El principio de Fermat establece que un haz de luz que
se propaga en un medio uniforme de índice de refracción variable seguirá un
camino que corresponde a un tiempo extremal de propagación entre dos puntos
dados. Demuestre que este enunciado es equivalente a la extremización de la
integral

$$
\int_{x_1}^{x_2}\frac{(1+y'^2)^{1/2}}{n(x,y)}\,dx
$$

donde $n(x,y)$ es el índice de refracción. Por lo tanto, para índices de
refracción constantes, la luz se propaga a lo largo de las geodésicas.

**Nota:** con la definición usual, $n = c/v$, el índice multiplica a la raíz. La
integral impresa vale si $n$ se entiende como una velocidad.

{{< details "Solución" >}}

La luz recorre $ds = \sqrt{1+y'^2}\,dx$ con velocidad $v = c/n(x,y)$. El tiempo
total es

$$
T = \int\frac{ds}{v} = \frac{1}{c}\int_{x_1}^{x_2}n(x,y)\sqrt{1+y'^2}\,dx
$$

Como $c$ es una constante, hacer extremo $T$ equivale a hacer extrema la
integral de $n\sqrt{1+y'^2}$. Si $n$ es constante también sale de la integral y
queda la longitud del camino: la luz sigue una geodésica, que en el espacio es
una recta.

{{< /details >}}

## Problema 22

**Péndulo simple.** Un péndulo simple de masa $m$ y de longitud de cuerda $L$
oscila alrededor de su posición de equilibrio. Si $\theta$ es la deflexión
angular del péndulo desde su posición de equilibrio ($\theta = 0$), escriba el
Lagrangiano del sistema en términos de $\theta$ y utilice las ecuaciones de
Euler-Lagrange para demostrar que:

$$
\frac{d^2\theta}{dt^2} + \frac{g}{L}\operatorname{sen}\theta = 0
$$

{{< details "Solución" >}}

Con la energía potencial medida desde el punto más bajo, el Lagrangiano es

$$
\mathcal{L} = \frac{1}{2}mL^2\dot{\theta}^2 - mgL(1-\cos\theta)
$$

La ecuación de Euler-Lagrange es $mL^2\ddot{\theta} =
-mgL\operatorname{sen}\theta$. Al dividir entre $mL^2$ se obtiene el resultado.

{{< /details >}}

## Problema 23

**Rayo de luz en coordenadas polares.** Bajo el principio de Fermat, demuestre
que:

$$
\frac{dr}{d\phi} = r(\kappa\eta^2r^2-1)^{1/2}
$$

donde $\kappa$ es una constante, $r$ y $\phi$ son coordenadas polares.

{{< details "Solución" >}}

El índice de refracción $\eta(r)$ depende solo de $r$. Se hace extrema la
integral

$$
\int\eta\,ds = \int\eta(r)\sqrt{1+r^2\phi'^2}\,dr, \qquad \phi' = \frac{d\phi}{dr}
$$

El integrando no depende de $\phi$, así que se conserva

$$
\frac{\eta r^2\phi'}{\sqrt{1+r^2\phi'^2}} = C
$$

Al elevar al cuadrado y despejar, $r^2\phi'^2(\eta^2r^2-C^2) = C^2$. Con
$\kappa = 1/C^2$,

$$
\frac{dr}{d\phi} = \frac{1}{\phi'} = r\sqrt{\kappa\eta^2r^2-1}
$$

{{< /details >}}

## Problema 24

**Máquina de Atwood.** Establezca el Lagrangiano para la máquina de Atwood.
Asuma que la polea no tiene ni masa ni fricción y que además es de tamaño
despreciable. Utilice las ecuaciones de Euler-Lagrange para derivar las
ecuaciones de movimiento del sistema.

{{< details "Solución" >}}

Sea $x$ la distancia de $m_1$ por debajo de la polea y $l$ la longitud de la
cuerda. La masa $m_2$ está a $l-x$:

$$
L = \frac{1}{2}(m_1+m_2)\dot{x}^2 + m_1gx + m_2g(l-x)
$$

La ecuación de Euler-Lagrange da

$$
\ddot{x} = \frac{m_1-m_2}{m_1+m_2}\,g
$$

{{< /details >}}

## Problema 25

**Partícula en un hemisferio.** Considere el movimiento de una partícula de masa
$m$ constreñida a moverse sobre la superficie de un hemisferio de radio $R$
centrado en el origen y sujeto a un campo gravitacional uniforme en la dirección
negativa de $Z$. La partícula posee dos grados de libertad, y por tanto, una
elección de coordenadas generalizadas serían los ángulos $\lambda$ y $\theta$
correspondientes a la latitud y longitud. Determine la ecuación de Lagrange para
las coordenadas de longitud y de la latitud.

{{< details "Solución" >}}

La altura es $z = R\operatorname{sen}\lambda$ y la distancia al eje es
$R\cos\lambda$:

$$
L = \frac{1}{2}mR^2\left(\dot{\lambda}^2+\cos^2\lambda\,\dot{\theta}^2\right) - mgR\operatorname{sen}\lambda
$$

Para la longitud,

$$
\frac{d}{dt}\left(mR^2\cos^2\lambda\,\dot{\theta}\right) = 0
$$

Se conserva el momento angular alrededor del eje $Z$. Para la latitud,

$$
\ddot{\lambda} + \operatorname{sen}\lambda\cos\lambda\,\dot{\theta}^2 + \frac{g}{R}\cos\lambda = 0
$$

{{< /details >}}

## Problema 26

**Aro en un plano inclinado.** Un aro que ruede sin deslizar hacia la parte baja
de un plano inclinado. En este caso, la ligadura de rodadura es en realidad
holónoma, pero este hecho no tiene importancia en nuestro estudio. En cambio, la
ligadura holónoma de que el aro esté sobre el plano inclinado estará contenida
implícitamente en la elección de las coordenadas generalizadas $x, \theta$. La
ecuación de ligadura de la rodadura es $r\,d\theta = dx$. Encuentre las
ecuaciones de movimiento.

{{< img src="aro.png" alt="Aro apoyado sobre un plano inclinado que baja hacia la derecha. Un radio horizontal une el centro del aro con su borde izquierdo." >}}

{{< details "Solución" >}}

Sea $M$ la masa del aro, $\phi$ el ángulo del plano y $x$ la distancia recorrida
hacia abajo. El momento de inercia es $Mr^2$:

$$
L = \frac{1}{2}M\dot{x}^2 + \frac{1}{2}Mr^2\dot{\theta}^2 + Mgx\operatorname{sen}\phi
$$

La ligadura $r\,d\theta - dx = 0$ entra con un multiplicador $\lambda$:

$$
M\ddot{x} - Mg\operatorname{sen}\phi + \lambda = 0, \qquad Mr^2\ddot{\theta} - \lambda r = 0, \qquad r\ddot{\theta} = \ddot{x}
$$

De las dos últimas, $\lambda = M\ddot{x}$. Entonces

$$
\ddot{x} = \frac{g\operatorname{sen}\phi}{2}, \qquad \ddot{\theta} = \frac{g\operatorname{sen}\phi}{2r}, \qquad \lambda = \frac{Mg\operatorname{sen}\phi}{2}
$$

El multiplicador $\lambda$ es la fuerza de fricción. El aro baja con la mitad de
la aceleración que tendría sin fricción.

{{< /details >}}

## Problema 27

**Disco sobre un plano móvil.** Un disco de masa $m$ y de radio $a$ rueda sin
deslizamiento sobre un plano de masa $M$ y ángulo de inclinación $\phi$. El
plano inclinado es libre de deslizarse sin fricción sobre una superficie
horizontal. Describa el movimiento mediante la técnica del Lagrangiano.

La solución está en el
[problema 1 del examen final](../examen-final-2022-i/#problema-1).

## Problema 28

**Bolita en un alambre parabólico.** Una bolita de masa $m$ está constreñida a
moverse ensartada en un alambre liso doblado en una forma parabólica descrita
por $y = bx^2$; $z$ = constante. Halle el Lagrangiano del sistema y determine la
ecuación de movimiento bajo la acción de una fuerza conservativa.

{{< details "Solución" >}}

Como $\dot{y} = 2bx\dot{x}$, para una energía potencial $V(x,y)$ evaluada en el
alambre,

$$
L = \frac{1}{2}m\left(1+4b^2x^2\right)\dot{x}^2 - V(x,bx^2)
$$

La ecuación de movimiento es

$$
m\left(1+4b^2x^2\right)\ddot{x} + 4mb^2x\dot{x}^2 = -\frac{dV}{dx}
$$

Si la fuerza es el peso y el eje $y$ es vertical, $V = mgbx^2$ y el segundo
miembro es $-2mgbx$. Para amplitudes pequeñas la bolita oscila con frecuencia
angular $\sqrt{2gb}$.

{{< /details >}}

## Problema 29

**Partícula en un paraboloide.** Una partícula de masa $m$ se encuentra
inicialmente a una altura $H$ dentro de un cascarón paraboloide, cuya
parametrización es

$$
z = a(x^2+y^2)
$$

(a) Introduciendo las restricciones en el Lagrangiano, encuentre las ecuaciones
de movimiento en coordenadas cilíndricas.

(b) ¿Qué se conserva para la partícula? Si las condiciones iniciales son:
velocidad tangencial $= v_0$ y $z(t=0) = H$. Calcule el momento angular de $m$,
en términos de cantidades conocidas.

(c) Encuentre la energía $E = T + V_{ef}$; calcule $V_{ef}$.

(d) Con las condiciones iniciales de (b) demuestre que la trayectoria de la
partícula está acotada entre dos alturas (puntos de retorno) y encuéntrelas.
¿Qué condiciones deben cumplirse?

(e) Encuentre $v_0$ de modo que la órbita sea circular. Demuestre que la órbita
es estable.

{{< details "Solución" >}}

(a) Con $z = ar^2$ y $\dot{z} = 2ar\dot{r}$,

$$
L = \frac{1}{2}m\left[(1+4a^2r^2)\dot{r}^2 + r^2\dot{\theta}^2\right] - mgar^2
$$

$$
(1+4a^2r^2)\ddot{r} + 4a^2r\dot{r}^2 - r\dot{\theta}^2 + 2gar = 0, \qquad \frac{d}{dt}(mr^2\dot{\theta}) = 0
$$

(b) Se conservan la energía y el momento angular alrededor del eje $z$. Al
inicio $r_0 = \sqrt{H/a}$, y la velocidad es horizontal y tangencial:

$$
\ell = mv_0\sqrt{\frac{H}{a}}
$$

(c) Se reemplaza $\dot{\theta} = \ell/mr^2$ en la energía:

$$
E = \frac{1}{2}m(1+4a^2r^2)\dot{r}^2 + V_{ef}, \qquad V_{ef} = \frac{\ell^2}{2mr^2} + mgar^2
$$

En función de la altura, $V_{ef} = \dfrac{mv_0^2H}{2z} + mgz$.

(d) En los puntos de retorno $\dot{r} = 0$ y $E = V_{ef}$, con $E =
\frac{1}{2}mv_0^2 + mgH$. Al multiplicar por $z$ y ordenar,

$$
(z-H)\left(gz-\frac{v_0^2}{2}\right) = 0
$$

Las dos alturas son $z_1 = H$ y $z_2 = v_0^2/2g$. Como $V_{ef}$ crece sin límite
cuando $z \to 0$ y cuando $z \to \infty$, el movimiento queda entre ellas. Hace
falta $v_0 \neq 0$; si $v_0^2 > 2gH$ la partícula sube desde $H$ y si $v_0^2 <
2gH$ baja.

(e) La órbita es circular si las dos alturas coinciden:

$$
v_0 = \sqrt{2gH}
$$

La segunda derivada $d^2V_{ef}/dr^2 = 3\ell^2/mr^4 + 2mga$ es positiva para todo
$r$. La órbita está en un mínimo de $V_{ef}$ y es estable.

{{< /details >}}

**Nota:** el original llama (d) a los dos últimos incisos.

## Problema 30

**Péndulo con las ecuaciones de Hamilton.** Estudie el péndulo físico descrito
en el problema (22) a partir de las ecuaciones de Hamilton.

{{< details "Solución" >}}

El momento conjugado es $p_\theta = mL^2\dot{\theta}$ y

$$
H = \frac{p_\theta^2}{2mL^2} + mgL(1-\cos\theta)
$$

Las ecuaciones de Hamilton son

$$
\dot{\theta} = \frac{p_\theta}{mL^2}, \qquad \dot{p}_\theta = -mgL\operatorname{sen}\theta
$$

Al derivar la primera y usar la segunda se recupera $\ddot{\theta} +
(g/L)\operatorname{sen}\theta = 0$. $H$ es la energía y se conserva. Si $H <
2mgL$ el péndulo oscila y si $H > 2mgL$ da vueltas completas.

{{< /details >}}

## Problema 31

**Tubo acelerado.** Una partícula puede deslizarse libremente en el interior de
un tubo recto. Este no presenta roce. El tubo está inclinado en un ángulo
$\alpha$ con respecto a la horizontal y se mueve horizontalmente paralelo a sí
mismo con una aceleración $a$. Suponga que el movimiento se inicia en el reposo.
Escriba el Lagrangiano del sistema y determine a partir de él el Hamiltoniano.
Escriba las ecuaciones de Hamilton y resuélvelas.

{{< details "Solución" >}}

Sea $s$ la distancia recorrida por el tubo hacia arriba, con la aceleración
hacia el lado que sube. La posición es $x = \frac{1}{2}at^2 + s\cos\alpha$, $y =
s\operatorname{sen}\alpha$:

$$
L = \frac{1}{2}m\left(\dot{s}^2 + 2at\dot{s}\cos\alpha + a^2t^2\right) - mgs\operatorname{sen}\alpha
$$

El momento es $p = m(\dot{s} + at\cos\alpha)$ y el Hamiltoniano es

$$
H = \frac{(p-mat\cos\alpha)^2}{2m} - \frac{1}{2}ma^2t^2 + mgs\operatorname{sen}\alpha
$$

Las ecuaciones de Hamilton son

$$
\dot{s} = \frac{p}{m} - at\cos\alpha, \qquad \dot{p} = -mg\operatorname{sen}\alpha
$$

Con $s = 0$ y $p = 0$ en $t = 0$, $p = -mgt\operatorname{sen}\alpha$ y

$$
s(t) = -\frac{1}{2}\left(g\operatorname{sen}\alpha + a\cos\alpha\right)t^2
$$

La partícula baja por el tubo. Si la aceleración apunta al otro lado se cambia
$a$ por $-a$, y con $a = g\tan\alpha$ la partícula queda quieta en el tubo.

{{< /details >}}

## Problema 32

**Péndulo de longitud variable.** Un péndulo simple consiste en un disco de masa
$m$ sujetado mediante una cuerda a un punto fijo. La longitud de la cuerda es
$L = a - bt$, donde $a$ y $b$ son constantes. Compare la función Hamiltoniana
con la energía total del sistema y discuta sus conclusiones.

{{< details "Solución" >}}

El disco se trata como una masa puntual. La velocidad radial es $\dot{L} = -b$:

$$
\mathcal{L} = \frac{1}{2}m\left(b^2 + L^2\dot{\theta}^2\right) + mgL\cos\theta
$$

Con $p_\theta = mL^2\dot{\theta}$,

$$
H = \frac{p_\theta^2}{2mL^2} - \frac{1}{2}mb^2 - mgL\cos\theta
$$

La energía total es $E = \frac{1}{2}m(b^2+L^2\dot{\theta}^2) - mgL\cos\theta$.
Entonces

$$
E = H + mb^2
$$

$H$ no es la energía, porque la ligadura depende del tiempo. Tampoco se conserva
ninguna de las dos: $H$ depende del tiempo a través de $L(t)$, y la tensión de
la cuerda hace trabajo cuando la cuerda se acorta.

{{< /details >}}

## Problema 33

**Ecuaciones canónicas y de Newton.** Escriba la función hamiltoniana para una
partícula de masa $m$ que se mueve libremente en un campo de fuerza conservativo
de potencial $V$. Demuestre que si se utilizan coordenadas cartesianas, las
ecuaciones canónicas se reducen a las ecuaciones de Newton.

{{< details "Solución" >}}

En coordenadas cartesianas $p_i = m\dot{x}_i$ y

$$
H = \frac{p_x^2+p_y^2+p_z^2}{2m} + V(x,y,z)
$$

Las ecuaciones canónicas son

$$
\dot{x}_i = \frac{p_i}{m}, \qquad \dot{p}_i = -\frac{\partial V}{\partial x_i}
$$

Al reemplazar la primera en la segunda, $m\ddot{x}_i = -\partial V/\partial
x_i = F_i$, que es la segunda ley de Newton.

{{< /details >}}

## Problema 34

**Estabilidad de una órbita circular.** Una partícula se mueve en una órbita
circular bajo la acción de una fuerza de atracción especificada como

$$
F(r) = -\frac{k}{r^2}\,e^{-r/a}
$$

Demuestre que la órbita es estable si el radio de la órbita $r_0 < a$ e
inestable si $r_0 > a$.

{{< details "Solución" >}}

La ecuación radial es $m\ddot{r} = F(r) + \ell^2/mr^3$. En la órbita circular
$\ell^2/mr_0^3 = -F(r_0)$. Con $r = r_0 + \xi$ y $\xi$ pequeño,

$$
m\ddot{\xi} = \left[F'(r_0) - \frac{3\ell^2}{mr_0^4}\right]\xi = \left[F'(r_0) + \frac{3F(r_0)}{r_0}\right]\xi
$$

La derivada de la fuerza es $F' = -F\left(\dfrac{2}{r}+\dfrac{1}{a}\right)$. El
corchete vale

$$
F(r_0)\left(\frac{1}{r_0}-\frac{1}{a}\right)
$$

Como $F(r_0) < 0$, el corchete es negativo si $r_0 < a$: $\xi$ oscila y la
órbita es estable. Si $r_0 > a$ es positivo, $\xi$ crece y la órbita es
inestable.

{{< /details >}}

## Problema 35

**Rotación rígida.** Un cuerpo gira con velocidad angular constante $\vec{w}$.
Demuestre que la velocidad lineal es solenoidal.

{{< details "Solución" >}}

La velocidad es $\vec{v} = \vec{w}\times\vec{r}$. Entonces

$$
\nabla\cdot(\vec{w}\times\vec{r}) = \vec{r}\cdot(\nabla\times\vec{w}) - \vec{w}\cdot(\nabla\times\vec{r}) = 0
$$

El primer término es cero porque $\vec{w}$ es constante y el segundo porque
$\nabla\times\vec{r} = 0$.

{{< /details >}}

## Problema 36

**Producto de campos irrotacionales.** Demuestre que $\vec{u}\times\vec{v}$ es
solenoidal si $\vec{u}$ y $\vec{v}$ son cada una irrotacional.

{{< details "Solución" >}}

$$
\nabla\cdot(\vec{u}\times\vec{v}) = \vec{v}\cdot(\nabla\times\vec{u}) - \vec{u}\cdot(\nabla\times\vec{v}) = 0
$$

porque los dos rotacionales son cero.

{{< /details >}}

## Problema 37

**Campo de Beltrami.** Si $\vec{B}$ es un campo Beltrami definido por la
propiedad $\nabla\times\vec{B} = \alpha\vec{B}$, demuestre que:

$$
\nabla\cdot\vec{B} = -\frac{1}{\alpha}\vec{B}\cdot\nabla\alpha
$$

y

$$
\nabla^2\vec{B} + \alpha^2\vec{B} = 0
$$

denominada **ecuación de Helmholtz** si $\alpha$ se restringe, en este último
caso, a ser una constante espacial.

{{< details "Solución" >}}

La divergencia de un rotacional es cero:

$$
0 = \nabla\cdot(\alpha\vec{B}) = \alpha\nabla\cdot\vec{B} + \vec{B}\cdot\nabla\alpha
$$

De aquí sale la primera igualdad. Si $\alpha$ es constante,
$\nabla\cdot\vec{B} = 0$. Se toma el rotacional de la definición:

$$
\nabla\times(\nabla\times\vec{B}) = \alpha\nabla\times\vec{B} = \alpha^2\vec{B}
$$

El primer miembro es $\nabla(\nabla\cdot\vec{B}) - \nabla^2\vec{B} =
-\nabla^2\vec{B}$, y queda la ecuación de Helmholtz.

{{< /details >}}

## Problema 38

**Coordenadas curvilíneas.** Determine los coeficientes métricos $h_{pq}$ que
especifican la naturaleza geométrica del sistema coordenado. Demuestre que, para
cualquier sistema coordenado ortogonal el elemento de longitud resulta ser:

$$
ds^2 = \sum_ph_p^2\,dq_p^2
$$

{{< details "Solución" >}}

Con $x_i = x_i(q_1,q_2,q_3)$, cada diferencial es $dx_i = \sum_p(\partial
x_i/\partial q_p)\,dq_p$. Entonces

$$
ds^2 = \sum_idx_i^2 = \sum_{p,q}h_{pq}\,dq_p\,dq_q, \qquad h_{pq} = \sum_i\frac{\partial x_i}{\partial q_p}\frac{\partial x_i}{\partial q_q}
$$

El coeficiente es el producto escalar $h_{pq} = \dfrac{\partial\vec{r}}{\partial
q_p}\cdot\dfrac{\partial\vec{r}}{\partial q_q}$. Cada vector
$\partial\vec{r}/\partial q_p$ es tangente a la línea coordenada de $q_p$. En un
sistema ortogonal estos vectores son perpendiculares y $h_{pq} = 0$ si $p \neq
q$. Con $h_p^2 = h_{pp}$ queda la expresión pedida.

{{< /details >}}

## Problema 39

**Divergencia y rotacional de un vector unitario.** Siendo $\hat{a}_1$ un vector
unitario en la dirección de $q_1$ creciente, demuestre que

(a)

$$
\nabla\cdot\hat{a}_1 = \frac{1}{h_1h_2h_3}\frac{\partial(h_2h_3)}{\partial q_1}
$$

(b)

$$
\nabla\times\hat{a}_1 = \frac{1}{h_1}\left[\hat{a}_2\frac{\partial h_1}{h_3\partial q_3} - \hat{a}_3\frac{\partial h_1}{h_2\partial q_2}\right]
$$

{{< details "Solución" >}}

(a) La divergencia en coordenadas ortogonales es

$$
\nabla\cdot\vec{A} = \frac{1}{h_1h_2h_3}\left[\frac{\partial(A_1h_2h_3)}{\partial q_1} + \frac{\partial(A_2h_3h_1)}{\partial q_2} + \frac{\partial(A_3h_1h_2)}{\partial q_3}\right]
$$

Con $A_1 = 1$ y $A_2 = A_3 = 0$ solo queda el primer término.

(b) El rotacional es

$$
\nabla\times\vec{A} = \frac{1}{h_1h_2h_3}\begin{vmatrix}h_1\hat{a}_1 & h_2\hat{a}_2 & h_3\hat{a}_3 \\ \partial/\partial q_1 & \partial/\partial q_2 & \partial/\partial q_3 \\ h_1A_1 & h_2A_2 & h_3A_3\end{vmatrix}
$$

Con la última fila igual a $(h_1,0,0)$,

$$
\nabla\times\hat{a}_1 = \frac{1}{h_1h_2h_3}\left[h_2\hat{a}_2\frac{\partial h_1}{\partial q_3} - h_3\hat{a}_3\frac{\partial h_1}{\partial q_2}\right]
$$

que es la expresión pedida.

{{< /details >}}

## Problema 40

**Gradiente de un tensor.** Si $T_{\cdots i}$ es un tensor de clase $n$,
demuestre que $\partial T_{\cdots i}/\partial x_j$ es un tensor de clase $n+1$
(coordenadas cartesianas).

{{< details "Solución" >}}

En una rotación $x'_j = \sum_ka_{jk}x_k$, con $a_{jk}$ constantes. El tensor
cambia como $T'_{\cdots i} = \sum\cdots a_{il}T_{\cdots l}$. Como $x_k =
\sum_ja_{jk}x'_j$, la derivada cambia como

$$
\frac{\partial}{\partial x'_j} = \sum_ka_{jk}\frac{\partial}{\partial x_k}
$$

Los coeficientes $a$ no dependen de la posición y salen de la derivada:

$$
\frac{\partial T'_{\cdots i}}{\partial x'_j} = \sum_{\cdots l,k}\cdots a_{il}\,a_{jk}\frac{\partial T_{\cdots l}}{\partial x_k}
$$

Hay un factor $a$ por cada uno de los $n$ índices y uno más por $j$. Es la ley
de un tensor de clase $n+1$.

{{< /details >}}

## Problema 41

**Divergencia de un tensor.** Si $T_{ijk\cdots}$ es un tensor de clase $n$,
demuestre que $\sum_j\partial T_{ijk\cdots}/\partial x_j$ es un tensor de clase
$n-1$ (coordenadas cartesianas).

{{< details "Solución" >}}

Por el problema 40,

$$
\sum_j\frac{\partial T'_{ijk\cdots}}{\partial x'_j} = \sum_j\sum_{l,m,r,\cdots,s}a_{il}\,a_{jm}\,a_{kr}\cdots a_{js}\frac{\partial T_{lmr\cdots}}{\partial x_s}
$$

La matriz de rotación es ortogonal: $\sum_ja_{jm}a_{js} = \delta_{ms}$. Queda

$$
\sum_j\frac{\partial T'_{ijk\cdots}}{\partial x'_j} = \sum_{l,r,\cdots}a_{il}\,a_{kr}\cdots\left(\sum_m\frac{\partial T_{lmr\cdots}}{\partial x_m}\right)
$$

El índice $j$ ya no aparece y quedan $n-1$ factores $a$: es un tensor de clase
$n-1$.

{{< /details >}}

## Problema 42

**Ecuaciones hidromagnéticas.** Las ecuaciones hidromagnéticas linealizadas son:

$$
\begin{aligned}
\nabla\times\vec{E} &= -\frac{\partial\vec{H}}{\partial t}, & \nabla\times\vec{H} &= 4\pi\vec{J}, \\
\nabla\cdot\vec{H} &= 0, & \vec{E} &= -\vec{u}\times\vec{H}_0, \\
\frac{\partial p}{\partial t} &= a^2\rho_0\nabla\cdot\vec{u}, & \rho_0\frac{\partial\vec{u}}{\partial t} &= -\nabla p + \vec{J}\times\vec{H}_0
\end{aligned}
$$

Evalúe

- (a) $\dfrac{\partial}{\partial t}\nabla\cdot\vec{E}$
- (b) $\dfrac{\partial}{\partial t}(\vec{J}\cdot\vec{H}_0)$

de donde $a$, $\rho_0$ y $p$ son escalares y $\vec{H}_0$ es un vector constante.

{{< details "Solución" >}}

(a) Es el [problema 3 del examen final](../examen-final-2022-i/#problema-3):

$$
\frac{\partial}{\partial t}(\nabla\cdot\vec{E}) = -\frac{1}{\rho_0}(\vec{H}_0\cdot\nabla)(\vec{H}_0\cdot\vec{J})
$$

(b) De las dos primeras ecuaciones,

$$
4\pi\frac{\partial\vec{J}}{\partial t} = \nabla\times\frac{\partial\vec{H}}{\partial t}, \qquad \frac{\partial\vec{H}}{\partial t} = \nabla\times(\vec{u}\times\vec{H}_0) = (\vec{H}_0\cdot\nabla)\vec{u} - \vec{H}_0(\nabla\cdot\vec{u})
$$

El rotacional del último término es $\nabla(\nabla\cdot\vec{u})\times\vec{H}_0$,
perpendicular a $\vec{H}_0$, y no aporta al producto escalar:

$$
\frac{\partial}{\partial t}(\vec{J}\cdot\vec{H}_0) = \frac{1}{4\pi}(\vec{H}_0\cdot\nabla)\left[\vec{H}_0\cdot(\nabla\times\vec{u})\right] = -\frac{1}{4\pi}(\vec{H}_0\cdot\nabla)(\nabla\cdot\vec{E})
$$

{{< /details >}}

## Problema 43

**Ecuación para la presión.** Utilizando el enunciado del problema (42).
Demuestre que:

$$
\left[\frac{\partial^4}{\partial t^4} - (A^2-a^2)\nabla^2\frac{\partial^2}{\partial t^2} - a^2A^2\nabla^2\frac{\partial^2}{\partial y^2}\right]p = 0
$$

donde $A^2 = H_0^2/4\pi\rho_0$.

La solución está en el
[problema 4 del examen final](../examen-final-2022-i/#problema-4).

## Problema 44

**Ecuación de la vorticidad.** Sea la ecuación:

$$
\frac{\partial w_i}{\partial t} = \sum_{jk}g\,\alpha\,\varepsilon_{ijk}\frac{\partial\theta}{\partial x_j}\lambda_k + \nu\nabla^2w_i
$$

donde $g$, $\alpha$, $\nu$, $\lambda_k$ son constantes. Calcule
$\nabla\times\dfrac{\partial\vec{w}}{\partial t}$. Sea $\vec{w} =
\nabla\times\vec{u}$ donde $\vec{u}$ es solenoidal. Calcule
$\dfrac{\partial}{\partial t}\nabla^2u_i$.

{{< details "Solución" >}}

En forma vectorial,

$$
\frac{\partial\vec{w}}{\partial t} = g\alpha\,\nabla\theta\times\vec{\lambda} + \nu\nabla^2\vec{w}
$$

Como $\vec{\lambda}$ es constante,
$\nabla\times(\nabla\theta\times\vec{\lambda}) =
(\vec{\lambda}\cdot\nabla)\nabla\theta - \vec{\lambda}\nabla^2\theta$. Entonces

$$
\nabla\times\frac{\partial\vec{w}}{\partial t} = g\alpha\left[(\vec{\lambda}\cdot\nabla)\nabla\theta - \vec{\lambda}\nabla^2\theta\right] + \nu\nabla^2(\nabla\times\vec{w})
$$

Si $\vec{w} = \nabla\times\vec{u}$ y $\nabla\cdot\vec{u} = 0$, entonces
$\nabla\times\vec{w} = -\nabla^2\vec{u}$. Al reemplazar y cambiar el signo,

$$
\frac{\partial}{\partial t}\nabla^2u_i = g\alpha\left[\lambda_i\nabla^2\theta - \sum_j\lambda_j\frac{\partial^2\theta}{\partial x_j\,\partial x_i}\right] + \nu\nabla^4u_i
$$

{{< /details >}}

## Problema 45

**Tensor dual.** El tensor dual $B^\ast$ del tensor cuatro dimensiones de
segundo orden $B$ se define

$$
B^\ast_{ij} = -\frac{1}{2!}\sum_{kl}\delta_{ijkl}B_{kl}
$$

Demuestre que $B^\ast$ se transforma como (a) un tensor de segundo orden bajo
las rotaciones. (b) un pseudotensor bajo las inversiones.

{{< details "Solución" >}}

El símbolo $\delta_{ijkl}$ es el totalmente antisimétrico, con $\delta_{1234} =
1$, y tiene los mismos valores en todos los sistemas. Para una matriz ortogonal
$a$, la definición del determinante da

$$
\sum_{mnrs}a_{im}\,a_{jn}\,a_{kr}\,a_{ls}\,\delta_{mnrs} = \det(a)\,\delta_{ijkl}
$$

Se multiplica por $a_{kp}a_{lq}$, se suma en $k, l$ y se usa la ortogonalidad:

$$
\det(a)\sum_{kl}\delta_{ijkl}\,a_{kp}\,a_{lq} = \sum_{mn}a_{im}\,a_{jn}\,\delta_{mnpq}
$$

En el nuevo sistema $B'_{kl} = \sum_{pq}a_{kp}a_{lq}B_{pq}$. Como $\det(a) =
\pm1$,

$$
B'^\ast_{ij} = -\frac{1}{2}\sum_{kl}\delta_{ijkl}B'_{kl} = \det(a)\sum_{mn}a_{im}\,a_{jn}\,B^\ast_{mn}
$$

(a) En una rotación $\det(a) = 1$ y $B^\ast$ cambia como un tensor de segundo
orden.

(b) En una inversión de los tres ejes espaciales, o de un número impar de ejes,
$\det(a) = -1$. Aparece un signo menos adicional: $B^\ast$ es un pseudotensor.

{{< /details >}}
