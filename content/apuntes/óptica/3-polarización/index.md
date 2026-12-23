---
title: "Polarización"
description:
  "Los estados de polarización de la luz, la ley de Malus, el ángulo de Brewster
  y las láminas que cambian la polarización."
lead:
  "Los estados de polarización de la luz, la ley de Malus, el ángulo de Brewster
  y las láminas que cambian la polarización."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 30
types: ["física"]
---

El campo $\vec{E}$ de una onda plana es perpendicular a su avance. Pero en ese
plano hay muchas direcciones, y la **polarización** dice cómo se mueve en él.

## Los estados

Para una onda que avanza hacia $+z$, separa el campo en dos componentes:

$$
E_x = E_{0x}\cos(kz - \omega t), \qquad E_y = E_{0y}\cos(kz - \omega t + \delta). \tag{1}
$$

La diferencia de fase $\delta$ y las amplitudes deciden la figura que dibuja la
punta de $\vec{E}$ en un plano fijo:

| Estado   | Condición                               | Figura      |
| -------- | --------------------------------------- | ----------- |
| Lineal   | $\delta = 0$ o $\pi$                    | Un segmento |
| Circular | $\delta = \pm\pi/2$ y $E_{0x} = E_{0y}$ | Un círculo  |
| Elíptica | Cualquier otro caso                     | Una elipse  |

{{< svg src="estados.typ" alt="Tres pares de ejes. En el primero, la punta del campo recorre un segmento inclinado. En el segundo, un círculo con una flecha de giro. En el tercero, una elipse inclinada." caption="La punta de $\vec{E}$ con amplitudes iguales y $\delta = 0$, $\pi/2$ y $\pi/4$. La onda viene hacia ti." >}}

En la polarización circular, el módulo de $\vec{E}$ es constante y su dirección
gira con velocidad angular $\omega$. En óptica se la llama **izquierda** si gira
en sentido antihorario para quien recibe la luz, como con $\delta = +\pi/2$, y
**derecha** si gira al revés. Otros libros usan el nombre contrario.

Dos ondas circulares de igual amplitud que giran en sentidos opuestos suman una
onda lineal. Y toda onda lineal se puede separar así.

La luz de un foco o del Sol es **natural**: $\delta$ cambia al azar millones de
veces por segundo y ninguna dirección domina.

## Polarizadores

Un polarizador ideal deja pasar solo la componente de $\vec{E}$ paralela a su
**eje de transmisión**. Si llega luz lineal cuyo campo forma un ángulo $\theta$
con el eje, pasa la amplitud $E_0\cos\theta$. La intensidad es la **ley de
Malus**:

$$
I = I_0\cos^2\theta. \tag{2}
$$

Con luz natural, $\theta$ toma todos los valores y el promedio de $\cos^2\theta$
es $\frac{1}{2}$. Pasa la mitad:

$$
I = \frac{I_0}{2}. \tag{3}
$$

En los dos casos, la luz que sale tiene polarización lineal en la dirección del
eje. Por eso, con varios polarizadores, el ángulo de cada paso se mide desde el
eje del **anterior**.

**Ejemplo.** Luz natural de intensidad $I_0$ pasa por tres polarizadores con
ejes a 0°, 30° y 90°. Sale

$$
I = \frac{I_0}{2}\cos^2(30^\circ)\cos^2(60^\circ) = \frac{3}{32}I_0.
$$

Sin el del medio, no pasa nada. Un polarizador no solo quita luz: también cambia
la dirección del campo.

### Girar la polarización

Para girar la polarización un ángulo $\alpha$, usa $N$ polarizadores, cada uno
girado $\alpha/N$ respecto del anterior:

$$
\frac{I}{I_0} = \left[\cos^2\frac{\alpha}{N}\right]^N \approx 1 - \frac{\alpha^2}{N}, \tag{4}
$$

con $\alpha$ en radianes y $N$ grande. Mientras más polarizadores ideales uses,
menos luz pierdes.

### Luz parcialmente polarizada

La luz real suele ser una mezcla de luz natural y luz lineal. Al girar un
polarizador, la intensidad varía entre $I_{\min}$ e $I_{\max}$. El **grado de
polarización** es la fracción de la intensidad que está polarizada:

$$
V = \frac{I_{\max} - I_{\min}}{I_{\max} + I_{\min}}. \tag{5}
$$

Es 0 para la luz natural y 1 para la luz lineal.

## Polarización por reflexión

La luz reflejada en agua, vidrio o asfalto está polarizada en parte. Domina la
componente de $\vec{E}$ **perpendicular al plano de incidencia**, que en un piso
es horizontal. Por eso los lentes de sol polarizados tienen el eje vertical.

