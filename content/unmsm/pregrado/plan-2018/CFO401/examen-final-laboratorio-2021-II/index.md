---
title: "Electricidad y Magnetismo: examen final de laboratorio 2021-II"
layout: "exam"
exam: "Examen final de laboratorio"
semester: "2021-II"
original: "https://drive.google.com/file/d/196fJTgaS4EM7aT9BKuyJACrrM8p4F8Qb/view"
date: 2026-12-22
draft: false
math: true
---

Responda 10 preguntas (justifique y resuelva cada pregunta), 2 puntos cada una.

## Problema 1

En la siguiente figura explique debido a qué factores se produce la chispa.

{{< img src="chispa.png" alt="Dos conductores terminados en esferas metálicas pequeñas y cercanas, con una chispa entre ellas" >}}

{{< details "Solución" >}}

La chispa es una descarga a través del aire. Aparece cuando el campo eléctrico
entre las esferas supera la rigidez dieléctrica del aire, unos $3\times10^{6}$
V/m. Entonces el aire se ioniza y conduce por un instante.

Los factores que la favorecen son:

- **La diferencia de potencial** entre las esferas, que crece con la carga
  acumulada.
- **La distancia corta** entre ellas: para un mismo voltaje, el campo es mayor.
  Entre dos superficies casi planas hacen falta unos 3 kV por milímetro.
- **La curvatura**: el campo es más intenso en las superficies de radio pequeño.
- **El estado del aire**: la presión y la humedad cambian la rigidez dieléctrica
  y la rapidez con que las esferas pierden carga.

{{< /details >}}

## Problema 2

Tres cargas puntuales idénticas están en los vértices de un triángulo
equilátero. Una cuarta carga puntual, idéntica a ellas, está en el punto medio
de un lado del triángulo. Como resultado de las tres contribuciones a la fuerza
eléctrica, debidas a las cargas en los vértices, la cuarta carga:

- a) Está en equilibrio y permanece en reposo.
- b) Es atraída hacia el centro del triángulo.
- c) Es impulsada hacia fuera del triángulo.

{{< details "Solución" >}}

**c)** Las dos cargas de los extremos del lado están a la misma distancia de la
cuarta carga y la repelen en sentidos opuestos. Sus fuerzas se cancelan. Queda
la repulsión de la carga del vértice opuesto, que empuja a la cuarta carga
perpendicularmente al lado y hacia fuera del triángulo.

{{< /details >}}

## Problema 3

En las figuras adjuntas se muestran un voltímetro y un amperímetro analógicos.
Indique las lecturas de dichos instrumentos considerando también sus
correspondientes errores de lectura.

$V =$ \_\_\_ ± \_\_\_ , $I =$ \_\_\_ ± \_\_\_

{{< img src="voltimetro.png" alt="Voltímetro con escala de 0 a 15 V y divisiones de 0,5 V. La aguja está en la cuarta división después de 10" >}}

{{< img src="amperimetro.png" alt="Amperímetro con escala de 0 a 100 mA y divisiones de 4 mA. La aguja está entre la segunda y la tercera división después de 60" >}}

{{< details "Solución" >}}

En un instrumento analógico, el error de lectura es la mitad de la división más
pequeña.

**Voltímetro.** Entre 10 V y 15 V hay 10 divisiones, así que cada una vale 0,5 V
y el error es 0,25 V. La aguja está en la cuarta división después de 10:

$$
V = (12{,}00\pm0{,}25)\ \text{V}
$$

**Amperímetro.** Entre 60 mA y 80 mA hay 5 divisiones, así que cada una vale 4
mA y el error es 2 mA. La aguja está a la mitad entre 68 mA y 72 mA:

$$
I = (70\pm2)\ \text{mA}
$$

{{< /details >}}

## Problema 4

Estime el valor del campo eléctrico en los puntos 1 y 2 ($E_1$ y $E_2$).

{{< img src="equipotenciales.png" alt="Equipotenciales verticales de 0, 10, 20, 30 y 40 V en x igual a 0, 1, 2, 3 y 4 m. El punto 1 está entre las dos primeras y el punto 2 entre las dos últimas" >}}

{{< details "Solución" >}}

Las equipotenciales son planos paralelos con la misma separación, así que el
campo es uniforme:

$$
E_x = -\frac{\Delta V}{\Delta x} = -\frac{10\ \text{V}}{1\ \text{m}} = -10\ \text{V/m}
$$

En los dos puntos $E_1 = E_2 = 10$ V/m. El campo es perpendicular a las
equipotenciales y apunta hacia los potenciales menores, en el sentido $-x$.

{{< /details >}}

## Problema 5

En el circuito que se muestra, si $\Delta V = 120$ V, $R_1 = 25$ Ω, $R_2 = R_3 =
100$ Ω. Halle la potencia disipada en la resistencia $R_1$.

{{< img src="circuito.png" alt="Batería conectada a R2 en serie con el paralelo de R1 y R3" >}}

{{< details "Solución" >}}

$R_1$ y $R_3$ están en paralelo, y ese grupo está en serie con $R_2$:

