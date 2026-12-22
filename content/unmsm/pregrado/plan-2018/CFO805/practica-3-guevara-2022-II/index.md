---
title: "Astronomía y Astrofísica: práctica 3, 2022-II (Guevara)"
layout: "exam"
exam: "Práctica 3 (Guevara)"
semester: "2022-II"
author: "walter-robert-guevara-day"
original: "https://drive.google.com/file/d/15o9O9Y3MaSEN9TrzqcXvPukWyTCQo_Bd/view"
date: 2026-12-22
draft: false
math: true
---

Coordenadas y escalas de tiempo.

En las soluciones, el acimut se mide desde el norte hacia el este y las
longitudes son positivas hacia el este. La ecuación del tiempo es el tiempo
solar verdadero menos el tiempo solar medio: $E_T = H_v - H_m$. El tiempo civil
(TC) es el tiempo solar medio del lugar contado desde la medianoche, y cumple
$TC = TU + \lambda$.

## Problema 1

Las coordenadas ecuatoriales celestes de la estrella Sirio son $\alpha =
06^{\text{h}}\,45^{\text{m}}\,34^{\text{s}}$ y $\delta = -16^\circ 43'$.

Dibujar la posición de la estrella Sirio en una esfera celeste si se la observa
desde un observatorio astronómico con $\varphi = -34^\circ 54'$ en un instante
en que el reloj sidéreo del observatorio marca las
$9^{\text{h}}\,57^{\text{m}}$. Dibujar el triángulo de posición, indicar sus
elementos y calcular el acimut y la altura de la estrella en ese instante.

{{< details "Solución" >}}

El ángulo horario es el tiempo sidéreo menos la ascensión recta:

$$
H = 9^{\text{h}}\,57^{\text{m}}\,00^{\text{s}} - 6^{\text{h}}\,45^{\text{m}}\,34^{\text{s}} = 3^{\text{h}}\,11^{\text{m}}\,26^{\text{s}} = 47^\circ  51{,}5'
$$

Es positivo y menor que $12^{\text{h}}$, así que la estrella está al oeste del
meridiano.

{{< img src="sirio.png" alt="Esfera celeste para la latitud −34°54' con Sirio hacia el oeste, su vertical desde el cenit y su círculo horario desde el polo sur celeste" >}}

El triángulo de posición tiene vértices en el cenit, el PSC y Sirio. Sus
elementos son:

- Lado entre el cenit y el PSC: $90^\circ - 34^\circ 54' = 55^\circ 06'$.
- Lado entre el PSC y Sirio: $90^\circ - 16^\circ 43' = 73^\circ 17'$.
- Lado entre el cenit y Sirio: la distancia cenital $z = 90^\circ - h$.
- Ángulo en el PSC: $H = 47^\circ 51{,}5'$.
- Ángulo en el cenit: $A - 180^\circ $.

El teorema del coseno da la altura:

$$
\sin h = \sin\varphi\,\sin\delta + \cos\varphi\,\cos\delta\,\cos H = 0{,}6916
$$

$$
h = 43^\circ  46'
$$

Para el acimut:

$$
\cos h\,\sin A = -\cos\delta\,\sin H = -0{,}7102
$$

$$
\cos h\,\cos A = \cos\varphi\,\sin\delta - \sin\varphi\,\cos\delta\,\cos H = 0{,}1318
$$

$$
A = 280^\circ  31'
$$

Sirio está casi al oeste, un poco hacia el norte. El ángulo en el cenit mide
$100^\circ 31'$.

{{< /details >}}

## Problema 2

Un astro presenta las siguientes coordenadas horizontales: $A = 230^\circ $ y
$h = 33^\circ $. Para un observador ubicado en una latitud $\varphi = 25^\circ
$, calcular las coordenadas ecuatoriales celestes de la estrella sabiendo que el
tiempo sidéreo en ese instante es de $2^{\text{h}}\,30^{\text{m}}$. Represente
gráficamente.

