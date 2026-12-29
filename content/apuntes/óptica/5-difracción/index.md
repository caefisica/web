---
title: "Difracción"
description:
  "Qué hace la luz al pasar por una rendija, un agujero o una red, y por qué
  limita el detalle que distingue un instrumento."
lead:
  "Qué hace la luz al pasar por una rendija, un agujero o una red, y por qué
  limita el detalle que distingue un instrumento."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 50
types: ["física"]
---

Al pasar por una abertura, la luz se abre. El **principio de Huygens-Fresnel**
lo explica: cada punto del frente de onda actúa como una fuente de ondas
esféricas, y el campo más adelante es la suma de todas. La difracción es la
interferencia de esas infinitas fuentes.

Si la pantalla está lejos, los rayos que llegan a un punto son casi paralelos y
la cuenta es simple. Es la **difracción de Fraunhofer**. Para una abertura de
ancho $a$, «lejos» significa

$$
L \gg \frac{a^2}{\lambda}. \tag{1}
$$

Con una lente detrás de la abertura, el patrón se ve en su plano focal sin tener
que alejarse. Más cerca vale la
[difracción de Fresnel](#cerca-de-la-abertura-fresnel).

## Una rendija

Divide una rendija de ancho $a$ en muchas tiras delgadas. Hacia un ángulo
$\theta$, la primera tira y la última tienen una diferencia de fase

$$
2\beta = \frac{2\pi}{\lambda}a\operatorname{sen}\theta, \qquad \beta = \frac{\pi a\operatorname{sen}\theta}{\lambda}. \tag{2}
$$

Los fasores de las tiras, todos iguales y cada uno un poco girado, forman un
arco de círculo de ángulo $2\beta$. Hacia el frente el arco es una recta de
longitud $E_0$. Hacia $\theta$ tiene la misma longitud, así que su radio es
$E_0/2\beta$. La resultante es la cuerda, $2\cdot\frac{E_0}{2\beta}
\operatorname{sen}\beta$. Al elevar al cuadrado,

$$
I = I_0\left(\frac{\operatorname{sen}\beta}{\beta}\right)^2. \tag{3}
$$

La intensidad se anula cuando el arco se cierra, $\beta = m\pi$:

$$
a\operatorname{sen}\theta = m\lambda, \qquad m = \pm1, \pm2, \dots \tag{4}
$$

Esta condición da **mínimos**. Se parece a la de los máximos de la doble
rendija, y es la confusión más común del tema. El valor $m = 0$ no cuenta: ahí
está el máximo central, que mide en la pantalla

$$
\Delta y = \frac{2\lambda L}{a}, \tag{5}
$$

el doble que los demás. Una rendija más angosta abre más la luz. Los máximos
secundarios están cerca de $\beta = (m + \frac{1}{2})\pi$ y son débiles: el
primero tiene el 4.7 % de $I_0$ y el segundo, el 1.6 %.

## Dos rendijas con ancho

Dos rendijas de ancho $a$, separadas una distancia $d$ entre centros, dan las
franjas de Young multiplicadas por el patrón de una rendija:

$$
I = 4I_0\left(\frac{\operatorname{sen}\beta}{\beta}\right)^2\cos^2\gamma, \qquad \gamma = \frac{\pi d\operatorname{sen}\theta}{\lambda}. \tag{6}
$$

$I_0$ es la intensidad central de una sola rendija. Si un máximo de
interferencia cae sobre un mínimo de difracción, no se ve. Es un **orden
ausente**. Con $d = 3a$ faltan los órdenes 3, 6, 9 y los demás múltiplos de 3.

{{< svg src="patrones.typ" alt="Tres gráficas de intensidad contra el seno del ángulo. Una rendija da un máximo central ancho y otros débiles. Dos rendijas dan franjas bajo esa misma curva. Una red de ocho rendijas da picos muy delgados bajo la misma curva." caption="Una rendija, dos rendijas y una red de ocho, todas con el mismo ancho $a$ y $d = 3a$. La curva punteada es el patrón de una rendija. Falta el orden 3." >}}

## La red de difracción

Una red tiene $N$ rendijas separadas una distancia $d$. Los máximos principales
están donde estarían con dos rendijas:

$$
d\operatorname{sen}\theta = m\lambda. \tag{7}
$$

Solo en esos ángulos se suman por completo todas las ondas, como muestra esta
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/Optics/DiffractionGrating.lean),
revisada por computadora.

Cambia la forma de los máximos. Con muchas rendijas, un ángulo un poco distinto
ya hace que unas cancelen a otras, y los máximos son muy delgados. Por eso la
red separa colores. Dos cuidados al calcular:

- Si la red tiene 500 líneas por milímetro, $d = 1/500$ mm $= 2\times10^{-6}$ m.
- Los ángulos no son pequeños. Usa el seno, no $y/L$. El orden más alto que
  existe es la parte entera de $d/\lambda$.

El **poder de resolución** dice qué diferencia de longitud de onda distingue:

$$
\mathcal{R} = \frac{\lambda}{\Delta\lambda} = mN, \tag{8}
$$

donde $N$ cuenta solo las líneas iluminadas.