$$
R_{13} = \frac{25\cdot100}{25+100} = 20\ \text{Ω}, \qquad R_{eq} = 20+100 = 120\ \text{Ω}
$$

La corriente total es $I = 120/120 = 1$ A. El voltaje en $R_1$ es $V_1 =
IR_{13} = 20$ V, y la potencia

$$
P_1 = \frac{V_1^2}{R_1} = \frac{20^2}{25} = 16\ \text{W}
$$

{{< /details >}}

## Problema 6

En la tabla se muestran los resultados de voltaje e intensidad de corriente
medidos a una resistencia. Halle el valor de la resistencia por ajuste de
mínimos cuadrados.

| $I$ (A) | $V$ (V) |
| ------- | ------- |
| 0,5     | 196     |
| 1       | 392     |
| 1,5     | 588     |
| 2       | 784     |
| 2,5     | 980     |
| 3       | 1176    |

{{< details "Solución" >}}

La ley de Ohm es $V = RI$, así que $R$ es la pendiente de la recta $V = mI+b$.
Las sumas de los $n = 6$ datos son

$$
\sum I = 10{,}5, \qquad \sum V = 4116
$$

$$
\sum IV = 8918, \qquad \sum I^2 = 22{,}75
$$

La pendiente y el intercepto son

$$
m = \frac{n\sum IV-\sum I\sum V}{n\sum I^2-\left(\sum I\right)^2} = \frac{53508-43218}{136{,}5-110{,}25} = 392\ \text{Ω}
$$

$$
b = \frac{\sum V-m\sum I}{n} = \frac{4116-392(10{,}5)}{6} = 0
$$

La resistencia es $R = 392$ Ω. Los puntos están exactamente sobre una recta que
pasa por el origen.

{{< /details >}}

## Problema 7

En la quinta práctica de laboratorio de Física III, los estudiantes midieron la
componente horizontal del campo magnético terrestre $B_x$ en Lima a partir de la
medición del campo magnético $B_p$ producido por un imán, para lo cual usaron
las siguientes fórmulas:

$$
I = \left(\frac{a^2+b^2}{12}\right)M, \qquad B_x = \frac{8\pi\sqrt{2kId}}{T(4d^2-L^2)}
$$

Donde $d$ es la distancia del centro del imán hasta el punto $P$, donde se
cumple que $B_p = B_x$. Para ello se obtuvieron los siguientes datos: $a =
6{,}00$ cm, $b = 6{,}00$ mm, su masa $M = 18{,}8$ g, $d = 10{,}3$ cm, $L =
4{,}8$ cm, $T = 10{,}7$ s, la constante magnética $k = 10^{-7}$ Wb/(A·m).
Hallar:

- a) El momento de inercia del imán.
- b) La magnitud de la componente horizontal $B_x$ del campo magnético
  terrestre.

{{< img src="iman.png" alt="Imán horizontal con el polo norte hacia el punto P. La distancia entre polos es L y la del centro del imán a P es d. En P, el campo del imán Bp apunta a la izquierda y el terrestre Bx hacia arriba" >}}

{{< details "Solución" >}}

**a)** En unidades del SI, $a = 0{,}0600$ m, $b = 0{,}00600$ m y $M = 0{,}0188$
kg:

$$
I = \frac{0{,}0600^2+0{,}00600^2}{12}\,(0{,}0188) = 5{,}70\times10^{-6}\ \text{kg·m}^2
$$

**b)** El denominador es

$$
T(4d^2-L^2) = 10{,}7\left[4(0{,}103)^2-(0{,}048)^2\right] = 0{,}429\ \text{m}^2\text{·s}
$$

La raíz es

$$
\sqrt{2kId} = \sqrt{2(10^{-7})(5{,}70\times10^{-6})(0{,}103)} = 3{,}43\times10^{-7}
$$

El campo es

$$
B_x = \frac{8\pi(3{,}43\times10^{-7})}{0{,}429} = 2{,}0\times10^{-5}\ \text{T}
$$

Son 20 μT. El valor real en Lima es de unos 25 μT, así que la medida tiene el
orden correcto.

{{< /details >}}

## Problema 8

El diagrama muestra una aguja de brújula apuntando hacia un electroimán. (El
extremo oscuro de la aguja de la brújula es su extremo norte). Se inserta una
batería entre $C$ y $D$ para hacer que la aguja de la brújula apunte como se
indica. Justifique e identifique la polaridad del electroimán y la polaridad
eléctrica de la batería que alimenta el electroimán.

$A$ es \_\_\_ , $B$ es \_\_\_ , $C$ es \_\_\_ y $D$ es \_\_\_ .

{{< img src="brujula.png" alt="Electroimán horizontal con extremos A, a la izquierda, y B, a la derecha. Los tramos visibles del alambre bajan de izquierda a derecha por delante del núcleo. El cable D sube por delante junto a B. La brújula está a la derecha, con el extremo norte hacia B" >}}

- a) norte, sur, positivo, negativo
- b) norte, sur, negativo, positivo
- c) sur, norte, positivo, negativo
- d) sur, norte, negativo, positivo

