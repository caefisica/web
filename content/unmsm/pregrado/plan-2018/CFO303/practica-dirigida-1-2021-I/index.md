---
title: "Física Molecular: práctica dirigida 1, 2021-I"
layout: "exam"
exam: "Práctica dirigida 1"
semester: "2021-I"
original: "https://drive.google.com/file/d/1_la4SJVioQX5Zn1Z_mIkwEC568XJPmhT/view"
date: 2026-12-22
draft: false
math: true
---

Discusión de problemas n.º 1, sobre elasticidad. La hoja vuelve a numerar desde
1 los problemas para desarrollar fuera de aula; aquí siguen como problemas 11
a 26.

En las soluciones se usan $g = 9{,}8\ \text{m/s}^2$ y estos valores típicos
cuando el enunciado no da otros: módulo de Young del acero
$2{,}0\times10^{11}\ \text{Pa}$, del cobre $1{,}1\times10^{11}\ \text{Pa}$, del
latón $9{,}0\times10^{10}\ \text{Pa}$ y del aluminio
$7{,}0\times10^{10}\ \text{Pa}$.

## Problema 1

Una varilla de acero de $4\ \text{m}$ de longitud y $0{,}5\ \text{cm}^2$ de
sección se estira $0{,}2\ \text{cm}$ bajo la acción de una tensión de
$12\,000\ \text{N}$. ¿Cuál es el módulo de Young para este acero?

{{< details "Solución" >}}

$$
Y = \frac{F L}{A\,\Delta L} = \frac{(12\,000)(4)}{(0{,}5\times10^{-4})(0{,}2\times10^{-2})} = 4{,}8\times10^{11}\ \text{Pa}
$$

Es más del doble del valor usual del acero, cercano a
$2\times10^{11}\ \text{Pa}$.

{{< /details >}}

## Problema 2

El límite de elasticidad de un cable de acero de elevador es
$40\,000\ \text{lb/pulg}^2$. Calcule la aceleración máxima hacia arriba que
puede darse a un elevador que pesa $2\ \text{Tm}$, sostenido por un cable cuya
sección es $0{,}5\ \text{pulg}^2$, si el esfuerzo no ha de exceder en $1/4$ del
límite de elasticidad.

{{< details "Solución" >}}

Se toma $2\ \text{Tm} = 2000\ \text{kg}$ y se entiende que el esfuerzo no pasa
de la cuarta parte del límite, $10\,000\ \text{lb/pulg}^2$. La tensión máxima es

$$
T = (10\,000)(0{,}5) = 5000\ \text{lb} = 2{,}224\times10^{4}\ \text{N}
$$

Con $T - mg = ma$:

$$
a = \frac{T}{m} - g = \frac{2{,}224\times10^{4}}{2000} - 9{,}8 = 1{,}32\ \text{m/s}^2
$$

{{< /details >}}

## Problema 3

Una cuerda de nylon utilizada por los montañistas se alarga $1{,}5\ \text{m}$
bajo la acción del peso de un escalador de $80\ \text{kg}$. Si la cuerda tiene
$50\ \text{m}$ de longitud y $9\ \text{mm}$ de diámetro, ¿cuál es el módulo de
Young para este material? Si el coeficiente de Poisson para el nylon es $0{,}2$,
calcule el cambio que experimenta el diámetro bajo la acción de este esfuerzo.

{{< details "Solución" >}}

El área es $A = \pi(4{,}5\times10^{-3})^2 = 6{,}36\times10^{-5}\ \text{m}^2$ y
la deformación, $\varepsilon = 1{,}5/50 = 0{,}030$.

$$
Y = \frac{mg/A}{\varepsilon} = \frac{(80)(9{,}8)}{(6{,}36\times10^{-5})(0{,}030)} = 4{,}11\times10^{8}\ \text{Pa}
$$

$$
\Delta d = -\nu\,\varepsilon\,d = -(0{,}2)(0{,}030)(9\ \text{mm}) = -0{,}054\ \text{mm}
$$

{{< /details >}}

## Problema 4

