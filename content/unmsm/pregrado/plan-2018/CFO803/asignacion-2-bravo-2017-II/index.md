---
title: "Física Nuclear I: asignación 2, 2017-II (Bravo)"
layout: "exam"
exam: "Asignación 2 (Bravo)"
semester: "2017-II"
author: "jorge-aurelio-bravo-cabrejos"
original: "https://drive.google.com/file/d/1I5CHykQ8DMLDjGq8Tr8ljm0YS3THyokb/view"
date: 2027-01-01
draft: false
math: true
---

La versión de 2017 de la asignación de cinética: el acelerador de tres bolas, la
distancia de máximo acercamiento y la dispersión de Rutherford. Fecha de
entrega: 3 de octubre del 2017.

## Problema 1

Considere un acelerador de colisión múltiple de tres bolas y masas $m_1=50$ g,
$m_2=30$ g y $m_3=20$ g respectivamente. Para el caso en que se le deja caer
desde una altura de un metro:

**(a)** Calcule la rapidez final de la masa $m_3$ bajo la condición que el
coeficiente de restitución es 1.

**(b)** Tomando como referencia la masa $m_1$, determine las masas $m_2$ y $m_3$
de manera que la masa $m_3$ tenga la mayor energía cinética final posible (caso
óptimo).

{{< details "Solución" >}}

**(a)** La cadena es el experimento de escritorio favorito de la física: las
bolas caen juntas con $v=\sqrt{2gh}=4.43$ m/s, la grande rebota en el suelo y
las colisiones elásticas ocurren en cascada. Primera colisión, $m_1$ subiendo
contra $m_2$ bajando:

$$
v_2'=v\,\frac{3m_1-m_2}{m_1+m_2}=v\,\frac{150-30}{80}=1.5\,v
$$

Ahora $m_2$ sube a $1.5v$ y choca con $m_3$, que aún baja a $v$:

$$
v_3'=\frac{2m_2(1.5v)+(m_3-m_2)(-v)}{m_2+m_3}=\frac{60\times1.5v-10(-v)}{50}=\frac{100v}{50}=2v\approx8.9\ \text{m/s}
$$

La bola pequeña sale al **doble** de la rapidez del impacto y alcanza cuatro
metros —cuatro veces la altura de la caída— con energía que las dos bolas
grandes le ceden en la cascada. Es el principio del rebote múltiple con el que
se explica la aceleración de partículas en choques astrofísicos.

**(b)** La optimización tiene estructura conocida: fijada $m_1$, la rapidez de
la última bola se maximiza cuando cada masa intermedia divide la razón total en
pasos iguales —la cadena de masas en progresión geométrica, resultado clásico de
estos choques en serie. Para la energía cinética final hace falta además fijar
la masa total, porque sin esa restricción la energía disponible crece con ella;
con la suma fija, el óptimo reparte la cascada de modo que ninguna intermedia
sea ni tan pesada que retenga el momento ni tan ligera que no lo capture.

{{< /details >}}

## Problema 2

¿Cuál es la distancia de máximo acercamiento de partículas alfa de 6 MeV a
núcleos de hierro y oro, en un experimento de dispersión de Rutherford, y
compárela con los radios nucleares respectivos?

{{< details "Solución" >}}

En la colisión frontal toda la energía cinética se convierte en energía
potencial de Coulomb en el punto de retorno:

$$
d=\frac{zZe^2}{4\pi\varepsilon_0 E}=\frac{2Z\times1.44\ \text{MeV·fm}}{6\ \text{MeV}}
$$

Hierro ($Z=26$): $d\approx12.5$ fm, contra un radio nuclear de
$1.2\times56^{1/3}\approx4.6$ fm —la suma con el radio del alfa es apenas 6.6
fm, la mitad de la distancia de retorno. Oro ($Z=79$): $d\approx37.9$ fm frente
a unos 9 fm de radios sumados —el alfa ni siquiera se acerca.