{{< details "Solución" >}}

{{< img src="astro.png" alt="Esfera celeste para la latitud 25° con el astro hacia el suroeste, su vertical desde el cenit y su círculo horario desde el polo norte celeste" >}}

La declinación sale del teorema del coseno:

$$
\sin\delta = \sin 25^\circ \sin 33^\circ  + \cos 25^\circ \cos 33^\circ \cos 230^\circ  = -0{,}2584
$$

$$
\delta = -14^\circ  58'
$$

Para el ángulo horario:

$$
\cos\delta\,\sin H = -\cos 33^\circ \,\sin 230^\circ  = 0{,}6425
$$

$$
\cos\delta\,\cos H = \cos 25^\circ \sin 33^\circ  - \sin 25^\circ \cos 33^\circ \cos 230^\circ  = 0{,}7214
$$

$$
H = 41^\circ  41' = 2^{\text{h}}\,46^{\text{m}}\,45^{\text{s}}
$$

La ascensión recta es el tiempo sidéreo menos el ángulo horario. Como sale
negativa, se suman $24^{\text{h}}$:

$$
\alpha = 2^{\text{h}}\,30^{\text{m}}\,00^{\text{s}} - 2^{\text{h}}\,46^{\text{m}}\,45^{\text{s}} + 24^{\text{h}} = 23^{\text{h}}\,43^{\text{m}}\,15^{\text{s}}
$$

{{< /details >}}

## Problema 3

Graficar los valores de la ecuación del tiempo versus la declinación del Sol a
lo largo del año. Para realizar el gráfico, obtener de las efemérides los
valores de la ecuación del tiempo y de la declinación del Sol para el día 1 y 15
de cada mes. Comentar el gráfico obtenido.

{{< details "Solución" >}}

La figura usa valores calculados para el mediodía de TU de los días 1 y 15 de
cada mes de 2022.

{{< img src="analema.png" alt="Curva en forma de ocho de la declinación del Sol contra la ecuación del tiempo, con los días 1 de cada mes señalados. El lazo de abajo, entre septiembre y abril, es más grande que el de arriba" >}}

La curva se llama **analema**. Es la figura que dibuja el Sol en el cielo si se
registra su posición todos los días a la misma hora de tiempo medio.

- En vertical muestra la declinación, que va de $-23{,}4^\circ $ a
  $+23{,}4^\circ $ por la inclinación del eje terrestre.
- En horizontal muestra cuánto se adelanta o se atrasa el Sol verdadero. El
  mayor atraso es de unos $14$ minutos, a mediados de febrero, y el mayor
  adelanto, de unos $16$ minutos, a comienzos de noviembre.
- La ecuación del tiempo se anula cuatro veces al año: cerca del 15 de abril, el
  13 de junio, el 1 de septiembre y el 25 de diciembre.
- La forma de ocho sale de sumar dos efectos. La inclinación de la eclíptica
  produce una oscilación con dos ciclos por año. La órbita elíptica produce otra
  con un ciclo por año. Por la segunda, los dos lazos no son iguales.

{{< /details >}}

## Problema 4

Calcular el valor del ángulo horario del Sol verdadero en la ciudad de La Plata
el día 19 de julio de 2019, cuando la Hora Legal Argentina sea
$11^{\text{h}}\,30^{\text{m}}$.

{{< details "Solución" >}}

El enunciado no da dos datos que hacen falta:

- La longitud de La Plata es $57^\circ 57'$ O, que equivale a $\lambda =
  -3^{\text{h}}\,51^{\text{m}}\,48^{\text{s}}$.
- La ecuación del tiempo de ese día es $E_T = -6{,}3$ minutos, según las
  efemérides.

La hora legal argentina es $TU - 3^{\text{h}}$, así que $TU =
14^{\text{h}}\,30^{\text{m}}$. El tiempo civil de La Plata es:

