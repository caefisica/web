---
title: "Física Molecular: examen parcial 5, 2021-I (Salazar)"
layout: "exam"
exam: "Examen parcial 5 (Salazar)"
semester: "2021-I"
author: "luis-salazar-de-paz"
original: "https://drive.google.com/file/d/1Gf3kINvKzGYSj8EQUtXUmK7WSfpIUkMl/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 8 de septiembre de 2021. Consta de dos partes. La primera corresponde
a preguntas conceptuales de respuesta corta. La segunda corresponde a la
solución de problemas. MAS quiere decir movimiento armónico simple.

## Parte A. Preguntas conceptuales

(10 puntos) Enuncie, describa de manera concisa y justifique explícitamente cada
una de sus respuestas.

1. ¿En el MAS, la frecuencia es dependiente de la amplitud?
2. ¿En el MAS, el periodo es proporcional al cuadrado de la amplitud?
3. Un objeto se mueve con MAS. ¿Cómo es su aceleración?
4. Si un cuerpo se mueve con MAS, ¿la longitud recorrida en un periodo es igual
   a la amplitud del movimiento?
5. Durante el movimiento de un bloque-resorte, ¿podría haber energía total
   negativa?
6. ¿La tensión en la cuerda de un péndulo simple durante la oscilación es
   constante?
7. Un reloj de péndulo atrasa. Para que funcione correctamente, ¿habrá que
   alargar la cuerda?
8. Dos péndulos $A$ y $B$ de masas iguales y $L_A = 2L_B$ están oscilando. ¿Se
   encontrará que $T_A \gt T_B$?
9. Dos péndulos $A$ y $B$ de longitudes iguales y $m_A = 2m_B$ están oscilando.
   ¿Se encontrará que $T_A \lt T_B$?
10. La energía de un oscilador armónico amortiguado, ¿disminuye exponencialmente
    con el tiempo?
11. En un oscilador armónico forzado, si la frecuencia de la fuerza impulsora
    externa fuera igual a la frecuencia natural de oscilación, ¿podría existir
    resonancia?
12. Un péndulo simple oscilante pende del techo de un ascensor parado. Cuando el
    ascensor asciende con aceleración $a$ constante, ¿se observará en su periodo
    alguna variación respecto a cuando el ascensor estaba parado?
13. El tenor Enrico Caruso en un recital alzó tanto la intensidad de voz que
    rompió vasos de cristal. ¿A qué se debió este fenómeno?
14. Entre los extremos de una cuerda vibrante fija se propaga un pulso de onda.
    ¿Qué sucede en los extremos?
15. ¿Las ondas de sonido son parcialmente transversales y parcialmente
    longitudinales?
16. Dos ondas de sonido con frecuencias parecidas se propagan en direcciones
    opuestas. ¿Qué sucederá cuando se crucen?
17. Sucede una gran explosión sobre la superficie de la Tierra. Un observador se
    encuentra a $25\ \text{km}$ del lugar de la explosión. ¿Qué detecta primero,
    el ruido o el sismo provocado?
18. Un estudiante de física hace vibrar un diapasón con frecuencia $f$ fija en
    distintos medios. ¿En cada uno de ellos se propagará la perturbación
    correspondiente con valores diferentes de $f$, $\lambda$ y $v$?
19. Dos ondas se propagan en dos cuerdas idénticas. En la primera cuerda la
    tensión es el triple de la tensión en la segunda. En estas condiciones, ¿la
    velocidad de propagación de la onda en la primera cuerda será el triple de
    la velocidad en la segunda?
20. En una cuerda tensa se propaga una onda, ¿la velocidad dependerá de la
    dirección de propagación?

{{< details "Solución" >}}

1. No. En un bloque con resorte, $f = \dfrac{1}{2\pi}\sqrt{k/m}$ depende solo de
   la masa y del resorte.
2. No. El periodo tampoco depende de la amplitud.
3. Es proporcional al desplazamiento y de sentido contrario, $a = -\omega^2x$.
   Es máxima en los extremos y cero en el centro.