{{< details "Solución" >}}

**b)** $A$ es norte, $B$ es sur, $C$ es negativo y $D$ es positivo.

**Polos.** El extremo norte de la aguja apunta hacia $B$. Los polos opuestos se
atraen, así que $B$ es un polo sur y $A$ es un polo norte. Dentro del núcleo el
campo va del sur al norte, de $B$ hacia $A$.

**Corriente.** Con la mano derecha, el pulgar apunta hacia $A$, a la izquierda.
Los demás dedos indican el sentido de la corriente: sube por delante del núcleo
y baja por detrás.

**Batería.** El cable de $D$ pasa por delante del núcleo. Como la corriente sube
por delante, entra a la bobina desde $D$ y sale por $C$. La corriente sale del
terminal positivo de la batería, así que $D$ es el positivo y $C$ el negativo.

{{< /details >}}

## Problema 9

En el siguiente arreglo experimental se trabajó con una resistencia de década
$R$ de 200 Ω y un hilo de nicrom de 1 metro de longitud. Cuando el puente
unifilar está en equilibrio se obtuvo la lectura de $L_1 = 37{,}8$ cm.
Determinar el valor de la resistencia desconocida $R_x$.

{{< img src="puente.png" alt="Puente unifilar: R y Rx en serie arriba, el hilo abajo dividido en L1 y L2, y un galvanómetro entre la unión de las resistencias y el contacto deslizante" >}}

- a) 239,10 Ω
- b) 121,10 Ω
- c) 329,10 Ω
- d) 267,10 Ω
- e) 339,10 Ω

{{< details "Solución" >}}

**c)** En equilibrio no pasa corriente por el galvanómetro. La caída de
potencial en $R$ es igual a la del tramo $L_1$, y la de $R_x$ a la del tramo
$L_2$. El hilo es uniforme, así que su resistencia es proporcional a la
longitud:

$$
\frac{R_x}{R} = \frac{L_2}{L_1}
$$

Con $L_2 = 100-37{,}8 = 62{,}2$ cm:

$$
R_x = 200\cdot\frac{62{,}2}{37{,}8} = 329{,}10\ \text{Ω}
$$

{{< /details >}}

## Problema 10

Usando la ley de Lenz, indique el sentido de la corriente eléctrica y la
dirección de las líneas de campo magnético en ambos solenoides, cuando el
solenoide 1 se acerca y se aleja del segundo, al permanecer cerrado el
interruptor del solenoide 1.

{{< img src="solenoides.png" alt="Dos solenoides con el mismo eje. El 1 está conectado a una batería y un interruptor, y el 2 a un amperímetro" >}}

**Nota:** en la figura original no se distingue el sentido del arrollamiento,
así que la solución describe el solenoide 2 en relación con el 1.

{{< details "Solución" >}}

**Solenoide 1.** Con el interruptor cerrado, la corriente sale del terminal
positivo de la batería y siempre circula en el mismo sentido. Su campo sale por
un extremo, el norte, y vuelve por el otro. Dentro del solenoide sigue la regla
de la mano derecha. Ese campo atraviesa también el solenoide 2.

**Se acerca.** El flujo en el solenoide 2 aumenta. La corriente inducida se
opone a ese aumento:

- El campo inducido dentro del solenoide 2 es opuesto al del solenoide 1.
- Vista a lo largo del eje, la corriente inducida gira en sentido contrario a la
  del solenoide 1.
- Las caras enfrentadas tienen el mismo polo y los solenoides se repelen.

**Se aleja.** El flujo en el solenoide 2 disminuye. La corriente inducida trata
de mantenerlo:

- El campo inducido tiene la misma dirección que el del solenoide 1.
- La corriente inducida gira en el mismo sentido que la del solenoide 1.
- Las caras enfrentadas tienen polos opuestos y los solenoides se atraen.

Si el solenoide 1 se detiene, el flujo no cambia y el amperímetro marca cero.

{{< /details >}}

## Problema 11

Para el circuito $RC$ mostrado, la resistencia es $R = 10{,}0$ Ω, la
capacitancia es $C = 5{,}0$ F y la batería tiene voltaje $\xi = 12$ voltios. El
condensador está inicialmente descargado cuando el interruptor $S$ se cierra en
el tiempo $t = 0$. En algún momento después, la corriente en el circuito es 0,50
A. ¿Cuál es la magnitud del voltaje y la carga en el condensador en ese momento?

{{< img src="rc.png" alt="Circuito en serie con un condensador C, una resistencia R, una batería y un interruptor S" >}}

{{< details "Solución" >}}

En cualquier instante, la fem es igual a la suma de los voltajes de la
resistencia y del condensador:

$$
V_C = \xi-IR = 12-(0{,}50)(10{,}0) = 7{,}0\ \text{V}
$$

La carga es

$$
Q = CV_C = (5{,}0\ \text{F})(7{,}0\ \text{V}) = 35\ \text{C}
$$

Eso ocurre en $t = RC\ln\dfrac{\xi}{IR} = 50\ln2{,}4 = 44$ s.

{{< /details >}}
