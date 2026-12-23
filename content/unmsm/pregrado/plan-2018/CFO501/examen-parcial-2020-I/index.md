---
title: "Óptica: examen parcial 2020-I"
layout: "exam"
exam: "Examen parcial"
semester: "2020-I"
original: "https://drive.google.com/file/d/1h3LfAQPg3RrmjyfIu8BoQnbbSIwp8e5V/view"
date: 2026-12-22
draft: false
math: true
---

Examen para resolver en casa, con entrega el 31 de julio a las 10:00.

## Problema 1

**Qué oscila y qué se transporta.** Cuando la luz (u otra radiación
electromagnética) se desplaza a través de una región dada, ¿qué es lo que oscila
y qué es lo que se transporta?

{{< details "Solución" >}}

Oscilan los campos eléctrico $\vec{E}$ y magnético $\vec{B}$, perpendiculares
entre sí y, en el vacío, a la dirección de propagación. Se transportan energía y
cantidad de movimiento. No se transporta materia y no hace falta un medio.

{{< /details >}}

## Problema 2

**Del aire al agua.** ¿Existe algún ángulo crítico en el cual la luz se refleje
totalmente del aire al agua? Explique.

{{< details "Solución" >}}

No. La reflexión total exige pasar de un medio de índice mayor a uno de índice
menor. Del aire al agua,

$$
\operatorname{sen}\theta_t = \frac{\operatorname{sen}\theta_i}{1{,}33} \leq 0{,}75
$$

Siempre existe un rayo refractado, con $\theta_t \leq 48{,}8^\circ$. Ese valor
es el ángulo crítico del camino inverso, del agua al aire.

{{< /details >}}

## Problema 3

**Un plástico con índice menor que uno.** Un vendedor intenta venderle a un
alumno de óptica un nuevo tipo de plástico transparente para realizar
experimentos de polarización, donde su índice de refracción es menor a uno. ¿Qué
le respondería el alumno?

{{< details "Solución" >}}

Que no le cree. Como $n = c/v$, un índice menor que uno significa que la luz
visible avanza en el plástico con una velocidad de fase mayor que $c$. Los
plásticos transparentes tienen índices entre $1{,}3$ y $1{,}7$ en el visible.

Un índice algo menor que uno sí aparece en otras condiciones, como en los rayos
X o en un plasma. Ahí tampoco se viola la relatividad, porque la señal no viaja
con la velocidad de fase.

{{< /details >}}

## Problema 4

**Magnitudes de una onda plana.** Explique si la magnitud del vector de
Poynting, la densidad de energía $u_E$, la densidad de energía $u_B$ y la
intensidad de la onda son constantes para una onda plana electromagnética.

{{< details "Solución" >}}

En una onda plana armónica con polarización lineal, $E = E_0\cos(kx-\omega t)$ y
$B = E/c$. Entonces

$$
u_E = \tfrac{1}{2}\varepsilon_0E^2 = u_B = \frac{B^2}{2\mu_0}, \qquad S = \varepsilon_0c\,E_0^2\cos^2(kx-\omega t)
$$

Las tres magnitudes cambian con la posición y el tiempo, entre cero y su máximo.
La intensidad es el promedio temporal de $S$,

$$
I = \langle S\rangle = \tfrac{1}{2}\varepsilon_0c\,E_0^2
$$

y sí es constante, porque la amplitud de una onda plana no disminuye con la
distancia.

{{< /details >}}

## Problema 5

**La energía de las franjas oscuras.** Considere una franja oscura en un patrón
de interferencia al cual casi no llega energía luminosa. La luz proveniente de
ambas rendijas llega a este punto, pero las ondas se cancelan. ¿A dónde va la
energía? Explique su respuesta.

{{< details "Solución" >}}

Va a las franjas brillantes. Con dos rendijas iguales de intensidad $I_0$,

$$
I = 4I_0\cos^2\frac{\delta}{2}
$$

En los máximos llega $4I_0$, el doble de lo que darían dos fuentes sin
interferencia, y en los mínimos llega cero. El promedio sobre la pantalla es
$2I_0$. La interferencia redistribuye la energía y no la destruye.

{{< /details >}}

## Problema 6

**Anteojos para hacer fuego.** Un niño recibe su primer par de anteojos y trata
de prender fuego a un pequeño montón de hojas enfocando la luz solar. Por más
que lo intente, la luz no se enfocará. ¿Cuál cree que podría ser el problema?