4. No. En un periodo recorre cuatro veces la amplitud.
5. No, si la energía potencial se mide desde el resorte sin deformar: $E =
   \dfrac{1}{2}mv^2 + \dfrac{1}{2}kx^2$ no puede ser negativa. Con otro nivel de
   referencia sí podría serlo.
6. No. $T = mg\cos\theta + mv^2/L$: es máxima en el punto más bajo y mínima en
   los extremos.
7. No. Si atrasa, su periodo es demasiado largo. Hay que acortarla.
8. Sí. $T = 2\pi\sqrt{L/g}$, así que $T_A = \sqrt{2}\,T_B$.
9. No. El periodo no depende de la masa, y $T_A = T_B$.
10. Sí, si el amortiguamiento es débil y proporcional a la velocidad: en
    promedio, $E = E_0e^{-bt/m}$.
11. Sí. La amplitud se hace grande y solo la limita el amortiguamiento.
12. Sí, el periodo disminuye. En el ascensor la gravedad aparente es $g + a$, y
    $T = 2\pi\sqrt{L/(g + a)}$.
13. A la resonancia. La nota tenía una frecuencia natural del vaso, y la
    amplitud de vibración creció hasta romperlo.
14. El pulso se refleja y vuelve invertido, porque los extremos no se pueden
    mover.
15. En un gas o un líquido son solo longitudinales. En un sólido se propagan
    además ondas transversales.
16. Se superponen mientras se cruzan, y luego cada una sigue como antes. En un
    punto fijo se oyen pulsaciones, con una frecuencia igual a la diferencia de
    las dos.
17. El sismo. Las ondas sísmicas viajan a unos $5\ \text{km/s}$ y llegan en
    $5\ \text{s}$. El sonido en el aire, a $0{,}34\ \text{km/s}$, tarda más de
    $70\ \text{s}$.
18. La frecuencia es la misma, la del diapasón. Cambian la velocidad, que
    depende del medio, y la longitud de onda, $\lambda = v/f$.
19. No. $v = \sqrt{T/\mu}$, así que es $\sqrt{3}$ veces mayor.
20. No. Depende solo de la tensión y de la densidad lineal de la cuerda.

{{< /details >}}

## Problema 1

(3 puntos) Una partícula oscila con movimiento armónico simple de manera que su
desplazamiento varía de acuerdo con la ecuación $x(t) = 5\cos(2t + \pi/6)$,
donde $x$ se mide en centímetros y $t$ en segundos. Encuentre en $t_0 = 0$:

- **a)** el desplazamiento de la partícula;
- **b)** su velocidad y aceleración;
- **c)** halle el periodo y la amplitud del movimiento.

{{< details "Solución" >}}

**a)** El desplazamiento es

$$
x(0) = 5\cos\frac{\pi}{6} = 4{,}33\ \text{cm}
$$

**b)** Al derivar la ecuación dos veces:

$$
v(0) = -10\operatorname{sen}\frac{\pi}{6} = -5{,}0\ \text{cm/s}
$$

$$
a(0) = -20\cos\frac{\pi}{6} = -17{,}3\ \text{cm/s}^2
$$

**c)** La amplitud es $A = 5\ \text{cm}$ y el periodo, $T = 2\pi/\omega =
2\pi/2 = 3{,}14\ \text{s}$.

{{< /details >}}

## Problema 2

(3 puntos) Una pequeña bola de masa $m$ y radio $r$ rueda sin deslizar sobre una
pista con forma de arco de circunferencia de radio $R \gg r$. Suponiendo que el
momento de inercia de la bola es $I$, demuestre que cuando se desplaza
ligeramente de su posición de equilibrio y se la deja rodar libremente,
experimenta un movimiento armónico libre con frecuencia angular $\omega =
\sqrt{2g/3(R - r)}$.

{{< svg src="pista.typ" alt="Bola de radio r sobre una pista en forma de arco de circunferencia de radio R" >}}

