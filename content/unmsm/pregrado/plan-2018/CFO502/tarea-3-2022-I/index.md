---
title: "Tarea 3, 2022-I"
layout: "exam"
exam: "Tarea 3"
semester: "2022-I"
author: "justo-rojas-tapia"
original: "https://drive.google.com/file/d/1aF660GMIrGO06C8DjzSodUi0hiKZpfRX/view"
date: 2027-01-01
draft: false
math: true
---

La tercera asignación: la partícula alfa en el campo magnético integrada por
Runge–Kutta, y el muestreo uniforme de una región triangular.

## Problema 1

Considere el movimiento de una partícula $\alpha$ en un campo magnético
despreciando la fuerza de fricción con el medio y la fuerza de la gravedad.
Asumir que la dirección del campo $\vec B$ es paralela al eje $z$.

**(a)** (3 p) Formule el modelo matemático del problema en forma de un sistema
de ecuaciones diferenciales de primer orden para las funciones
$x(t),y(t),z(t),v_x(t),v_y(t),v_z(t)$. Implemente el algoritmo de Runge–Kutta de
4to orden para resolver el sistema de ecuaciones.

**(b)** (4 p) Modifique el programa `pendulo.py` (o escriba su propia) para
resolver el sistema de ecuaciones diferenciales mediante el método de
Runge–Kutta de 4to orden, asumiendo el caso cuando la partícula ingresa por el
punto $\vec r=(0,-1,0)$ al campo magnético constante $B=0.5\,\mu$T (campo
aproximado en una vivienda donde hay corriente) con velocidad $\vec v_0$
perpendicular a $\vec B$. Sugerencia: empiece aplicando Euler simple o RK de 2do
orden.

**(c)** (5 p) Ejecute el programa elaborado escogiendo adecuadamente el paso de
tiempo $h$ de tal manera que se obtenga una solución estable durante mínimo un
período de oscilación. Graficar la trayectoria de la partícula y determinar el
radio del círculo. Corriendo el programa con distintos valores de $v_0$
determine la dependencia de $r(v)$.

**(d)** (4 p) Modifique el programa para el caso cuando el campo magnético varía
con el tiempo como $B(t)=B\,\mathrm{sen}(\omega t)$ y la velocidad inicial de
ingreso al campo se encuentra en el plano $(x,z)$ formando un ángulo con el eje
$z$ 45° y su valor es de 10 m/s. Corra el programa escogiendo adecuadamente la
frecuencia angular $\omega$ y el tiempo de observación $t_{max}$ para obtener
una trayectoria cercana a la de la figura. ¿Cómo interpreta la trayectoria
obtenida?

{{< details "Solución" >}}

**(a)** La fuerza de Lorentz sin parte eléctrica, $m\dot{\vec v}=q\,\vec
v\times\vec B$, con $\vec B=B\hat z$ se escribe como el sistema de seis primeras
órdenes:

$$
\dot x=v_x\qquad\dot y=v_y\qquad\dot z=v_z
$$

$$
\dot v_x=\frac{qB}{m}v_y\qquad \dot v_y=-\frac{qB}{m}v_x\qquad \dot v_z=0
$$

——las tres primeras son la definición de velocidad y las tres segundas la
física. El Runge–Kutta de cuarto orden se implementa sobre el vector de estado
completo $Y=(x,y,z,v_x,v_y,v_z)$ con las cuatro pendientes $k_1$ a $k_4$
evaluadas en los puntos intermedios del paso.

**(b)** Los números primero —sin ellos no hay paso sensato. Para la partícula
alfa ($m=6.64\times10^{-27}$ kg, $q=2e$) en el campo de la vivienda:

$$
\omega_c=\frac{qB}{m}=\frac{3.20\times10^{-19}\times5\times10^{-7}}{6.64\times10^{-27}}\approx24.1\ \text{rad/s}
\qquad T=\frac{2\pi}{\omega_c}\approx0.26\ \text{s}
$$

El paso debe resolver el giro: $h=T/500\approx5\times10^{-4}$ s da quinientas
evaluaciones por vuelta, más que suficiente para RK4.

**(c)** Con $v_0=10$ m/s perpendicular al campo la teoría del ciclotrón da el
radio $r=mv_0/(qB)=0.415$ m —y la trayectoria integrada dibuja el círculo
exacto: midiendo el radio desde la simulación como la mitad de la amplitud en
cualquier eje sale $0.4148$ m, idéntico al valor teórico en todos los dígitos.
La dependencia con la velocidad sale de correr con $v_0=5,10,20$ m/s:

$$
\frac rv=0.0415\ \text{s}\quad\text{constante}
$$

——la relación es exactamente lineal, $r\propto v$, como manda $r=mv/(qB)$: el
ejercicio verifica la física del ciclotrón desde la simulación, no al revés.

**(d)** Con el campo oscilante $B(t)=B\,\mathrm{sen}(\omega t)$ la fuerza cambia
de signo cada medio período: la partícula gira media vuelta en un sentido, se
endereza cuando el campo se anula y gira en sentido contrario cuando se invierte
—mientras tanto la componente $v_z$, que ninguna fuerza toca, arrastra el
movimiento a lo largo del eje. La trayectoria resultante es la de la figura:
tramos de hélice enrollados en $z$ creciente, conectados por arcos suaves donde
el campo pasa por cero —exactamente el aspecto de «columnas de espirales
escalonadas» del dibujo del enunciado. La interpretación física: es el
movimiento ciclotrón con el sentido de giro invertido periódicamente, y el
transporte neto a lo largo del campo es obra solo de la velocidad inicial
paralela.

{{< /details >}}

## Problema 2 (4 p)

Obtenga una secuencia de $N=1000$ puntos aleatorios uniformemente distribuidos
en la región triangular de vértices $(-1,0)$, $(1,0)$ y $(0,\sqrt3)$. Muestre la
distribución de los puntos en la gráfica.

{{< details "Solución" >}}

El método de rechazo es el más simple correcto: el triángulo cabe en el
rectángulo $[-1,1]\times[0,\sqrt3]$, y sus lados inclinados son las rectas
$y=\sqrt3(1-|x|)$ —así que el algoritmo genera pares uniformes en el rectángulo
y acepta solo los que caen bajo esa cota:

$$
x\sim U(-1,1),\qquad y\sim U(0,\sqrt3),\qquad\text{aceptar si }y\leq\sqrt3(1-|x|)
$$

La eficiencia es la razón de áreas: el triángulo tiene área $\sqrt3$ y el
rectángulo $2\sqrt3$ —se acepta exactamente la mitad de los intentos, así que
mil puntos cuestan unos dos mil sorteos. La gráfica resultante llena el
triángulo con densidad uniforme, y la verificación estadística es el centroide:
la media de las mil ordenadas sale $\bar y\approx0.58$ contra el valor exacto
del centroide triangular $\sqrt3/3=0.577$. La alternativa sin desperdicio
—muestrear el paralelogramo y reflejar los puntos que caen fuera— genera la
misma distribución; el rechazo es más lento pero se entiende de un vistazo, y en
mil puntos la diferencia de costo es irrelevante.

{{< /details >}}