$$
TC = 14^{\text{h}}\,30^{\text{m}}\,00^{\text{s}} - 3^{\text{h}}\,51^{\text{m}}\,48^{\text{s}} = 10^{\text{h}}\,38^{\text{m}}\,12^{\text{s}}
$$

El ángulo horario del Sol medio es $H_m = TC - 12^{\text{h}} =
-1^{\text{h}}\,21^{\text{m}}\,48^{\text{s}}$. El del Sol verdadero:

$$
H_v = H_m + E_T = -1^{\text{h}}\,21^{\text{m}}\,48^{\text{s}} - 0^{\text{h}}\,06^{\text{m}}\,20^{\text{s}} \approx -1^{\text{h}}\,28^{\text{m}}
$$

Es decir, $H_v \approx 22^{\text{h}}\,32^{\text{m}}$. Falta cerca de una hora y
media para el mediodía verdadero.

{{< /details >}}

## Problema 5

Cuando el Sol culminó superiormente el día 22 de diciembre, el capitán de un
barco midió la distancia cenital del Sol y obtuvo un valor de $66^\circ 33'$. Si
en el momento de la observación eran las $11^{\text{h}}\,57^{\text{m}}$ de TU,
identificar el lugar donde se encontraba el barco, considerando que ese día el
valor de la ecuación del tiempo fue de $1{,}5$ minutos.

{{< details "Solución" >}}

**Latitud.** El 22 de diciembre es el solsticio y la declinación del Sol es
$\delta = -23^\circ 26'$. Si el Sol culmina al sur del cenit:

$$
\varphi = \delta + z = -23^\circ  26' + 66^\circ  33' = 43^\circ  07'
$$

Si culminara al norte, sería $\varphi = \delta - z = -89^\circ 59'$, casi en el
polo sur, donde no puede haber un barco. La latitud es $43^\circ 07'$ N.

**Longitud.** En la culminación superior $H_v = 0$, así que el tiempo civil es:

$$
TC = 12^{\text{h}} - E_T = 11^{\text{h}}\,58^{\text{m}}\,30^{\text{s}}
$$

La longitud es la diferencia con el tiempo universal:

$$
\lambda = TC - TU = 11^{\text{h}}\,58^{\text{m}}\,30^{\text{s}} - 11^{\text{h}}\,57^{\text{m}}\,00^{\text{s}} = 1{,}5\ \text{min} = 0^\circ  22{,}5'\ \text{E}
$$

**Nota:** ese punto cae en tierra, en el sur de Francia. Los datos del enunciado
no corresponden a una posición real de un barco, pero el método es el que se
pide.

{{< /details >}}

## Problema 6

Responda:

**a)** En el instante en que un reloj ubicado en la localidad de Greenwich
(Inglaterra) marca las $9^{\text{h}}\,37^{\text{m}}\,14^{\text{s}}$ de TU, en
otro lugar del planeta son las $17^{\text{h}}\,40^{\text{m}}\,23^{\text{s}}$ de
tiempo civil. Indicar cuál es la longitud geográfica de ese lugar.

**b)** Hallar el Tiempo Universal correspondiente a las
$13^{\text{h}}\,50^{\text{m}}\,35^{\text{s}}$ de hora legal de una ciudad que
usa el huso VII al este de Greenwich.

{{< details "Solución" >}}

**a)** La longitud es la diferencia de tiempos. Con $1^{\text{h}} = 15^\circ $:

$$
\lambda = 17^{\text{h}}\,40^{\text{m}}\,23^{\text{s}} - 9^{\text{h}}\,37^{\text{m}}\,14^{\text{s}} = 8^{\text{h}}\,03^{\text{m}}\,09^{\text{s}} = 120^\circ  47' 15''\ \text{E}
$$

**b)** La hora legal del huso VII al este adelanta $7^{\text{h}}$ al TU:

$$
TU = 13^{\text{h}}\,50^{\text{m}}\,35^{\text{s}} - 7^{\text{h}} = 6^{\text{h}}\,50^{\text{m}}\,35^{\text{s}}
$$

{{< /details >}}

## Problema 7

Responda:

**a)** La diferencia entre las longitudes de dos ciudades es de $23^\circ $.
Indicar si con ese dato es posible determinar la diferencia de tiempo civil
entre dichas ciudades. ¿Y la diferencia de hora legal?

**b)** Cuando en el observatorio "A" son las $12^{\text{h}}\,46^{\text{m}}$ de
tiempo civil, en el observatorio "B" el "Sol medio" se encuentra culminando
superiormente. Si la longitud geográfica de "A" es de
$2^{\text{h}}\,25^{\text{m}}$ O, hallar la longitud de "B".

**c)** Un astrónomo registra que el inicio de un eclipse lunar fue a las
$5^{\text{h}}\,13^{\text{m}}$ de tiempo civil; el calendario astronómico, por
otra parte, indicaba que ese eclipse debía comenzar a las
$3^{\text{h}}\,51^{\text{m}}$ de tiempo universal. Determinar la longitud en la
que se encuentra el astrónomo.

{{< details "Solución" >}}

**a)** La diferencia de tiempo civil sí se puede calcular, porque depende solo
de la longitud:

$$
\Delta TC = \frac{23^\circ }{15^\circ /\text{h}} = 1^{\text{h}}\,32^{\text{m}}
$$

La diferencia de hora legal no se puede determinar. Depende del huso que adopta
cada ciudad, que es una decisión de cada país. Con los husos teóricos de
$15^\circ $ sería de $1^{\text{h}}$ o de $2^{\text{h}}$, según dónde caiga cada
ciudad dentro de su huso.

**b)** Si el Sol medio culmina en B, allí son las $12^{\text{h}}$ de tiempo
civil. En B es $0^{\text{h}}\,46^{\text{m}}$ más temprano que en A, así que B
está más al oeste:

$$
\lambda_B = 2^{\text{h}}\,25^{\text{m}} + 0^{\text{h}}\,46^{\text{m}} = 3^{\text{h}}\,11^{\text{m}}\ \text{O} = 47^\circ  45'\ \text{O}
$$

**c)** El inicio de un eclipse lunar ocurre en el mismo instante para todos los
observadores, así que se comparan directamente las dos horas:

$$
\lambda = 5^{\text{h}}\,13^{\text{m}} - 3^{\text{h}}\,51^{\text{m}} = 1^{\text{h}}\,22^{\text{m}}\ \text{E} = 20^\circ  30'\ \text{E}
$$

{{< /details >}}

## Problema 8

Un eclipse total de Sol debía verse en un sitio de longitud
$2^{\text{h}}\,30^{\text{m}}$ E, a las $9^{\text{h}}\,27^{\text{m}}$ de Tiempo
Universal. Ese día la ecuación del tiempo tenía un valor $E_T = -8{,}3$ minutos.
Indique si el eclipse tuvo lugar antes o después del mediodía aparente.

{{< details "Solución" >}}

El tiempo civil del lugar es:

$$
TC = 9^{\text{h}}\,27^{\text{m}} + 2^{\text{h}}\,30^{\text{m}} = 11^{\text{h}}\,57^{\text{m}}
$$

El tiempo solar verdadero es:

$$
TV = TC + E_T = 11^{\text{h}}\,57^{\text{m}} - 8{,}3\ \text{min} = 11^{\text{h}}\,48{,}7^{\text{m}}
$$

El mediodía aparente es a las $12^{\text{h}}$ de tiempo verdadero. El eclipse
ocurrió antes, unos $11{,}3$ minutos.

{{< /details >}}

## Problema 9