Un bíceps relajado requiere de una fuerza de magnitud $25\ \text{N}$ para que se
alargue $5\ \text{cm}$. El mismo músculo tiene un alargamiento igual que el caso
anterior para una tensión máxima de magnitud $500\ \text{N}$. Calcule el módulo
de Young para el tejido muscular en ambos casos. Sugerencia: considere el
músculo como un cilindro uniforme de $0{,}2\ \text{m}$ de longitud y
$50\ \text{cm}^2$ de sección.

{{< details "Solución" >}}

La deformación es $\varepsilon = 0{,}05/0{,}2 = 0{,}25$ en ambos casos.

$$
Y_{\text{relajado}} = \frac{25}{(50\times10^{-4})(0{,}25)} = 2{,}0\times10^{4}\ \text{Pa}
$$

$$
Y_{\text{tenso}} = \frac{500}{(50\times10^{-4})(0{,}25)} = 4{,}0\times10^{5}\ \text{Pa}
$$

{{< /details >}}

## Problema 5

Un alambre de cobre de $4\ \text{m}$ de longitud y $1{,}0\ \text{mm}$ de
diámetro se somete a una prueba mecánica. Para mantenerlo tirante se le aplica
inicialmente una carga de $20\ \text{N}$. En una escala en el extremo inferior
del alambre se leen las elongaciones:

| Cargas adicionales (N) | Lectura en la escala (cm) |
| ---------------------- | ------------------------- |
| 0                      | 3,02                      |
| 10                     | 3,07                      |
| 20                     | 3,12                      |
| 30                     | 3,17                      |
| 40                     | 3,22                      |
| 50                     | 3,27                      |
| 60                     | 3,32                      |
| 70                     | 4,27                      |

- **a)** Construya una gráfica ubicando en la abscisa los aumentos de longitud y
  en las ordenadas las cargas adicionales.
- **b)** Calcule el valor del módulo de Young.
- **c)** ¿Cuál es el esfuerzo en el límite elástico?

{{< details "Solución" >}}

**a)** Los puntos están sobre una recta hasta los $60\ \text{N}$. Con
$70\ \text{N}$ el alambre se alarga mucho más.

{{< svg src="cobre.typ" alt="Carga adicional en función del aumento de longitud: recta hasta 60 N y 0,30 cm, y un último punto en 70 N y 1,25 cm" >}}

**b)** En la parte recta, cada $10\ \text{N}$ alargan el alambre
$0{,}05\ \text{cm}$. El área es $A = \pi(0{,}5\times10^{-3})^2 =
7{,}85\times10^{-7}\ \text{m}^2$.

$$
Y = \frac{\Delta F\,L}{A\,\Delta L} = \frac{(10)(4)}{(7{,}85\times10^{-7})(5\times10^{-4})} = 1{,}02\times10^{11}\ \text{Pa}
$$

**c)** El último punto de la recta corresponde a una carga total de $60 + 20 =
80\ \text{N}$:

$$
\sigma = \frac{80}{7{,}85\times10^{-7}} = 1{,}02\times10^{8}\ \text{Pa}
$$

El límite real está entre las cargas de $80\ \text{N}$ y $90\ \text{N}$.

{{< /details >}}

## Problema 6

Un alambre de acero está sujeto por su extremo superior y cuelga verticalmente.

- **a)** ¿Qué carga puede soportar sin pasar el límite de proporcionalidad?
- **b)** ¿Cuánto se alargará el alambre bajo esta carga?
- **c)** ¿Cuál es la carga máxima que puede soportar?

El alambre de acero tiene las características siguientes:

- Longitud: $5\ \text{m}$
- Sección transversal: $0{,}05\ \text{cm}^2$
- Módulo de Young: $18\times10^{10}\ \text{Pa}$
- Coeficiente de rigidez: $6\times10^{10}\ \text{Pa}$
- Límite de elasticidad: $3{,}6\times10^{8}\ \text{Pa}$
- Esfuerzo de ruptura: $7{,}2\times10^{8}\ \text{Pa}$

{{< details "Solución" >}}

**a)** Con el límite dado:

$$
F = (3{,}6\times10^{8})(0{,}05\times10^{-4}) = 1800\ \text{N}
$$

**b)** El alargamiento es

