---
title: "Sismos y tectónica de placas"
description:
  "Dónde ocurren los sismos, cómo se mueven las placas y por qué el Perú
  tiembla."
lead:
  "Dónde ocurren los sismos, cómo se mueven las placas y por qué el Perú
  tiembla."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 140
types: ["física"]
---

Casi todos los sismos están en franjas. Esas franjas dibujan los bordes de las
placas: son angostas en el océano y más anchas en los continentes. Este capítulo
sigue las clases 53 a 55.

## Las placas

La **litosfera** es la capa fría y rígida de arriba. Bajo el océano viejo llega
a unos 100 km de espesor. Está partida en placas que se mueven unos centímetros
por año sobre la astenosfera, que es más caliente y blanda. Hay cuatro clases de
borde:

| Borde         | Las placas                   | Sismos                                       |
| ------------- | ---------------------------- | -------------------------------------------- |
| Dorsal        | Se separan                   | Poco profundos, de falla normal              |
| Transformante | Se deslizan de lado          | Poco profundos, de falla de rumbo            |
| Subducción    | Se juntan y una baja         | De todos los tipos, hasta unos 700 km        |
| Colisión      | Se juntan y ninguna se hunde | Casi todos poco profundos, en una zona ancha |

La velocidad de una placa siempre se da respecto de otra.

## Rotaciones

Una placa rígida sobre una esfera solo puede girar alrededor de un eje que pasa
por el centro. El eje corta la superficie en el **polo de Euler**. Piensa en un
disco que gira: el centro no se mueve y el borde es lo más rápido. En la esfera,
un sitio a un ángulo $\gamma$ del polo está a la distancia
$a\,\text{sen}\,\gamma$ del eje, y

$$
\vec v = \vec\omega\times\vec r, \qquad v = \omega a\,\text{sen}\,\gamma. \tag{1}
$$

Es cero en el polo y máxima a 90°. Si $\vec\omega$ sale de la Tierra en el polo,
la placa gira en sentido antihorario vista desde arriba. En componentes, para un
sitio de latitud $\lambda$ y longitud $\mu$ y un polo en $(\theta, \phi)$:

$$
\begin{aligned}
v_N &= a\omega\cos\theta\,\text{sen}(\mu - \phi),\\
v_E &= a\omega\left[\text{sen}\,\theta\cos\lambda - \cos\theta\,\text{sen}\,\lambda\cos(\mu - \phi)\right].
\end{aligned} \tag{2}
$$

Las latitudes al sur y las longitudes al oeste son negativas.

