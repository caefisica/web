---
title: "El interior de la Tierra"
description:
  "Los tiempos de viaje de miles de sismos dan la velocidad a cada profundidad y
  muestran un núcleo líquido con centro sólido."
lead:
  "Los tiempos de viaje de miles de sismos dan la velocidad a cada profundidad y
  muestran un núcleo líquido con centro sólido."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 80
types: ["física"]
---

Más allá de unos cientos de kilómetros la Tierra ya no parece plana. Los rayos
bajan, se curvan y vuelven a la superficie. Su tiempo de viaje cuenta lo que
cruzaron. Este capítulo sigue las clases 25 a 29.

## Rayos en una esfera

En una Tierra plana, $p = \text{sen}\,i/v$ no cambia a lo largo del rayo. En una
esfera la vertical apunta al centro y gira de un lugar a otro. Hasta un rayo
recto cambia de ángulo con ella. Hay que corregir la ley de Snell.

{{< svg src="snell.typ" alt="Dos arcos de radios r1 y r2 con centro en O. Un rayo recto baja del arco exterior al interior. Su prolongación pasa a una distancia ON del centro. Los ángulos con el radio son i1 arriba e i2 abajo, e i2 es mayor." caption="Un tramo recto entre dos radios. La distancia $ON$ se puede escribir desde cualquiera de los dos extremos." >}}

**Paso 1.** Divide la Tierra en cáscaras delgadas de velocidad uniforme. Dentro
de una, el rayo es recto. Entra por el radio $r_1$ con un ángulo $i_1$ y sale
por $r_2$ con un ángulo $i_2$.

**Paso 2.** Prolonga el rayo y baja la perpendicular desde el centro. La
distancia $ON$ es un cateto de dos triángulos:

$$
ON = r_1\,\text{sen}\,i_1 = r_2\,\text{sen}\,i_2.
$$

Dentro de la cáscara, $r\,\text{sen}\,i$ no cambia. Como $v$ es uniforme,
tampoco cambia $r\,\text{sen}\,i/v$.

**Paso 3.** Al pasar a la cáscara siguiente, el radio es el mismo y la ley de
Snell de siempre conserva $\text{sen}\,i/v$. Entonces, en todo el rayo,

$$
p = \frac{r\,\text{sen}\,i}{v} = \frac{dT}{d\Delta}. \tag{1}
$$

$\Delta$ es la **distancia angular** entre el sismo y la estación, medida desde
el centro. Un grado son 111 km. La segunda igualdad es la del capítulo anterior:
la pendiente de la curva de tiempos. Dos estaciones cercanas bastan para medir
$p$, sin saber nada del interior.

En el punto más profundo el rayo va horizontal, $i = 90°$, y $p = r_p/v(r_p)$.

**Ejemplo.** Un rayo que baja hasta 2000 km, donde $v = 12.82$ km/s, tiene $p =
4371/12.82 = 341$ s por radián, o 5.95 s por grado.

**Ejemplo.** Dos estaciones a 60° y 61° reciben la P con 6.82 s de diferencia.
Entonces $p = 391$ s por radián. En la superficie, con 5.8 km/s,
$\text{sen}\,i = 391(5.8)/6371$: el rayo sale a 20.8° de la vertical. Su punto
más profundo es donde $r/v = 391$. En el modelo PREM, eso ocurre a unos 1570 km.

### Distancia y tiempo

¿Hasta dónde llega un rayo con cierto $p$? En un paso corto $ds$, el rayo baja
$ds\cos i$ y avanza de lado $ds\,\text{sen}\,i$. Ese avance es $r\,d\theta$, así
que $d\theta = \tan i\,dr/r$. Escribe la tangente con $p$ y suma la bajada y la
subida, que son iguales. Con $\zeta = r/v$,

$$
\Delta(p) = 2p\int_{r_p}^{r_0}\frac{dr}{r\sqrt{\zeta^2 - p^2}}, \qquad T(p) = 2\int_{r_p}^{r_0}\frac{\zeta^2\,dr}{r\sqrt{\zeta^2 - p^2}}, \tag{2}
$$

con $r_0$ el radio de la Tierra. Dado un modelo $v(r)$, una computadora halla
$\Delta$ y $T$ para muchos valores de $p$ y dibuja la curva de tiempos.

## Lo que dice una curva de tiempos

Si la velocidad crece poco a poco con la profundidad, un rayo que sale más
empinado tiene $p$ menor, baja más y llega más lejos. La curva es una sola, y su
pendiente disminuye con la distancia. Hay dos formas de romper ese orden.

