---
title: "Óptica geométrica"
description:
  "La reflexión, la refracción y la reflexión total, y cómo forman imágenes los
  espejos, las lentes y los instrumentos."
lead:
  "La reflexión, la refracción y la reflexión total, y cómo forman imágenes los
  espejos, las lentes y los instrumentos."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 20
types: ["física"]
---

Cuando los objetos son mucho más grandes que la longitud de onda, basta seguir
los **rayos**: líneas perpendiculares a los frentes de onda. En un medio
uniforme son rectas.

## Reflexión y refracción

Los ángulos se miden siempre desde la **normal** a la superficie. El rayo
incidente, el reflejado, el refractado y la normal están en un mismo plano, y

$$
\theta_r = \theta_1, \qquad n_1\operatorname{sen}\theta_1 = n_2\operatorname{sen}\theta_2. \tag{1}
$$

La segunda es la **ley de Snell**. Al pasar a un medio de índice mayor, el rayo
se acerca a la normal.

Las dos leyes salen del **principio de Fermat**. Entre dos puntos, la luz sigue
un camino cuyo tiempo no cambia, en primer orden, si lo desvías un poco. Casi
siempre es el camino más rápido. El tiempo se mide con el **camino óptico**, $n$
veces la distancia: $t = nd/c$.

Para obtener la ley de Snell, un rayo sale de una altura $a$ sobre la
superficie, la cruza en $x$ y llega a una profundidad $b$, a una distancia
horizontal $L$. El camino óptico es

$$
\ell(x) = n_1\sqrt{a^2 + x^2} + n_2\sqrt{b^2 + (L - x)^2}.
$$

Su derivada se anula cuando

$$
n_1\frac{x}{\sqrt{a^2 + x^2}} = n_2\frac{L - x}{\sqrt{b^2 + (L - x)^2}},
$$

y esos cocientes son los senos de (1).

### Reflexión total

Si la luz va hacia un medio de índice menor, el rayo se aleja de la normal. Con
el **ángulo crítico**, el rayo refractado sale pegado a la superficie:

$$
\operatorname{sen}\theta_c = \frac{n_2}{n_1} \qquad (n_1 > n_2). \tag{2}
$$

Con un ángulo mayor no hay rayo refractado y toda la luz se refleja. Del agua al
aire, $\theta_c = 48.8^\circ$. Del aire al agua no existe.

{{< svg src="total.typ" alt="Tres rayos salen de un punto dentro del agua. El primero se refracta y se aleja de la normal, el segundo sale rozando la superficie y el tercero se refleja por completo." caption="Rayos que salen del agua al aire, con ángulos de 30°, 48.8° y 60°. El último se refleja por completo." >}}

Así funciona una **fibra óptica**. Un núcleo de índice $n_1$ está rodeado de un
material de índice $n_2$ algo menor. Un rayo que entra desde el aire con ángulo
$\theta$ queda atrapado si

$$
\operatorname{sen}\theta \leq \sqrt{n_1^2 - n_2^2}. \tag{3}
$$

**Ejemplo.** Con $n_1 = 1.48$ y $n_2 = 1.46$, la fibra acepta rayos de hasta
$14^\circ$ con el eje.

### Láminas y prismas

En una lámina de caras paralelas, el rayo sale paralelo al que entró. Solo se
desplaza una distancia

$$
d = t\,\frac{\operatorname{sen}(\theta_1 - \theta_2)}{\cos\theta_2}, \tag{4}
$$

proporcional al grosor $t$.

Un prisma sí desvía el rayo. Con ángulo $A$ entre las dos caras, la refracción
en ambas da $\delta = \theta_1 + \theta_2' - A$, donde $\theta_1$ es el ángulo
de entrada y $\theta_2'$ el de salida. El desvío es mínimo cuando el rayo cruza
el prisma de forma simétrica, y entonces