$$
\Delta L = \frac{\sigma L}{Y} = \frac{(3{,}6\times10^{8})(5)}{18\times10^{10}} = 0{,}010\ \text{m} = 1\ \text{cm}
$$

**c)** Con el esfuerzo de ruptura:

$$
F_{\text{máx}} = (7{,}2\times10^{8})(0{,}05\times10^{-4}) = 3600\ \text{N}
$$

{{< /details >}}

## Problema 7

Responda:

- **a)** ¿Cuál es la carga máxima que puede soportar un alambre de aluminio de
  $0{,}1\ \text{cm}$ de diámetro sin sobrepasar el límite de proporcionalidad de
  $8\times10^{7}\ \text{Pa}$?
- **b)** Si el alambre tenía inicialmente $5\ \text{m}$ de longitud, ¿cuánto es
  el alargamiento por la acción de esta carga?
- **c)** ¿Cuánto varía el diámetro bajo la acción de esta carga?

{{< details "Solución" >}}

**a)** El área es $7{,}85\times10^{-7}\ \text{m}^2$:

$$
F = (8\times10^{7})(7{,}85\times10^{-7}) = 62{,}8\ \text{N}
$$

**b)** La deformación es $\varepsilon = 8\times10^{7}/7{,}0\times10^{10} =
1{,}14\times10^{-3}$, y

$$
\Delta L = (1{,}14\times10^{-3})(5\ \text{m}) = 5{,}7\ \text{mm}
$$

**c)** Con el coeficiente de Poisson del aluminio, $\nu \approx 0{,}33$:

$$
\Delta d = -\nu\,\varepsilon\,d = -(0{,}33)(1{,}14\times10^{-3})(1\ \text{mm}) = -3{,}8\times10^{-4}\ \text{mm}
$$

{{< /details >}}

## Problema 8

Un bloque de masa $5\ \text{kg}$ pende de un alambre de acero en posición
vertical de $0{,}5\ \text{m}$ de largo y $0{,}004\ \text{cm}^2$ de sección
transversal. Del extremo inferior de este bloque cuelga otro alambre de acero
similar que soporta un bloque de masa $10\ \text{kg}$ (desprecie la masa del
alambre). En cada alambre, calcule:

- **a)** La deformación longitudinal.
- **b)** Su alargamiento.

{{< details "Solución" >}}

El alambre inferior sostiene $10\ \text{kg}$ y el superior, los dos bloques:
$15\ \text{kg}$. El área es $4\times10^{-7}\ \text{m}^2$.

**a)** Las deformaciones son

$$
\varepsilon_{\text{inf}} = \frac{(10)(9{,}8)}{(4\times10^{-7})(2{,}0\times10^{11})} = 1{,}23\times10^{-3}
$$

$$
\varepsilon_{\text{sup}} = \frac{(15)(9{,}8)}{(4\times10^{-7})(2{,}0\times10^{11})} = 1{,}84\times10^{-3}
$$

**b)** Al multiplicar por $0{,}5\ \text{m}$ se obtienen $0{,}61\ \text{mm}$ para
el inferior y $0{,}92\ \text{mm}$ para el superior.

{{< /details >}}

## Problema 9

Un bloque de masa de $15\ \text{kg}$, sujeto a un extremo de un alambre de acero
cuya longitud sin estirar es de $0{,}5\ \text{m}$, gira en un círculo vertical
con una velocidad angular de magnitud $0{,}2\ \text{rad/s}$ en el punto más bajo
de su trayectoria. La sección transversal del alambre es $0{,}02\ \text{cm}^2$.
Calcule el alargamiento del alambre cuando el bloque se encuentra en el punto
más bajo de su trayectoria.

{{< details "Solución" >}}

En el punto más bajo, $T - mg = m\omega^2 L$:

$$
T = 15\left[9{,}8 + (0{,}2)^2(0{,}5)\right] = 147{,}3\ \text{N}
$$

$$
\Delta L = \frac{T L}{A Y} = \frac{(147{,}3)(0{,}5)}{(0{,}02\times10^{-4})(2{,}0\times10^{11})} = 1{,}84\times10^{-4}\ \text{m} = 0{,}184\ \text{mm}
$$

