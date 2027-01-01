---
title: "Física Matemática III: problemas de funciones de Green (Toribio)"
layout: "exam"
exam: "Problemas de funciones de Green (Toribio)"
semester: "2022-I"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/1JRPPRdLjcsbddxjyU1odSuZl3B6Nsc_C/view"
date: 2027-01-01
draft: false
math: true
---

La lista de funciones de Green del 26 de junio del 2022: de los problemas de
valores en la frontera al formalismo de operadores en notación de Dirac.

## Problema 1

Resolver $y''+y=1$, $y(0)=5$, $y(1)=-10$.

{{< details "Solución" >}}

La solución general combina la homogénea con la particular constante $y_p=1$:

$$
y=A\cos x+B\,\mathrm{sen}\,x+1
$$

Las condiciones fijan $A=4$ de $y(0)=5$, y $y(1)=-10$ da $B=(-11-4\cos
1)/\mathrm{sen}\,1$. La solución queda

$$
y=4\cos x+\frac{-11-4\cos 1}{\mathrm{sen}\,1}\,\mathrm{sen}\,x+1
$$

el ejercicio de calentamiento que las funciones de Green van a convertir en
consecuencia: una vez construida la función del operador, la solución para
cualquier fuente y cualquier condición sale por una sola integral.

{{< /details >}}

## Problema 2

Encontrar una solución del problema de valores en la frontera dado:

$$
\begin{aligned}
y''+y=&1, \qquad y(0)=0,\,y(1)=0\\
y''-2y'+2y=&e^x, \qquad y(0)=0,\,y(1)=0\\
x^2y''+xy'=&1, \qquad y(e^{-1})=0,\,y(1)=0
\end{aligned}
$$

{{< details "Solución" >}}

Los tres son aplicación directa del método de variación de parámetros con las
condiciones absorbidas en las constantes. El primero: la particular $y_p=1$ y el
ajuste de la homogénea con extremos nulos dan $y=1-\cos
x-\mathrm{sen}\,x\,(1-\cos 1)/\mathrm{sen}\,1$ —que se reescribe con identidades
en la forma compacta de tangentes de medio ángulo. El segundo: la homogénea es
oscilatoria amortiguada, $e^x(A\cos x+B\,\mathrm{sen}\,x)$, y la particular
$e^x/2$ por resonancia parcial de la fuente con la amortiguación. El tercero es
la ecuación equidimensional: el cambio $x=e^t$ la convierte en coeficientes
constantes, $\ddot y=1$, cuya solución $y=(\ln x)^2/2+c_1\ln x+c_0$ se ajusta
con las condiciones en los extremos del intervalo logarítmico.

{{< /details >}}

## Problema 3

Encuentre una solución del PVF $y''=f(x)$, $y(0)=0$, $y(1)=0$, cuando $f(x)=1$.

{{< details "Solución" >}}

Integrando dos veces $y=x^2/2+Ax+B$ y las condiciones de frontera dan $B=0$ y
$A=-1/2$:

$$
y=\frac{x^2-x}{2}
$$

La parábola negativa en el intervalo es la respuesta del operador más simple de
la física matemática —y el resultado expresa la función de Green misma:
$y=\int_0^1G(x,x')f(x')dx'$ con $G(x,x')=x_<(x_>-1)$, el triángulo de dos ramas
lineales que es la primera función de Green de toda la teoría.

{{< /details >}}

## Problema 4

Usando funciones de Green resuelva, en $0<x<1$:

$$
\begin{aligned}
u''-u=&-f(x), \qquad u(0)=0,\,u(1)=0\\
u''-u=&-f(x), \qquad u'(0)=0,\,u'(1)=0\\
u''-u=&e^x, \qquad u(0)=0,\,u'(1)=0
\end{aligned}
$$

{{< details "Solución" >}}

El operador $\partial^2-1$ tiene las homogéneas hiperbólicas, y la función de
Green se construye por ramas: solución homogénea que cumple la condición del
extremo izquierdo a la izquierda del punto fuente, la del derecho a la derecha,
continuidad en $x=x'$ y salto unitario de la derivada. Para las condiciones de
Dirichlet el resultado es la combinación de senos hiperbólicos

