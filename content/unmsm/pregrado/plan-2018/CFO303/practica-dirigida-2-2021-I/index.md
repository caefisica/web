---
title: "Física Molecular: práctica dirigida 2, 2021-I"
layout: "exam"
exam: "Práctica dirigida 2"
semester: "2021-I"
original: "https://drive.google.com/file/d/1rtbczuvTni-NiFgVWhe4mf30v8mXNif7/view"
date: 2026-12-22
draft: false
math: true
---

Discusión de problemas n.º 2, sobre estática de fluidos.

En las soluciones se usan $g = 9{,}8\ \text{m/s}^2$, $p_0 =
1{,}013\times10^{5}\ \text{Pa}$ y densidades de $1000\ \text{kg/m}^3$ para el
agua dulce y $1030\ \text{kg/m}^3$ para el agua de mar.

## Problema 1

Al comprar un bloque de madera de $5{,}0 \times 15{,}0 \times
30{,}0\ \text{cm}^3$ y masa $1{,}35\ \text{kg}$, el vendedor le dice que es
caoba. Para verificarlo usted calcula la densidad del bloque. ¿Qué valor tiene?

**Nota:** la hoja da las dimensiones en $\text{m}^3$. Con esa unidad el bloque
sería más ligero que el aire, así que se toman en centímetros.

{{< details "Solución" >}}

El volumen es $(5{,}0)(15{,}0)(30{,}0) = 2250\ \text{cm}^3$:

$$
\rho = \frac{1350\ \text{g}}{2250\ \text{cm}^3} = 0{,}60\ \text{g/cm}^3
$$

Está en el intervalo usual de la caoba, así que lo que dice el vendedor es
posible.

{{< /details >}}

## Problema 2

Se pide a un obrero traer una varilla cilíndrica de aluminio de
$76{,}2\ \text{cm}$ de largo y $2{,}34\ \text{cm}$ de diámetro. ¿Necesitará
transportarla en un carrito?

{{< details "Solución" >}}

Con la densidad del aluminio, $2{,}70\ \text{g/cm}^3$:

$$
m = \rho\,\pi r^2 L = (2{,}70)\,\pi(1{,}17)^2(76{,}2) = 885\ \text{g}
$$

No necesita el carrito: la varilla no llega a un kilogramo.

{{< /details >}}

## Problema 3

Una pelota de polo tiene $4{,}13\ \text{cm}$ de radio y masa
$0{,}126\ \text{kg}$. ¿Cuál es su densidad media?

{{< details "Solución" >}}

$$
\rho = \frac{0{,}126}{\frac{4}{3}\pi(0{,}0413)^3} = 427\ \text{kg/m}^3
$$

{{< /details >}}

## Problema 4

Se necesita una campana de buceo que resista la presión del agua de mar a
$600\ \text{m}$ de profundidad.

- **a)** ¿Cuál es la presión a dicha profundidad? (Considere la densidad del
  agua como constante).
- **b)** ¿Qué fuerza neta ejercen el agua al exterior y el aire interior sobre
  la ventana circular de $15{,}0\ \text{cm}$ de diámetro si la presión dentro de
  la campana es la que hay en la superficie del agua? (Desprecie la variación de
  la presión sobre la superficie de la ventana).

{{< details "Solución" >}}

**a)** La presión manométrica es

$$
p = \rho g h = (1030)(9{,}8)(600) = 6{,}06\times10^{6}\ \text{Pa}
$$

La presión absoluta es $p + p_0 = 6{,}16\times10^{6}\ \text{Pa}$.

**b)** La presión atmosférica se cancela, porque está a los dos lados:

$$
F = (6{,}06\times10^{6})\,\pi(0{,}075)^2 = 1{,}07\times10^{5}\ \text{N}
$$

{{< /details >}}

## Problema 5

Un coche Dodge Caravan pesa $16{,}5\ \text{N}$. Cada neumático tiene una presión
manométrica de $235\ \text{kPa}$.

- **a)** Calcule el área de contacto total de los neumáticos con el suelo
  (suponga que las paredes de los neumáticos son flexibles, de modo que la
  presión ejercida sobre el suelo es igual a la presión del aire en el interior
  del neumático).