{{< /details >}}

## Problema 10

Un alambre de cobre de $8\ \text{m}$ de longitud y otro de acero de
$4\ \text{m}$ de longitud, con una sección transversal cada uno de
$0{,}5\ \text{cm}^2$, están unidos por sus extremos y se someten a una tensión
de $500\ \text{N}$.

- **a)** ¿Cuál es la variación de longitud que experimenta cada alambre?
- **b)** ¿Cuál es la energía potencial elástica del sistema?

{{< details "Solución" >}}

**a)** El esfuerzo es el mismo en los dos: $\sigma = 500/(0{,}5\times10^{-4}) =
1{,}0\times10^{7}\ \text{Pa}$.

$$
\Delta L_{\text{Cu}} = \frac{(1{,}0\times10^{7})(8)}{1{,}1\times10^{11}} = 0{,}727\ \text{mm}
$$

$$
\Delta L_{\text{acero}} = \frac{(1{,}0\times10^{7})(4)}{2{,}0\times10^{11}} = 0{,}20\ \text{mm}
$$

**b)** La energía es el trabajo de la fuerza, que crece en proporción al
alargamiento:

$$
U = \frac{1}{2}F\,(\Delta L_{\text{Cu}} + \Delta L_{\text{acero}}) = \frac{1}{2}(500)(9{,}27\times10^{-4}) = 0{,}232\ \text{J}
$$

{{< /details >}}

## Problema 11

(Fuera de aula, 1) Una varilla de cobre de $2\ \text{m}$ de longitud y
$2{,}0\ \text{cm}^2$ de sección transversal se une en un extremo a otra de acero
de longitud $L$ y $0{,}1\ \text{cm}^2$ de sección transversal. La varilla
resultante se somete en sus extremos a tracciones iguales y opuestas de
$3\times10^{4}\ \text{N}$.

- **a)** Halle la longitud $L$ de la varilla de acero, si los alargamientos de
  ambas varillas son iguales.
- **b)** ¿Cuál es el esfuerzo de cada varilla?
- **c)** ¿Cuál es la deformación de cada varilla?

**Nota:** con estos datos el esfuerzo en el acero es mayor que el de ruptura de
casi todos los aceros. El cálculo supone que la varilla sigue siendo elástica.

{{< details "Solución" >}}

**b)** Los esfuerzos son

$$
\sigma_{\text{Cu}} = \frac{3\times10^{4}}{2{,}0\times10^{-4}} = 1{,}5\times10^{8}\ \text{Pa}, \qquad \sigma_{\text{acero}} = \frac{3\times10^{4}}{0{,}1\times10^{-4}} = 3{,}0\times10^{9}\ \text{Pa}
$$

**c)** Las deformaciones son

$$
\varepsilon_{\text{Cu}} = \frac{1{,}5\times10^{8}}{1{,}1\times10^{11}} = 1{,}36\times10^{-3}, \qquad \varepsilon_{\text{acero}} = \frac{3{,}0\times10^{9}}{2{,}0\times10^{11}} = 1{,}5\times10^{-2}
$$

**a)** Si los alargamientos son iguales, $\varepsilon_{\text{Cu}}(2\ \text{m}) =
\varepsilon_{\text{acero}}L$:

$$
L = \frac{(1{,}36\times10^{-3})(2)}{1{,}5\times10^{-2}} = 0{,}18\ \text{m}
$$

{{< /details >}}

## Problema 12

(Fuera de aula, 2) Una varilla de $1{,}05\ \text{m}$ de longitud, cuyo peso es
despreciable, está sostenida en sus extremos por los alambres $A$ y $B$ de igual
longitud, como muestra la figura. La sección transversal de $A$ es
$1\ \text{mm}^2$, la de $B$ es $2\ \text{mm}^2$. El módulo de Young del alambre
$A$ es $24\times10^{10}\ \text{Pa}$ y el de $B$ es $16\times10^{10}\ \text{Pa}$.
¿En qué punto de la barra ha de suspenderse un peso $W$ para producir:

- **a)** igual esfuerzo en $A$ y $B$?
- **b)** igual deformación en $A$ y $B$?

