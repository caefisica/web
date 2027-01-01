---
title: "Física Estadística: lista de ejercicios 1, 2015-II (Vento)"
layout: "exam"
exam: "Lista de ejercicios 1 (Vento)"
semester: "2015-II"
author: "jaime-francisco-vento-flores"
original: "https://drive.google.com/file/d/1_o_exrvxUEvbvw8bJqBnT_ouHqb_X-WU/view"
date: 2027-01-01
draft: false
math: true
---

La termodinámica de los fluidos simples como teoría de las derivadas parciales.
Fecha de entrega de las soluciones: 2 de septiembre del 2015.

## Problema 1

El potencial químico de un fluido simple, con un tipo de componente, es dado por
la expresión

$$
\mu=\phi_0(T)+k_BT\ln\frac{p}{p_0(T)}
$$

donde $T$ es la temperatura, $p$ es la presión, $k_B$ es la constante de
Boltzmann y las funciones $\phi_0(T)$ y $p_0(T)$ son funciones bien comportadas.
Demuestre que el sistema obedece la ley de Boyle $pV=Nk_BT$. Obtenga una
expresión para el calor específico a presión constante $c_p$. ¿Cuáles son las
expresiones de la compresibilidad isotérmica, del calor específico a volumen
constante y del coeficiente de dilatación ($\alpha$)? Obtenga una forma para la
energía libre de Helmholtz por partícula, $f=f(T,v)$, $(f=F/N)$.

{{< details "Solución" >}}

La clave es que para una sustancia pura el potencial químico es la energía libre
de Gibbs por partícula, $\mu=g=G/N$, y su diferencial es $d\mu=-s\,dT+v\,dp$ por
partícula. La derivada respecto a la presión da el volumen:

$$
v=\left(\frac{\partial\mu}{\partial p}\right)_T=k_BT\,\frac{1}{p}
\quad\Rightarrow\quad pV=Nk_BT
$$

la ley de Boyle deducida de la forma del potencial, no postulada. De ahí los
coeficientes de respuesta se leen directo: la compresibilidad isotérmica
$\kappa_T=-\frac1V(\partial V/\partial p)_T=1/p$ —la del gas ideal exactamente—,
el coeficiente de dilatación $\alpha=\frac1V(\partial V/\partial T)_p=1/T$, y
los calores específicos difieren por la identidad general
$c_p-c_V=Tv\alpha^2/\kappa_T$, que aquí se reduce a la constante $k_B$ por
partícula. La energía libre de Helmholtz se obtiene por la transformada
$f=\mu-pv=\mu-k_BT$:

$$
f(T,v)=\phi_0(T)-k_BT+k_BT\ln\frac{k_BT}{vp_0(T)}
$$

donde la presión se eliminó con la propia ecuación de estado. La estructura es
la lección: una sola función escalar bien comportada contiene el fluido entero
—ley de estado, respuestas y potenciales son sus derivadas.

{{< /details >}}

## Problema 2

Para un fluido puro, demuestre que

$$
\left(\frac{\partial c_V}{\partial v}\right)_T=T\left(\frac{\partial^2 p}{\partial T^2}\right)_v
$$

Utilice este resultado para demostrar que el calor específico de un gas ideal es
independiente del volumen. Demuestre también que

$$
\left(\frac{\partial\alpha}{\partial p}\right)_{T,N}=-\left(\frac{\partial\kappa_T}{\partial T}\right)_{p,N}
$$

{{< details "Solución" >}}

La primera identidad es una relación de Maxwell aplicada dos veces. De
$dF=-S\,dT-p\,dV$ sale $(\partial S/\partial V)_T=(\partial p/\partial T)_V$. El
calor específico es $c_V=T(\partial s/\partial T)_v$, y derivando respecto al
volumen e intercambiando el orden de las derivadas mixtas:

$$
\left(\frac{\partial c_V}{\partial v}\right)_T
=T\frac{\partial}{\partial T}\left(\frac{\partial s}{\partial v}\right)_T
=T\left(\frac{\partial^2 p}{\partial T^2}\right)_v
$$

Para el gas ideal $p=k_BT/v$ es lineal en la temperatura, así que la segunda
derivada se anula: $c_V$ no puede depender del volumen —resultado que
históricamente separó la termodinámica de las hipótesis sobre el calórico.

La segunda identidad es igualdad de derivadas mixtas del volumen: tanto $\alpha$
como $\kappa_T$ son derivadas cruzadas de $V(T,p)$, y diferenciar una respecto a
la presión y la otra respecto a la temperatura cae en la misma derivada segunda
mixta —con el signo del menos que las definiciones mismas imponen, porque la
compresibilidad se define con signo negativo.

{{< /details >}}

## Problema 3

Obtenga una expresión para la energía libre de Helmholtz por partícula,
$a=a(T,v)$ ($a=A/N$), para un sistema puro que obedece las ecuaciones de estado

