---
title: "Física Molecular: práctica dirigida 5, 2021-I"
layout: "exam"
exam: "Práctica dirigida 5"
semester: "2021-I"
original: "https://drive.google.com/file/d/1DZLPGBpsiTSPHzHnbUA7EHDrfjSLOGtl/view"
date: 2026-12-22
draft: false
math: true
---

Discusión de problemas n.º 5, sobre temperatura y calor.

## Problema 1

Trace una gráfica de $T_F$ versus $T_C$. Indique si habrá algún valor donde
$T_F = T_C$.

{{< details "Solución" >}}

La relación es una recta de pendiente $9/5$:

$$
T_F = \frac{9}{5}T_C + 32
$$

{{< svg src="escalas.typ" alt="Recta de la temperatura Fahrenheit en función de la Celsius, que corta a la recta de temperaturas iguales en menos 40 grados" >}}

Con $T_F = T_C = T$ queda $T = \dfrac{9}{5}T + 32$, de donde $T = -40$. Las dos
escalas marcan lo mismo a $-40\ \text{°C} = -40\ \text{°F}$.

{{< /details >}}

## Problema 2

Un turista viaja al Cuzco, controla su temperatura corporal y comprueba que es
$98{,}6\ \text{°F}$ y que la temperatura del aire libre es $3\ \text{°F}$. ¿Cuál
es la diferencia de temperaturas cuerpo-aire en grados centígrados? ¿Cuál fue la
temperatura de ambos en grados centígrados y kelvin?

{{< details "Solución" >}}

Para el cuerpo y para el aire:

$$
T_{\text{cuerpo}} = \frac{5}{9}(98{,}6 - 32) = 37{,}0\ \text{°C} = 310{,}2\ \text{K}
$$

$$
T_{\text{aire}} = \frac{5}{9}(3 - 32) = -16{,}1\ \text{°C} = 257{,}0\ \text{K}
$$

La diferencia es $53{,}1\ \text{°C}$, que también son $53{,}1\ \text{K}$.

{{< /details >}}

## Problema 3

Un termómetro de gas a volumen constante se calibra midiendo las presiones
correspondientes en los puntos de solidificación y ebullición del agua pura en
condición normal de la presión atmosférica. Ambos valores se encuentran en la
relación $P_{100}/P_0 = 1{,}35$. Con esta observación determine la temperatura
del cero absoluto en la escala centígrada.

{{< details "Solución" >}}

La presión es una función lineal de la temperatura, $P = P_0(1 + \beta T)$. Del
dato, $1 + 100\beta = 1{,}35$, así que $\beta = 0{,}0035\ \text{°C}^{-1}$. El
cero absoluto es donde $P = 0$:

$$
T = -\frac{1}{\beta} = -\frac{1}{0{,}0035} = -286\ \text{°C}
$$

Con la relación $1{,}366$, la de un gas ideal, se obtiene $-273\ \text{°C}$.

{{< /details >}}

## Problema 4

Una barra de cobre mide $50{,}00\ \text{cm}$ de longitud cuando se mide con una
cinta de acero a $10\ \text{°C}$. ¿Cuál será la longitud medida a
$30\ \text{°C}$?

{{< details "Solución" >}}

La barra y la cinta se dilatan. Con $\alpha_{\text{Cu}} =
17\times10^{-6}\ \text{°C}^{-1}$ y $\alpha_{\text{acero}} =
12\times10^{-6}\ \text{°C}^{-1}$, la lectura cambia según la diferencia:

$$
L' = L\,\frac{1 + \alpha_{\text{Cu}}\Delta T}{1 + \alpha_{\text{acero}}\Delta T} \approx L\left[1 + (\alpha_{\text{Cu}} - \alpha_{\text{acero}})\Delta T\right]
$$

$$
L' = 50{,}00\left[1 + (5\times10^{-6})(20)\right] = 50{,}005\ \text{cm}
$$

Esto supone que la cinta también pasa de $10\ \text{°C}$ a $30\ \text{°C}$.

{{< /details >}}

## Problema 5

Una cantidad de alambre de cobre tiene una longitud de $400\ \text{m}$. Calcule
el cambio fraccional en su longitud debido a un cambio de temperatura de
$10\ \text{°C}$ a $30\ \text{°C}$.

{{< details "Solución" >}}

$$
\frac{\Delta L}{L} = \alpha\,\Delta T = (17\times10^{-6})(20) = 3{,}4\times10^{-4}
$$

El alambre se alarga $(3{,}4\times10^{-4})(400\ \text{m}) = 0{,}136\ \text{m}$.

{{< /details >}}

## Problema 6

La densidad de un aro a $20\ \text{°C}$ es $19{,}30\ \text{g/cm}^2$. Encuentre
su densidad a $190\ \text{°C}$.

**Nota:** $19{,}30$ es la densidad del oro en $\text{g/cm}^3$. Es probable que
la hoja quisiera decir "oro" en lugar de "aro".

{{< details "Solución" >}}

La masa no cambia y el volumen crece con $\beta = 3\alpha$. Para el oro,
$\alpha = 14{,}2\times10^{-6}\ \text{°C}^{-1}$:

$$
\rho' = \frac{\rho}{1 + 3\alpha\,\Delta T} = \frac{19{,}30}{1 + 3(14{,}2\times10^{-6})(170)} = 19{,}16\ \text{g/cm}^3
$$

{{< /details >}}

## Problema 7

