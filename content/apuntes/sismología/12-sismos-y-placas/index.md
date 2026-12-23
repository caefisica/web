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
weight: 120
types: ["física"]
---

Casi todos los sismos están en franjas angostas. Esas franjas dibujan los bordes
de las placas. Este capítulo sigue las clases 53 a 55.

## Las placas

La **litosfera** es la capa fría y rígida, de unos 100 km de espesor. Está
partida en placas que se mueven unos centímetros por año sobre la astenosfera.
Hay tres clases de borde:

| Borde         | Las placas  | Sismos                                |
| ------------- | ----------- | ------------------------------------- |
| Dorsal        | Se separan  | Poco profundos, de falla normal       |
| Transformante | Se deslizan | Poco profundos, de falla de rumbo     |
| Subducción    | Se juntan   | De todos los tipos, hasta unos 700 km |

## Rotaciones

Una placa rígida sobre una esfera solo puede girar alrededor de un eje que pasa
por el centro. El eje corta la superficie en el **polo de Euler**. La velocidad
en un sitio $\vec r$ es

$$
\vec v = \vec\omega\times\vec r, \qquad v = \omega a\,\text{sen}\,\gamma, \tag{1}
$$

con $\gamma$ el ángulo entre el sitio y el polo. Es cero en el polo y máxima a
90°. En componentes, para un sitio de latitud $\lambda$ y longitud $\mu$ y un
polo en $(\theta, \phi)$:

$$
\begin{aligned}
v_N &= a\omega\cos\theta\,\text{sen}(\mu - \phi),\\
v_E &= a\omega\left[\text{sen}\,\theta\cos\lambda - \cos\theta\,\text{sen}\,\lambda\cos(\mu - \phi)\right].
\end{aligned} \tag{2}
$$

**Ejemplo.** Medidas de GPS dan para Nazca respecto de Sudamérica un polo en
56.19° N, 90.93° O y 0.588° por millón de años
([Jarrin y otros, 2022](https://hal.science/hal-03850477)). Frente a Lima, en
12° S y 77.5° O, (2) da 8.4 mm/año al norte y 60.5 mm/año al este. Nazca avanza
61 mm/año casi hacia el este.

Las fallas transformantes siguen círculos alrededor del polo. Por eso su
dirección sirve para encontrarlo.

## El fondo del mar se enfría

En una dorsal sube manto caliente. La placa se aleja y se enfría desde arriba.
Con $t$ la edad, $\kappa$ la difusividad térmica y $T_m$ la temperatura del
manto, la temperatura es

$$
T(z, t) = T_m\,\text{erf}\left(\frac{z}{2\sqrt{\kappa t}}\right). \tag{3}
$$

Cada isoterma baja como $\sqrt t$. La placa se engrosa, se vuelve más densa y se
hunde.

{{< svg src="isotermas.typ" alt="Profundidad contra edad de la placa. Las isotermas de 300, 700 y 1100 grados bajan como la raíz de la edad. La de 1100 llega a 53 kilómetros a los 25 millones de años y a 94 a los 80." caption="Isotermas de una placa oceánica que se enfría, con $T_m = 1350$ °C y $\kappa = 10^{-6}$ m²/s." >}}

**Ejemplo.** La isoterma de 1100 °C está a 53 km cuando la placa tiene 25
millones de años y a 94 km cuando tiene 80.

De (3) salen dos cosas que se pueden medir. La profundidad del mar bajo la
cresta de la dorsal es

$$
s(t) = \frac{2\alpha_T\rho_mT_m}{\rho_m - \rho_a}\sqrt{\frac{\kappa t}{\pi}}, \tag{4}
$$

con $\alpha_T$ la expansión térmica y $\rho_a$ la densidad del agua. El flujo de
calor es $q = kT_m/\sqrt{\pi\kappa t}$.

**Ejemplo.** Con $\alpha_T = 3\times10^{-5}$ K⁻¹, $\rho_m = 3300$ y $\rho_a =
1030$ kg/m³, el fondo baja 1.9 km en 25 millones de años. Con $k = 3.3$ W/(m·K),
el flujo de calor baja a 89 mW/m².

Pasados unos 70 millones de años el mar deja de hundirse a ese ritmo. Algo da
calor a la placa desde abajo y limita su espesor.

## Subducción

La placa vieja y fría entra al manto más rápido de lo que se calienta. A 600 km
de profundidad su centro sigue frío, denso y rápido para las ondas. Ese peso
tira del resto de la placa y es la fuerza principal que mueve las placas.

{{< svg src="subducción.typ" alt="Corte de una zona de subducción. La placa oceánica llega por la izquierda, se dobla en la fosa y baja bajo el continente. Hay sismos en el contacto entre placas, en la corteza del continente y a lo largo de la placa que baja. Un volcán está sobre el punto donde la placa pasa de 100 kilómetros." caption="Una zona de subducción, sin escala exacta. Los puntos son sismos." >}}

- **Poco profundos, hasta 70 km.** En el contacto entre las placas ocurren los
  sismos más grandes que existen, de falla inversa y buzamiento suave. También
  hay sismos dentro de cada placa.
- **Intermedios, de 70 a 300 km.** Ocurren dentro de la placa que baja. Muchos
  muestran que se estira a lo largo de la pendiente, jalada por su peso.
- **Profundos, de 300 a unos 700 km.** Muestran compresión a lo largo de la
  pendiente, porque el manto inferior la frena.

La franja inclinada de sismos se llama **zona de Wadati y Benioff**. A esas
presiones una falla no debería deslizar por rozamiento común. Se propone que
ayudan el agua que sueltan los minerales, en los intermedios, y un cambio de
fase repentino del olivino, en los profundos.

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
horizontal. Encima está el arco volcánico: cerca de esa profundidad el agua que
suelta la placa baja el punto de fusión del manto.

{{< /details >}}

**2.** ¿Por qué solo hay sismos en una transformante entre los dos segmentos de
dorsal y no más allá?

{{< details "Solución" >}}

Entre los segmentos, los dos lados se mueven en sentidos opuestos. Más allá, los
dos lados pertenecen a la misma placa y van juntos. Queda una cicatriz en el
fondo del mar, sin deslizamiento.

{{< /details >}}

**3.** A 61 mm/año, ¿cuánto deslizamiento se acumula en 280 años si el contacto
está trabado por completo?

{{< details "Solución" >}}

$0.061(280) = 17$ m. Es el máximo posible. Parte se libera en sismos menores y
parte, sin sismos.

{{< /details >}}