En cierta fecha, en un lugar de longitud $2^{\text{h}}\,30^{\text{m}}$, el Sol
sale a las $5^{\text{h}}\,51^{\text{m}}$ de la mañana de tiempo civil y se pone
a las $5^{\text{h}}\,51^{\text{m}}$ de la tarde. Calcular el valor de la
ecuación del tiempo dicho día.

{{< details "Solución" >}}

El mediodía verdadero está en el punto medio entre la salida y la puesta, si se
desprecia el cambio de declinación durante el día:

$$
TC = \frac{5^{\text{h}}\,51^{\text{m}} + 17^{\text{h}}\,51^{\text{m}}}{2} = 11^{\text{h}}\,51^{\text{m}}
$$

En ese instante el tiempo verdadero es $12^{\text{h}}$, así que:

$$
E_T = 12^{\text{h}} - 11^{\text{h}}\,51^{\text{m}} = +9\ \text{min}
$$

La longitud no hace falta, porque las horas ya están en tiempo civil del lugar.

{{< /details >}}

## Problema 10

Responda:

**a)** La longitud de un lugar "X", desde Greenwich, es $37{,}5^\circ $ E.
Indicar en qué longitud, también desde Greenwich, se ubica un sitio "K" donde un
reloj indica las $8^{\text{h}}\,45^{\text{m}}$ de tiempo sidéreo, mientras que
en el primero un reloj similar señala las $2^{\text{h}}\,30^{\text{m}}$.

**b)** En cierto lugar de la Tierra, en el momento de la culminación de la
estrella $\alpha$ Orionis ($\alpha = 5^{\text{h}}\,55^{\text{m}}$; $\delta =
+7^\circ 24'$), un reloj de tiempo sidéreo señala que en Greenwich son las
$15^{\text{h}}\,09^{\text{m}}$. Determinar la longitud del lugar de observación.

{{< details "Solución" >}}

La diferencia de tiempo sidéreo entre dos lugares también es su diferencia de
longitud.

**a)** La longitud de X es $37{,}5^\circ = 2^{\text{h}}\,30^{\text{m}}$. El
reloj de K adelanta $8^{\text{h}}\,45^{\text{m}} - 2^{\text{h}}\,30^{\text{m}} =
6^{\text{h}}\,15^{\text{m}}$, así que K está al este de X:

$$
\lambda_K = 2^{\text{h}}\,30^{\text{m}} + 6^{\text{h}}\,15^{\text{m}} = 8^{\text{h}}\,45^{\text{m}}\ \text{E} = 131^\circ  15'\ \text{E}
$$

**b)** En la culminación superior $H = 0$, y el tiempo sidéreo del lugar es
igual a la ascensión recta de la estrella, $5^{\text{h}}\,55^{\text{m}}$:

$$
\lambda = 5^{\text{h}}\,55^{\text{m}} - 15^{\text{h}}\,09^{\text{m}} = -9^{\text{h}}\,14^{\text{m}} = 138^\circ  30'\ \text{O}
$$

{{< /details >}}

## Problema 11

Responda:

**a)** Calcular el Tiempo Sidéreo de Greenwich a cero horas de Tiempo Universal
(TSG $0^{\text{h}}$ TU) para el día 10 de agosto de los años 1950 y 2000.

**b)** Comentar a qué se deben las diferencias obtenidas en los resultados del
punto a).

{{< details "Solución" >}}

**a)** Con $T$ en siglos julianos de $36525$ días desde J2000 ($DJ =
2451545{,}0$), el tiempo sidéreo medio a $0^{\text{h}}$ de TU, en grados, es:

$$
TSG = 100{,}46062 + 36000{,}77005\,T + 0{,}000388\,T^2
$$

- 10 de agosto de 1950: $DJ = 2433503{,}5$ y $T = -0{,}493949$. Se obtiene
  $TSG = 317{,}904^\circ = 21^{\text{h}}\,11^{\text{m}}\,37^{\text{s}}$.
