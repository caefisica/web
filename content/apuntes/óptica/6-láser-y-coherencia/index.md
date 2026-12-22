---
title: "Láser y coherencia"
description:
  "Cuándo dos partes de un haz pueden interferir, y cómo un láser produce luz
  coherente con la emisión estimulada."
lead:
  "Cuándo dos partes de un haz pueden interferir, y cómo un láser produce luz
  coherente con la emisión estimulada."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 60
types: ["física"]
---

## Coherencia

Ninguna fuente emite un coseno infinito. La luz sale en trenes de onda, y la
fase de uno no tiene relación con la del siguiente. La **coherencia** dice hasta
dónde se puede predecir la fase.

### Coherencia temporal

Un haz con un ancho de frecuencias $\Delta\nu$ mantiene su fase durante un
tiempo de coherencia $\Delta t_c\approx1/\Delta\nu$. En ese tiempo avanza la
**longitud de coherencia**:

$$
\ell_c = c\,\Delta t_c \approx \frac{c}{\Delta\nu} = \frac{\lambda^2}{\Delta\lambda}. \tag{1}
$$

La última igualdad sale de $\nu = c/\lambda$, con $\Delta\lambda$ pequeño. Dos
partes del haz interfieren solo si su diferencia de camino es menor que
$\ell_c$. La definición es un orden de magnitud, y algunos libros incluyen un
factor cercano a 1.

| Luz                               | Ancho                        | $\ell_c$ |
| --------------------------------- | ---------------------------- | -------- |
| Blanca                            | $\Delta\lambda\approx300$ nm | 1 µm     |
| Filtro de 10 nm en 600 nm         | $\Delta\lambda = 10$ nm      | 36 µm    |
| Láser de helio-neón, varios modos | $\Delta\nu\approx1.5$ GHz    | 20 cm    |

### Coherencia espacial

Una fuente extensa tiene muchos puntos que emiten por separado. Cada uno forma
sus propias franjas, un poco corridas. Si la fuente tiene un ancho $b$ y está a
una distancia $R$ de una doble rendija, las franjas se ven solo si la separación
$d$ entre rendijas cumple

$$
d \lesssim \frac{\lambda R}{b}. \tag{2}
$$

Con la luz del Sol, $b/R\approx0.0093$ rad y el límite es de unas 60 µm. Por eso
Young puso primero un agujero pequeño: hace de fuente casi puntual.

## Emisión y absorción

Un átomo tiene dos niveles, $E_1$ y $E_2$. La luz de frecuencia $\nu = (E_2 -
E_1)/h$ participa en tres procesos:

{{< svg src="procesos.typ" alt="Tres diagramas de dos niveles. En la absorción, un fotón sube el átomo al nivel superior. En la emisión espontánea, el átomo baja y sale un fotón. En la emisión estimulada, entra un fotón, el átomo baja y salen dos." caption="Los tres procesos entre dos niveles. En la emisión estimulada, el segundo fotón es una copia del primero." >}}

| Proceso            | Transiciones por segundo y volumen | Qué pasa                             |
| ------------------ | ---------------------------------- | ------------------------------------ |
| Absorción          | $B_{12}N_1u(\nu)$                  | Se pierde un fotón                   |
| Emisión espontánea | $A_{21}N_2$                        | Sale un fotón en cualquier dirección |
| Emisión estimulada | $B_{21}N_2u(\nu)$                  | Sale un fotón igual al que llegó     |

$N_1$ y $N_2$ son los átomos por volumen en cada nivel, y $u(\nu)$ es la energía
de la luz por volumen y por frecuencia. El fotón estimulado tiene la misma
frecuencia, fase, dirección y polarización que el que lo provocó. Es lo que hace
posible un láser.

### Los coeficientes de Einstein

En equilibrio térmico, las subidas igualan a las bajadas:

$$
B_{12}N_1u = A_{21}N_2 + B_{21}N_2u.
$$

Si los dos niveles tienen la misma degeneración, $N_1/N_2 = e^{h\nu/k_BT}$.
Despeja $u$:

$$
u(\nu) = \frac{A_{21}/B_{21}}{(B_{12}/B_{21})\,e^{h\nu/k_BT} - 1}.
$$

Tiene que ser la ley de Planck a cualquier temperatura. Al comparar,

$$
B_{12} = B_{21}, \qquad \frac{A_{21}}{B_{21}} = \frac{8\pi h\nu^3}{c^3}. \tag{3}
$$

