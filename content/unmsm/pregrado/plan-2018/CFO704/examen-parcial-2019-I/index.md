---
title: "Física Estadística: examen parcial 2019-I"
layout: "exam"
exam: "Examen parcial"
semester: "2019-I"
author: "robert-marino-espinoza-bernardo"
original: "https://drive.google.com/file/d/1x9eaWvB7as7agoraqxniiEQU9pU_TadN/view"
date: 2026-12-22
draft: false
math: true
---

Fecha: 23 de mayo de 2019. El examen tiene una parte teórica (problemas 1 y 2) y
una parte práctica (problemas 3 a 6). En la parte práctica, simplifique su
respuesta hasta donde sea posible y justifique cada paso que no sea evidente.

## Problema 1

Responda verdadero o falso luego de pensar cuidadosamente su respuesta:

1. Un estado termodinámico es aquel que permite determinar el cambio de las
   variables de estado.
2. Empleando el cuadrado de Maxwell se evidencia que la energía libre de Gibbs
   es función directa de la entropía y la presión del sistema.
3. La probabilidad se define como el cociente entre el número de veces que
   ocurre un evento y el número total de puntos muestrales disponibles.
4. La probabilidad a priori que ocurra un evento se determina conociendo todos
   los eventos elementales que pueden ocurrir en un determinado sistema.

{{< details "Solución" >}}

**1.** Falso. Un estado queda definido por los valores de las variables de
estado. Un cambio necesita dos estados, el inicial y el final.

**2.** Falso. Las variables naturales de Gibbs son la temperatura y la presión,
$G(T,p)$. La función de la entropía y la presión es la entalpía, $H(S,p)$.

**3.** Falso, leído al pie de la letra. El enunciado mezcla dos definiciones. La
clásica divide los puntos muestrales favorables entre el total de puntos
muestrales; la de frecuencia divide las veces que ocurre el evento entre el
número de ensayos. Sería verdadero si "número de veces que ocurre" significa
"puntos muestrales favorables".

**4.** Verdadero. La probabilidad a priori se calcula sin hacer el experimento,
a partir de los eventos elementales posibles.

{{< /details >}}

## Problema 2

Complete:

1. La energía libre de Helmholtz $F$ y la energía interna $E$ se relacionan a
   través de la relación ...
2. El cambio de la entalpía $dH$ se expresa en función de sus variables
   naturales como ...
3. La probabilidad de obtener 2 cuando lanzo un dado es ... Si se sabe que el
   resultado es par, la probabilidad de obtener 2 es ... Si se sabe que el
   resultado es dos o cuatro, la probabilidad de obtener 2 es ...

{{< details "Solución" >}}

**1.** $F=E-TS$.

**2.** $dH=T\,dS+V\,dp$. Si cambia el número de partículas se agrega $\mu\,dN$.

**3.** Las probabilidades son $\dfrac16$, $\dfrac13$ y $\dfrac12$. Cada
condición reduce los casos posibles a 6, 3 y 2, y siempre hay un solo caso
favorable.

{{< /details >}}

## Problema 3

1. Determine la eficiencia del ciclo reversible de la figura.
2. Una masa $M$ de un líquido a temperatura $T_1$ se mezcla con una masa igual
   del mismo líquido a temperatura $T_2$. El sistema está aislado térmicamente y
   el calor específico es $C_p$. Determine el cambio de entropía y demuestre que
   siempre es positivo.

{{< svg src="ciclo-ts.typ" alt="Ciclo triangular en el plano temperatura-entropía con vértices en 500 J/K y 300 K, 500 J/K y 400 K, y 1000 J/K y 300 K" >}}

{{< details "Solución" >}}

**1.** En el plano $T$-$S$, el calor es el área bajo el camino. El ciclo va de
$(500,300)$ a $(500,400)$ sin cambio de entropía, luego baja en línea recta
hasta $(1000,300)$ y regresa a 300 K.

El calor absorbido es el área bajo la recta inclinada:

$$Q_1=\frac{400+300}2\,(1000-500)=175\,000\ \text{J}.$$

El calor entregado es el área bajo la isoterma de 300 K:

$$Q_2=300\,(1000-500)=150\,000\ \text{J}.$$

El trabajo es $W=Q_1-Q_2=25\,000$ J, que es el área del triángulo. La eficiencia
es

$$\eta=\frac W{Q_1}=\frac{25\,000}{175\,000}=\frac17\approx14{,}3\ \%.$$

Es menor que la de Carnot entre 400 K y 300 K, que es 25 %.

**2.** Las masas son iguales, así que la temperatura final es $T_f=(T_1+T_2)/2$.
El cambio de entropía de cada masa se calcula por un camino reversible a presión
constante:

$$
\Delta S=MC_p\int_{T_1}^{T_f}\frac{dT}T+MC_p\int_{T_2}^{T_f}\frac{dT}T
=MC_p\ln\frac{T_f^2}{T_1T_2}.
$$

Por lo tanto,

$$\Delta S=2MC_p\ln\left(\frac{T_1+T_2}{2\sqrt{T_1T_2}}\right).$$