- **b)** Repita el ítem anterior después de que el coche se carga con
  $9{,}1\ \text{kN}$ de pasajeros y carga.

**Nota:** el peso del coche debe ser $16{,}5\ \text{kN}$.

{{< details "Solución" >}}

**a)** La presión manométrica por el área sostiene el peso:

$$
A = \frac{16{,}5\times10^{3}}{235\times10^{3}} = 0{,}0702\ \text{m}^2
$$

**b)** Con la carga, el peso total es $25{,}6\ \text{kN}$:

$$
A = \frac{25{,}6\times10^{3}}{235\times10^{3}} = 0{,}109\ \text{m}^2
$$

{{< /details >}}

## Problema 6

El pistón de un elevador hidráulico para coches (gata) tiene $0{,}30\ \text{m}$
de diámetro de contacto. ¿Qué presión manométrica en $\text{atm}$ y en
$\text{Pa}$ se requiere para levantar un coche de $800\ \text{kg}$?

{{< details "Solución" >}}

$$
p = \frac{(800)(9{,}8)}{\pi(0{,}15)^2} = 1{,}11\times10^{5}\ \text{Pa} = 1{,}09\ \text{atm}
$$

{{< /details >}}

## Problema 7

Una estatua de latón sólido pesa $190\ \text{N}$ en el aire.

- **a)** ¿Cuál es su volumen?
- **b)** ¿Qué masa tiene la estatua?

{{< details "Solución" >}}

**b)** La masa es $m = 190/9{,}8 = 19{,}4\ \text{kg}$.

**a)** Con la densidad del latón, unos $8600\ \text{kg/m}^3$:

$$
V = \frac{19{,}4}{8600} = 2{,}25\times10^{-3}\ \text{m}^3
$$

{{< /details >}}

## Problema 8

Un bloque cúbico de madera de $10{,}0\ \text{cm}$ de lado flota en la interfase
aceite-agua con su superficie inferior $2{,}00\ \text{cm}$ por debajo de la
interfaz. $\rho_{\text{aceite}} = 750\ \text{kg/m}^3$.

- **a)** ¿Cuál es la presión manométrica en la superficie superior del bloque?
- **b)** ¿Cuál es la presión manométrica en la cara inferior del bloque?
- **c)** ¿Cuál es la masa del bloque?

**Nota:** el enunciado no da el espesor de la capa de aceite, que hace falta en
a) y b). La solución toma $10{,}0\ \text{cm}$, el valor del
[examen parcial 2](../examen-parcial-2-salazar-2021-i/).

{{< details "Solución" >}}

El bloque tiene $8{,}00\ \text{cm}$ en el aceite y $2{,}00\ \text{cm}$ en el
agua.

**a)** Con $10{,}0\ \text{cm}$ de aceite, la cara superior está a
$2{,}00\ \text{cm}$ de la superficie libre:

$$
p_{\text{sup}} = (750)(9{,}8)(0{,}0200) = 147\ \text{Pa}
$$

**b)** La cara inferior tiene encima todo el aceite y $2{,}00\ \text{cm}$ de
agua:

$$
p_{\text{inf}} = (750)(9{,}8)(0{,}100) + (1000)(9{,}8)(0{,}0200) = 931\ \text{Pa}
$$

**c)** La masa no depende del espesor del aceite. El peso es igual al empuje de
los dos líquidos:

$$
m = \left[(750)(0{,}0800) + (1000)(0{,}0200)\right](0{,}100)^2 = 0{,}80\ \text{kg}
$$

La diferencia de presiones da lo mismo: $(931 - 147)(0{,}0100)/9{,}8 =
0{,}80\ \text{kg}$.

{{< /details >}}

## Problema 9

Estime la densidad:

- **a)** del núcleo del átomo de hidrógeno, el cual consta de un protón como
  núcleo y un electrón girando alrededor de él.
- **b)** de una estrella de neutrones; se cree que un cuerpo celeste como este
  tiene un radio de solo $10\ \text{km}$ y una masa como la del Sol
  ($m_{\text{Sol}} = 2\times10^{30}\ \text{kg}$).

