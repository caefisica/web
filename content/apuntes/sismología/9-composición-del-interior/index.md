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
weight: 90
types: ["física"]
---

Una velocidad no nombra un material: varias rocas pueden tener la misma. Para
saber de qué está hecha la Tierra hay que juntar las velocidades con su masa, su
giro, los meteoritos y los experimentos a alta presión. Este capítulo sigue las
clases 35 a 38.

## Dos números que limitan la densidad

**La masa.** En la superficie la gravedad es la de una masa puntual, $g =
GM/a^2$. De ahí sale $M = ga^2/G = 5.97\times10^{24}$ kg. Al dividir entre el
volumen, la densidad media es 5.51 g/cm³. Las rocas de la superficie tienen
cerca de 3. Abajo hay algo mucho más denso.

**El momento de inercia.** Dos esferas con la misma masa y el mismo tamaño
pueden tener esa masa en el centro o en la cáscara. La diferencia se nota al
girarlas. El **momento de inercia** $C$ suma cada masa por el cuadrado de su
distancia al eje:

$$
C = \int(x^2 + y^2)\,dm.
$$

En una esfera las tres direcciones valen lo mismo. Cada una de $x^2$, $y^2$ y
$z^2$ aporta un tercio de $r^2$, y $C = \frac{2}{3}\int r^2dm$. Una cáscara
delgada tiene $dm = 4\pi r^2\rho\,dr$. Entonces

$$
C = \frac{8\pi}{3}\int_0^a\rho(r)\,r^4\,dr. \tag{1}
$$

El cociente $C/Ma^2$ no tiene unidades y dice qué tan afuera está la masa:

| Cuerpo          | $C/Ma^2$ |
| --------------- | -------- |
| Cáscara delgada | 0.667    |
| Esfera uniforme | 0.400    |
| La Tierra       | 0.331    |

El valor de la Tierra, que se mide por cómo cambia su giro, es menor que el de
una esfera uniforme. La masa se concentra en el centro.

**Ejemplo.** Prueba con dos capas uniformes y el borde en $r_c = 3480$ km. Llama
$x = r_c/a = 0.546$ y $\bar\rho$ a la densidad media. La masa y el momento dan
dos ecuaciones:

$$
\begin{aligned}
\rho_cx^3 + \rho_m(1 - x^3) &= \bar\rho, \\
\rho_cx^5 + \rho_m(1 - x^5) &= \tfrac{5}{2}(0.331)\,\bar\rho.
\end{aligned}
$$

Al restarlas sale $\rho_c - \rho_m = 8.31$ g/cm³. Luego, $\rho_m = 4.15$ y
$\rho_c = 12.5$ g/cm³. Son los valores de este modelo simple. Con todos los
datos sísmicos, las medias son 4.45 en el manto y 10.99 en el núcleo. Dos
números no bastan para fijar un perfil entero.

## Densidad con la profundidad

Veamos cuánto se comprime una roca por el peso de lo que tiene encima.

**Paso 1: la presión.** Una losa de área $A$ y espesor $dr$ está quieta. La
presión de abajo sostiene la de arriba y el peso $\rho gA\,dr$. Por eso

$$
\frac{dP}{dr} = -\rho g.
$$

**Paso 2: la compresión.** El módulo $K$ dice cuánta presión hace falta para
reducir el volumen. Si la masa no cambia, lo que se pierde en volumen se gana en
densidad: $d\rho/dP = \rho/K$.

**Paso 3: junta los dos.** Con la regla de la cadena,

$$
\frac{d\rho}{dr} = -\frac{\rho g}{\Phi}, \qquad \Phi = \frac{K}{\rho} = \alpha^2 - \frac{4}{3}\beta^2. \tag{2}
$$

Es la ecuación de **Adams y Williamson**. Lo notable es $\Phi$: sale solo de las
velocidades sísmicas, sin tocar la roca. Vale si la capa tiene la misma
composición y los mismos cristales, y si al comprimirse no intercambia calor.

