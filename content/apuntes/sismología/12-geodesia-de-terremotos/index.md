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
weight: 120
types: ["física"]
---

Un sismómetro ve segundos. El ciclo de un gran sismo dura siglos. El resto del
tiempo se ve midiendo la posición del suelo. Este capítulo sigue las clases 44
a 47.

## Cómo se mide

Después de un sismo el suelo no vuelve del todo a su sitio. Queda un
**desplazamiento permanente**, que un sismómetro común no registra. Hay dos
maneras de medirlo.

**GPS.** Un receptor fijo recibe señales de cuatro satélites o más. El tiempo de
viaje da la distancia a cada uno, y con ellas la posición. Un teléfono se
equivoca en metros. Una estación geodésica usa la fase de la onda, compara con
otras estaciones y llega a milímetros. La componente vertical es la menos
precisa.

**InSAR.** Un satélite de radar pasa dos veces sobre el mismo lugar y compara
los ecos. La onda va y vuelve, así que recorre $2r$. Cada longitud de onda
$\Lambda$ son $2\pi$ de fase. Si el suelo se acerca $\Delta r$ al satélite, la
fase cambia en

$$
\Delta\phi = \frac{4\pi}{\Lambda}\Delta r. \tag{1}
$$

Cada **franja** de la imagen es un ciclo de $2\pi$: media longitud de onda. No
hace falta tener nada instalado en el suelo. Solo ve la parte del movimiento que
apunta al satélite, y la vegetación y la humedad del aire estorban.

**Ejemplo.** Con $\Lambda = 5.6$ cm, cada franja son 28 mm. Un movimiento de 50
cm hacia el satélite produce 18 franjas. Pero si el suelo baja 10 cm y el
satélite mira a 39° de la vertical, solo ve $10\cos39° = 7.8$ cm, y hay 2.8
franjas.

Una antena de 10 m a 800 km de altura distinguiría solo objetos de
$800(0.056)/10 = 4.5$ km. El satélite avanza y combina ecos de muchas
posiciones, como si tuviera una antena de kilómetros. Así llega a decenas de
metros.

## Entre dos sismos

Toma una falla vertical muy larga, con el eje $y$ perpendicular a ella. Los dos
bloques deslizan uno respecto del otro con velocidad $v$. La falla está trabada
hasta la profundidad $W$. Más abajo desliza sin ruido. ¿Cómo se mueve la
superficie?

**Paso 1: la ecuación.** Todo se mueve en paralelo a la falla, y tan despacio
que las fuerzas se equilibran. En la ecuación de movimiento queda

$$
\frac{\partial^2s}{\partial y^2} + \frac{\partial^2s}{\partial z^2} = 0.
$$

**Paso 2: una solución.** El ángulo alrededor de un punto cumple esa ecuación.
Lo que buscamos salta al cruzar la falla por debajo de $W$, y un ángulo hace
eso: después de una vuelta salta $2\pi$. Pon el punto en el borde de la zona
trabada. Si mides el ángulo desde la vertical, en la superficie vale
$\tan^{-1}(y/W)$.

**Paso 3: la superficie libre.** Se agrega otro punto igual a la altura $W$
sobre el suelo, como la imagen en un espejo. Así el esfuerzo se anula en la
superficie. Los dos ángulos son iguales allí y se suman.

**Paso 4: ajusta.** Lejos de la falla los bloques deben diferir en $v$. Si mides
desde el bloque de la izquierda, muy lejos,

$$
\dot s(y) = \frac{v}{2} + \frac{v}{\pi}\tan^{-1}\frac{y}{W}. \tag{2}
$$

Comprueba: muy a la izquierda da 0, sobre la falla da $v/2$ y muy a la derecha
da $v$. No hay salto: la falla está trabada.

La deformación es la mitad de la derivada, porque el movimiento solo tiene una
componente:

$$
\dot e_{xy} = \frac{1}{2}\frac{d\dot s}{dy} = \frac{v}{2\pi W}\,\frac{1}{1 + (y/W)^2}. \tag{3}
$$

Es máxima sobre la falla. Ahí el suelo se deforma más, aunque los dos lados se
muevan juntos.

**Ejemplo.** Una falla con $v = 35$ mm/año está trabada hasta 15 km. Para medir
respecto de la falla, resta $v/2$ en (2). Un punto a 15 km se mueve 8.75 mm/año
y uno a 50 km, 14.3 mm/año. Muy lejos serían 17.5. Una red corta mide una $v$
menor que la real. Sobre la falla la deformación crece $3.7\times10^{-7}$ por
año.

## Durante el sismo

A lo largo de un ciclo de duración $T$, los dos lados se desplazan uno respecto
del otro $D = vT$. A la larga los bloques se mueven rígidos: 0 a la izquierda y
$D$ a la derecha. Lo que no ocurrió entre sismos ocurre en el sismo. Resta (2),
acumulada durante $T$:

$$
u(y) = \pm\frac{D}{2} - \frac{D}{\pi}\tan^{-1}\frac{y}{W}, \tag{4}
$$

con $+$ para $y > 0$ y $-$ para $y < 0$. Junto a la falla cada lado salta $D/2$.
A la distancia $W$ se mueve $D/4$. Lejos no se mueve.