{{< details "Solución" >}}

**a)** El protón tiene masa $1{,}67\times10^{-27}\ \text{kg}$ y un radio del
orden de $1{,}2\times10^{-15}\ \text{m}$:

$$
\rho \approx \frac{1{,}67\times10^{-27}}{\frac{4}{3}\pi(1{,}2\times10^{-15})^3} \approx 2{,}3\times10^{17}\ \text{kg/m}^3
$$

**b)** Para la estrella:

$$
\rho = \frac{2\times10^{30}}{\frac{4}{3}\pi(1{,}0\times10^{4})^3} = 4{,}8\times10^{17}\ \text{kg/m}^3
$$

Las dos densidades son del mismo orden: la estrella de neutrones es tan densa
como un núcleo.

{{< /details >}}

## Problema 10

Halle el área de contacto de una ventosa de succión (vacío) en contacto con el
techo para que pueda soportar a tres niños de $25\ \text{kg}$ cada uno.

{{< details "Solución" >}}

Con vacío perfecto dentro de la ventosa, la fuerza de la atmósfera es $p_0A$:

$$
A = \frac{(3)(25)(9{,}8)}{1{,}013\times10^{5}} = 7{,}26\times10^{-3}\ \text{m}^2 = 72{,}6\ \text{cm}^2
$$

{{< /details >}}

## Problema 11

Determine la masa de la atmósfera terrestre, considerando que la presión
atmosférica normal es de $1{,}013\times10^{5}\ \text{Pa}$ ($R_{\text{Tierra}} =
6{,}38\times10^{6}\ \text{m}$).

{{< details "Solución" >}}

La presión en el suelo por el área de la Tierra es el peso de la atmósfera. Casi
todo el aire está a alturas mucho menores que el radio, así que $g$ se toma
constante:

$$
m = \frac{4\pi R^2 p_0}{g} = \frac{4\pi(6{,}38\times10^{6})^2(1{,}013\times10^{5})}{9{,}8} = 5{,}29\times10^{18}\ \text{kg}
$$

{{< /details >}}

## Problema 12

Una dama esperando a su amiguita se balancea sobre uno de sus tacones altos
(cada tacón tiene base circular de radio $0{,}5\ \text{cm}$). ¿Qué presión
ejerce ella sobre el piso? ($m_{\text{dama}} = 55\ \text{kg}$).

{{< details "Solución" >}}

$$
p = \frac{(55)(9{,}8)}{\pi(0{,}5\times10^{-2})^2} = 6{,}86\times10^{6}\ \text{Pa}
$$

Son unas 68 atmósferas.

{{< /details >}}

## Problema 13

¿A qué profundidad se encontrará un buzo en el Mar de Grau cuando esté
soportando una presión absoluta el triple que la presión atmosférica?

{{< details "Solución" >}}

De $p_0 + \rho g h = 3p_0$:

$$
h = \frac{2p_0}{\rho g} = \frac{2(1{,}013\times10^{5})}{(1030)(9{,}8)} = 20{,}1\ \text{m}
$$

{{< /details >}}

## Problema 14

Producto del fenómeno La Niña del año 1998, además de crecer en el desierto de
Sechura un gran bosque de algarrobos, en el norte peruano, se creó un lago que
la gente bautizó como "Lago La Niña". ¿Cuál habrá sido la presión en una zona
del lago donde la profundidad llegó seguramente a $7{,}5\ \text{m}$?

{{< details "Solución" >}}

La presión manométrica es

$$
p = \rho g h = (1000)(9{,}8)(7{,}5) = 7{,}35\times10^{4}\ \text{Pa}
$$

La absoluta es $7{,}35\times10^{4} + 1{,}013\times10^{5} =
1{,}75\times10^{5}\ \text{Pa}$.

{{< /details >}}

## Problema 15

Un medidor de presión, como el mostrado en la figura, está sumergido en agua. Si
el resorte tiene una constante elástica de $1\times10^{3}\ \text{Pa}$ y el
pistón tiene un diámetro de $2{,}5\ \text{cm}$, determine a qué profundidad el
resorte estará comprimido $0{,}5\ \text{cm}$.