**Nota:** la frecuencia del enunciado corresponde a un cilindro, con $I =
\dfrac{1}{2}mr^2$. Para una esfera maciza el resultado es otro, como muestra la
solución.

{{< details "Solución" >}}

Sea $\theta$ el ángulo entre la vertical y la recta que une el centro de la
pista con el de la bola. El centro de la bola se mueve en una circunferencia de
radio $R - r$, con rapidez $v = (R - r)\dot\theta$. Si rueda sin deslizar, su
velocidad angular es $v/r$. La energía es

$$
E = \frac{1}{2}\left(m + \frac{I}{r^2}\right)(R - r)^2\dot\theta^2 + mg(R - r)(1 - \cos\theta)
$$

La energía no cambia. Al derivar respecto del tiempo y usar
$\operatorname{sen}\theta \approx \theta$:

$$
\ddot\theta + \frac{g}{(R - r)\left(1 + \dfrac{I}{mr^2}\right)}\,\theta = 0
$$

Es un movimiento armónico simple, con frecuencia angular

$$
\omega = \sqrt{\frac{g}{(R - r)\left(1 + I/mr^2\right)}}
$$

Con $I = \dfrac{1}{2}mr^2$ resulta la expresión del enunciado:

$$
\omega = \sqrt{\frac{2g}{3(R - r)}}
$$

Para una esfera maciza, $I = \dfrac{2}{5}mr^2$, y $\omega = \sqrt{5g/7(R - r)}$.

{{< /details >}}

## Problema 3

(4 puntos) Una onda armónica transversal tiene un periodo $T = 25\ \text{ms}$ y
viaja en la dirección negativa del eje $x$ con una rapidez de $30\ \text{m/s}$.
En $t_0 = 0$, una partícula de la cuerda en $x_0 = 0$ tiene un desplazamiento de
$2\ \text{cm}$ y una velocidad de $v = -2{,}0\ \text{m/s}$.

- **a)** ¿Cuál es la amplitud de la onda?
- **b)** ¿Cuál es la fase inicial?
- **c)** ¿Cuál es la velocidad máxima transversal?
- **d)** ¿Cuál es la ecuación de la onda?

**Nota:** la hoja da el desplazamiento como "2 m/s", que es una unidad de
velocidad. Aquí se toma $2\ \text{cm}$.

{{< details "Solución" >}}

La frecuencia angular y el número de onda son

$$
\omega = \frac{2\pi}{T} = \frac{2\pi}{0{,}025} = 251\ \text{rad/s} \qquad k = \frac{\omega}{v} = \frac{251}{30} = 8{,}38\ \text{rad/m}
$$

Como viaja hacia $-x$, se escribe $y = A\cos(kx + \omega t + \varphi)$. En $x =
0$ y $t = 0$:

$$
A\cos\varphi = 0{,}020\ \text{m} \qquad A\omega\operatorname{sen}\varphi = 2{,}0\ \text{m/s}
$$

**a)** De la segunda, $A\operatorname{sen}\varphi = 2{,}0/251 =
0{,}0080\ \text{m}$. La amplitud es

$$
A = \sqrt{(0{,}020)^2 + (0{,}0080)^2} = 0{,}0215\ \text{m} = 2{,}15\ \text{cm}
$$

**b)** La fase inicial cumple $\tan\varphi = 0{,}0080/0{,}020$, con seno y
coseno positivos: $\varphi = 0{,}38\ \text{rad}$. Si la onda se escribe con
seno, la fase es $0{,}38 + \pi/2 = 1{,}95\ \text{rad}$.

**c)** La velocidad transversal máxima es

$$
v_{\text{máx}} = A\omega = (0{,}0215)(251) = 5{,}4\ \text{m/s}
$$

**d)** Con $x$ en metros y $t$ en segundos:

$$
y(x,t) = 0{,}0215\cos(8{,}38x + 251t + 0{,}38)\ \text{m}
$$

{{< /details >}}