{{< svg src="varilla.typ" alt="Varilla horizontal colgada del techo por dos alambres, A a la izquierda y B a la derecha, con un peso mg suspendido cerca de A" >}}

{{< details "Solución" >}}

Sea $x$ la distancia del peso al alambre $A$. Los momentos respecto de ese
extremo dan $T_B L = W x$, con $T_A + T_B = W$. Entonces

$$
x = L\,\frac{T_B}{T_A + T_B}
$$

**a)** Con igual esfuerzo, $T_A/1 = T_B/2$, es decir, $T_B = 2T_A$:

$$
x = \frac{2}{3}(1{,}05) = 0{,}70\ \text{m}
$$

**b)** Con igual deformación, $\dfrac{T_A}{(24)(1)} = \dfrac{T_B}{(16)(2)}$, es
decir, $T_B = \dfrac{4}{3}T_A$:

$$
x = \frac{4}{7}(1{,}05) = 0{,}60\ \text{m}
$$

Las dos distancias se miden desde $A$.

{{< /details >}}

## Problema 13

(Fuera de aula, 3) Una barra de longitud $L$, sección transversal $A$ y módulo
de Young $Y$ está sometida a una tensión $F$. Designando por $Q$ el esfuerzo de
la barra y por $P$ la deformación relativa, deduzca la expresión de la energía
potencial elástica, por unidad de volumen, de la barra en función de $Q$ y $P$.

{{< details "Solución" >}}

La fuerza que alarga la barra una cantidad $x$ es $YAx/L$. El trabajo hasta el
alargamiento $\Delta L$ es

$$
U = \int_0^{\Delta L}\frac{YA}{L}\,x\,dx = \frac{1}{2}\,\frac{YA}{L}(\Delta L)^2 = \frac{1}{2}F\,\Delta L
$$

Al dividir entre el volumen $AL$:

$$
u = \frac{1}{2}\,\frac{F}{A}\,\frac{\Delta L}{L} = \frac{1}{2}QP
$$

{{< /details >}}

## Problema 14

(Fuera de aula, 4) Para que se cumplan las condiciones de seguridad necesarias,
determinado cable de elevador debe tener un esfuerzo máximo de
$10\,000\ \text{lb/pulg}^2$. Si tiene que sostener un elevador cargado con un
peso total de $4\,000\ \text{lb}$, con una aceleración máxima hacia arriba de
$5\ \text{pies/s}^2$, ¿cuál debe ser el diámetro del cable?

{{< details "Solución" >}}

Con $g = 32\ \text{pies/s}^2$, la tensión máxima es

$$
T = W\left(1 + \frac{a}{g}\right) = 4000\left(1 + \frac{5}{32}\right) = 4625\ \text{lb}
$$

El área necesaria es $A = 4625/10\,000 = 0{,}4625\ \text{pulg}^2$, y el diámetro

$$
d = \sqrt{\frac{4A}{\pi}} = 0{,}77\ \text{pulg} = 1{,}95\ \text{cm}
$$

{{< /details >}}

## Problema 15

(Fuera de aula, 5) Una barra de acero de sección cuadrada, de $0{,}2\ \text{cm}$
de lado y $5\ \text{m}$ de longitud, se estira cuando se aplican en sus extremos
fuerzas de $400\ \text{N}$. Determine el esfuerzo, la deformación, el
alargamiento total y la fracción que indique la variación de espesor de la
barra.

{{< details "Solución" >}}

$$
\sigma = \frac{400}{(0{,}2\times10^{-2})^2} = 1{,}0\times10^{8}\ \text{Pa}, \qquad \varepsilon = \frac{1{,}0\times10^{8}}{2{,}0\times10^{11}} = 5{,}0\times10^{-4}
$$

$$
\Delta L = (5{,}0\times10^{-4})(5\ \text{m}) = 2{,}5\ \text{mm}
$$

Con el coeficiente de Poisson del acero, $\nu \approx 0{,}28$, el espesor $e$
cambia en la fracción

$$
\frac{\Delta e}{e} = -\nu\,\varepsilon = -1{,}4\times10^{-4}
$$

