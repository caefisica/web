---
title: "Tarea 2, 2022-I"
layout: "exam"
exam: "Tarea 2"
semester: "2022-I"
author: "justo-rojas-tapia"
original: "https://drive.google.com/file/d/1sUB7mIIKwvtrPxCwgncNic3_JQlq4zpl/view"
date: 2027-01-01
draft: false
math: true
---

La segunda asignación: raíces por bisección y Newton, la ecuación diferencial
integrada por punto medio, la ley de enfriamiento por Euler mejorado y la caída
con arrastre cuadrático por Verlet.

## Problema 1 (4 p)

Hallar todas las raíces de la ecuación

$$
(x-2)^3+16\,\mathrm{sen}(x/3)=2x^2
$$

en el intervalo $[-1,4]$ mediante el (los) métodos más adecuados. ¿Cuántas
iteraciones se necesita en cada caso para lograr una precisión con
$\varepsilon=0.000001$?

{{< details "Solución" >}}

Lo primero no es ningún método: es la gráfica o el barrido. La función
$f(x)=(x-2)^3+16\,\mathrm{sen}(x/3)-2x^2$ cambia de signo exactamente dos veces
en el intervalo, cerca de $x\approx0.6$ y $x\approx2.4$ —sin ese mapa previo,
Newton puede converger a la raíz que no se busca o divergir. Con los encierres
localizados:

- **Bisección**: desde un encierro de longitud uno, cada iteración reduce el
  error a la mitad, así que alcanzar $10^{-6}$ cuesta $\log_2(10^6)\approx20$
  iteraciones —el precio fijo de la seguridad absoluta.
- **Newton–Raphson** arrancando dentro del encierro converge cuadráticamente:
  las dos raíces salen en **cuatro a cinco iteraciones** cada una:

$$
x_1=0.633588,\qquad x_2=2.404011
$$

La comparación es la lección permanente del cálculo numérico: la bisección
compra certeza, Newton compra velocidad —y el profesional usa la primera para
encerrar y el segundo para afinar.

{{< /details >}}

## Problema 2 (3 p)

Mediante la integración numérica de la ecuación diferencial

$$
\frac{dy}{dt}-e^{-t}\cos t+y=0,\qquad y(t_0)=0
$$

con el algoritmo de Euler de punto medio, determine el valor $y(t_k=1.0)$ con
una precisión $\varepsilon=0.0001$.

{{< details "Solución" >}}

Esta ecuación tiene solución exacta, y hallarla es parte de la solución numérica
—es el patrón de prueba: multiplicando por el factor integrante $e^t$,

$$
(e^ty)'=\cos t\quad\Longrightarrow\quad y=e^{-t}\,\mathrm{sen}\,t
$$

con la condición $y(0)=0$, así que el valor objetivo es exactamente
$y(1)=\mathrm{sen}(1)/e=0.30956$.

El punto medio evalúa la pendiente en el centro del paso: $k_1=f(t,y)$,
$k_2=f(t+h/2,\,y+hk_1/2)$, $y\leftarrow y+hk_2$, y es de segundo orden —el error
global cae como $h^2$. Los corridos lo muestran en crudo:

$$
\begin{array}{c|c|c}
h & y(1) & \text{error}\\\hline
0.1 & 0.30828 & 1.3\times10^{-3}\\
0.01 & 0.30955 & 1.2\times10^{-5}\\
0.001 & 0.309560 & 1.2\times10^{-7}
\end{array}
$$

Cada factor diez en el paso compra un factor cien en el error —la firma del
orden dos— y la precisión pedida de $10^{-4}$ se alcanza ya con $h\approx0.01$.
Tener la solución exacta convierte el ejercicio en la verificación experimental
del orden del método.

{{< /details >}}

## Problema 3

Asumiendo que el enfriamiento de cierto cuerpo se describe mediante la ecuación

$$
\frac{dT}{dt}=-\kappa(T-T_m)
$$

donde $\kappa$ caracteriza los mecanismos de transferencia del calor y otros
factores, $T_m$ es la temperatura del medio circundante:

**(a)** (2 p) Escriba un programa que permita hallar mediante el método de Euler
mejorado la variación de la temperatura $T(t_k)$ del cuerpo que inicialmente se
encuentra a temperatura $T_0$.

**(b)** (2 p) Ejecutar el programa con los valores de $\kappa=0.02$ s$^{-1}$,
$T_0=400$ K y la temperatura del medio $T_m=300$ K. La solución hallar hasta que
la temperatura disminuya hasta 25 °C.

**(c)** (2 p) Presentar la representación gráfica de la solución aproximada y
exacta.

**(d)** (1 p) Analizar el efecto del paso de discretización $h$ (considerando
$h=0.1$ y $0.001$) y el error local en cada punto de la malla comparando con la
solución exacta.

