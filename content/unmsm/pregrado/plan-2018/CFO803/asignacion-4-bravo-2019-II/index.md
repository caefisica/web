---
title: "Física Nuclear I: asignación 4 2019-II (Bravo)"
layout: "exam"
exam: "Asignación 4 (Bravo)"
semester: "2019-II"
author: "jorge-aurelio-bravo-cabrejos"
original: "https://drive.google.com/file/d/1_sgKcWw39jR6udsO-8xCjQ6133HM5aSg/view"
date: 2027-01-01
draft: false
math: true
---

La dispersión de Rutherford como instrumento cuantitativo: contar partículas
para pesar núcleos, y donde la ley de Coulomb deja de contar la verdad.

## Problema 1

Considere un haz de partículas alfa de energía cinética de 5.3 MeV (emitidos por
polonio) de intensidad de 10 000 partículas/s, que incide perpendicular sobre
una hojuela de oro de densidad 19.3 g/cm³ y espesor 0.1 micrones. Se coloca un
contador de partículas alfa de apertura de 1 cm² de área a 10 cm de distancia de
la hojuela, de tal manera que la recta que va del centro del contador al centro
del área donde incide el haz sobre la hojuela hace un ángulo θ con la dirección
de incidencia del haz. Calcule el número de cuentas por hora de partículas alfa
detectadas para θ=5°, 10° y 40°.

{{< details "Solución" >}}

La cadena es la del experimento original: tasa = intensidad × blancos por área ×
sección eficaz diferencial × ángulo sólido. La fórmula de Rutherford en unidades
prácticas:

$$
\frac{d\sigma}{d\Omega}=1.296\left(\frac{zZ}{E_{\text{MeV}}}\right)^2\csc^4\frac\theta2\ \text{mb/sr}
$$

Para alfa ($z=2$) sobre oro ($Z=79$) a 5.3 MeV el prefactor es
$1.296\times(158/5.3)^2\approx1152$ mb/sr. Los blancos por área:
$n\,t=(19.3/197)N_A\times10^{-5}\approx5.9\times10^{17}$ átomos/cm², y el ángulo
sólido del contador $\Delta\Omega=1/100=0.01$ sr. La tasa por hora es
$10^4\times5.9\times10^{17}\times(d\sigma/d\Omega)\times10^{-27}\times0.01\times3600$
con la conversión de milibarns:

| θ   | cuentas/hora             |
| --- | ------------------------ |
| 5°  | $\approx6.8\times10^{4}$ |
| 10° | $\approx4.2\times10^{3}$ |
| 40° | $\approx18$              |

La dependencia $\csc^4(\theta/2)$ es brutal: de 5° a 40° la tasa cae por un
factor de casi cuatro mil. Es exactamente esa caída empinada la que hizo creíble
el experimento —cuando Geiger y Marsden encontraron cuentas a ángulos grandes
donde el modelo de Thomson predecía esencialmente cero, la única explicación
posible era la carga concentrada en un núcleo.

{{< /details >}}

## Problema 2

Considere el arreglo experimental del problema anterior usando una hojuela de
cobre de espesor de 0.1 micrones y densidad de 8.9 g/cm³ en vez de la de oro.
Cuando θ=10° el conteo es de 820 cuentas por hora. De este dato, calcule el
número atómico de cobre.

{{< details "Solución" >}}

La tasa es proporcional a $Z^2$ y a la densidad numérica de átomos —que depende
de la masa molar del material, pero no de $Z$ directamente. Invirtiendo la
cadena del problema anterior con los datos del cobre:

Despejando $Z^2$ de la fórmula de Rutherford —la tasa medida dividida por todos
los factores geométricos, la intensidad, los blancos y el $\csc^4$— la cuenta
numérica directa da

$$
Z\approx29
$$

—exactamente el número atómico del cobre. El experimento de Rutherford
convertido en espectrómetro: contando partículas se pesa la carga nuclear de un
material desconocido. Que la inversión dé un entero exacto no es suerte del
problema: la carga nuclear es entera por construcción de la materia, y la
dispersión la mide.

{{< /details >}}

## Problema 3

Cuando se bombardea una hojuela de Al con partículas alfa de energía 7.68 MeV,
se observa que la ley de dispersión de Rutherford ya no se cumple a partir de un
ángulo de dispersión de 60° en el sistema de laboratorio. Calcule el radio
aproximado del núcleo de Al en este experimento si una partícula alfa posee un
radio aproximado de $2.0\times10^{-13}$ cm.

{{< details "Solución" >}}

La ley de Rutherford se rompe cuando el alfa deja de verse como carga puntual
—es decir, cuando la trayectoria llega a tocar la materia nuclear. La distancia
de máximo acercamiento a ángulo de dispersión θ sigue de la conservación de
energía y momento angular en la hipérbola de Coulomb:

$$
r_{\min}=\frac{zZe^2}{4\pi\varepsilon_0\,2E}\left(1+\csc\frac\theta2\right)
$$

Con $zZ=2\times13$ y el factor $e^2/4\pi\varepsilon_0=1.44$ MeV·fm, el
coeficiente es $37.4$ MeV·fm. En el umbral de la ruptura, $\theta=60°$ y
$\csc30°=2$:

$$
r_{\min}=\frac{37.4}{2\times7.68}(1+2)\approx7.3\ \text{fm}
$$

Esa distancia es centro a centro: la suma del radio nuclear y el radio del alfa.
Descontando los 2 fm del proyectil:

$$
\boxed{R_{\text{Al}}\approx5.3\ \text{fm}}
$$

en la escala correcta para un núcleo de $A=27$ —la fórmula sistemática
$1.2A^{1/3}$ da 3.6 fm para el borde de densidad media, y la diferencia es la
piel difusa del núcleo: lo que el alfa "toca" es la cola exterior de la
distribución de materia.

{{< /details >}}

## Problema 4

Considere un haz de protones de energía cinética de 500 MeV, el cual incide de
manera perpendicular sobre un arreglo sándwich de una placa de plomo de 15 cm de
grosor y una plancha de Cu de 15 cm de grosor. Determine la energía final de los
protones luego de atravesar las placas. ¿Depende este resultado del orden en que
se atraviesan las placas?

{{< details "Solución" >}}

La pérdida de energía por ionización sigue la curva de Bethe-Bloch: a 500 MeV el
protón está cerca del mínimo de ionización, con pérdida alrededor de 1.8
MeV·cm²/g escalada por la densidad. En el plomo ($\rho=11.3$ g/cm³) los 15 cm
cuestan aproximadamente $1.8\times11.3\times15\approx300$ MeV; en el cobre
($8.96$ g/cm³) otros $\approx240$ MeV. Las dos placas juntas son más que la
energía inicial —el protón no sale, o sale arrastrándose según las cifras
exactas de las tablas.

Y aquí está la física del problema: **el orden sí importa**, porque la tasa de
pérdida depende de la energía que queda. Bethe-Bloch cae como $1/\beta^2$ a
bajas energías —la curva de Bragg— así que la placa atravesada en segundo lugar
detiene al protón mucho más eficazmente que la primera. Si el plomo va primero,
el cobre recibe protones ya lentos y los frena con eficacia creciente; invertir
el orden cambia la energía en cada frontera y por tanto el resultado final. La
regla práctica de los blindajes: el material que ponga último trabaja sobre
proyectiles ya degradados, y el orden de un sándwich es una variable de diseño,
no un detalle.

{{< /details >}}