{{< /details >}}

## Problema 16

(Fuera de aula, 6) Dos varillas redondas, una de acero y otra de latón, se unen
por sus extremos. Cada varilla tiene $0{,}5\ \text{m}$ de longitud y
$2\ \text{cm}$ de diámetro. La combinación se somete a tensiones de
$5\,000\ \text{N}$.

- **a)** ¿Cuál es la deformación de cada varilla?
- **b)** ¿Cuál es el alargamiento de cada varilla?
- **c)** ¿Cuál es la variación del diámetro de cada una?

{{< details "Solución" >}}

El esfuerzo es el mismo en las dos: $\sigma = 5000/(\pi\,0{,}01^2) =
1{,}59\times10^{7}\ \text{Pa}$.

**a)** Las deformaciones son

$$
\varepsilon_{\text{acero}} = \frac{1{,}59\times10^{7}}{2{,}0\times10^{11}} = 7{,}96\times10^{-5}, \qquad \varepsilon_{\text{latón}} = \frac{1{,}59\times10^{7}}{9{,}0\times10^{10}} = 1{,}77\times10^{-4}
$$

**b)** Al multiplicar por $0{,}5\ \text{m}$ se obtienen $0{,}040\ \text{mm}$
para el acero y $0{,}088\ \text{mm}$ para el latón.

**c)** Con $\nu \approx 0{,}28$ para el acero y $\nu \approx 0{,}35$ para el
latón, el diámetro disminuye

$$
|\Delta d_{\text{acero}}| = (0{,}28)(7{,}96\times10^{-5})(20\ \text{mm}) = 4{,}5\times10^{-4}\ \text{mm}
$$

$$
|\Delta d_{\text{latón}}| = (0{,}35)(1{,}77\times10^{-4})(20\ \text{mm}) = 1{,}24\times10^{-3}\ \text{mm}
$$

{{< /details >}}

## Problema 17

(Fuera de aula, 7) Una muestra de aceite que tiene un volumen inicial de
$1\,000\ \text{cm}^3$ se somete a una presión de $12\times10^{5}\ \text{Pa}$, y
el volumen disminuye en $0{,}3\ \text{cm}^3$.

- **a)** ¿Cuál es el módulo de compresibilidad de la sustancia?
- **b)** ¿Cuál es su coeficiente de compresibilidad?

{{< details "Solución" >}}

**a)** El módulo es

$$
B = -\frac{\Delta p}{\Delta V/V} = \frac{12\times10^{5}}{0{,}3/1000} = 4{,}0\times10^{9}\ \text{Pa}
$$

**b)** El coeficiente es su inverso:

$$
\kappa = \frac{1}{B} = 2{,}5\times10^{-10}\ \text{Pa}^{-1}
$$

{{< /details >}}

## Problema 18

(Fuera de aula, 8) Se mide el coeficiente de compresibilidad del sodio
observando el desplazamiento del pistón dentro de un cilindro cuando se le
aplica una fuerza $F$. El sodio está sumergido en un aceite que llena el
cilindro por debajo del pistón. Se supone que el pistón y las paredes son
perfectamente rígidos, y que no hay rozamiento ni fugas de aceite. Calcule el
coeficiente de compresibilidad del sodio en función de la fuerza aplicada $F$,
del desplazamiento $x$ del pistón, del área $A$ de este, del volumen inicial
$V_0$ del aceite, del volumen inicial $v_0$ del sodio y del coeficiente de
compresibilidad $\kappa_0$ del aceite.

{{< details "Solución" >}}

La presión $p = F/A$ se transmite al aceite y al sodio. El volumen que barre el
pistón es la suma de lo que se reduce cada uno:

$$
Ax = \kappa_0 V_0\,p + \kappa\,v_0\,p
$$

Al despejar:

$$
\kappa = \frac{1}{v_0}\left(\frac{A^2 x}{F} - \kappa_0 V_0\right)
$$

{{< /details >}}

## Problema 19