La comparación es la defensa interna del experimento de Rutherford: a 6 MeV el
proyectil muere de viejo en la colina de Coulomb mucho antes de tocar el núcleo,
así que la dispersión medida era exactamente la de cargas puntuales y la
conclusión —toda la carga positiva concentrada— era inevitable. La ley solo se
rompe cuando la energía alcanza para asomarse por encima de la barrera, como en
el problema del aluminio de la asignación 4 de 2019.

{{< /details >}}

## Problema 3

Considere un haz de partículas alfa de energía cinética de 5.3 MeV (emitidos por
polonio) de intensidad de 10 000 partículas/s, que incide perpendicular sobre
una hojuela de oro de densidad 19.3 g/cm³ y grosor 0.1 micrones. Se coloca un
contador de partículas alfa de apertura de 1 cm² de área a 5 cm de distancia de
la hojuela, de tal manera que la recta que va del centro del contador al centro
del área donde incide el haz sobre la hojuela hace un ángulo θ con la dirección
de incidencia del haz. Calcule el número de cuentas por hora de partículas alfa
detectadas para θ=5°, 10° y 60°.

{{< details "Solución" >}}

El mismo cálculo de la asignación de 2019 con el detector cuatro veces más cerca
en ángulo sólido, $\Delta\Omega=1/25=0.04$ sr. Con el prefactor de 1152 mb/sr,
los $5.9\times10^{17}$ átomos/cm² del oro y la cadena tasa = intensidad ×
blancos × sección eficaz × ángulo sólido:

| θ   | cuentas/hora             |
| --- | ------------------------ |
| 5°  | $\approx2.7\times10^{5}$ |
| 10° | $\approx1.7\times10^{4}$ |
| 60° | $\approx16$              |

A 60° el contador escucha unas dieciséis partículas por hora —el goteo tenue que
Geiger y Marsden contaron a ojo en la oscuridad, y que el modelo del pudín
predecía imposible.

{{< /details >}}

## Problema 4

Considere el arreglo experimental del problema anterior usando una hojuela de
cobre de grosor de 0.1 micrones y densidad de 8.9 g/cm³ en vez de la de oro.
Cuando θ=10° el conteo es de 205 cuentas por hora. De este dato, calcule el
número atómico de cobre.

{{< details "Solución" >}}

_La hoja es internamente inconsistente: la inversión directa del dato no
devuelve el cobre. Se transcribe fielmente y se discute la discrepancia._

Invirtiendo la fórmula de Rutherford con todos los factores del arreglo — la
tasa dividida por intensidad, blancos, el $\csc^4$ y el ángulo sólido— el dato
impreso da $Z\approx7$, que no es el cobre. El cálculo directo muestra dónde
está el problema: para el cobre verdadero ($Z=29$) la tasa esperada en esta
geometría es la del oro reescalada por $(29/79)^2$ y por la mayor densidad
numérica de átomos del cobre, factor total $\approx0.19$, es decir unas **3300
cuentas por hora** — dieciséis veces las 205 impresas. El ejercicio correcto,
con el dato consistente, es el de la asignación de 2019: ahí el conteo impreso
de 820 por hora en la geometría de 10 cm invierte exactamente a $Z=29$, y la
lección vale por las dos hojas —la carga nuclear es entera y la dispersión la
mide, siempre que la hoja de datos esté bien hecha.

{{< /details >}}

## Problema 5

Calcule la energía cinética de los neutrones producidos por el bombardeo de
tritones con deuterones de 200 keV en que se da la reacción d(t,⁴He)n, en
función del ángulo en que se emite el neutrón.

{{< details "Solución" >}}

Es la cinética de la reacción de fusión de la asignación 3 de 2019: el Q de 17.6
MeV se reparte en el centro de masa con el neutrón ligero llevándose cerca de
las cuatro quintas partes, y el paso al laboratorio modula la energía con el
ángulo de emisión —hacia adelante la suma de velocidades, hacia atrás la resta.
El rango resultante va de unos 13 a unos 15.5 MeV según el ángulo: la fuente de
neutrones de 14 MeV de los laboratorios de fusión y de la espectroscopia de
activación es exactamente esta reacción.

{{< /details >}}
