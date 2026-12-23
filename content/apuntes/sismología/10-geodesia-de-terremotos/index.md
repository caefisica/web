---
title: "Geodesia de terremotos"
description:
  "El GPS y el radar miden cuánto se dobla el suelo antes de un sismo y cuánto
  se corre durante él."
lead:
  "El GPS y el radar miden cuánto se dobla el suelo antes de un sismo y cuánto
  se corre durante él."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 100
types: ["física"]
---

Un sismómetro ve segundos. El ciclo de un gran sismo dura siglos. El resto del
tiempo se ve midiendo la posición del suelo. Este capítulo sigue las clases 44
a 47.

## Cómo se mide

**GPS.** Un receptor fijo recibe señales de cuatro satélites o más. Un teléfono
se equivoca en metros. Una estación geodésica usa la fase de la onda, compara
con otras estaciones y llega a milímetros. La componente vertical es la menos
precisa.

**InSAR.** Un satélite de radar pasa dos veces sobre el mismo lugar y resta las
fases de los ecos. Si el suelo se movió $\Delta r$ en la dirección del satélite,
la fase cambia en

$$
\Delta\phi = \frac{4\pi}{\Lambda}\Delta r. \tag{1}
$$

Cada **franja** de la imagen es un ciclo de $2\pi$, media longitud de onda. No
hace falta tener nada instalado en el suelo. Solo ve el movimiento hacia el
satélite, y la vegetación y la humedad del aire estorban.

**Ejemplo.** Con $\Lambda = 5.6$ cm, cada franja son 28 mm. Un movimiento de 50
cm hacia el satélite produce 18 franjas.

Una antena de 10 m a 800 km de altura distinguiría solo objetos de
$800(0.056)/10 = 4.5$ km. El satélite avanza y combina ecos de muchas
posiciones, como si tuviera una antena de kilómetros. Así llega a decenas de
metros.

## Durante el sismo

Toma una falla vertical, muy larga, que se desliza $D$ desde la superficie hasta
la profundidad $W$. El suelo a la distancia $y$ de la falla se mueve en paralelo
a ella:

$$
u(y) = \pm\frac{D}{2} - \frac{D}{\pi}\tan^{-1}\frac{y}{W}, \tag{2}
$$

con $+$ para $y > 0$ y $-$ para $y < 0$. Junto a la falla cada lado se mueve
$D/2$. A la distancia $W$ se mueve $D/4$. Lejos no se mueve. La distancia a la
que el movimiento cae a la mitad mide la profundidad de la ruptura.

El campo estático de un sismo real decae como $1/r^2$, más rápido que las ondas,
que lo hacen como $1/r$. Por eso hay que medir cerca.

## Entre dos sismos

A lo largo de un ciclo entero, los dos lados se separan $D = vT$, con $v$ la
velocidad entre las placas. Lo que no ocurre durante el sismo ocurre antes, con
la falla trabada hasta la profundidad $W$ y deslizando sin ruido más abajo:

$$
\dot s(y) = \frac{v}{2} + \frac{v}{\pi}\tan^{-1}\frac{y}{W}. \tag{3}
$$

{{< svg src="ciclo.typ" alt="Desplazamiento contra distancia a la falla. La curva entre sismos sube suave de cero a D. La curva del sismo salta en la falla y se anula lejos. La suma es un escalón de altura D." caption="Lo que se mueve el suelo entre dos sismos, durante el sismo y en total." >}}

La deformación se concentra cerca de la falla:

$$
\dot e_{xy} = \frac{v}{2\pi W}\,\frac{1}{1 + (y/W)^2}. \tag{4}
$$

**Ejemplo.** Una falla con $v = 35$ mm/año está trabada hasta 15 km. Un punto a
15 km se mueve 8.75 mm/año respecto de la falla, y uno a 50 km, 14.3 mm/año.
Sobre la falla la deformación crece $3.7\times10^{-7}$ por año. Un sismo con 4 m
de deslizamiento repone 114 años.

Esa última cuenta da un orden de magnitud, no una fecha. El deslizamiento cambia
de un sismo a otro.

En una zona de subducción pasa lo mismo sobre un plano inclinado. Mientras el
contacto está trabado, la costa se mueve tierra adentro y se deforma. En el gran
sismo salta hacia el mar. En el Perú las estaciones de la costa muestran las dos
cosas.

## Después

El suelo se sigue moviendo meses o años. Una parte es **deslizamiento
posterior** de la misma falla, sin ondas. Otra es el manto que fluye y se
acomoda.

## Juntar los datos

| Dato                   | Qué aporta                                           |
| ---------------------- | ---------------------------------------------------- |
| Ondas lejanas          | Mecanismo, profundidad y duración                    |
| Acelerógrafos cercanos | Detalle de la ruptura en el tiempo                   |
| GPS e InSAR            | Cuál de los dos planos es la falla y cuánto se movió |
| Réplicas               | Tamaño del área que se rompió                        |

Ningún dato alcanza solo. En (2), una falla más profunda con más deslizamiento
se parece a otra menos profunda con menos. La inversión conjunta descarta los
modelos que fallan en alguno.

## Preguntas

**1.** Una estación mide su posición con un error de 5 mm cada vez. ¿Qué error
tiene la velocidad si mides dos veces con un año de diferencia? ¿Y con cinco
años?

{{< details "Solución" >}}

$v = (x_2 - x_1)/T$ y $\sigma_v = \sqrt2\,\sigma/T$. Son 7.1 mm/año con un año y
1.4 mm/año con cinco. Para medir placas, la paciencia vale tanto como la
precisión.

{{< /details >}}

**2.** Muestra que la suma de (2) y (3), acumulada durante un ciclo, es un
escalón.

{{< details "Solución" >}}

Entre sismos se acumula $\frac{D}{2} + \frac{D}{\pi}\tan^{-1}\frac{y}{W}$. Al
sumar (2), los arcos tangentes se cancelan y queda $D$ para $y > 0$ y cero para
$y < 0$. Los bloques se mueven rígidos a la larga.

{{< /details >}}

**3.** Una falla no llega a la superficie: se desliza entre $w$ y $W$. ¿Dónde se
mueve más el suelo?

{{< details "Solución" >}}

Resta dos soluciones de (2):

$$
u = \frac{D}{\pi}\left[\tan^{-1}\frac{y}{w} - \tan^{-1}\frac{y}{W}\right].
$$

La derivada se anula en $y = \sqrt{wW}$. Sobre la traza el suelo no se mueve, y
el máximo es menor que $D/2$.

{{< /details >}}