$$
n = \frac{\operatorname{sen}\frac{A + \delta_{\min}}{2}}{\operatorname{sen}\frac{A}{2}}. \tag{5}
$$

Es una forma precisa de medir un índice. En el vidrio, $n$ es mayor para el
violeta que para el rojo. Por eso el prisma separa los colores. Este cambio de
$n$ con la longitud de onda se llama **dispersión**.

## Espejos y lentes

Los rayos que salen de un punto del objeto y casi siguen el eje (**rayos
paraxiales**) se juntan en un punto de la imagen. Para un espejo y para una
lente delgada vale la misma ecuación:

$$
\frac{1}{s} + \frac{1}{s'} = \frac{1}{f}, \qquad M = -\frac{s'}{s}. \tag{6}
$$

$s$ es la distancia al objeto, $s'$ la distancia a la imagen, $f$ la distancia
focal y $M$ el aumento. La distancia focal depende del aparato:

$$
f_{\text{espejo}} = \frac{R}{2}, \qquad
\frac{1}{f_{\text{lente}}} = (n - 1)\left(\frac{1}{R_1} - \frac{1}{R_2}\right). \tag{7}
$$

La segunda es la ecuación del fabricante de lentes, para una lente en el aire.
$R_1$ es el radio de la primera cara que toca la luz.

Casi todos los errores son de signo. Usa siempre la misma tabla:

| Cantidad      | Positiva                                      | Negativa                             |
| ------------- | --------------------------------------------- | ------------------------------------ |
| $s$           | El objeto está del lado de donde viene la luz | Objeto virtual                       |
| $s'$, espejo  | La imagen está delante: es real               | Está detrás: es virtual              |
| $s'$, lente   | La imagen está al otro lado: es real          | Está del lado del objeto: es virtual |
| $f$, espejo   | Cóncavo                                       | Convexo                              |
| $f$, lente    | Convergente                                   | Divergente                           |
| $R_1$ y $R_2$ | El centro está al otro lado de la lente       | El centro está del lado del objeto   |
| $M$           | Imagen derecha                                | Imagen invertida                     |

Una imagen real se puede proyectar en una pantalla. Una virtual, no.

{{< svg src="lente.typ" alt="Lente convergente con un objeto a la izquierda, más allá del foco. Tres rayos salen de la punta del objeto y se cruzan a la derecha, donde se forma una imagen real, invertida y más grande." caption="Los tres rayos que ubican la imagen: el paralelo al eje pasa por el foco $F'$, el que pasa por el centro no se desvía y el que pasa por $F$ sale paralelo." >}}

| Aparato                            | Objeto            | Imagen                     |
| ---------------------------------- | ----------------- | -------------------------- |
| Espejo cóncavo o lente convergente | $s > 2f$          | Real, invertida, reducida  |
| Espejo cóncavo o lente convergente | $f < s < 2f$      | Real, invertida, ampliada  |
| Espejo cóncavo o lente convergente | $s < f$           | Virtual, derecha, ampliada |
| Espejo convexo o lente divergente  | Cualquier $s > 0$ | Virtual, derecha, reducida |

### Dos lentes

La imagen de la primera lente es el objeto de la segunda. Resuelve una después
de la otra. El aumento total es el producto, $M = M_1M_2$.

**Ejemplo.** Un objeto está a 15 cm de una lente de $f_1 = 10$ cm. A 20 cm de
ella hay otra de $f_2 = -20$ cm.