{{< details "Solución" >}}

El niño debe de ser miope. La miopía se corrige con lentes divergentes, que
abren los rayos del Sol y solo forman una imagen virtual. Para concentrar la luz
hace falta una lente convergente, como la de los anteojos para hipermetropía.

{{< /details >}}

## Problema 7

**Franjas entre los dedos.** Si coloca sus dedos extendidos y los junta mirando
una fuente de luz a través de las rendijas entre ellos, verá franjas débiles que
aparecen entre sus dedos. ¿Esto se debe a interferencia o difracción? Explique
su respuesta.

{{< details "Solución" >}}

Se debe a la difracción. Cada espacio entre dos dedos actúa como una sola
rendija angosta, y las franjas son los mínimos y máximos de esa rendija. No
hacen falta dos rendijas para verlas.

En el fondo el fenómeno es el mismo: las ondas que salen de los distintos puntos
de la abertura interfieren entre sí. Se llama difracción cuando esas ondas
provienen de una misma abertura.

{{< /details >}}

## Problema 8

**El vidrio que desaparece.** Se coloca un vaso pequeño que contiene aceite
vegetal dentro de un vaso de vidrio más grande, y el espacio entre los dos
también se llena con aceite vegetal. Si mira a través del vidrio externo y el
aceite, el vidrio interno ya no es visible. Explique esta desaparición del
vidrio interior.

{{< details "Solución" >}}

Un objeto transparente se ve porque refleja y desvía la luz en sus bordes. El
aceite vegetal y el vidrio tienen casi el mismo índice, cerca de $1{,}47$. Entre
ellos la luz no se desvía y la reflexión, que a incidencia normal vale

$$
R = \left(\frac{n_1-n_2}{n_1+n_2}\right)^2
$$

es casi nula. Sin reflexión ni refracción, el ojo no distingue el vaso interior.

{{< /details >}}

## Problema 9

**Reflexión en el ángulo de Brewster.** ¿Qué le sucede a la luz natural cuando
se refleja desde una superficie no conductora en el ángulo de Brewster?

{{< details "Solución" >}}

La luz reflejada sale con polarización lineal completa, con $\vec{E}$
perpendicular al plano de incidencia, es decir, paralelo a la superficie. La
componente paralela al plano de incidencia no se refleja. En ese ángulo,
$\tan\theta_B = n_2/n_1$ y los rayos reflejado y refractado son perpendiculares.
La luz transmitida queda polarizada solo en parte.

{{< /details >}}

## Problema 10

**Láser sobre vidrio.** Un haz de luz láser incide sobre una placa de vidrio
($n_{\text{vidrio}} = 1{,}6$). Para que la luz reflejada tenga una polarización
lineal máxima, ¿cuál es el ángulo de refracción para la luz transmitida?
Explique.

{{< details "Solución" >}}

La polarización es máxima en el ángulo de Brewster:

$$
\theta_B = \arctan 1{,}6 = 58{,}0^\circ
$$

Ahí el rayo refractado es perpendicular al reflejado, así que

$$
\theta_t = 90^\circ - \theta_B = 32{,}0^\circ
$$

La ley de Snell da el mismo valor: $\operatorname{sen}58{,}0^\circ/1{,}6 =
\operatorname{sen}32{,}0^\circ$.

{{< /details >}}

## Problema 11

**Foco y puntero láser.** Compare la irradiancia de un foco de luz de $60{,}0$ W
con la de un puntero láser de $5{,}00$ mW que proyecta un punto de $4{,}00$ mm
de diámetro, a la misma distancia de $1{,}00$ m. ¿Cuál es la dependencia de la
irradiancia del foco con la distancia?

{{< details "Solución" >}}

Se supone que el foco emite los 60 W como radiación, igual en todas las
direcciones:

$$
I_f = \frac{P}{4\pi r^2} = \frac{60{,}0}{4\pi(1{,}00)^2} = 4{,}77\ \text{W/m}^2
$$

$$
I_l = \frac{5{,}00\times10^{-3}}{\pi(2{,}00\times10^{-3})^2} = 398\ \text{W/m}^2
$$

El láser tiene una irradiancia unas 83 veces mayor con una potencia 12 000 veces
menor. La irradiancia del foco cae como $1/r^2$. La del láser casi no cambia con
la distancia, porque su haz apenas se abre.

{{< /details >}}

## Problema 12