{{< img src="medidor.png" alt="Recipiente con agua; a la profundidad h hay un cilindro cerrado con un pistón que comprime un resorte" >}}

**Nota:** la constante elástica debe estar en $\text{N/m}$.

{{< details "Solución" >}}

El medidor está al vacío por dentro o a la presión de la superficie, de modo que
el resorte equilibra la presión manométrica del agua: $\rho g h A = kx$.

$$
h = \frac{kx}{\rho g A} = \frac{(1\times10^{3})(0{,}5\times10^{-2})}{(1000)(9{,}8)\,\pi(1{,}25\times10^{-2})^2} = 1{,}04\ \text{m}
$$

{{< /details >}}

## Problema 16

Usted, como estudiante de física, construye un barómetro de agua; para
calibrarlo se va a orillas del Mar de Grau. ¿A qué altura llegará la columna de
agua?

{{< details "Solución" >}}

$$
h = \frac{p_0}{\rho g} = \frac{1{,}013\times10^{5}}{(1000)(9{,}8)} = 10{,}3\ \text{m}
$$

Con agua de mar serían $10{,}0\ \text{m}$. El vapor de agua sobre la columna la
baja un poco más.

{{< /details >}}

## Problema 17

Una masa atmosférica en una zona de la selva provoca que la columna de mercurio
en un barómetro caiga $15\ \text{mm}$. ¿Cuál es la presión atmosférica en la
zona?

{{< details "Solución" >}}

Si la columna estaba en el valor normal de $760\ \text{mm}$, queda en
$745\ \text{mm}$:

$$
p = \frac{745}{760}(1{,}013\times10^{5}) = 9{,}93\times10^{4}\ \text{Pa}
$$

{{< /details >}}

## Problema 18

Demuestre que aproximadamente el $11\%$ del volumen total de un iceberg está
sobre el nivel del agua ($\rho_{\text{agua de mar}} =
1{,}03\times10^{3}\ \text{kg/m}^3$, $\rho_{\text{hielo}} =
0{,}92\times10^{3}\ \text{kg/m}^3$).

{{< details "Solución" >}}

El peso del iceberg es igual al del agua que desplaza su parte sumergida:
$\rho_{\text{hielo}}V = \rho_{\text{agua}}V_{\text{sum}}$. La fracción que queda
fuera es

$$
1 - \frac{V_{\text{sum}}}{V} = 1 - \frac{\rho_{\text{hielo}}}{\rho_{\text{agua}}} = 1 - \frac{0{,}92}{1{,}03} = 0{,}107 \approx 11\%
$$

{{< /details >}}

## Problema 19

Un tubo en U contiene mercurio, como se ilustra en la figura (manómetro). Halle:

- **a)** La presión absoluta en la parte cerrada.
- **b)** La presión manométrica.

**Nota:** la hoja no trae la figura, así que faltan las alturas del mercurio.

## Problema 20

Evangelista Torricelli (1608-1647, físico italiano) desarrolla el barómetro de
mercurio que hasta hoy se sigue utilizando. Blaise Pascal (1623-1662,
científico, matemático y filósofo francés) duplicó el barómetro de Torricelli
usando vino tinto de Burdeos como líquido de trabajo, de densidad
$0{,}984\times10^{3}\ \text{kg/m}^3$.

- **a)** ¿A qué altura llegó la columna del vino? Considere una presión
  atmosférica normal.
- **b)** ¿Esperaría que el vacío generado arriba de la columna sea tan bueno
  como el que se obtiene con el mercurio?

{{< details "Solución" >}}

**a)** La altura es

$$
h = \frac{1{,}013\times10^{5}}{(984)(9{,}8)} = 10{,}5\ \text{m}
$$

**b)** No. El agua y el alcohol del vino se evaporan y llenan el espacio con
vapor, cuya presión a temperatura ambiente es de miles de pascales. La del vapor
de mercurio es menor que $1\ \text{Pa}$.

{{< /details >}}

## Problema 21