**Ejemplo.** A 1871 km, en el manto inferior, $\alpha = 12.67$ y $\beta = 6.87$
km/s, así que $\Phi = 97.6$ km²/s². Con $\rho = 5055$ kg/m³ y $g = 9.97$ m/s²,
la densidad debe crecer 0.52 kg/m³ por kilómetro. El modelo PREM tiene casi lo
mismo. Ahí la roca solo se comprime.

¿Y si se usa (2) en todo el manto? Birch hizo la prueba. A partir de una roca
real bajo la corteza, (2) da la masa del manto y su momento. Lo que falta es del
núcleo. Resulta un núcleo con $C/M_cr_c^2$ mayor que 0.5. Es más que una esfera
uniforme: sería más denso por fuera que en el centro, y eso no se sostiene. La
suposición falla. Cerca de 410 y de 660 km la densidad da saltos que la
compresión no explica, porque ahí los minerales cambian.

{{< svg src="gravedad.typ" alt="Gravedad y presión contra la profundidad. La gravedad se queda cerca de 10 metros por segundo al cuadrado en todo el manto, sube a 10.7 en el borde del núcleo y baja a cero en el centro. La presión crece hasta 136 gigapascales en el borde del núcleo y 364 en el centro." caption="Gravedad y presión en el modelo PREM. La línea vertical es el borde del núcleo." >}}

La gravedad casi no varía en el manto. Al bajar dejas masa encima, que ya no
cuenta, pero te acercas al núcleo, que es muy denso. Los dos efectos casi se
cancelan.

**Ejemplo.** Bajo los Andes hay unos 60 km de corteza, con 2850 kg/m³. La
presión en su base es $2850(9.8)(60\,000) = 1.68$ GPa, casi 17 mil veces la de
la atmósfera.

## Temperatura

Hay dos maneras de sacar el calor. En la **conducción** el calor pasa y la roca
se queda quieta. Es lenta y necesita una temperatura que cambie rápido. En la
**convección** la roca caliente sube y lleva el calor consigo. El manto es
sólido, pero fluye despacio, unos centímetros por año.

