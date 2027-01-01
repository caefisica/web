---
title: "Información cuántica"
description:
  "El qubit y la esfera de Bloch, las compuertas unitarias, el entrelazamiento,
  la desigualdad de Bell, el teorema de no clonación y la teleportación."
lead:
  "El qubit y la esfera de Bloch, las compuertas unitarias, el entrelazamiento,
  la desigualdad de Bell, el teorema de no clonación y la teleportación."
date: 2026-12-31T17:40:00-05:00
draft: false
weight: 100
types: ["física"]
---

La información cuántica estudia lo que cambia cuando la unidad de información no
es un bit clásico sino un estado de un sistema de dos niveles. La diferencia no
es solo que el sistema pueda estar «en cero y uno a la vez»: es que la fase
relativa de esa superposición interfiere, y que dos sistemas pueden compartir
correlaciones que no se factorizan en propiedades locales.

## El qubit y la esfera de Bloch

Un qubit es un vector unitario de un espacio de Hilbert complejo de dimensión
dos. En la base computacional $\{|0\rangle,|1\rangle\}$,

$$
|\psi\rangle=\alpha|0\rangle+\beta|1\rangle,
\qquad
|\alpha|^2+|\beta|^2=1. \tag{1}
$$

Salvo una fase global que no tiene consecuencias físicas, puede escribirse

$$
|\psi\rangle=\cos\frac\theta2\,|0\rangle
+e^{i\varphi}\operatorname{sen}\frac\theta2\,|1\rangle. \tag{2}
$$

Los ángulos $\theta$ y $\varphi$ son las coordenadas de un punto de la esfera de
Bloch. Los polos son $|0\rangle$ y $|1\rangle$; el ecuador contiene las
superposiciones con igual probabilidad y distinta fase. En la matriz densidad
del capítulo de
[ensembles]({{< relref "/apuntes/cuántica/7-ensembles-y-matriz-densidad" >}}),

$$
\hat\rho=|\psi\rangle\langle\psi|
=\frac12\left(\mathbb1+\vec P\cdot\vec\sigma\right), \tag{3}
$$

el vector $\vec P$ tiene módulo uno y apunta a ese mismo punto. Un punto
interior representa un qubit mezclado o la descripción local de un qubit
entrelazado.

## Compuertas y medición

Una compuerta cuántica es un operador unitario: preserva la norma y las
amplitudes relativas. Las rotaciones de un qubit tienen la forma

$$
\hat R_{\vec n}(\alpha)=\exp\left(-\frac{i\alpha}{2}\hat{\vec n}\cdot\vec\sigma\right)
=\cos\frac\alpha2\,\mathbb1-i\operatorname{sen}\frac\alpha2\,(\hat{\vec n}\cdot\vec\sigma), \tag{4}
$$

y rotan el vector de Bloch un ángulo $\alpha$ alrededor de $\hat{\vec n}$. Las
matrices de Pauli son compuertas de inversión o de fase. La compuerta de
Hadamard,

$$
H=\frac1{\sqrt2}\begin{pmatrix}1&1\\1&-1\end{pmatrix}, \tag{5}
$$

intercambia las bases de $z$ y de $x$: convierte $|0\rangle$ en
$(|0\rangle+|1\rangle)/\sqrt2$ y $|1\rangle$ en $(|0\rangle-|1\rangle)/\sqrt2$.

Para dos qubits, la compuerta CNOT cambia el segundo bit solo cuando el primero
está en $|1\rangle$:

$$
|a,b\rangle\longrightarrow|a,b\oplus a\rangle. \tag{6}
$$

Es lineal, así que actúa sobre toda la superposición a la vez. Aplicada a
$(|0\rangle+|1\rangle)|0\rangle/\sqrt2$ produce un estado entrelazado, no una
copia de un bit clásico.

Un algoritmo cuántico es una sucesión de estas transformaciones seguida de una
medición. La ventaja no viene de «probar todas las respuestas» y leerlas
directamente: una medición solo devuelve un resultado. El diseño del algoritmo
consiste en hacer interferir las amplitudes para aumentar la probabilidad de la
respuesta útil.

## Entrelazamiento

Un estado puro de dos sistemas es separable si puede escribirse como producto,

$$
|\psi\rangle_{AB}=|\psi\rangle_A\otimes|\psi\rangle_B. \tag{7}
$$

Si no existe esa factorización, el estado está entrelazado. Los cuatro estados
de Bell son una base ortonormal del espacio de dos qubits:

$$
|\Phi^\pm\rangle=\frac{|00\rangle\pm|11\rangle}{\sqrt2},
\qquad
|\Psi^\pm\rangle=\frac{|01\rangle\pm|10\rangle}{\sqrt2}. \tag{8}
$$

En $|\Phi^+\rangle$ ninguno de los dos qubits tiene un estado puro propio. La
traza parcial sobre el segundo da