1. Primera lente: $\frac{1}{s_1'} = \frac{1}{10} - \frac{1}{15}$, así que
   $s_1' = 30$ cm y $M_1 = -2$.
2. Esa imagen caería 10 cm **después** de la segunda lente. Los rayos llegan a
   ella convergiendo: el objeto es virtual y $s_2 = 20 - 30 = -10$ cm.
3. Segunda lente: $\frac{1}{s_2'} = -\frac{1}{20} + \frac{1}{10}$, así que
   $s_2' = 20$ cm y $M_2 = -\frac{20}{-10} = 2$.

La imagen final está 20 cm después de la segunda lente. Es real e invertida, y
cuatro veces más grande: $M = -4$.

## Instrumentos

- **Lupa.** Con el objeto en el foco, el ojo ve la imagen en el infinito. El
  aumento angular es $25\ \text{cm}/f$. Los 25 cm son la distancia más corta a
  la que un ojo normal enfoca sin esfuerzo.
- **Telescopio.** El objetivo forma una imagen en su foco y el ocular la mira
  como una lupa. El aumento angular es $-f_{\text{obj}}/f_{\text{oc}}$. El
  objetivo puede ser un espejo.
- **Microscopio.** El objetivo forma una imagen real ampliada, y el ocular la
  amplía otra vez.
- **Anteojos.** Un ojo miope enfoca delante de la retina y necesita lentes
  divergentes. Uno hipermétrope necesita lentes convergentes.

## Aberraciones

La ecuación (6) solo vale cerca del eje. Lejos de él, los rayos de un punto no
se juntan en otro punto:

- **Aberración esférica**: los rayos del borde se cruzan antes que los del
  centro. Un espejo parabólico la evita para objetos lejanos sobre el eje.
- **Coma, astigmatismo, curvatura de campo y distorsión**: afectan a los puntos
  fuera del eje.
- **Aberración cromática**: $n$ depende del color, y $f$ también. Se corrige con
  dos lentes de vidrios distintos. Un espejo no la tiene.

## Preguntas

**1.** Quieres proyectar en una pantalla una imagen cinco veces más grande que
el objeto. La pantalla está a 3.0 m del objeto. ¿Qué lente usas y dónde la
pones?

{{< details "Solución" >}}

Una imagen en una pantalla es real. Con una lente, es invertida: $M = -5$ y
$s' = 5s$. Como $s + s' = 300$ cm, $s = 50$ cm y $s' = 250$ cm. De (6), $f =
\frac{50\times250}{300} = 42$ cm. Es una lente convergente, a 50 cm del objeto.

{{< /details >}}

**2.** Una moneda está en el fondo de una piscina de 2.0 m de profundidad. ¿A
qué profundidad la ve alguien que mira desde arriba? Usa $n = 1.33$.

{{< details "Solución" >}}

Un rayo sale de la moneda con ángulo $\theta_2$ y cruza la superficie a una
distancia $x$ de la vertical. En el aire forma un ángulo $\theta_1$ y parece
venir de la profundidad $h'$:

$$
x = h\tan\theta_2 = h'\tan\theta_1.
$$

Con ángulos pequeños, $\tan\theta\approx\operatorname{sen}\theta$ y, por Snell,

$$
h' = h\,\frac{\operatorname{sen}\theta_2}{\operatorname{sen}\theta_1} = \frac{h}{n} = 1.5\ \text{m}.
$$

{{< /details >}}

**3.** Un espejo convexo de una tienda tiene 60 cm de radio. Una persona está a
60 cm. ¿Dónde está su imagen y de qué tamaño es? ¿Por qué se usa este espejo?

{{< details "Solución" >}}

La distancia focal es $f = -30$ cm. De (6),

$$
\frac{1}{s'} = -\frac{1}{30} - \frac{1}{60} = -\frac{1}{20},
$$

así que $s' = -20$ cm y $M = \frac{20}{60} = \frac{1}{3}$. La imagen es virtual,
derecha y tres veces más pequeña. Como todo sale reducido, en el espejo cabe una
zona mucho más amplia que en uno plano.

{{< /details >}}

**4.** Un prisma de 60° tiene un desvío mínimo de 37.2°. ¿Cuál es su índice?

{{< details "Solución" >}}

De (5), $n = \operatorname{sen}(48.6^\circ)/\operatorname{sen}(30^\circ) =
1.50$.

{{< /details >}}