Una roca que sube o baja sin intercambiar calor también cambia de temperatura.
Al comprimirse se calienta, como el aire en una bomba de bicicleta. Ese cambio
se llama **gradiente adiabático**. En el manto es de unos 0.5 °C por km cerca de
la litosfera y baja a cerca de 0.25 en el fondo
([Katsura, 2022](https://epub.uni-bayreuth.de/id/eprint/6715/)).

| Zona                  | Temperatura al fondo | Cambio                     |
| --------------------- | -------------------- | -------------------------- |
| Litosfera, 0 a 100 km | Unos 1300 °C         | 13 °C por km               |
| Manto en convección   | Unos 2250 °C         | Cerca de 0.35 °C por km    |
| D″                    | De 3000 a 4000 °C    | Muy rápido, en unos 200 km |

La primera y la última zona son **capas límite**: ahí manda la conducción. La
temperatura del núcleo no se mide, se deduce del punto de fusión del hierro, y
tiene un error de cientos de grados.

El calor baja la velocidad sísmica y la presión la sube. Donde la temperatura se
acerca a la de fusión, la roca se ablanda. Pasa en la astenosfera y en D″.

## Cambios de fase en el manto

El manto superior es **peridotita**, una roca hecha de varios minerales: más de
la mitad es olivino y el resto, piroxenos y granate. Con la presión, los mismos
átomos se acomodan en cristales más compactos. Cada manera de acomodarse es una
**fase**, como el hielo y el agua:

| Profundidad | Cambio                                        |
| ----------- | --------------------------------------------- |
| 410 km      | Olivino a wadsleyita                          |
| 520 km      | Wadsleyita a ringwoodita, con una señal débil |
| 660 km      | Ringwoodita a bridgmanita más ferropericlasa  |

La bridgmanita es el mineral más abundante de la Tierra. Cerca del núcleo puede
pasar a posperovskita.

### Una placa fría mueve los límites

La presión a la que ocurre un cambio depende de la temperatura. La **pendiente
de Clapeyron**, $\gamma = dP/dT$, dice cuánto. Si la roca está $\Delta T$ más
caliente, el cambio necesita una presión $\gamma\Delta T$ mayor. La presión
crece $\rho g$ por metro, así que el límite se mueve

$$
\Delta z = \frac{\gamma\,\Delta T}{\rho g}, \tag{3}
$$

con $\Delta z$ positivo hacia abajo. $\gamma$ es positiva en 410 km y negativa
en 660 km. En una placa fría $\Delta T$ es negativo: el primer límite sube y el
segundo baja.

{{< svg src="transición.typ" alt="Una placa fría inclinada cruza la zona de transición. Dentro de la placa el límite de 410 kilómetros está más arriba y el de 660, más abajo." caption="Una placa fría engrosa la zona de transición. El desplazamiento está a escala para 500 K." >}}

**Ejemplo.** La placa está 500 K más fría. Toma valores típicos: 3 MPa/K y un
aumento de presión de 35 MPa por kilómetro. El límite de 410 km sube 43 km. Con
$-2$ MPa/K y 40 MPa por kilómetro, el de 660 km baja 25 km.

La pendiente de 660 km se discute. Las estimaciones van de casi 0 a unos $-3$
MPa/K. Experimentos recientes la ponen cerca de cero y explican el descenso con
otro mineral, la akimotoita, que solo aparece en placas muy frías
([Chanyshev y otros, 2022](https://www.nature.com/articles/s41586-021-04157-z)).

Los dos movimientos actúan sobre la placa. Cerca de 410 km ya tiene la fase
densa mientras el manto de al lado no: pesa más y se hunde mejor. Cerca de 660
km conserva la fase ligera y se frena. Las imágenes sísmicas muestran que
algunas placas cruzan ese límite y otras se acuestan sobre él.

## D″ y el núcleo

D″ varía mucho de un lugar a otro. Se proponen varias causas y pueden actuar
juntas: material frío que se acumula, restos densos de la formación de la
Tierra, corteza oceánica hundida y el paso a posperovskita.

¿Por qué se dice que el núcleo es de hierro? Hay tres razones. Su densidad y su
$\Phi$ se parecen a las del hierro a esa presión. Los meteoritos metálicos son
de hierro con algo de níquel. Y el campo magnético necesita un líquido que
conduzca electricidad.

El núcleo externo es un poco menos denso que el hierro puro, así que contiene
elementos más ligeros. Los candidatos son azufre, silicio, oxígeno, carbono e
hidrógeno.

El núcleo interno es sólido aunque está más caliente, porque la presión sube el
punto de fusión más rápido de lo que sube la temperatura. Al congelarse, el
hierro deja los elementos ligeros en el líquido. Ese líquido ligero sube, y su
movimiento ayuda a sostener el campo magnético.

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

Más delgada, según (3). El calor baja el límite de 410 km y sube el de 660 km,
al revés que en la placa. Si hace mucho calor, los cambios del granate también
cuentan y el límite de 660 km puede comportarse de otra manera.

{{< /details >}}

**4.** Una canica maciza y una pelota de ping-pong ruedan por una rampa de 1.5 m
inclinada 10°. ¿Cuál llega primero?

{{< details "Solución" >}}

La aceleración es $g\,\text{sen}\,10°/(1 + k)$, con $k = C/Ma^2$. La canica
tiene $k = 0.4$ y tarda 1.57 s. La pelota es una cáscara, con $k = 0.667$, y
tarda 1.71 s. Gana la canica, sin importar la masa ni el tamaño. Rodar revela el
interior sin abrir la bola.

{{< /details >}}