Para ver el signo se usa $(\sqrt{T_1}-\sqrt{T_2})^2\ge0$, que da
$T_1+T_2\ge2\sqrt{T_1T_2}$. El argumento del logaritmo es mayor que 1 si $T_1\ne
T_2$, y entonces $\Delta S>0$. Solo es cero si $T_1=T_2$, cuando no hay ningún
proceso.

{{< /details >}}

## Problema 4

Considere un dado generalizado de $S$ caras, $\{n=1,2,\ldots,S\}$, todas
igualmente probables.

1. Determine la media, la varianza y la desviación estándar en función de $S$.
2. Verifique sus resultados para un dado de $S=6$ caras.

{{< details "Solución" >}}

**1.** Cada cara tiene probabilidad $1/S$. Con las sumas conocidas de los
primeros $S$ enteros y de sus cuadrados,

$$
\langle n\rangle=\frac1S\,\frac{S(S+1)}2=\frac{S+1}2,\qquad
\langle n^2\rangle=\frac1S\,\frac{S(S+1)(2S+1)}6=\frac{(S+1)(2S+1)}6.
$$

La varianza es

$$
\sigma^2=\langle n^2\rangle-\langle n\rangle^2
=\frac{S+1}{12}\left[2(2S+1)-3(S+1)\right]=\frac{S^2-1}{12},
$$

y la desviación estándar es $\sigma=\sqrt{(S^2-1)/12}$.

**2.** Para $S=6$: $\langle n\rangle=3{,}5$, $\sigma^2=35/12\approx2{,}92$ y
$\sigma\approx1{,}71$. El cálculo directo da lo mismo:
$(1+4+9+16+25+36)/6-3{,}5^2=15{,}17-12{,}25=2{,}92$.

{{< /details >}}

## Problema 5

La variable aleatoria continua $x$ tiene la densidad de probabilidad
$p(x)=A\,e^{-5x}$ para $x>0$.

1. Determine $A$.
2. Determine la probabilidad de que $x>1$.

{{< details "Solución" >}}

**1.** La normalización pide

$$\int_0^\infty A\,e^{-5x}\,dx=\frac A5=1\quad\Rightarrow\quad A=5.$$

**2.**

$$P(x>1)=\int_1^\infty5\,e^{-5x}\,dx=e^{-5}\approx0{,}0067.$$

{{< /details >}}

## Problema 6

Un gas ideal monoatómico de $N$ partículas de masa $m$ está en equilibrio a la
temperatura $T$. Se encuentra en una caja cúbica de arista $4L$, con las caras
superior e inferior paralelas al suelo. El gas está en un campo gravitatorio
uniforme de aceleración $g$.

1. Determine la constante de normalización $A$ de la función de distribución
   $f(\vec r,\vec v)=A\exp\{-E(\vec r,\vec v)/k_BT\}$.
2. Muestre que la capacidad calorífica es

   $$
   C_V=Nk_B\left[\frac52+\frac14x^2\,\text{csch}^2\left(\frac x2\right)\right],
   \qquad x=\frac{4mgL}{k_BT}.
   $$

{{< details "Solución" >}}

La energía de una partícula es $E=\frac12mv^2+mgz$, con $0\le z\le4L$.

**1.** Se normaliza a 1. La integral sobre las velocidades es $(2\pi
k_BT/m)^{3/2}$. La integral sobre la posición es

$$(4L)^2\int_0^{4L}e^{-mgz/k_BT}\,dz=\frac{16L^2k_BT}{mg}\left(1-e^{-x}\right).$$

Por lo tanto,

$$A=\left(\frac m{2\pi k_BT}\right)^{3/2}\frac{mg}{16L^2k_BT\left(1-e^{-x}\right)}.$$

Si $f$ se normaliza al número de partículas, se multiplica por $N$.

**2.** La energía cinética media es $\frac32k_BT$. La energía potencial media es

$$\langle mgz\rangle=k_BT-\frac{4mgL}{e^x-1}.$$

La energía total es

$$U=N\left[\frac52k_BT-\frac{4mgL}{e^x-1}\right].$$

Se deriva con respecto a $T$, con $dx/dT=-x/T$ y $4mgL=xk_BT$:

$$C_V=Nk_B\left[\frac52-\frac{x^2e^x}{(e^x-1)^2}\right].$$

Como $e^x/(e^x-1)^2=\frac14\,\text{csch}^2(x/2)$,

$$C_V=Nk_B\left[\frac52-\frac14x^2\,\text{csch}^2\left(\frac x2\right)\right].$$

**El signo del enunciado está equivocado:** el segundo término se resta. Los
límites lo confirman. Si $x\to0$ (caja baja o temperatura alta), el corchete
tiende a $\frac52-1=\frac32$, que es el gas ideal sin gravedad. Si $x\to\infty$,
tiende a $\frac52$, porque la energía potencial media llega a $k_BT$. Con el
signo $+$ el primer límite daría $\frac72$.

{{< /details >}}