(Fuera de aula, 9) Dos bandas metálicas se mantienen unidas en sus extremos por
cuatro remaches, de $0{,}5\ \text{cm}$ de diámetro cada uno. ¿Cuál es la tensión
máxima que puede ejercer la banda remachada, si el esfuerzo por cizalladura
sobre los remaches no ha de exceder de $6\times10^{8}\ \text{Pa}$? Suponga que
cada remache soporta una cuarta parte de la carga.

{{< details "Solución" >}}

El área de cada remache es $\pi(0{,}25\times10^{-2})^2 =
1{,}96\times10^{-5}\ \text{m}^2$:

$$
F = 4(6\times10^{8})(1{,}96\times10^{-5}) = 4{,}71\times10^{4}\ \text{N}
$$

{{< /details >}}

## Problema 20

(Fuera de aula, 10) Calcule la masa por metro cúbico de agua del océano
Pacífico, a una profundidad de $500\ \text{m}$, donde la presión es de unos
$5{,}0\times10^{6}\ \text{Pa}$. La densidad en la superficie es
$1{,}03\times10^{3}\ \text{kg/m}^3$.

{{< details "Solución" >}}

Con el módulo de compresibilidad del agua, $B \approx
2{,}2\times10^{9}\ \text{Pa}$:

$$
\rho \approx \rho_0\left(1 + \frac{\Delta p}{B}\right) = 1030\left(1 + \frac{5{,}0\times10^{6}}{2{,}2\times10^{9}}\right) = 1032\ \text{kg/m}^3
$$

La densidad aumenta solo un $0{,}23\%$.

{{< /details >}}

## Problema 21

(Fuera de aula, 11) Halle el coeficiente de compresibilidad del acero en
atmósferas recíprocas y compárelo con el del agua. ¿Cuál de las dos sustancias
se puede comprimir con más facilidad?

{{< details "Solución" >}}

Con $B \approx 1{,}6\times10^{11}\ \text{Pa}$ para el acero y
$2{,}2\times10^{9}\ \text{Pa}$ para el agua, y $1\ \text{atm} =
1{,}013\times10^{5}\ \text{Pa}$:

$$
\kappa_{\text{acero}} = \frac{1{,}013\times10^{5}}{1{,}6\times10^{11}} = 6{,}3\times10^{-7}\ \text{atm}^{-1}
$$

$$
\kappa_{\text{agua}} = \frac{1{,}013\times10^{5}}{2{,}2\times10^{9}} = 4{,}6\times10^{-5}\ \text{atm}^{-1}
$$

El agua se comprime unas 70 veces más que el acero con la misma presión.

{{< /details >}}

## Problema 22

(Fuera de aula, 12) Un poste de acero de $15\ \text{cm}$ de diámetro y
$3\ \text{cm}$ de altura está colocado verticalmente y ha de soportar una carga
de $10\,000\ \text{kg}$.

- **a)** ¿Cuál es el esfuerzo del poste?
- **b)** ¿Cuál es la deformación?
- **c)** ¿Cuál es la variación de longitud de este?

**Nota:** la hoja dice $3\ \text{cm}$ de altura. Es probable que quisiera decir
$3\ \text{m}$. La solución da los dos resultados.

{{< details "Solución" >}}

**a)** El área es $\pi(0{,}075)^2 = 1{,}77\times10^{-2}\ \text{m}^2$:

$$
\sigma = \frac{(10\,000)(9{,}8)}{1{,}77\times10^{-2}} = 5{,}55\times10^{6}\ \text{Pa}
$$

**b)** La deformación es

$$
\varepsilon = \frac{5{,}55\times10^{6}}{2{,}0\times10^{11}} = 2{,}77\times10^{-5}
$$

**c)** El poste se acorta $(2{,}77\times10^{-5})(0{,}03\ \text{m}) =
8{,}3\times10^{-7}\ \text{m}$. Si la altura fuera $3\ \text{m}$, se acortaría
$0{,}083\ \text{mm}$.

{{< /details >}}

## Problema 23

(Fuera de aula, 13) Una columna cilíndrica hueca de acero, de $5\ \text{m}$ de
altura, se acorta $0{,}03\ \text{cm}$ bajo la acción de una carga compresora de
$40\,000\ \text{kg}$. Si el radio interior del cilindro es $0{,}80$ veces el del
exterior, ¿cuál es el radio exterior?