**Un salto hacia arriba.** Los rayos que dan la vuelta encima del salto llegan a
cierta distancia. Otros rebotan en él, y otros entran y vuelven desde más abajo.
Una misma estación recibe los tres. Se llama **triplicación**. Hay saltos cerca
de 410 y 660 km de profundidad, y sus triplicaciones se ven entre unos 15° y
30°, según la región.

**Una caída fuerte.** Para dar la vuelta, el rayo tiene que llegar a $i = 90°$.
De (1), $\text{sen}\,i = pv/r$, así que $r/v$ debe disminuir al bajar. Deriva:

$$
\frac{d}{dr}\left(\frac{r}{v}\right) = \frac{1}{v} - \frac{r}{v^2}\frac{dv}{dr} > 0 \quad\Rightarrow\quad \frac{dv}{dr} < \frac{v}{r}. \tag{3}
$$

Si al bajar la velocidad cae más rápido que $v/r$, el rayo se endereza y ninguno
da la vuelta ahí. En la superficie queda una franja sin rayos directos, una
**zona de sombra**. Una caída suave no basta, porque la curvatura de la Tierra
la compensa.

### De los tiempos a la velocidad

Tienes los tiempos y buscas la velocidad. Hay dos caminos. El primero prueba
modelos en (2) hasta que los tiempos calculados igualan a los medidos. El
segundo da vuelta a la integral. El resultado es de Herglotz y Wiechert, y aquí
solo lo enunciamos:

$$
\int_0^{\Delta_1}\cosh^{-1}\frac{p(\Delta)}{p(\Delta_1)}\,d\Delta = \pi\ln\frac{r_0}{r_1}. \tag{4}
$$

A la izquierda solo hay medidas: la pendiente a cada distancia. A la derecha
sale $r_1$, el punto más profundo del rayo que llega a $\Delta_1$. La velocidad
ahí es $r_1/p(\Delta_1)$. Vale mientras se cumpla (3) a toda profundidad. Si no,
hay capas donde ningún rayo da la vuelta, y sobre ellas los tiempos no dicen lo
suficiente.

## Nombres de las fases

Cada letra es un tramo del camino:

| Letra | Tramo                                      |
| ----- | ------------------------------------------ |
| P, S  | Onda P o S en el manto o la corteza        |
| p, s  | Sale hacia arriba desde el foco            |
| K     | P en el núcleo externo                     |
| I, J  | P o S en el núcleo interno                 |
| c     | Rebota en la superficie del núcleo         |
| i     | Rebota en la superficie del núcleo interno |

Se leen en orden. PP rebota una vez en la superficie. ScS baja como S, rebota en
el núcleo y vuelve como S. SKS baja como S, cruza el núcleo externo como P y
sube como S.

La fase pP sube primero, rebota en la superficie sobre el sismo y luego sigue
casi el mismo camino que P. Llega después, y ese retraso da la **profundidad del
sismo** $h$. El tramo extra es de ida y vuelta, y se calcula igual que el
intercepto de una onda de cabeza:

$$
t_{pP} - t_P\approx\frac{2h\cos i}{v}. \tag{5}
$$

## La sombra del núcleo

{{< svg src="rayos.typ" alt="Corte de la Tierra con rayos P que salen de un sismo en la parte superior. Los que no tocan el núcleo llegan hasta cierta distancia. Los que lo tocan se doblan hacia adentro y salen mucho más lejos. Entre los dos grupos queda una franja sin rayos." caption="Rayos P y PKP en un modelo simple, sin núcleo interno. Aquí la sombra va de 89° a 143°. En la Tierra real va de unos 98° a 145°." >}}

Al entrar al núcleo la P baja de 13.7 a 8.1 km/s. Es una caída enorme, y (3) no
se cumple. Compara dos rayos vecinos:

- El que pasa rozando el núcleo sigue su curva y sale a unos 98°.
- El que apenas entra lo hace casi horizontal. Por la ley de Snell pasa de 90° a
  $\text{sen}^{-1}(8.1/13.7) = 36°$ con el radio. Se dobla 54° hacia el centro,
  y al salir se dobla otra vez. Aparece mucho más lejos.

Entre los dos no llega P directa. Al bajar más empinado, el rayo sale primero
más cerca, hasta unos 145°, y después otra vez más lejos. En ese borde se juntan
muchos rayos y las ondas son fuertes.

La sombra de la P muestra que la velocidad cae. No prueba que el núcleo sea
líquido. La prueba es otra: ninguna onda cruza el núcleo externo como S. La S
directa termina a unos 103°, y más allá solo se ven ondas que lo cruzaron como
P, como SKS. Un medio que no transmite la S no tiene rigidez. El **núcleo
externo es líquido**.