$$
\hat\rho_A=\operatorname{Tr}_B|\Phi^+\rangle\langle\Phi^+|
=\frac12\mathbb1. \tag{9}
$$

El par completo es puro, pero cada qubit local parece máximamente mezclado. Toda
la información está en las correlaciones: medir ambos en la base $z$ produce
resultados iguales, aunque cada resultado local sea aleatorio.

## La desigualdad de Bell

Las correlaciones de Bell no pueden reproducirse asignando de antemano un
resultado definitivo a cada medición local. Para observables de resultado
$\pm1$, define la combinación de correlaciones

$$
S=E(\vec a,\vec b)+E(\vec a,\vec b')
+E(\vec a',\vec b)-E(\vec a',\vec b'). \tag{10}
$$

En un modelo local de variables ocultas, cada partícula lleva instrucciones que
fijan los cuatro resultados posibles. Entonces

$$
|S|\le2. \tag{11}
$$

Para el estado singlete $|\Psi^-\rangle$, la correlación de medir espines en las
direcciones $\vec a$ y $\vec b$ es

$$
E(\vec a,\vec b)=-\vec a\cdot\vec b. \tag{12}
$$

Con las direcciones coplanares $\vec a$ en $0$, $\vec a'$ en $\pi/2$, $\vec b$
en $\pi/4$ y $\vec b'$ en $-\pi/4$, la mecánica cuántica alcanza

$$
|S|=2\sqrt2. \tag{13}
$$

La violación experimental de la cota clásica descarta una clase completa de
explicaciones locales, no solo una teoría concreta. No permite enviar
información instantáneamente: cada lado sigue viendo resultados aleatorios y la
correlación aparece solo cuando se comparan los datos por un canal clásico.

## No se puede copiar un estado desconocido

La linealidad impide construir una máquina unitaria que copie cualquier estado
cuántico desconocido. Si una transformación copiara dos estados base,

$$
\hat U(|0\rangle\otimes|e\rangle)=|0\rangle\otimes|0\rangle,
\qquad
\hat U(|1\rangle\otimes|e\rangle)=|1\rangle\otimes|1\rangle, \tag{14}
$$

su acción sobre una superposición sería

$$
\hat U[(\alpha|0\rangle+\beta|1\rangle)\otimes|e\rangle]
=\alpha|00\rangle+\beta|11\rangle, \tag{15}
$$

que no es el producto $(\alpha|0\rangle+\beta|1\rangle)^{\otimes2}$ pedido por
una copia. Este **teorema de no clonación** no prohíbe preparar muchos sistemas
en el mismo estado conocido; prohíbe copiar un ejemplar cuyo estado no se conoce
sin perturbarlo. Es una razón física de la seguridad de la distribución cuántica
de claves: medir para copiar introduce errores detectables.

## Teleportación

La teleportación transfiere el estado desconocido de un qubit sin copiarlo ni
mover la partícula original. Alice comparte un par entrelazado en
$|\Phi^+\rangle_{BC}$ con Bob y recibe el qubit $A$ en

$$
|\psi\rangle_A=\alpha|0\rangle+\beta|1\rangle. \tag{16}
$$

El estado de los tres qubits se reordena en la base de Bell de los dos qubits de
Alice:

$$
\begin{aligned}
|\psi\rangle_A|\Phi^+\rangle_{BC}=\frac12\big(&
|\Phi^+\rangle_{AB}(\alpha|0\rangle+\beta|1\rangle)_C\\
&+|\Phi^-\rangle_{AB}(\alpha|0\rangle-\beta|1\rangle)_C\\
&+|\Psi^+\rangle_{AB}(\beta|0\rangle+\alpha|1\rangle)_C\\
&+|\Psi^-\rangle_{AB}(\alpha|1\rangle-\beta|0\rangle)_C\big).
\end{aligned} \tag{17}
$$

Alice mide sus dos qubits en la base de Bell. Bob recibe por un canal clásico
cuál de los cuatro resultados ocurrió y aplica, respectivamente,

$$
\mathbb1,\qquad Z,\qquad X,\qquad XZ, \tag{18}
$$

salvo una fase global en el último caso. Su qubit queda exactamente en
$|\psi\rangle$. La medición de Alice destruye el estado original, de modo que no
hay clonación. Y el qubit de Bob no contiene información útil antes de recibir
los dos bits clásicos, de modo que no hay señal más rápida que la luz.

## Qué distingue a un sistema útil

Un dispositivo de información cuántica necesita qubits bien definidos,
preparación y medición controladas, compuertas precisas y coherencia durante el
cálculo. El entrelazamiento es el recurso que ninguna simulación por bits
independientes reproduce. La decoherencia, en cambio, convierte las fases en
mezclas estadísticas y acerca la matriz densidad a una clásica. Por eso la
teoría del capítulo de ensembles no es un adorno: es el lenguaje en que se
describen ruido, mediciones incompletas y qubits abiertos.