- 10 de agosto de 2000: $DJ = 2451766{,}5$ y $T = 0{,}006064$. Se obtiene $TSG =
  318{,}782^\circ = 21^{\text{h}}\,15^{\text{m}}\,08^{\text{s}}$.

**b)** El tiempo sidéreo a $0^{\text{h}}$ de TU avanza
$0^{\text{h}}\,3^{\text{m}}\,56{,}56^{\text{s}}$ por día. En un año de 365 días
le faltan unos 57 segundos para completar las $24^{\text{h}}$, y en uno bisiesto
le sobran unos 3 minutos. Por eso el valor de una misma fecha cambia de año en
año, aunque los años bisiestos evitan que la diferencia crezca.

Entre las dos fechas hay $18263$ días, es decir, 50 años de 365 días más 13 días
bisiestos. Son 50 atrasos de $57{,}3$ segundos y 13 adelantos de
$0^{\text{h}}\,3^{\text{m}}\,56{,}56^{\text{s}}$:

$$
\Delta TSG = -50\,(57{,}3\ \text{s}) + 13\,(236{,}56\ \text{s}) \approx 210\ \text{s} = 0^{\text{h}}\,3^{\text{m}}\,30^{\text{s}}
$$

Coincide con la diferencia de a).

{{< /details >}}

## Problema 12

En cierto sitio, el día 11 de febrero el Sol salió a las
$7^{\text{h}}\,06^{\text{m}}$ y se puso a las $16^{\text{h}}\,24^{\text{m}}$,
según la hora correspondiente al huso del lugar. Indicar cuál es la diferencia
entre la hora del huso y la hora civil de dicho sitio, teniendo en cuenta que
ese día el valor de la ecuación del tiempo fue de $-14$ minutos.

{{< details "Solución" >}}

El mediodía verdadero está en el punto medio entre la salida y la puesta. En
hora del huso:

$$
\frac{7^{\text{h}}\,06^{\text{m}} + 16^{\text{h}}\,24^{\text{m}}}{2} = 11^{\text{h}}\,45^{\text{m}}
$$

En ese mismo instante la hora civil del lugar es:

$$
TC = 12^{\text{h}} - E_T = 12^{\text{h}}\,14^{\text{m}}
$$

La diferencia es:

$$
11^{\text{h}}\,45^{\text{m}} - 12^{\text{h}}\,14^{\text{m}} = -29\ \text{min}
$$

La hora del huso está 29 minutos atrasada respecto de la hora civil. El sitio
está $7^\circ 15'$ al este del meridiano central de su huso.

{{< /details >}}

## Problema 13

Un barco partió de Tokio (Japón) el sábado 6 de noviembre y arribó a Valparaíso
(Chile) el miércoles 23 de noviembre. Indicar cuántos días estuvo en viaje.

{{< details "Solución" >}}

Entre el 6 y el 23 de noviembre hay 17 días de calendario. El barco viajó hacia
el este y cruzó la línea internacional de cambio de fecha. Al cruzarla en ese
sentido se repite un día, así que el viaje duró uno más: **18 días**,
aproximadamente, sin contar las horas exactas de salida y llegada.

**Nota:** si el 6 de noviembre es sábado, el 23 es martes en todo el mundo. El
miércoles del enunciado es el día de la semana que tendría quien contó los 18
días a bordo sin repetir ninguno.

{{< /details >}}

## Problema 14

Explicar brevemente en qué consistieron las reformas juliana y gregoriana del
calendario.

{{< details "Solución" >}}

**Reforma juliana.** Julio César la adoptó en el año 46 a. C., con la asesoría
de Sosígenes de Alejandría, y rigió desde el 45 a. C. Reemplazó el calendario
romano, que se había desfasado de las estaciones, por uno solar de 365 días con
un año bisiesto cada cuatro. El año medio dura $365{,}25$ días. Para corregir el
desfase acumulado, el año 46 a. C. tuvo 445 días.