La sombra tampoco está vacía. Llegan PP, SS y la P difractada por el borde del
núcleo. También llegan dos ondas débiles del **núcleo interno**: PKiKP, que
rebota en él, y PKIKP, que lo cruza. Con ellas Inge Lehmann lo descubrió
en 1936.

**Ejemplo.** En el borde del núcleo la densidad sube de 5.57 a 9.90 g/cm³ y la
velocidad de la P baja de 13.72 a 8.06 km/s. Las impedancias son 76.4 y 79.8,
casi iguales. Una P vertical se refleja con $R = -0.022$. Por eso PcP es débil
cerca del sismo. ScS es fuerte: una S horizontal no puede pasar a un líquido y
se refleja entera.

## El modelo

Al juntar tiempos de viaje, ondas superficiales y modos se obtiene una Tierra
promedio. La más usada es **PREM**, de 1981.

{{< svg src="prem.typ" alt="Velocidades P y S y densidad contra la profundidad. La P sube de 8 a 13.7 en el manto y cae a 8 en el núcleo. La S sube de 4.5 a 7.3, es cero en el núcleo externo y vale 3.6 en el interno. La densidad salta de 5.6 a 9.9 en el borde del núcleo." caption="Velocidades y densidad del modelo PREM, sin su capa de agua. La curva $\beta$ es cero en el núcleo externo. PREM pone los saltos del manto a 400 y 670 km. Hoy se miden a 410 y 660." >}}

- **Corteza.** De unos 7 km bajo el océano y entre 35 y 40 km en promedio bajo
  los continentes. Bajo los Andes pasa de 60 km.
- **Tapa rápida.** Es la litosfera vista con ondas: casi cero en las dorsales y
  hasta unos 200 km bajo los cratones.
- **Zona de baja velocidad.** Coincide más o menos con la astenosfera, caliente
  y débil. No está en todas partes.
- **Zona de transición.** Entre los saltos de 410 y 660 km.
- **Manto inferior.** La velocidad crece despacio, casi solo por la compresión.
- **D″.** Los últimos 200 o 300 km, muy irregulares. En algunos lugares hay
  láminas delgadas pegadas al núcleo, donde la P baja cerca de 10 % y la S,
  hasta 30 %.
- **Núcleo externo**, líquido, desde 2891 km, y **núcleo interno**, sólido,
  desde 5150 km.

## Preguntas

**1.** Un rayo tiene $p = 8.0$ s por grado y sale de un sismo superficial donde
$v = 5.8$ km/s. ¿Con qué ángulo sale?

{{< details "Solución" >}}

$p = 8.0(180/\pi) = 458$ s por radián. De (1), $\text{sen}\,i = 458(5.8)/6371$ e
$i = 24.7°$ desde la vertical.

{{< /details >}}

**2.** ¿Cuánto tardaría una P en recorrer 60° en una Tierra uniforme de 10 km/s?
El valor real es cercano a 10 min. ¿Qué indica?

{{< details "Solución" >}}

El rayo es la cuerda, $2r_0\,\text{sen}\,30° = 6371$ km, y tarda 10.6 min. El
tiempo real se parece porque 10 km/s es un buen promedio para ese camino. Un
solo tiempo no revela las capas. Hace falta la curva completa.

{{< /details >}}

**3.** ScS llega justo encima del sismo 15.6 min después. Halla la velocidad
media de la S en el manto.

{{< details "Solución" >}}

Recorre dos veces 2891 km: $5782/936 = 6.2$ km/s.

{{< /details >}}

**4.** Un sismo bajo la selva, cerca de la frontera de Perú con Brasil, se
registra a 60°. La pP llega 115 s después que la P, y $p = 394$ s por radián.
Usa 8.62 km/s como velocidad media sobre el foco y $r = 6070$ km. ¿A qué
profundidad fue?

{{< details "Solución" >}}

De (1), $\text{sen}\,i = 394(8.62)/6070 = 0.56$ y $\cos i = 0.83$. De (5), $h =
115(8.62)/(2\times0.83) = 598$ km. Es un sismo profundo, dentro de la placa de
Nazca hundida.

{{< /details >}}

**5.** A 6250 km del centro, $v = 8$ km/s. ¿Cuánto tiene que caer la velocidad
en 100 km de profundidad para producir una sombra?

{{< details "Solución" >}}

De (3), el límite es $v/r = 8/6250 = 0.00128$ s⁻¹, es decir, 0.128 km/s cada 100
km. Una caída menor retrasa las ondas y no deja sombra.

{{< /details >}}