Arquímedes (Siracusa, 287-212 a. C.) fue físico, matemático e inventor griego,
quizá el más grande científico de la antigüedad. Hierón II, rey de Siracusa, le
encargó comprobar si una corona que el soberano había mandado hacer a un orfebre
era realmente de oro, sin destruir la pieza. Alguien extraoficialmente dice que
la corona tenía una masa de $0{,}5\ \text{kg}$ y un volumen de
$185\ \text{cm}^3$. Discuta si la corona era de oro puro.

{{< details "Solución" >}}

$$
\rho = \frac{500\ \text{g}}{185\ \text{cm}^3} = 2{,}70\ \text{g/cm}^3
$$

El oro tiene $19{,}3\ \text{g/cm}^3$. Con esos datos la corona no era de oro: su
densidad es la del aluminio, un metal que entonces no se conocía. Una corona de
oro de $0{,}5\ \text{kg}$ ocuparía solo $26\ \text{cm}^3$.

{{< /details >}}

## Problema 22

Un cubo de madera de $20\ \text{cm}$ de lado y densidad
$0{,}65\times10^{3}\ \text{kg/m}^3$ flota sobre agua. Determine:

- **a)** La longitud medida desde la parte superior del cubo hasta el nivel del
  agua.
- **b)** La cantidad de plomo que se debe agregar sobre el bloque para que este
  quede al ras del agua.

{{< details "Solución" >}}

**a)** La parte sumergida es $0{,}65$ de la altura. Fuera quedan $0{,}35(20) =
7\ \text{cm}$.

**b)** El plomo debe pesar lo mismo que el agua que desplaza esa parte al
hundirse:

$$
m = (1000)(0{,}20)^2(0{,}07) = 2{,}8\ \text{kg}
$$

{{< /details >}}

## Problema 23

En un tubo en forma de U abierto en ambos extremos se vierte agua; luego, por
uno de sus brazos se agrega una columna de altura $6\ \text{cm}$ de kerosene.
Halle la diferencia de altura de los niveles de ambos brazos
($\rho_{\text{kerosene}} = 0{,}82\times10^{3}\ \text{kg/m}^3$).

{{< details "Solución" >}}

En la frontera entre el kerosene y el agua, la presión es la misma que en el
otro brazo al mismo nivel. El agua está allí a una altura $h_a$ sobre ese nivel:

$$
\rho_a h_a = \rho_k(6\ \text{cm}) \;\Rightarrow\; h_a = 0{,}82(6) = 4{,}92\ \text{cm}
$$

La diferencia entre los niveles es $6 - 4{,}92 = 1{,}08\ \text{cm}$. El kerosene
queda más alto.

{{< /details >}}

## Problema 24

Un dinamómetro, en el aire, cuando pende de él un cuerpo sólido marca
$5{,}0\ \text{N}$. Cuando el cuerpo se introduce completamente en agua, el
dinamómetro marca $3{,}5\ \text{N}$. Halle la densidad del cuerpo.

{{< details "Solución" >}}

El empuje es $5{,}0 - 3{,}5 = 1{,}5\ \text{N}$, y es el peso de un volumen igual
de agua:

$$
\rho = \rho_{\text{agua}}\frac{5{,}0}{1{,}5} = 3{,}3\times10^{3}\ \text{kg/m}^3
$$

{{< /details >}}

## Problema 25

Una piscina de fondo plano de dimensiones $30\ \text{m}$ por $10\ \text{m}$ se
llena de agua a una profundidad de $2\ \text{m}$. Halle:

- **a)** La fuerza total, debida al agua, sobre el fondo de la piscina.
- **b)** La fuerza sobre la cara lateral.
- **c)** La fuerza sobre la cara frontal.

{{< details "Solución" >}}

**a)** Sobre el fondo:

$$
F = \rho g h A = (1000)(9{,}8)(2)(300) = 5{,}88\times10^{6}\ \text{N}
$$

En una pared vertical de largo $L$ la presión crece con la profundidad, y la
fuerza es $\int_0^h \rho g y\,L\,dy = \dfrac{1}{2}\rho g h^2 L$.

**b)** En la cara lateral, $L = 30\ \text{m}$:

$$
F = \frac{1}{2}(1000)(9{,}8)(2)^2(30) = 5{,}88\times10^{5}\ \text{N}
$$

**c)** En la cara frontal, $L = 10\ \text{m}$, y $F =
1{,}96\times10^{5}\ \text{N}$.

{{< /details >}}

## Problema 26

Un globo está diseñado para soportar una masa total $M$ (globo vacío más carga)
y se llena de helio a presión atmosférica.

- **a)** Demuestre que el volumen del globo debe ser por lo menos de $V =
  M/(\rho_{\text{aire}} - \rho_{\text{helio}})$. Desprecie el volumen de la
  carga.
- **b)** Halle el radio que debe tener el globo cuando $M = 2\,000\ \text{kg}$.

{{< details "Solución" >}}

**a)** El globo sube si el empuje del aire es por lo menos igual al peso del
conjunto:

$$
\rho_{\text{aire}}Vg \ge Mg + \rho_{\text{helio}}Vg \;\Rightarrow\; V \ge \frac{M}{\rho_{\text{aire}} - \rho_{\text{helio}}}
$$

**b)** Con $\rho_{\text{aire}} = 1{,}29\ \text{kg/m}^3$ y $\rho_{\text{helio}} =
0{,}179\ \text{kg/m}^3$, a $0\ \text{°C}$ y $1\ \text{atm}$:

$$
V = \frac{2000}{1{,}29 - 0{,}179} = 1{,}80\times10^{3}\ \text{m}^3
$$

$$
r = \left(\frac{3V}{4\pi}\right)^{1/3} = 7{,}5\ \text{m}
$$

{{< /details >}}

## Problema 27

Un tazón semiesférico, de masa despreciable y diámetro $12\ \text{cm}$, flota al
ras en el mar azul-verde cuando dentro de él se encuentra una rana. Halle la
masa de la rana ($\rho_{\text{agua de mar}} = 1{,}35\ \text{g/cm}^3$).

{{< details "Solución" >}}

El tazón desplaza todo su volumen:

$$
m = \rho\,\frac{2}{3}\pi r^3 = (1{,}35)\,\frac{2}{3}\pi(6)^3 = 611\ \text{g}
$$

La densidad del enunciado es mayor que la del mar real, unos
$1{,}03\ \text{g/cm}^3$.

{{< /details >}}

## Problema 28

Un bloque de metal de masa $10\ \text{kg}$, de base cuadrada de lado
$10\ \text{cm}$ y altura $12\ \text{cm}$, que pende de un dinamómetro, se
sumerge en agua hasta que la superficie superior se encuentra a $5\ \text{cm}$
del nivel del agua.

- **a)** Halle las fuerzas sobre las superficies superior e inferior del bloque.
- **b)** ¿Cuál es la lectura del dinamómetro?
- **c)** Demuestre que la fuerza de empuje es igual a la diferencia de las
  fuerzas que actúan sobre la pared superior y sobre la pared inferior del
  bloque.

{{< details "Solución" >}}

**a)** El área de cada cara es $0{,}010\ \text{m}^2$, y las caras están a $5$ y
$17\ \text{cm}$ de profundidad. Las fuerzas debidas al agua son

$$
F_{\text{sup}} = (1000)(9{,}8)(0{,}05)(0{,}010) = 4{,}9\ \text{N}
$$

$$
F_{\text{inf}} = (1000)(9{,}8)(0{,}17)(0{,}010) = 16{,}7\ \text{N}
$$

Con la presión atmosférica se suma $p_0A = 1013\ \text{N}$ a cada una.

**b)** El dinamómetro sostiene el peso menos la fuerza neta del agua:

$$
T = (10)(9{,}8) - (16{,}7 - 4{,}9) = 86{,}2\ \text{N}
$$

**c)** El empuje es el peso del agua desplazada:

$$
E = \rho g V = (1000)(9{,}8)(0{,}010)(0{,}12) = 11{,}8\ \text{N}
$$

En general, $F_{\text{inf}} - F_{\text{sup}} = \rho g(h_2 - h_1)A = \rho gV$,
que es el mismo valor.

{{< /details >}}