{{< details "Solución" >}}

**(a)** El Euler mejorado —el método de Heun— promedia la pendiente del inicio
del paso con la pendiente pronosticada al final: $\bar T=T+h\,f(t,T)$,
$T\leftarrow T+\frac h2[f(t,T)+f(t+h,\bar T)]$.

**(b)** La ecuación de Newton del enfriamiento también tiene solución exacta: el
exceso sobre el ambiente decae exponencial,

$$
T(t)=T_m+(T_0-T_m)e^{-\kappa t}=300+100e^{-0.02t}
$$

Con la lectura natural del enunciado —el cuerpo se enfría hasta quedar $25$ K
sobre el medio, es decir $T=325$ K— el tiempo es $t=\ln 4/0.02\approx69.3$ s.
(El enunciado mezcla Celsius y kelvin; la ley es la misma en ambos porque es una
ecuación en diferencias de temperatura.)

**(c)** Las dos curvas —la exponencial exacta y los puntos de Heun— son
indistinguibles a escala de gráfica ya con $h=0.1$: ese es exactamente el
mensaje visual que el problema busca.

**(d)** El error local de Heun es cúbico en $h$ y el global cuadrático. En los
primeros veinte segundos el error máximo con $h=0.1$ es $1.8\times10^{-5}$ K
—con $h=0.001$ cae por el factor cien del orden dos. La lección: para ecuaciones
suaves como esta, el método de segundo orden ya sobra; el paso fino se gasta
donde la física cambia rápido, no en el enfriamiento exponencial.

{{< /details >}}

## Problema 4

Considere el movimiento vertical 1d de un cuerpo de masa $m$ en el campo
gravitacional de la tierra asumiendo que la fuerza de resistencia del aire es
proporcional al cuadrado de la velocidad, $F_r=kv^2$.

**(a)** (1 p) Formule el modelo matemático que gobierna el sistema, eligiendo
adecuadamente el sistema de coordenadas (asumir el eje positivo de $z$ dirigido
hacia arriba).

**(b)** (2 p) Escriba un programa que simule el movimiento vertical cuando el
cuerpo es lanzado hacia arriba desde cierta altura mediante el algoritmo de
Verlet en forma de velocidades.

**(c)** (2 p) Ejecute el programa con los siguientes datos: $z(0)=10$ m,
$v(0)=100$ m/s, $m=0.1$ kg, $dt=0.1$ s, $k=0.01$ N s²/m². Determine en el
instante de $1.2$ s la altura $z$, velocidad $v$ y la aceleración $a$ teniendo
en cuenta la precisión que garantiza el algoritmo.

**(d)** (1 p) Presente gráficamente los datos obtenidos $z(t_k)$, $v(t_k)$,
$a(t_k)$.

{{< details "Solución" >}}

**(a)** El arrastre se opone a la velocidad, así que con el eje hacia arriba la
forma correcta es con el signo atado al movimiento:

$$
m\ddot z=-mg-k\,v|v|
$$

—la escritura $v|v|$ es el modelo: subiendo ($v>0$) el arrastre suma con la
gravedad; bajando se opone a ella. La velocidad terminal de caída sale de anular
la aceleración: $v_t=\sqrt{mg/k}=\sqrt{98}\approx9.9$ m/s.

**(b)** Verlet en forma de velocidades actualiza $z\leftarrow
z+v\,dt+\frac12a\,dt^2$ y $v\leftarrow v+\frac12[a(t)+a(t+dt)]dt$. La
dependencia de la aceleración en la velocidad lo hace implícito; la práctica
estándar es pronosticar $v$ al final del paso para evaluar $a(t+dt)$ —la
precisión de segundo orden se mantiene.

**(c)** Los números del enunciado esconden una sorpresa física: el arrastre
inicial es $kv^2/m=0.1\times100^2=1000$ m/s², **cien veces la gravedad** — el
cuerpo frena brutalmente y el ascenso termina en menos de dos segundos, no en
los diez del vacío. Los resultados en $t=1.2$ s, verificados por convergencia de
paso y contra un Runge–Kutta de cuarto orden:

$$
z(1.2)=32.77\text{ m},\qquad v(1.2)=2.89\text{ m/s},\qquad a(1.2)=-10.64\text{ m/s}^2
$$

—el cuerpo ya casi está en el punto más alto (el ápice llega a $z\approx33.2$ m
en $t\approx1.5$ s). Y aquí la frase del enunciado se vuelve concreta: con
$dt=0.1$ s el esquema da $z=30.6$ m —**un error de dos metros**— porque la
desaceleración inicial es tan violenta que el paso no la resuelve; con $dt=0.01$
el resultado ya converge. La precisión del algoritmo no es una propiedad
abstracta: depende de qué tan rápido cambia la física dentro de un paso.

{{< /details >}}