La primera dice que un fotón tiene la misma probabilidad de subir un átomo que
de bajar otro. La segunda, que la emisión espontánea gana con rapidez a
frecuencias altas. Por eso es más difícil hacer un láser de rayos X que uno
infrarrojo.

## Cómo funciona un láser

Un haz crece si la emisión estimulada supera a la absorción. Como $B_{12} =
B_{21}$, eso exige

$$
N_2 > N_1. \tag{4}
$$

Es la **inversión de población**. En equilibrio nunca ocurre, porque siempre hay
más átomos abajo. Un láser necesita tres partes:

1. **Un medio activo**, con un nivel superior donde los átomos duran más que en
   el inferior.
2. **Un bombeo**, que sube átomos sin pasar por la transición del láser. Puede
   ser una descarga eléctrica, una lámpara u otro láser.
3. **Una cavidad**, dos espejos que devuelven la luz al medio. Uno deja salir
   una parte, y ese es el haz.

Con solo dos niveles no se logra: cuando $N_2 = N_1$, la luz sube tantos átomos
como los que baja. Hacen falta tres niveles o cuatro. Con cuatro es más fácil,
porque el nivel inferior del láser está casi vacío.

### El umbral y los modos

En cada ida y vuelta por una cavidad de largo $L$, la luz gana un factor
$e^{2gL}$ y pierde en los espejos, de reflectividades $R_1$ y $R_2$. El láser
enciende cuando la ganancia compensa la pérdida:

$$
R_1R_2\,e^{2g L} = 1. \tag{5}
$$

Además, en la cavidad solo caben ondas estacionarias, $L = m\lambda/2$. Las
frecuencias permitidas, los **modos**, están separadas

$$
\Delta\nu = \frac{c}{2L}. \tag{6}
$$

### El láser de helio-neón

1. Una descarga eléctrica lleva los átomos de helio a dos niveles metaestables.
2. El helio choca con el neón y le pasa su energía, porque el neón tiene niveles
   casi iguales.
3. El neón queda con más átomos en el nivel $3s$ que en el $2p$. La emisión
   estimulada entre ellos da la luz roja de 632.8 nm.
4. El nivel $2p$ se vacía pronto, y la inversión se mantiene.

### El haz

La luz de un láser es casi monocromática, coherente y sale en una sola
dirección. Pero la difracción también la abre. Un haz con un radio mínimo $w_0$
se abre, lejos, con un ángulo

$$
\theta \approx \frac{\lambda}{\pi w_0}. \tag{7}
$$

**Ejemplo.** Un haz de 633 nm con $w_0 = 0.5$ mm se abre $4\times10^{-4}$ rad. A
100 m, su radio es de unos 4 cm.

## Preguntas

**1.** ¿Por qué con luz blanca solo ves unas pocas franjas en un Michelson, y
solo cuando los dos brazos son iguales?

{{< details "Solución" >}}

Su longitud de coherencia es $\ell_c\approx550^2/300\approx1000$ nm $= 1$ µm,
unas dos longitudes de onda. Si la diferencia de camino es mayor, las franjas de
cada color caen en lugares distintos y se borran.

{{< /details >}}

**2.** En equilibrio a 300 K, ¿cuántas emisiones estimuladas hay por cada una
espontánea en 633 nm? ¿En qué longitud de onda son iguales?

{{< details "Solución" >}}

El cociente es $B_{21}u/A_{21} = 1/(e^{h\nu/k_BT} - 1)$. En 633 nm, $h\nu =
1.96$ eV y $k_BT = 0.0259$ eV. El exponente es 76 y el cociente, unos
$10^{-33}$. La luz de un foco es casi toda espontánea.

Son iguales si $e^{h\nu/k_BT} = 2$. Entonces $\nu = k_BT\ln2/h =
4.3\times10^{12}$ Hz y $\lambda = 69$ µm, en el infrarrojo lejano.

{{< /details >}}

**3.** Un láser de helio-neón tiene una cavidad de 30 cm. Un espejo refleja toda
la luz y el otro, el 98 %. ¿Qué ganancia necesita? ¿Cuántos modos caben en un
ancho de 1.5 GHz?

{{< details "Solución" >}}

De (5), $g = -\ln(0.98)/(2\times0.30) = 0.034\ \text{m}^{-1}$: basta que la luz
crezca un 3.4 % por metro.

De (6), los modos están cada $c/0.60 = 500$ MHz. En 1.5 GHz caben 3 o 4.

{{< /details >}}
