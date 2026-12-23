---
title: "Composición del interior"
description:
  "La densidad, la temperatura y los cambios de fase dicen de qué están hechos
  el manto y el núcleo."
lead:
  "La densidad, la temperatura y los cambios de fase dicen de qué están hechos
  el manto y el núcleo."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 70
types: ["física"]
---

Las velocidades no nombran un material. Para eso hay que juntarlas con la masa
de la Tierra, su giro, los meteoritos y los experimentos a alta presión. Este
capítulo sigue las clases 35 a 38.

## Dos números que limitan la densidad

De $g = GM/a^2$ sale la masa, $5.97\times10^{24}$ kg, y la densidad media, 5.51
g/cm³. Las rocas de la superficie tienen cerca de 3. Abajo hay algo mucho más
denso.

El segundo dato es el **momento de inercia** alrededor del eje de giro:

$$
C = \frac{8\pi}{3}\int_0^a\rho(r)\,r^4\,dr. \tag{1}
$$

| Cuerpo          | $C/Ma^2$ |
| --------------- | -------- |
| Cáscara delgada | 0.667    |
| Esfera uniforme | 0.400    |
| La Tierra       | 0.331    |

El valor de la Tierra es menor que el de una esfera uniforme: la masa se
concentra en el centro.

**Ejemplo.** Usa dos capas, con el borde en $r_c = 3480$ km. Masa y momento de
inercia dan dos ecuaciones para dos densidades, y resulta 12.5 g/cm³ en el
núcleo y 4.15 g/cm³ en el manto. El núcleo ocupa solo el 16.3 % del volumen.

## Densidad con la profundidad

Si una capa tiene composición uniforme y se comprime por su propio peso sin
intercambiar calor, su densidad crece así:

$$
\frac{d\rho}{dr} = -\frac{\rho g}{\Phi}, \qquad \Phi = \frac{K}{\rho} = \alpha^2 - \frac{4}{3}\beta^2. \tag{2}
$$

Es la ecuación de **Adams y Williamson**. Lo notable es $\Phi$: sale solo de las
velocidades sísmicas.

**Ejemplo.** Bajo la corteza, con $\alpha = 8.1$ y $\beta = 4.5$ km/s, $\Phi =
38.6$ km²/s². Con $\rho = 3370$ kg/m³, la densidad crece 0.86 kg/m³ por
kilómetro.

Si se usa (2) en todo el manto, el núcleo que queda tendría una densidad casi
uniforme o menor hacia el centro. Eso no es creíble. Birch concluyó que el manto
no es uniforme: entre 410 y 660 km los minerales cambian.

La presión sale de $dP/dr = -\rho g$. La gravedad casi no varía en el manto,
sube a 10.7 m/s² en el borde del núcleo y baja a cero en el centro.

## Temperatura

El calor sale por conducción en las capas límite, donde la temperatura cambia
rápido, y por convección en el resto, donde cambia poco:

| Zona                  | Temperatura al fondo | Cambio                     |
| --------------------- | -------------------- | -------------------------- |
| Litosfera, 0 a 100 km | 1300 °C              | 13 °C por km               |
| Manto en convección   | 2900 °C              | Cerca de 0.6 °C por km     |
| D″                    | 4300 °C              | Muy rápido, en unos 200 km |

La temperatura del núcleo tiene un error de cientos de grados. El calor baja la
velocidad y la presión la sube. Donde la temperatura se acerca a la de fusión,
la roca se ablanda: pasa en la astenosfera y en D″.

## Cambios de fase en el manto

El manto superior es **peridotita**: más de la mitad es olivino y el resto,
piroxenos y granate. Con la presión, los átomos del olivino se acomodan en
formas más compactas:

| Profundidad | Cambio                                        |
| ----------- | --------------------------------------------- |
| 410 km      | Olivino a wadsleyita                          |
| 520 km      | Wadsleyita a ringwoodita, con una señal débil |
| 660 km      | Ringwoodita a bridgmanita más ferropericlasa  |

La bridgmanita es el mineral más abundante de la Tierra. Cerca del núcleo puede
pasar a posperovskita.

La presión de cada cambio depende de la temperatura según la **pendiente de
Clapeyron** $dP/dT$. Es positiva en 410 km y negativa en 660 km. En una placa
fría que se hunde, el primer cambio ocurre más arriba y el segundo, más abajo.

{{< svg src="transición.typ" alt="Una placa fría inclinada cruza la zona de transición. Dentro de la placa el límite de 410 kilómetros está más arriba y el de 660, más abajo." caption="Una placa fría engrosa la zona de transición. El desplazamiento está a escala para 500 K." >}}

**Ejemplo.** La placa está 500 K más fría. Con 3 MPa/K y un aumento de presión
de 35 MPa por kilómetro, el límite de 410 km sube 43 km. Con $-2$ MPa/K y 40 MPa
por kilómetro, el de 660 km baja 25 km.

Como el límite de 660 km baja en la placa, ahí la roca sigue siendo ligera y
frena el hundimiento. Aun así, las imágenes sísmicas muestran placas que lo
cruzan.

## D″ y el núcleo

D″ varía mucho de un lugar a otro. Se proponen varias causas y pueden actuar
juntas: material frío que se acumula, restos densos de la formación de la
Tierra, corteza oceánica hundida y el paso a posperovskita.

El núcleo es de hierro con algo de níquel, como los meteoritos metálicos. El
núcleo externo es menos denso que el hierro puro a esa presión, así que contiene
elementos más ligeros. Los candidatos son azufre, silicio, oxígeno, carbono e
hidrógeno.

El núcleo interno es sólido aunque está más caliente, porque la presión sube el
punto de fusión más rápido de lo que sube la temperatura. Al congelarse, el
hierro deja los elementos ligeros en el líquido. Ese líquido ligero sube, y su
movimiento sostiene el campo magnético.

## Preguntas

**1.** Prueba un modelo con 12 g/cm³ en el núcleo y 5 en el manto. ¿Cumple los
dos datos?

{{< details "Solución" >}}

Con $x = r_c/a$, $\bar\rho = 12x^3 + 5(1 - x^3) = 6.14$ g/cm³ y

$$
\frac{C}{Ma^2} = \frac{2}{5}\,\frac{12x^5 + 5(1 - x^5)}{\bar\rho} = 0.348.
$$

El momento se acerca, pero la masa sobra. Hacen falta los dos datos.

{{< /details >}}

**2.** Calcula la gravedad en el borde del núcleo si contiene el 32.5 % de la
masa de la Tierra.

{{< details "Solución" >}}

$g = G(0.325M)/r_c^2 = 10.7$ m/s². Es mayor que en la superficie: al bajar
pierdes la masa del manto, pero te acercas a la del núcleo.

{{< /details >}}

**3.** Una pluma caliente cruza la zona de transición. ¿La hace más gruesa o más
delgada?

{{< details "Solución" >}}

Más delgada. El calor baja el límite de 410 km y sube el de 660 km, al revés que
en la placa.

{{< /details >}}