**Reforma gregoriana.** El año juliano es unos 11 minutos más largo que el año
trópico, de $365{,}2422$ días. El error suma un día cada 128 años, y en el siglo
XVI el equinoccio de marzo ya caía cerca del día 11. El papa Gregorio XIII hizo
dos cambios en 1582:

- Suprimió 10 días: al jueves 4 de octubre le siguió el viernes 15 de octubre.
  Así el equinoccio volvió al 21 de marzo.
- Los años que terminan en dos ceros solo son bisiestos si son divisibles
  entre 400. Así 1700, 1800 y 1900 no lo fueron, pero 2000 sí.

En 400 años hay 97 bisiestos y el año medio dura $365{,}2425$ días. El error es
de un día en unos 3000 años.

{{< /details >}}

## Problema 15

Calcular el día juliano correspondiente al 2 de marzo de 2020, en los siguientes
instantes de Tiempo Universal: $2^{\text{h}}\,50^{\text{m}}$ y
$17^{\text{h}}\,10^{\text{m}}$.

{{< details "Solución" >}}

El día juliano empieza a mediodía de TU, así que a $0^{\text{h}}$ de TU termina
en $0{,}5$. La fecha de referencia es el 1 de enero de 2000 a las
$12^{\text{h}}$ de TU, con $DJ = 2451545{,}0$.

Desde el 1 de enero de 2000 hasta el 1 de enero de 2020 hay $20\times 365 + 5 =
7305$ días. Desde ahí hasta el 2 de marzo hay $31 + 29 + 1 = 61$ días. A
$0^{\text{h}}$ de TU del 2 de marzo:

$$
DJ = 2451544{,}5 + 7305 + 61 = 2458910{,}5
$$

Se suma la fracción de día:

- A las $2^{\text{h}}\,50^{\text{m}}$: $2{,}8333/24 = 0{,}1181$ y $DJ =
  2458910{,}6181$.
- A las $17^{\text{h}}\,10^{\text{m}}$: $17{,}1667/24 = 0{,}7153$ y $DJ =
  2458911{,}2153$.

{{< /details >}}

## Problema 16

Determinar el año, mes, día, hora, minutos y segundos de las fechas julianas
$2321113{,}32$ y $2323833{,}4$.

{{< details "Solución" >}}

Las fechas se dan en el calendario gregoriano. Como referencia, el 1 de enero de
1600 a $0^{\text{h}}$ de TU corresponde a $DJ = 2305447{,}5$.

**Fecha 2321113,32.** El día civil empieza en $DJ = 2321112{,}5$, que está
$15665$ días después de la referencia:

- Desde 1600 hasta el 1 de enero de 1642 hay $42\times 365 + 11 = 15341$ días.
  Quedan $324$.
- Hasta el 1 de noviembre de 1642 hay $304$ días. Quedan $20$, y el día es el 21
  de noviembre.
- La fracción es $0{,}32 + 0{,}5 = 0{,}82$ días, es decir,
  $19^{\text{h}}\,40^{\text{m}}\,48^{\text{s}}$.

Resultado: **21 de noviembre de 1642**, a las
$19^{\text{h}}\,40^{\text{m}}\,48^{\text{s}}$ de TU.

**Fecha 2323833,4.** El día civil empieza en $DJ = 2323832{,}5$, que está
$18385$ días después de la referencia:

- Desde 1600 hasta el 1 de enero de 1650 hay $50\times 365 + 13 = 18263$ días.
  Quedan $122$.
- Hasta el 1 de mayo de 1650 hay $120$ días. Quedan $2$, y el día es el 3 de
  mayo.
- La fracción es $0{,}4 + 0{,}5 = 0{,}9$ días, es decir,
  $21^{\text{h}}\,36^{\text{m}}\,00^{\text{s}}$.

Resultado: **3 de mayo de 1650**, a las
$21^{\text{h}}\,36^{\text{m}}\,00^{\text{s}}$ de TU.

{{< /details >}}