{{< svg src="ciclo.typ" alt="Desplazamiento contra distancia a la falla. La curva entre sismos sube suave de cero a D. La curva del sismo salta en la falla y se anula lejos. La suma es un escalón de altura D." caption="Lo que se mueve el suelo entre dos sismos, durante el sismo y en total." >}}

Si la ruptura llega a la superficie y es mucho más larga que $W$, la distancia a
la que el movimiento cae a la mitad mide su profundidad.

**Ejemplo.** Con 35 mm/año, un sismo de 4 m repone 114 años de movimiento. Esa
cuenta da un orden de magnitud, no una fecha. El deslizamiento cambia de un
sismo a otro.

### Profundidad o deslizamiento

Muy lejos, $\tan^{-1}(y/W)\approx\pi/2 - W/y$. Al ponerlo en (4) queda

$$
u\approx\frac{DW}{\pi y}. \tag{5}
$$

De lejos solo se ve el producto $DW$. Una ruptura más profunda con menos
deslizamiento se parece a otra menos profunda con más.

{{< svg src="compromiso.typ" alt="Desplazamiento del suelo contra distancia a la falla para dos rupturas. Una desliza 3 metros hasta 10 kilómetros y la otra, 2 metros hasta 15. Cerca de la falla difieren medio metro. Desde unos 40 kilómetros casi coinciden." caption="Dos rupturas con el mismo producto $DW$. Solo los datos cercanos las distinguen." >}}

Una falla real tiene un largo limitado. Desde muy lejos parece un punto, y su
campo permanente decae como $1/r^2$. Las ondas de cuerpo decaen como $1/r$. Por
eso el desplazamiento permanente se mide cerca y las ondas se registran en todo
el mundo.

## En una zona de subducción

Pasa lo mismo sobre un plano inclinado. Mientras el contacto está trabado, la
placa que baja arrastra el borde del continente: la costa se mueve tierra
adentro y se deforma. En el gran sismo la costa salta hacia el mar. Las placas
no cambian de dirección: el continente recupera su forma.

El **déficit de deslizamiento** es lo que falta mover. Es la velocidad entre las
placas por el tiempo y por el **acoplamiento**, la fracción del contacto que
está trabada, de 0 a 1.

**Ejemplo.** Dos placas se acercan a 60 mm/año. En 280 años, con un acoplamiento
de 0.6, faltan $0.060(280)(0.6) = 10$ m. Es lo que habría si todo se soltara a
la vez. No es un pronóstico.

## Después

El suelo se sigue moviendo meses o años. Una parte es **deslizamiento
posterior** de la misma falla, sin ondas. Otra es el manto que fluye y se
acomoda. También hay **sismos lentos**: la falla desliza durante días o semanas
y nadie lo siente.

## Juntar los datos

| Dato                   | Qué aporta                                           |
| ---------------------- | ---------------------------------------------------- |
| Ondas lejanas          | Mecanismo, profundidad y duración                    |
| Acelerógrafos cercanos | Detalle de la ruptura en el tiempo                   |
| GPS e InSAR            | Cuál de los dos planos es la falla y cuánto se movió |
| Réplicas               | Tamaño del área que se rompió                        |

Ningún dato alcanza solo, como muestra (5). La inversión conjunta descarta los
modelos que fallan en alguno.

## Preguntas

**1.** Una estación mide su posición con un error de 5 mm cada vez. ¿Qué error
tiene la velocidad si mides dos veces con un año de diferencia? ¿Y con cinco
años?

{{< details "Solución" >}}

$v = (x_2 - x_1)/T$. Los dos errores son independientes y se suman sus
cuadrados: $\sigma_v = \sqrt2\,\sigma/T$. Son 7.1 mm/año con un año y 1.4 mm/año
con cinco. Para medir placas, la paciencia vale tanto como la precisión.

{{< /details >}}

**2.** Muestra que la suma de (2) y (4), acumulada durante un ciclo, es un
escalón.

{{< details "Solución" >}}

Entre sismos se acumula $\frac{D}{2} + \frac{D}{\pi}\tan^{-1}\frac{y}{W}$. Al
sumar (4), los arcos tangentes se cancelan y queda $D$ para $y > 0$ y cero para
$y < 0$.

{{< /details >}}

**3.** Una falla no llega a la superficie: se desliza entre $w$ y $W$. ¿Dónde se
mueve más el suelo?

{{< details "Solución" >}}

Es la solución hasta $W$ menos la solución hasta $w$:

$$
u = \frac{D}{\pi}\left[\tan^{-1}\frac{y}{w} - \tan^{-1}\frac{y}{W}\right].
$$

La derivada se anula cuando $w(W^2 + y^2) = W(w^2 + y^2)$, es decir, en $y =
\sqrt{wW}$. Sobre la traza el suelo no se mueve, y el máximo es menor que $D/2$.

{{< /details >}}

**4.** Un sismo en una falla larga que llega a la superficie movió el suelo 0.90
m a 5 km y 0.45 m a 20 km. Halla $W$ y $D$.

{{< details "Solución" >}}

Divide las dos medidas y $D$ desaparece:

$$
\frac{\pi/2 - \tan^{-1}(5/W)}{\pi/2 - \tan^{-1}(20/W)} = 2.
$$

Prueba valores. Con $W = 10$ sale 2.4 y con $W = 20$, 1.7. Al afinar, $W = 14$
km. Con la primera medida, $D = 2.3$ m.

{{< /details >}}