$$
u=\frac32\,pv \qquad y \qquad p=\Theta vT^4
$$

donde $\Theta$ es una constante.

{{< details "Solución" >}}

Primero la verificación de consistencia que estas ecuaciones merecen: la
identidad termodinámica $(\partial u/\partial v)_T=T(\partial p/\partial T)_v-p$
da $4\Theta vT^4-\Theta vT^4=3\Theta vT^4$, exactamente la derivada de
$u=\frac32\Theta v^2T^4$ —las dos ecuaciones de estado se pertenecen.

La energía libre se construye integrando $(\partial a/\partial v)_T=-p$:

$$
a=-\int\Theta vT^4\,dv=-\frac12\Theta v^2T^4+\varphi(T)
$$

y la función de integración queda fijada por la energía. Con la entropía
$s=-(\partial a/\partial T)_v=2\Theta v^2T^3-\varphi'(T)$, la combinación
$u=a+Ts$ reproduce la energía impresa solo si $\varphi-T\varphi'=0$, cuya
solución es $\varphi$ lineal en $T$ —el término que solo reacomoda el cero de la
entropía. La respuesta del ejercicio es entonces

$$
a(T,v)=-\frac12\Theta v^2T^4
$$

salvo ese término lineal libre. El resultado cuenta el sistema entero: la
energía libre es negativa y cuadrática en el volumen específico porque la
presión crece con $v$ —un fluido formal cuya utilidad es exactamente el
entrenamiento de la construcción potencial-por-potencial.

{{< /details >}}

## Problema 4

Obtenga una expresión para la energía libre de Gibbs por partícula, $g=g(T,p)$
($g=G/N$), para un sistema puro caracterizado por la ecuación

$$
\left(\frac{S}{N}-s_0\right)^4=A\,\frac{VU^2}{N^3}
$$

donde $s_0$ y $A$ son constantes.

{{< details "Solución" >}}

Es un ejercicio de travesía por los potenciales: la ecuación da la entropía en
sus variables naturales y de ahí se invierte a la energía, se leen las
ecuaciones de estado y se transforma de Legendre dos veces. Despejando la
energía con $s\equiv S/N$:

$$
U^2=\frac{N^3(s-s_0)^4}{AV}
\quad\Rightarrow\quad
U=N^{3/2}V^{-1/2}A^{-1/2}(s-s_0)^2
$$

La temperatura sale de $1/T=\partial S/\partial U$ por partícula y la presión de
la otra derivada; la transformada a Gibbs $g=u-Ts+pv$ elimina volumen y entropía
a favor de presión y temperatura. El ejercicio no tiene atajo conceptual: es el
entrenamiento exacto de la mecánica estadística termodinámica —cada potencial
vive en sus variables naturales y moverse entre ellos es el oficio entero.

{{< /details >}}

## Problema 5

Considere una tira elástica de longitud $L$ sometida a una tensión $f$. En un
proceso cuasi-estático podemos escribir

$$
dU=T\,dS+f\,dL+\mu\,dN
$$

Suponga ahora que la tensión sea aumentada rápidamente, de $f$ a $f+\Delta f$,
manteniendo la temperatura $T$ constante. Calcule una expresión para la
variación de la entropía después del restablecimiento del equilibrio. ¿Cuál es
la variación de la entropía por mol para una tira elástica que obedece la
ecuación de estado $L/N=cf/T$, donde $c$ es una constante?

{{< details "Solución" >}}

El trabajo irreversible vive en el salto: al aumentar la tensión bruscamente la
tira se alarga sin tiempo de acomodarse, y al restablecerse el equilibrio la
energía interna devuelta como calor fija la entropía. La variación se calcula
por la relación de Maxwell de la tira: de $dU=T\,dS+f\,dL$ con la energía libre
$G=U-TS-fL$ sale

$$
\left(\frac{\partial S}{\partial f}\right)_{T,N}=\left(\frac{\partial L}{\partial T}\right)_{f,N}
$$

la respuesta entrópica al estiramiento es la respuesta térmica de la longitud.
Con la ecuación de estado $L/N=cf/T$ la longitud decrece al calentar —la
propiedad del caucho— y $(\partial L/\partial T)_f=-cfN/T^2$, así que

$$
\Delta S=\int_f^{f+\Delta f}\left(-\frac{cf'N}{T^2}\right)df'=-\frac{N}{T^2}\left(f\Delta f+\frac{(\Delta f)^2}{2}\right)c
$$

Por mol la entropía decrece en $c\,f\Delta f/T^2$ al orden más bajo — negativa,
porque estirar el elástico alinea las cadenas y ordena la tira, mientras el
calor cedido al baño cierra la cuenta irreversible del proceso rápido: el
experimento de la banda de caucho en la forma exacta de la termodinámica.

{{< /details >}}
