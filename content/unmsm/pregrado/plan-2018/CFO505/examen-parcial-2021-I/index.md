---
title: "Física Moderna I: examen parcial 2021-I"
layout: "exam"
exam: "Examen parcial"
semester: "2021-I"
author: "maximo-poma-torres"
original: "https://drive.google.com/file/d/1nE05jS7F3sLJnDHPUa-k1osKpKy7PJJE/view"
date: 2026-12-22
draft: false
math: true
---

El encabezado de la hoja dice «Mecánica Cuántica», de la Escuela Profesional de
Ciencias de la Computación. Los temas son los de Física Moderna I.

## Problema 1

(4 puntos) Dos barras de igual longitud $L$ se mueven una hacia la otra,
paralelas a un eje horizontal. En el sistema de referencia fijado a una de las
barras, el intervalo de tiempo entre los momentos cuando los extremos derecho e
izquierdo de las barras coinciden es $\Delta t$. ¿Cuál es la velocidad de una
barra relativa a la otra?

a) Dibuje un esquema del problema (inicial y final).

b) Determine la velocidad de una barra relativa a la otra en función de $L$ y
$\Delta t$.

{{< details "Solución" >}}

a) En el sistema de la barra 1, esa barra está quieta y mide $L$. La barra 2 se
mueve hacia ella con velocidad $v$ y mide $L\sqrt{1-v^2/c^2}$.

{{< img src="barras.png" alt="Arriba, el instante inicial: los extremos derechos de las dos barras coinciden, y la barra 2, más corta, se mueve hacia la izquierda con velocidad v. Abajo, un tiempo Δt después, coinciden los extremos izquierdos." >}}

b) Primero coinciden los extremos derechos y después los izquierdos. Entre los
dos instantes, la barra 2 avanza la diferencia de longitudes:

$$
v\,\Delta t = L-L\sqrt{1-\frac{v^2}{c^2}}
$$

Se aísla la raíz y se eleva al cuadrado:

$$
L^2-2Lv\,\Delta t+v^2\Delta t^2 = L^2-\frac{L^2v^2}{c^2}
$$

Se cancela $L^2$, se divide entre $v$ y se despeja:

$$
v = \frac{2L\,\Delta t}{\Delta t^2+L^2/c^2} = \frac{2L/\Delta t}{1+(L/c\,\Delta t)^2}
$$

Sin contracción de longitudes, las dos coincidencias ocurrirían a la vez y
$\Delta t$ sería cero.

{{< /details >}}

## Problema 2

(3 puntos) La longitud de un cuerpo en movimiento disminuye al 25 %. Determine
la velocidad con que se mueve.

{{< details "Solución" >}}

La longitud medida es el 25 % de la longitud en reposo:

$$
\sqrt{1-\frac{v^2}{c^2}} = 0{,}25 \quad\Rightarrow\quad v = c\sqrt{1-0{,}0625} = 0{,}968c
$$

Si la longitud disminuyera en un 25 %, quedaría el 75 % y la velocidad sería
$0{,}661c$.

{{< /details >}}

## Problema 3

(3 puntos) Grafique la masa $m$ de un electrón en función de su rapidez. ¿Cuánto
aumentará la masa del electrón al acelerarlo desde una rapidez igual a cero
hasta una rapidez igual a 0,8 de la velocidad de la luz?

{{< details "Solución" >}}

La masa relativista es $m=m_0/\sqrt{1-v^2/c^2}$. La gráfica empieza en $m_0$ con
pendiente cero, casi no cambia a velocidades bajas y crece sin límite cuando
$v\to c$.

{{< img src="masa.png" alt="Masa relativista entre masa en reposo contra v/c. La curva sale de 1, pasa por 1,67 en v = 0,8c y crece sin límite al acercarse a v = c." >}}

A $v=0{,}8c$ la masa es $m_0/0{,}6=1{,}67\,m_0$. El aumento es

$$
\Delta m = \frac23m_0 = 6{,}07\times10^{-31}\ \text{kg}
$$

{{< /details >}}

## Problema 4

(3 puntos) Describa el espectro de radiación térmica, grafique y comente.

{{< details "Solución" >}}

Todo cuerpo caliente emite radiación con un espectro continuo. En un cuerpo
negro, la forma del espectro depende solo de la temperatura.

{{< img src="cuerpo-negro.png" alt="Radiancia espectral de un cuerpo negro contra la longitud de onda para 4000, 5000 y 6000 K. Al subir la temperatura, la curva crece y su máximo se corre hacia longitudes de onda menores." >}}

- La curva cae a cero en longitudes de onda muy cortas y muy largas, y tiene un
  solo máximo.
- El máximo se corre con la temperatura según la ley de Wien,
  $\lambda_\text{máx}T=2{,}898\times10^{-3}$ m·K.
- El área bajo la curva, la potencia total por unidad de superficie, sigue la
  ley de Stefan-Boltzmann, $R=\sigma T^4$.
- La física clásica predice una emisión que crece sin límite en longitudes de
  onda cortas. Es la llamada catástrofe ultravioleta, y no se observa.

{{< /details >}}

## Problema 5

(2 puntos) Describa la radiación térmica según Max Planck.

{{< details "Solución" >}}

Planck supuso que los osciladores de las paredes de la cavidad no pueden tener
cualquier energía. Un oscilador de frecuencia $\nu$ solo tiene energías
múltiplos de $h\nu$:

$$
E_n = nh\nu, \qquad n = 0, 1, 2, \dots
$$

La energía media de cada oscilador deja de ser $kT$ y pasa a ser
$h\nu/(e^{h\nu/kT}-1)$. Con ella, la potencia emitida por unidad de superficie y
de longitud de onda es

$$
R_\lambda = \frac{2\pi hc^2}{\lambda^5}\,\frac{1}{e^{hc/\lambda kT}-1}
$$

A frecuencias altas, el cuanto $h\nu$ es mucho mayor que $kT$ y esos osciladores
casi no se excitan. Así desaparece la catástrofe ultravioleta. La fórmula
coincide con los datos en todas las longitudes de onda.

{{< /details >}}

## Problema 6

(3 puntos) Hallar la temperatura de un horno sabiendo que su boca, que tiene 10
cm² de superficie, emite 10 calorías en 1 s. Considere que esta radiación se
aproxima a la de un cuerpo negro.

{{< details "Solución" >}}

La potencia es $P=10\times4{,}184=41{,}8$ W y el área es $A=10^{-3}$ m². De la
ley de Stefan-Boltzmann:

$$
T = \left(\frac{P}{\sigma A}\right)^{1/4} = \left(\frac{41{,}8}{5{,}67\times10^{-8}\times10^{-3}}\right)^{1/4} = 927\ \text{K}
$$

{{< /details >}}

## Problema 7

(2 puntos) ¿Qué cantidad de energía irradia el Sol en un minuto? Especifique la
aproximación que realiza y considere que la temperatura de la superficie del Sol
es 5800 K.

{{< details "Solución" >}}

La aproximación es tratar al Sol como un cuerpo negro esférico de radio
$R=6{,}96\times10^{8}$ m. La hoja no da el radio. La potencia por unidad de área
es

$$
\sigma T^4 = 5{,}67\times10^{-8}\times5800^4 = 6{,}42\times10^{7}\ \text{W/m}^2
$$

La superficie es $4\pi R^2=6{,}09\times10^{18}$ m² y la potencia total,
$3{,}91\times10^{26}$ W. En 60 s:

$$
E = 3{,}91\times10^{26}\times60 = 2{,}3\times10^{28}\ \text{J}
$$

{{< /details >}}