{{< details "Solución" >}}

La deformación es $\varepsilon = 0{,}03\times10^{-2}/5 = 6\times10^{-5}$. El
área que se necesita es

$$
A = \frac{F}{Y\varepsilon} = \frac{(40\,000)(9{,}8)}{(2{,}0\times10^{11})(6\times10^{-5})} = 3{,}27\times10^{-2}\ \text{m}^2
$$

Como $A = \pi R^2(1 - 0{,}80^2) = 0{,}36\,\pi R^2$:

$$
R = \sqrt{\frac{3{,}27\times10^{-2}}{0{,}36\,\pi}} = 0{,}17\ \text{m}
$$

{{< /details >}}

## Problema 24

(Fuera de aula, 14) Una barra de sección transversal $A$ está sometida en sus
extremos a fuerzas tensoras $F$ iguales y opuestas. Considere un plano que corta
a la barra formando un ángulo $\theta$ con un plano vertical de la misma.

- **a)** ¿Cuál es el esfuerzo tensor (normal) en este plano, en función de $F$,
  $A$ y $\theta$?
- **b)** ¿Cuál es el esfuerzo cortante en el plano, en función de $F$, $A$ y
  $\theta$?
- **c)** ¿Para qué valor de $\theta$ es máximo el esfuerzo tensor?
- **d)** ¿Para qué valor de $\theta$ es máximo el esfuerzo cortante?

{{< details "Solución" >}}

La barra es horizontal, así que el plano vertical es su sección transversal. El
plano inclinado tiene área $A/\cos\theta$. La fuerza $F$ tiene una componente
normal $F\cos\theta$ y una tangencial $F\operatorname{sen}\theta$.

**a)** El esfuerzo normal es

$$
\sigma = \frac{F\cos\theta}{A/\cos\theta} = \frac{F}{A}\cos^2\theta
$$

**b)** El esfuerzo cortante es

$$
\tau = \frac{F\operatorname{sen}\theta}{A/\cos\theta} = \frac{F}{A}\operatorname{sen}\theta\cos\theta = \frac{F}{2A}\operatorname{sen} 2\theta
$$

**c)** El esfuerzo tensor es máximo para $\theta = 0$ y vale $F/A$.

**d)** El esfuerzo cortante es máximo para $\theta = 45°$ y vale $F/2A$.

{{< /details >}}

## Problema 25

(Fuera de aula, 15) Sea una placa cuadrada de acero de $10\ \text{cm}$ de lado y
$1\ \text{cm}$ de espesor. Encuentre la magnitud de la mínima fuerza que es
necesario aplicar sobre cada uno de sus cuatro lados para causar una deformación
por cizalladura de $0{,}01$.

{{< details "Solución" >}}

La fuerza actúa sobre un canto de área $(0{,}10)(0{,}01) =
1{,}0\times10^{-3}\ \text{m}^2$. Con el módulo de cizalladura del acero, $S
\approx 8{,}0\times10^{10}\ \text{Pa}$:

$$
F = S A\gamma = (8{,}0\times10^{10})(1{,}0\times10^{-3})(0{,}01) = 8{,}0\times10^{5}\ \text{N}
$$

{{< /details >}}

## Problema 26

(Fuera de aula, 16) Sea una placa cuadrada de aluminio de $0{,}2\ \text{m}$ de
lado. Se desea que al aplicar fuerzas iguales de $1{,}0\times10^{6}\ \text{N}$
sobre los cuatro cantos, la deformación por cizalladura resultante no sea mayor
que $0{,}01$. ¿Cuál es el espesor mínimo que debe tener la placa?

{{< details "Solución" >}}

Con el módulo de cizalladura del aluminio, $S \approx
2{,}6\times10^{10}\ \text{Pa}$, y el canto de área $(0{,}2)e$:

$$
e = \frac{F}{S\,\gamma\,(0{,}2)} = \frac{1{,}0\times10^{6}}{(2{,}6\times10^{10})(0{,}01)(0{,}2)} = 1{,}9\times10^{-2}\ \text{m} = 1{,}9\ \text{cm}
$$

{{< /details >}}