El calor específico de determinada sustancia es $C(T) = C_1 + C_2T^2$, donde $T$
está en $\text{°C}$, y $C_1$ y $C_2$ son constantes. Halle la cantidad de calor
$\Delta Q$ por unidad de masa necesaria para elevar la temperatura de la
sustancia desde $0\ \text{°C}$ hasta $10\ \text{°C}$. Si se supone que el calor
específico a la temperatura de $5\ \text{°C}$ proporciona una buena aproximación
dentro del intervalo de temperatura, obtenga una expresión para el error que se
causa en el cálculo de $\Delta Q$ utilizando esta aproximación.

{{< details "Solución" >}}

El calor exacto por unidad de masa es

$$
\Delta Q = \int_0^{10}(C_1 + C_2T^2)\,dT = 10\,C_1 + \frac{1000}{3}C_2
$$

Con el calor específico a $5\ \text{°C}$, $C(5) = C_1 + 25\,C_2$:

$$
\Delta Q' = 10\,C(5) = 10\,C_1 + 250\,C_2
$$

El error absoluto y el relativo son

$$
\Delta Q - \Delta Q' = \frac{250}{3}C_2 = 83{,}3\,C_2
$$

$$
\frac{\Delta Q - \Delta Q'}{\Delta Q} = \frac{25\,C_2}{3\,C_1 + 100\,C_2}
$$

{{< /details >}}

## Problema 8

Uno de ustedes desea medir la masa de una vasija de cobre de manera particular.
Para ello vierte $5\ \text{kg}$ de agua a $70\ \text{°C}$ en el recipiente, que
inicialmente estaba a una temperatura de $10\ \text{°C}$. Luego encuentra que la
temperatura final del agua y la vasija es $66\ \text{°C}$. A partir de esta
información, determine la masa del recipiente de cobre. ¿Se habrá cometido algún
error? ¿Qué comentario le suscita esta fuente de error en este caso?

{{< details "Solución" >}}

El calor que pierde el agua lo gana la vasija. Con $c_{\text{agua}} = 4186$ y
$c_{\text{Cu}} = 387\ \text{J/(kg °C)}$:

$$
m_{\text{Cu}} = \frac{(5)(4186)(70 - 66)}{(387)(66 - 10)} = 3{,}9\ \text{kg}
$$

El cálculo supone que nada de calor pasa al aire. Una parte del calor que perdió
el agua sí se va al ambiente, y aquí se atribuye al cobre. Por eso la masa
verdadera es menor que la calculada. Además, el agua solo baja $4\ \text{°C}$,
así que un error de $0{,}5\ \text{°C}$ en una lectura cambia el resultado en más
del $10\%$.

{{< /details >}}

## Problema 9

Se coloca un trozo de hielo de masa $100\ \text{g}$ a $-20\ \text{°C}$ en un
calorímetro de cobre de $300\ \text{g}$ y se vierten en este $300\ \text{g}$ de
agua a $30\ \text{°C}$. Determine la temperatura final del sistema. ¿Queda
hielo, agua o una mezcla?

{{< details "Solución" >}}

Se toma el calorímetro a la temperatura del hielo, $-20\ \text{°C}$, y
$c_{\text{hielo}} = 2090$, $c_{\text{Cu}} = 387\ \text{J/(kg °C)}$ y $L_f =
3{,}34\times10^{5}\ \text{J/kg}$.

El agua, al enfriarse hasta $0\ \text{°C}$, entrega

$$
Q = (0{,}300)(4186)(30) = 3{,}77\times10^{4}\ \text{J}
$$

Para llevar el hielo y el cobre hasta $0\ \text{°C}$ hacen falta

$$
Q_1 = (0{,}100)(2090)(20) + (0{,}300)(387)(20) = 6{,}5\times10^{3}\ \text{J}
$$

Quedan $3{,}12\times10^{4}\ \text{J}$ para fundir hielo. Fundirlo todo pide
$3{,}34\times10^{4}\ \text{J}$, así que no alcanza:

$$
m_{\text{fundido}} = \frac{3{,}12\times10^{4}}{3{,}34\times10^{5}} = 0{,}093\ \text{kg}
$$

La temperatura final es $0\ \text{°C}$, con una mezcla de unos $393\ \text{g}$
de agua y $7\ \text{g}$ de hielo.

{{< /details >}}

## Problema 10

Un calorímetro de cobre de $300\ \text{g}$ de masa contiene $100\ \text{g}$ de
hielo. El sistema está inicialmente a $0\ \text{°C}$. Si se introducen al
calorímetro $50\ \text{g}$ de vapor (a $1\ \text{atm}$ de presión), determine la
temperatura final del contenido.

{{< details "Solución" >}}

Se comprueba primero si el vapor alcanza para llevar todo a $100\ \text{°C}$.
Fundir el hielo y calentar el agua y el cobre pide

$$
Q = (0{,}100)(3{,}34\times10^{5}) + (0{,}100)(4186)(100) + (0{,}300)(387)(100) = 8{,}69\times10^{4}\ \text{J}
$$

El vapor entrega al condensarse hasta $(0{,}050)(2{,}26\times10^{6}) =
1{,}13\times10^{5}\ \text{J}$, que es más. Basta con que se condense una parte:

$$
m = \frac{8{,}69\times10^{4}}{2{,}26\times10^{6}} = 0{,}0385\ \text{kg}
$$

La temperatura final es $100\ \text{°C}$. Quedan $138{,}5\ \text{g}$ de agua
líquida y $11{,}5\ \text{g}$ de vapor.

{{< /details >}}