Con un ángulo especial, la otra componente no se refleja nada. Es el **ángulo de
Brewster**, y ocurre cuando el rayo reflejado y el refractado son
perpendiculares: $\theta_B + \theta_2 = 90^\circ$. Con la ley de Snell,

$$
n_1\operatorname{sen}\theta_B = n_2\operatorname{sen}(90^\circ - \theta_B) = n_2\cos\theta_B
\quad\Rightarrow\quad \tan\theta_B = \frac{n_2}{n_1}. \tag{6}
$$

La razón es que los electrones del vidrio oscilan y emiten la luz reflejada,
pero no emiten a lo largo de la dirección en que oscilan. Con el ángulo de
Brewster, la componente que está en el plano de incidencia los hace oscilar
justo en la dirección del rayo reflejado. Que solo pasa con ese ángulo sale de
la ecuación de Fresnel y tiene una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/Optics/BrewsterAngle.lean),
revisada por computadora.

{{< svg src="brewster.typ" alt="Un rayo de luz natural incide sobre un vidrio con el ángulo de Brewster. El rayo reflejado y el refractado forman un ángulo recto. En el reflejado solo quedan puntos, que marcan el campo perpendicular al dibujo." caption="Reflexión con el ángulo de Brewster. Los puntos son el campo perpendicular al dibujo y las flechas, el campo en el plano. El rayo reflejado solo tiene puntos." >}}

Del aire al vidrio ($n = 1.5$), $\theta_B = 56.3^\circ$. El rayo reflejado tiene
polarización lineal completa, pero es débil. El refractado lleva casi toda la
luz y solo está polarizado en parte.

## Láminas de onda

En un cristal **birrefringente**, como el cuarzo o la calcita, el índice depende
de la dirección de $\vec{E}$. Hay un eje rápido, con el índice menor, y uno
lento. Al cruzar un grosor $t$, las dos componentes se desfasan

$$
\Delta\varphi = \frac{2\pi}{\lambda_0}\,|n_l - n_r|\,t. \tag{7}
$$

- **Lámina de cuarto de onda** ($\Delta\varphi = \pi/2$): convierte en circular
  la luz lineal que llega a 45° de sus ejes, y al revés.
- **Lámina de media onda** ($\Delta\varphi = \pi$): si la luz lineal llega con
  un ángulo $\alpha$ respecto de un eje, gira la polarización $2\alpha$. No
  pierde luz, a diferencia de los polarizadores.

**Ejemplo.** En el cuarzo, $n_l - n_r = 0.0091$ para 589 nm. La lámina de cuarto
de onda más delgada mide $t = \lambda_0/(4\times0.0091) = 16$ µm.

## Preguntas

**1.** Dos polarizadores están cruzados. Entre ellos pones un tercero, con el
eje a un ángulo $\theta$ del primero. ¿Cuánta luz natural pasa? ¿Con qué ángulo
pasa más?

{{< details "Solución" >}}

Del primero sale $I_0/2$. El segundo está a $\theta$ y el tercero, a $90^\circ -
\theta$ del segundo:

$$
I = \frac{I_0}{2}\cos^2\theta\operatorname{sen}^2\theta = \frac{I_0}{8}\operatorname{sen}^2 2\theta.
$$

El máximo es $I_0/8$, con $\theta = 45^\circ$.

{{< /details >}}

**2.** Al girar un polarizador frente a un haz, la intensidad máxima es el
triple de la mínima. ¿Qué parte de la intensidad es luz natural?

{{< details "Solución" >}}

De (5), $V = (3 - 1)/(3 + 1) = 0.5$. La mitad es luz lineal y la otra mitad,
natural. Se comprueba así: con $I$ de intensidad total, la parte natural aporta
siempre $I/4$ y la lineal, entre 0 e $I/2$. La intensidad va de $I/4$ a $3I/4$.

{{< /details >}}

**3.** Al girar un polarizador frente a un haz, la intensidad no cambia. ¿Cómo
sabes si la luz es natural o circular?

{{< details "Solución" >}}

Pon una lámina de cuarto de onda antes del polarizador. Si la luz era circular,
sale lineal, y al girar el polarizador la intensidad llega a cero. Si era
natural, sigue siendo natural y la intensidad no cambia.

{{< /details >}}

**4.** Quieres girar 90° la polarización de un haz y conservar al menos el 90 %
de la luz. ¿Cuántos polarizadores ideales necesitas? ¿Qué usarías en un
laboratorio?

{{< details "Solución" >}}

Con $\alpha = \pi/2$ en (4), 23 polarizadores dejan pasar el 89.8 % y 24, el
90.2 %. Se necesitan **24**.

En un laboratorio usarías una sola lámina de media onda, con un eje a 45° de la
polarización inicial. Un polarizador real absorbe siempre algo de luz, y con 24
perderías casi toda.

{{< /details >}}