**Ejemplo.** Medidas de GPS dan para Nazca respecto de Sudamérica un polo en
56.19° N, 90.93° O y 0.588° por millón de años
([Jarrin y otros, 2022](https://hal.science/hal-03850477)). Frente a Lima,
$\lambda = -12°$ y $\mu = -77.5°$. De (2) salen 8.4 mm/año al norte y 60.5
mm/año al este. Nazca avanza 61 mm/año respecto de Sudamérica, casi hacia el
este.

Las fallas transformantes siguen círculos alrededor del polo. Por eso su
dirección sirve para encontrarlo.

## El fondo del mar se enfría

En una dorsal sube manto caliente. La placa se aleja y se enfría desde arriba.
La distancia a la dorsal funciona como un reloj.

**Paso 1: el calor.** Por cada metro cuadrado pasa un calor $k\,\partial
T/\partial z$ hacia arriba. Una capa se enfría si sale más calor del que entra.
Eso da la **ecuación del calor**:

$$
\frac{\partial T}{\partial t} = \kappa\,\frac{\partial^2T}{\partial z^2},
$$

con $\kappa$ la difusividad térmica, en m²/s.

**Paso 2: una sola variable.** Con $\kappa$ y $t$ solo se arma una longitud,
$\sqrt{\kappa t}$. Prueba $T = f(\eta)$, con $\eta = z/2\sqrt{\kappa t}$. La
ecuación queda $f'' = -2\eta f'$.

**Paso 3: resuelve.** Entonces $f'$ es proporcional a $e^{-\eta^2}$. Su integral
es la **función error**, que vale 0 en 0 y tiende a 1. Con 0 °C en la superficie
y $T_m$ en el manto,

$$
T(z, t) = T_m\,\text{erf}\left(\frac{z}{2\sqrt{\kappa t}}\right). \tag{3}
$$

{{< svg src="isotermas.typ" alt="Profundidad contra edad de la placa. Las isotermas de 300, 700 y 1100 grados bajan como la raíz de la edad. La de 1100 llega a 53 kilómetros a los 25 millones de años y a 71 a los 45. Desde los 70 millones de años las líneas son punteadas." caption="Isotermas de una placa oceánica que se enfría, con $T_m = 1350$ °C y $\kappa = 10^{-6}$ m²/s. La parte punteada ya no describe bien el océano." >}}

Cada isoterma baja como $\sqrt t$: la placa se engrosa.

**Ejemplo.** La isoterma de 1100 °C está a 53 km cuando la placa tiene 25
millones de años y a 71 km cuando tiene 45.

### Lo que se puede medir

**El flujo de calor.** Es $k\,\partial T/\partial z$ en la superficie:

$$
q = \frac{kT_m}{\sqrt{\pi\kappa t}}. \tag{4}
$$

**La profundidad del mar.** Hacen falta dos ideas más.

- La roca fría se contrae. Si se enfría $\Delta T$, su densidad aumenta
  $\alpha_T\rho_m\Delta T$, con $\alpha_T$ la expansión térmica.
- La placa flota. Bajo la dorsal y bajo una placa vieja, dos columnas de la
  misma altura pesan lo mismo. Es la **isostasia**. La columna vieja tiene roca
  más densa, y lo compensa con más agua y menos roca.

{{< svg src="columnas.typ" alt="Dos columnas de la misma altura. La de la dorsal es solo roca caliente. La de la placa vieja tiene agua arriba, de altura s, y debajo roca fría y densa que pasa poco a poco a roca caliente." caption="Dos columnas que pesan lo mismo. El agua reemplaza roca y compensa el peso de la roca fría." >}}

Si el fondo baja $s$ respecto de la dorsal, el balance es

$$
(\rho_m - \rho_a)s = \int_0^\infty\alpha_T\rho_m(T_m - T)\,dz.
$$

La integral de $1 - \text{erf}\,\eta$ entre cero e infinito es $1/\sqrt\pi$, y
$dz = 2\sqrt{\kappa t}\,d\eta$. Entonces

$$
s(t) = \frac{2\alpha_T\rho_mT_m}{\rho_m - \rho_a}\sqrt{\frac{\kappa t}{\pi}}. \tag{5}
$$

**Ejemplo.** Con $\alpha_T = 3\times10^{-5}$ K⁻¹, $\rho_m = 3300$ y $\rho_a =
1030$ kg/m³, el fondo baja 1.9 km en 25 millones de años. Con $k = 3.3$ W/(m·K),
el flujo de calor es de 89 mW/m².

Pasados unos 70 millones de años el fondo casi deja de bajar. La explicación
usual es que el manto da calor a la placa desde abajo y limita su espesor.

## Subducción

La placa fría es más densa que el manto y se hunde en él. Ese peso es la mayor
de las fuerzas que mueven las placas. Una buena parte se gasta ahí mismo, contra
el manto viscoso y el contacto con la otra placa. También ayuda la pendiente de
las dorsales, porque la placa resbala desde ellas.

La placa se calienta despacio. Con 71 km de espesor, 61 mm/año y una pendiente
de 30° tarda 20 millones de años en llegar a 600 km. Su centro sigue unos 250 °C
más frío que el manto. Por eso es densa, rápida para las ondas y capaz de
romperse.

{{< svg src="subducción.typ" alt="Corte de una zona de subducción. La placa oceánica llega por la izquierda, se dobla en la fosa y baja bajo el continente. Hay sismos en el contacto entre placas, en la corteza del continente y a lo largo de la placa que baja. Un volcán está sobre el punto donde la placa pasa de 100 kilómetros." caption="Una zona de subducción hasta unos 300 km de profundidad. Los puntos son sismos." >}}

- **Poco profundos, hasta 70 km.** En el contacto entre las placas ocurren los
  sismos más grandes que existen, de falla inversa y buzamiento suave. También
  hay sismos dentro de cada placa.
- **Intermedios, de 70 a 300 km.** Ocurren dentro de la placa que baja. Muchos
  muestran que se estira a lo largo de la pendiente.
- **Profundos, de 300 a unos 700 km.** Muestran que se comprime a lo largo de la
  pendiente.

La franja inclinada de sismos se llama **zona de Wadati y Benioff**.

¿Por qué se estira arriba y se comprime abajo? Piensa en una barra pesada. Si
cuelga del techo, su peso la estira. Si se apoya en el piso, su peso la
comprime. Si la sostienen por los dos extremos, la mitad de arriba se estira y
la de abajo se comprime. La placa se parece a la tercera.

{{< svg src="barra.typ" alt="Tres barras verticales. La primera cuelga del techo y está toda en tensión. La segunda se apoya en el piso y está toda en compresión. La tercera está sostenida por los dos extremos: arriba hay tensión y abajo, compresión." caption="El esfuerzo en una barra depende de quién la sostiene." >}}

Entonces algo la sostiene desde abajo. Puede ser un manto inferior más viscoso
y, quizá, el [cambio de fase de 660
km]({{< relref "/apuntes/sismología/9-composición-del-interior" >}}), que se
retrasa en la roca fría.

Queda un problema. A 600 km la presión es de unos 21 GPa. Con un rozamiento de
0.6 harían falta 13 GPa de corte, y un sismo relaja unos pocos MPa. Una falla no
puede deslizar por rozamiento común. Se propone que ayudan el agua que sueltan
los minerales, en los intermedios, y un cambio de fase repentino del olivino, en
los profundos.

### El Perú

La placa de Nazca entra bajo Sudamérica. En el contacto ocurrieron el sismo de
Lima de 1746, el de Arequipa de 2001 y el de Pisco de 2007. El de Áncash de 1970
fue distinto: ocurrió dentro de la placa de Nazca, con falla normal. En la
corteza de los Andes hay sismos poco profundos y menores, que hacen mucho daño
si están cerca.

En el centro y el norte del Perú la placa baja, se pone casi horizontal cerca de
100 km de profundidad y avanza así cientos de kilómetros. Allí no queda manto
caliente encima y no hay volcanes activos. En el sur la placa baja con unos 30°
y sí los hay: el Misti y el Sabancaya, entre otros.

## Preguntas

**1.** Una placa baja con 30°. ¿A qué distancia horizontal de la fosa llega a
100 km de profundidad? ¿Qué esperas encontrar encima?

{{< details "Solución" >}}

$100/\tan30° = 173$ km. En la realidad es más, porque la placa empieza casi
horizontal. Si encima queda manto caliente, ahí está el arco volcánico: el agua
que suelta la placa baja el punto de fusión del manto.

{{< /details >}}

**2.** ¿Por qué solo hay sismos en una transformante entre los dos segmentos de
dorsal y no más allá?

{{< details "Solución" >}}

Entre los segmentos, los dos lados se mueven en sentidos opuestos. Más allá, los
dos lados pertenecen a la misma placa y van juntos. Queda una cicatriz en el
fondo del mar, sin deslizamiento.

{{< /details >}}

**3.** A 61 mm/año, ¿cuánto deslizamiento falta mover después de 280 años si el
contacto estuvo trabado por completo? ¿Es realista?

{{< details "Solución" >}}

$0.061(280) = 17$ m. Es el máximo posible. El contacto real está trabado solo en
parte, y otros sismos ya soltaron otra parte.

{{< /details >}}

**4.** Una placa de 45 millones de años llega a la fosa. ¿Cuánto más hondo está
el fondo que en la dorsal?

{{< details "Solución" >}}

De (5), con los datos del ejemplo, la profundidad crece como la raíz de la edad:
$1.87\sqrt{45/25} = 2.5$ km. Si la dorsal está a 2.6 km, el fondo está cerca de
5.1 km.

{{< /details >}}

**5.** ¿A qué ángulo del polo una placa se mueve a la mitad de su velocidad
máxima?

{{< details "Solución" >}}

De (1), $\text{sen}\,\gamma = 1/2$ y $\gamma = 30°$. Cerca del polo una misma
placa se mueve despacio y lejos, rápido.

{{< /details >}}