$$
G(x,x')=\frac{\mathrm{senh}\,x_<\,\mathrm{senh}\,(1-x_>)}{\mathrm{senh}\,1}
$$

y la solución para cualquier fuente es su convolución con $f$. Las condiciones
de Neumann reemplazan los senos por cosenos hiperbólicos en la rama respectiva,
y el tercer caso mezcla una condición de cada tipo —los tres ejercicios recorren
exactamente la mecánica de la construcción: rama, rama, continuidad, salto.

{{< /details >}}

## Problema 5

A partir de la ecuación básica

$$
(z+\nabla_{\vec r}^2)G(\vec r,\vec r';z)=\delta(\vec r-\vec r')
$$

desarrolle dicha ecuación para el caso unidimensional. Analice su resultado.

{{< details "Solución" >}}

En una dimensión la ecuación es $(z+d^2/dx^2)G=\delta(x-x')$, y lejos del punto
fuente la solución son exponenciales $e^{\pm i\sqrt{z}\,x}$. La construcción por
ramas con la condición de radiación —solo ondas salientes hacia el infinito— y
el salto unitario de la derivada en la fuente da

$$
G(x,x';z)=\frac{e^{i\sqrt{z}\,|x-x'|}}{2i\sqrt{z}}
$$

El análisis es el contenido físico: la singularidad en $z=0$ es el umbral del
espectro continuo, el corte del plano complejo corre a lo largo del eje real
positivo y la elección de la rama de la raíz fija si la solución es onda
saliente, entrante o estacionaria —en una fórmula está toda la estructura
analítica de la teoría de dispersión.

{{< /details >}}

## Problema 6

Haciendo uso de la notación de Dirac, demuestre que $G(\vec r,\vec
r';z)=\langle\vec r|G(z)|\vec r'\rangle$.

{{< details "Solución" >}}

Es la traducción directa del formalismo de operadores al lenguaje de
coordenadas. El operador resolvente se define por $(z-L)G(z)=1$ como identidad
operatoria. Insertando las relaciones de completez de las posiciones a ambos
lados y tomando el elemento de matriz entre $\langle\vec r|$ y $|\vec
r'\rangle$:

$$
\langle\vec r|(z-L)G(z)|\vec r'\rangle=\langle\vec r|\vec r'\rangle=\delta(\vec r-\vec r')
$$

y como $\langle\vec r|L$ actúa como el operador diferencial en la representación
de coordenadas, la ecuación operatoria se convierte en la ecuación diferencial
de la función de Green —las dos escrituras son la misma física en los dos
lenguajes.

{{< /details >}}

## Problema 7

Demuestre $G^{\ast}(\vec r,\vec r';z)=G(\vec r',\vec r;z^{\ast})$ y $G^-(\vec
r,\vec r';\lambda)=[G^+(\vec r',\vec r;\lambda)]^{\ast}$.

{{< details "Solución" >}}

La primera identidad es la hermiticidad del operador leída en la resolvente:
como $L$ es autoadjunto, $G^\dagger(z)=G(z^{\ast})$, y el elemento de matriz del
operador adjunto intercambia los argumentos con la conjugación. La segunda es su
lectura en el eje real: las funciones retardada y avanzada —los límites por
encima y por debajo del corte— son complejas conjugadas con los argumentos
intercambiados, propiedad que en la física de la dispersión garantiza la
realidad de la respuesta causal.

{{< /details >}}

## Problema 8

Demuestre que

$$
\frac{dG(\vec r,\vec r;\lambda)}{d\lambda}=-\langle\vec r|(\lambda-L)^{-2}|\vec r\rangle
$$

{{< details "Solución" >}}

La derivada de la resolvente es algebra de operadores pura: de
$G(\lambda)=(\lambda-L)^{-1}$, la regla para derivar un inverso da
$dG/d\lambda=-(\lambda-L)^{-1}\cdot1\cdot(\lambda-L)^{-1}=-G^2$, porque la
derivada de $(\lambda-L)$ respecto a $\lambda$ es la identidad. El elemento
diagonal en coordenadas es entonces el elemento de matriz de $-G^2$:

$$
\frac{dG(\vec r,\vec r;\lambda)}{d\lambda}=-\langle\vec r|(\lambda-L)^{-2}|\vec r\rangle
$$

La identidad no es un formalismo vacío: la traza de $G^2$ es la derivada de la
suma sobre estados, y su parte imaginaria reproduce la densidad de estados
derivada —el camino exacto por el que las funciones de Green calculan espectros.

{{< /details >}}

## Problema 9

Exprese la discontinuidad de la función de Green $\tilde G(\lambda)$ en la
representación de coordenadas $\vec r,\vec r'$.

{{< details "Solución" >}}

La discontinuidad a través del corte es la diferencia entre los límites por
arriba y por abajo del espectro:

$$
\tilde G(\lambda)=G^+(\vec r,\vec r';\lambda)-G^-(\vec r,\vec r';\lambda)
$$

y por las identidades del problema anterior equivale a $2i$ veces la parte
imaginaria de la retardada. Su contenido espectral es la delta de Dirac del
resolvente —la discontinuidad proyecta exactamente sobre los autoestados de
energía $\lambda$, que es por qué la densidad local de estados es $\rho(\vec
r,\lambda)=-\frac1\pi\,\mathrm{Im}\,G^+(\vec r,\vec r;\lambda)$: la
discontinuidad no es una patología matemática sino el espectro mismo.

{{< /details >}}

## Problema 10

Si $\varrho$ es la diferencia $\vec r-\vec r'$ y $\theta$ es el ángulo entre
$\vec k$ y $\vec\varrho$, evalúe la función de Green

$$
G(\vec r,\vec r';z)=\frac{1}{4\pi^2}\int_0^\infty\frac{k^2dk}{z-k^2}\int_0^\pi d\theta\,\mathrm{sen}\theta\;e^{ik\varrho\cos\theta}
$$

{{< details "Solución" >}}

La integral angular es inmediata: sustituyendo $u=\cos\theta$ queda
$\int_{-1}^1e^{ik\varrho u}du=2\,\mathrm{sen}(k\varrho)/(k\varrho)$, y la
función colapsa a una integral unidimensional de sinuses:

$$
G=\frac{1}{2\pi^2\varrho}\int_0^\infty\frac{k\,\mathrm{sen}(k\varrho)\,dk}{z-k^2}
$$

Esta se evalúa por contorno —el integrando extendido par a la recta real
completa, el seno escrito en exponenciales y el residuo en el polo $k=\sqrt z$
desplazado por la prescripción $+i0$— y el resultado es la función de Green del
espacio libre tridimensional:

$$
G(\vec r,\vec r';z)=-\frac{e^{i\sqrt z\,|\vec r-\vec r'|}}{4\pi|\vec r-\vec r'|}
$$

la onda esférica saliente de la ecuación de Helmholtz —la construcción que hace
del problema la pieza central del curso entero.

{{< /details >}}

## Problema 11

Encuentre la función de Green del problema

$$
\frac{d}{dx}\left[e^{-kx}y'(x)\right]=f(x), \qquad 0<k<1, \qquad 0\leq x
$$

con las condiciones $y(0)=0$, $y(\infty)=\text{finito}$. Halle $y(x)$ si
$f(x)=e^{-x}$.

{{< details "Solución" >}}

El operador es autoadjunto con el peso exponencial. Las homogéneas salen de
integrar $e^{-kx}y'=\text{const}$: la constante y $e^{kx}/k$. La rama izquierda
debe anularse en el origen —la combinación $e^{kx}-1$— y la rama derecha debe
quedar finita en el infinito, lo que fuerza la constante. La continuidad en la
fuente y el salto de la derivada fijan la amplitud, y la función de Green
resulta

$$
G(x,x')=\frac{e^{kx_<}-1}{k}
$$

independiente de $x_>$ en la rama constante, como debe ser para un extremo en el
infinito. Con la fuente $f(x)=e^{-x}$ la convolución se integra en exponenciales
elementales y la solución combina los términos $e^{-x}$, $e^{-(1-k)x}$ y la
parte homogénea que las condiciones imponen — el ejercicio cierra el arco del
método en el caso con peso.

{{< /details >}}

## Problema 12

Demuestre que la función de Green independiente del tiempo de un sistema
perturbado en la representación de coordenada es

$$
G(\vec r,\vec r';z)=G_0(\vec r,\vec r';z)+\int d\vec r_1 d\vec r_2\;G_0(\vec r,\vec r_1;z)\,H_1(\vec r_1,\vec r_2)\,G(\vec r_2,\vec r';z)
$$

{{< details "Solución" >}}

Es la ecuación de Dyson en coordenadas, y la demostración es algebra de
resolventes: con $H=H_0+H_1$, la identidad operatoria

$$
G=(z-H)^{-1}=(z-H_0)^{-1}+(z-H_0)^{-1}H_1(z-H)^{-1}=G_0+G_0H_1G
$$

se verifica multiplicando por $(z-H)$ a la derecha —ambos lados dan la
identidad. Insertando completez de posiciones en cada producto de operadores
aparecen las integrales espaciales impresas. La física es la serie de
dispersiones múltiples: la partícula viaja libre, o viaja libre, interactúa una
vez y vuelve a viajar —y la ecuación integral suma exactamente la teoría de
perturbaciones completa.

{{< /details >}}

## Problema 13

Hallar la función de Green para la ecuación de Poisson

$$
\nabla^2\phi=-\frac{\rho(\vec r)}{\varepsilon}
$$

¿Cuál es la interpretación física de $G(\vec r,\vec r')$ en este caso?

{{< details "Solución" >}}

Es el límite $z\to0$ del caso de Helmholtz del problema 10 —y directamente el
potencial de la carga puntual:

$$
G(\vec r,\vec r')=\frac{1}{4\pi|\vec r-\vec r'|}
$$

solución de $\nabla^2G=-\delta(\vec r-\vec r')$, con lo que el potencial de
cualquier distribución es su convolución $\phi=\int G\,\rho/\varepsilon\,d\vec
r'$. La interpretación física es la más limpia de toda la teoría: la función de
Green **es** el potencial en $\vec r$ de una carga puntual unitaria colocada en
$\vec r'$ —la respuesta del sistema a una fuente puntual, y la superposición
sobre todas las fuentes es la solución general. Aquí nació el método en el siglo
XIX y de aquí se exportó a toda la física.

{{< /details >}}