**Ejemplo.** El sodio emite en 589.00 y 589.59 nm. Para separarlas hace falta
$\mathcal{R} = 589.3/0.59\approx1000$. En el segundo orden bastan 500 líneas.

### Los cristales

Los planos de átomos de un cristal actúan como una red para los rayos X. Si la
distancia entre planos es $d$ y $\theta$ se mide desde el **plano**, no desde la
normal, hay un máximo cuando

$$
2d\operatorname{sen}\theta = m\lambda. \tag{9}
$$

Es la **ley de Bragg**. Las notas de estado sólido explican de dónde
[sale]({{< relref "/apuntes/estado-sólido/4-red-recíproca-y-difracción" >}}).

## El límite de un instrumento

Una abertura circular de diámetro $D$ da un disco central brillante, el **disco
de Airy**, rodeado de anillos débiles. Su primer mínimo está en

$$
\operatorname{sen}\theta = 1.22\frac{\lambda}{D}. \tag{10}
$$

La imagen de un punto nunca es un punto. Según el **criterio de Rayleigh**, dos
puntos se distinguen apenas si el máximo de uno cae sobre el primer mínimo del
otro. Su separación angular mínima es $\theta_{\min} = 1.22\lambda/D$. Con
menos, los dos discos se ven como uno.

**Ejemplo.** De noche, tu pupila mide unos 5 mm. Con luz de 550 nm,
$\theta_{\min} = 1.3\times10^{-4}$ rad. Por difracción, distinguirías dos faros
separados 1.5 m hasta a unos 11 km. Los defectos del ojo reducen esa distancia.

## Cerca de la abertura: Fresnel

Cuando (1) no se cumple, la curvatura de los frentes importa. Para una onda
plana y un punto a una distancia $z$ de una abertura circular, divide la
abertura en anillos cuyo camino a ese punto crece media longitud de onda de uno
a otro. Son las **zonas de Fresnel**, de radio

$$
r_m \approx \sqrt{m\lambda z}. \tag{11}
$$

Todas tienen casi la misma área, y dos vecinas casi se cancelan. Así, el centro
del patrón es:

- **Brillante** si la abertura deja pasar un número impar de zonas. Con una
  sola, la intensidad es cuatro veces la que hay sin abertura.
- **Oscuro** si deja pasar un número par.

Un disco opaco tapa las primeras zonas y deja pasar las demás. En el centro de
su sombra aparece un punto brillante, el **punto de Poisson**. Poisson lo dedujo
para mostrar que la teoría de Fresnel era absurda, y Arago lo encontró.

## Reconocer un patrón

| Lo que ves                                              | Lo que es              |
| ------------------------------------------------------- | ---------------------- |
| Franjas de igual ancho y brillo parecido                | Doble rendija          |
| Un máximo central con el doble de ancho y muy brillante | Una rendija            |
| Franjas iguales con brillo que sube y baja              | Dos rendijas con ancho |
| Líneas delgadas y muy separadas                         | Una red                |
| Un disco con anillos                                    | Una abertura circular  |

## Preguntas

**1.** Luz de 633 nm pasa por una rendija de 0.20 mm. ¿Cuánto mide el máximo
central en una pantalla a 2.0 m? ¿Y si todo está bajo el agua ($n = 1.33$)?

{{< details "Solución" >}}

De (5), $\Delta y = 2(633\times10^{-9})(2.0)/(2.0\times10^{-4}) = 13$ mm. En el
agua, la longitud de onda es $\lambda/n$ y el máximo se reduce a $12.7/1.33 =
9.5$ mm.

{{< /details >}}

**2.** En una doble rendija, $d = 4a$. ¿Cuántas franjas brillantes caben en el
máximo central de difracción?

{{< details "Solución" >}}

El máximo central termina en $\operatorname{sen}\theta = \lambda/a =
4\lambda/d$, donde estaría el orden 4, que está ausente. Quedan $m = 0$, $\pm1$,
$\pm2$ y $\pm3$: son 7 franjas.

{{< /details >}}

**3.** Luz blanca, de 400 a 700 nm, llega a una red de 600 líneas por milímetro.
¿Cuántos espectros completos hay a cada lado? ¿Se superponen?

{{< details "Solución" >}}

$d = 1667$ nm. El rojo existe hasta $m = 1667/700 = 2.4$: hay **2** espectros
completos.

El segundo va de $\operatorname{sen}\theta = 800/1667$ a $1400/1667$, de 28.7° a
57.1°. El violeta del tercero está en $\operatorname{sen}\theta = 1200/1667$, a
46.1°. El tercero, incompleto, se superpone con el segundo. El primero termina
en 24.8° y queda solo.

{{< /details >}}

**4.** Dos estrellas están separadas 1.0 segundo de arco. ¿Las distingue un
telescopio de 10 cm de diámetro, con luz de 550 nm?

{{< details "Solución" >}}

$\theta_{\min} = 1.22(550\times10^{-9})/0.10 = 6.7\times10^{-6}$ rad, o $1.4$
segundos de arco. No las distingue. Haría falta un diámetro de 14 cm. Más
aumento no ayuda: solo agranda los discos.

{{< /details >}}