**Energía y cantidad de movimiento.** Una onda electromagnética plana tiene un
flujo de energía de 750 W/m². Una superficie rectangular plana, con dimensiones
de 50 cm por 100 cm, se encuentra en un plano perpendicular a la dirección de
propagación de la onda plana. Si la superficie absorbe la mitad de la energía y
refleja la otra mitad, calcule: a) la energía total absorbida por la superficie
en un tiempo de un minuto y b) la cantidad de movimiento absorbida en este
tiempo.

{{< details "Solución" >}}

a) Sobre la superficie de $0{,}50$ m² llegan 375 W. En 60 s,

$$
U_a = \tfrac{1}{2}(375)(60) = 1{,}13\times10^4\ \text{J}
$$

b) La parte absorbida entrega $U_a/c$. La reflejada invierte su sentido y
entrega el doble, $2U_r/c$. Como $U_r = U_a$,

$$
p = \frac{U_a}{c} + \frac{2U_a}{c} = \frac{3(1{,}13\times10^4)}{3{,}00\times10^8} = 1{,}13\times10^{-4}\ \text{kg·m/s}
$$

De ese total, la luz absorbida aporta solo $3{,}75\times10^{-5}$ kg·m/s.

{{< /details >}}

## Problema 13

**Desplazamiento en un vidrio.** En la figura se muestra un rayo de luz que pasa
a través de un pedazo de vidrio. El rayo se desplaza hacia la izquierda en
relación con la ruta original a medida que sale del vidrio ($n_{\text{vidrio}} =
1{,}4$). Encuentre la distancia $x$. El ángulo incidente es de $50^\circ$ y el
vidrio tiene 10 cm de espesor.

{{< svg src="vidrio.typ" alt="Rayo que entra a 50 grados en un vidrio de 10 cm de espesor. La distancia x se mide sobre la cara inferior, entre el punto de salida y la prolongación del rayo original" >}}

{{< details "Solución" >}}

Dentro del vidrio,

$$
\operatorname{sen}\theta_t = \frac{\operatorname{sen}50^\circ}{1{,}4} \quad\Rightarrow\quad \theta_t = 33{,}2^\circ
$$

La distancia $x$ se mide sobre la cara inferior:

$$
x = (10\ \text{cm})(\tan50^\circ - \tan33{,}2^\circ) = 5{,}4\ \text{cm}
$$

{{< /details >}}

## Problema 14

**Dos altavoces.** Dos altavoces de audio están conectados a la misma fuente de
onda sinusoidal, como se muestra en la figura. Los altavoces están separados por
$0{,}8$ m. ¿Qué longitud de onda están produciendo si hay una interferencia
destructiva en un punto de 3 m directamente en frente de uno de los altavoces?
¿Cuál es la longitud de onda que produce una diferencia de fase de $60^\circ$
entre las ondas en el mismo punto?

{{< svg src="altavoces.typ" alt="Dos altavoces conectados a una misma fuente sinusoidal, cada uno con su onda" >}}

{{< details "Solución" >}}

Se toman los $0{,}8$ m como la separación perpendicular a la línea que une el
altavoz con el punto. La diferencia de caminos es

$$
\Delta = \sqrt{3^2 + 0{,}8^2} - 3 = 0{,}105\ \text{m}
$$

Hay interferencia destructiva si $\Delta = (m+\tfrac{1}{2})\lambda$. La mayor
longitud de onda posible, con $m = 0$, es

$$
\lambda = 2\Delta = 0{,}21\ \text{m}
$$

Una diferencia de fase de $60^\circ$ es un sexto de ciclo:

$$
\frac{\Delta}{\lambda} = \frac{60^\circ}{360^\circ} \quad\Rightarrow\quad \lambda = 6\Delta = 0{,}63\ \text{m}
$$

{{< /details >}}

## Problema 15

**Dos longitudes de onda.** Un haz de luz contiene dos longitudes de onda, una
de las cuales es de 400 nm. El haz se pasa a través de una rejilla de difracción
y la franja brillante de quinto orden para la luz de 400 nm cae sobre el tercer
orden para la otra longitud de onda. ¿Cuál es la otra longitud de onda y de qué
color es?

{{< details "Solución" >}}

Las dos franjas comparten el ángulo, así que $5(400\ \text{nm}) = 3\lambda$ y

$$
\lambda = 667\ \text{nm}
$$

Es luz roja.

{{< /details >}}
