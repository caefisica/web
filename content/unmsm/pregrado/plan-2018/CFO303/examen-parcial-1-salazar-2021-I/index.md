---
title: "Física Molecular: examen parcial 1, 2021-I (Salazar)"
layout: "exam"
exam: "Examen parcial 1 (Salazar)"
semester: "2021-I"
author: "luis-salazar-de-paz"
original: "https://drive.google.com/file/d/1V2DgVFQh5_Cvg7dw1-OB9msVhVCH1rPj/view"
date: 2026-12-22
draft: false
math: true
---

El examen consta de dos partes. La primera corresponde a preguntas conceptuales
de respuesta corta. La segunda corresponde a la solución de problemas.

## Parte A. Preguntas conceptuales

Enuncie, describa de manera concisa y justifique explícitamente.

1. ¿Qué es una expansión?
2. ¿Cuándo se formaron las moléculas?
3. ¿Qué plantea la hipótesis de continuidad en los medios materiales?
4. ¿Cuáles son las principales propiedades físicas de los medios continuos?
5. Describa las propiedades intensivas y extensivas.
6. ¿Cuáles son las principales propiedades de los sólidos?
7. ¿Cuál es la diferencia entre una deformación isotrópica y una distorsional?
8. ¿Cómo se define el módulo elástico?
9. ¿Cómo se clasifican las fuerzas según su acción?
10. ¿Cómo se denomina a la ecuación $\sigma = \varepsilon Y$?
11. ¿Qué es un módulo de compresibilidad y qué la compresibilidad?
12. ¿Cómo se pueden clasificar las deformaciones?
13. Identifique los tipos de esfuerzos.
14. ¿Qué es la densidad y cómo se la puede clasificar?
15. ¿El coeficiente de Poisson es un indicador elástico? ¿Cómo se define?
16. ¿Qué es y cómo se expresa la energía elástica?
17. ¿Qué es el punto de fluencia?
18. ¿La deformación por cizalladura se da en todos los cuerpos materiales?
19. ¿Cómo está constituido un péndulo giratorio?
20. ¿Qué es la histéresis elástica?

{{< details "Solución" >}}

1. Es el aumento de volumen de un cuerpo, por ejemplo al subir su temperatura o
   al bajar la presión que soporta.
2. Las primeras se formaron cuando el universo se enfrió lo suficiente para que
   los átomos neutros se unieran, unos cientos de miles de años después del Big
   Bang.
3. Que la materia llena el espacio sin huecos. Así, la densidad, la presión y la
   velocidad son funciones continuas de la posición, aunque la materia esté
   hecha de moléculas.
4. Densidad, presión, temperatura, elasticidad, viscosidad, tensión superficial
   y conductividad térmica, entre otras.
5. Las intensivas no dependen de la cantidad de materia (temperatura, presión,
   densidad). Las extensivas sí (masa, volumen, energía).
6. Tienen forma y volumen propios, resisten esfuerzos de corte y son elásticos
   hasta cierto límite. También se describen por su dureza, ductilidad y
   fragilidad.
7. En la isotrópica cambia el volumen y se conserva la forma. En la distorsional
   cambia la forma y se conserva el volumen.
8. Es el cociente entre el esfuerzo y la deformación unitaria, en la región
   donde son proporcionales.
9. En fuerzas de volumen, que actúan a distancia sobre toda la masa (el peso), y
   fuerzas de superficie, que actúan por contacto (la presión).
10. Ley de Hooke para tracción o compresión. $Y$ es el módulo de Young.
11. El módulo es $B = -V\,\Delta p/\Delta V$ y mide la resistencia a cambiar de
    volumen. La compresibilidad es su inversa, $\kappa = 1/B$.
12. Según el efecto, en longitudinales, volumétricas y de corte. Según la
    recuperación, en elásticas y plásticas.
13. De tracción, de compresión (también el volumétrico) y de corte. La flexión y
    la torsión combinan los anteriores.
14. Es la masa por unidad de volumen. Puede ser absoluta o relativa a otra
    sustancia, y media o local.
15. Sí. Es el cociente, con signo cambiado, entre la deformación unitaria
    transversal y la longitudinal: $\nu = -\varepsilon_t/\varepsilon_l$.
16. Es la energía que guarda un cuerpo deformado. En tracción, $U =
    \dfrac{1}{2}F\,\Delta L$, y por unidad de volumen, $u =
    \dfrac{1}{2}\sigma\varepsilon$.
17. Es el punto de la curva de esfuerzo y deformación donde el material empieza
    a deformarse mucho sin que aumente casi el esfuerzo. La deformación ya es
    permanente.
18. Como deformación elástica, solo en los sólidos. Un fluido en reposo no
    sostiene esfuerzos de corte: fluye.
19. Por un cuerpo rígido, como un disco, colgado de un alambre fijo en el otro
    extremo. Al girar el cuerpo, el alambre se tuerce y ejerce un momento
    restaurador $\tau = -\kappa\theta$.
20. Es la diferencia entre las curvas de carga y de descarga de un material. El
    área entre ellas es la energía que se disipa como calor en cada ciclo.

{{< /details >}}

## Problema 1

Un bloque de masa $15\ \text{kg}$, sujeto a un extremo de un alambre de acero
cuya longitud sin estirar es de $0{,}5\ \text{m}$, gira en un círculo vertical
con una velocidad angular de magnitud $0{,}2\ \text{rad/s}$ en el punto más bajo
de su trayectoria. La sección transversal del alambre es $0{,}02\ \text{cm}^2$.
Calcule el alargamiento del alambre cuando el bloque se encuentra en el punto
más bajo de su trayectoria.

{{< details "Solución" >}}

En el punto más bajo la tensión sostiene el peso y da la aceleración centrípeta:

$$
F = m(g + \omega^2L) = 15\left[9{,}8 + (0{,}2)^2(0{,}5)\right] = 147{,}3\ \text{N}
$$

Con $Y = 2{,}0\times10^{11}\ \text{Pa}$ para el acero:

$$
\Delta L = \frac{FL}{AY} = \frac{(147{,}3)(0{,}5)}{(2{,}0\times10^{-6})(2{,}0\times10^{11})} = 1{,}84\times10^{-4}\ \text{m} = 0{,}184\ \text{mm}
$$

También está en la
[práctica dirigida 1, problema 9](../practica-dirigida-1-2021-i/#problema-9).

{{< /details >}}

## Problema 2

Un alambre de cobre de $8\ \text{m}$ de longitud y otro de acero de
$4\ \text{m}$ de longitud, con una sección transversal de $0{,}5\ \text{cm}^2$
cada uno, están unidos por sus extremos y se someten a una tensión de
$500\ \text{N}$.

- **a)** ¿Cuál es la variación de longitud que experimenta cada alambre?
- **b)** ¿Cuál es la energía potencial elástica del sistema?

{{< details "Solución" >}}

**a)** Los dos alambres soportan la misma tensión. Con $Y_{\text{Cu}} =
1{,}1\times10^{11}$ y $Y_{\text{acero}} = 2{,}0\times10^{11}\ \text{Pa}$:

$$
\Delta L_{\text{Cu}} = \frac{(500)(8)}{(5\times10^{-5})(1{,}1\times10^{11})} = 7{,}27\times10^{-4}\ \text{m}
$$

$$
\Delta L_{\text{acero}} = \frac{(500)(4)}{(5\times10^{-5})(2{,}0\times10^{11})} = 2{,}00\times10^{-4}\ \text{m}
$$

**b)** La energía es la suma de las dos:

$$
U = \frac{1}{2}F(\Delta L_{\text{Cu}} + \Delta L_{\text{acero}}) = \frac{1}{2}(500)(9{,}27\times10^{-4}) = 0{,}232\ \text{J}
$$

{{< /details >}}

## Problema 3

Si un bloque de concreto de masa $10\ \text{kg}$ se cuelga de un alambre de
bronce fosforoso de longitud $2\ \text{m}$ y radio $1\ \text{mm}$. Datos del
bronce: $Y = 10\times10^{10}\ \text{Pa}$, límite elástico
$4{,}2\times10^{8}\ \text{Pa}$, carga de rotura $5{,}6\times10^{10}\ \text{Pa}$.

- **a)** ¿Cuánto será el alargamiento?
- **b)** ¿Se habrá rebasado el límite de elasticidad?
- **c)** ¿Se romperá el alambre?

**Nota:** la carga de rotura del bronce fosforoso es del orden de
$5{,}6\times10^{8}\ \text{Pa}$. El exponente $10$ de la hoja parece una errata,
pero no cambia las respuestas.

{{< details "Solución" >}}

El esfuerzo en el alambre es

$$
\sigma = \frac{mg}{\pi r^2} = \frac{(10)(9{,}8)}{\pi(1\times10^{-3})^2} = 3{,}12\times10^{7}\ \text{Pa}
$$

**a)** El alargamiento es

$$
\Delta L = \frac{\sigma L}{Y} = \frac{(3{,}12\times10^{7})(2)}{10\times10^{10}} = 6{,}24\times10^{-4}\ \text{m} = 0{,}624\ \text{mm}
$$

**b)** No. El esfuerzo es unas $13$ veces menor que el límite elástico.

**c)** No. Si no pasa el límite elástico, tampoco llega a la carga de rotura.

{{< /details >}}

## Problema 4

Un bloque de masa $4{,}00\ \text{kg}$ se cuelga de un alambre vertical de acero
fijo de un techo, de $2{,}00\ \text{m}$ de largo y sección transversal de área
$5{,}00\times10^{-3}\ \text{cm}^2$. $Y_{\text{acero}} =
20\times10^{10}\ \text{Pa}$.

- **a)** Calcule cuánto se estira el alambre.

Suponga ahora que una fuerza externa de magnitud $F$ tira lentamente del bloque
hacia abajo moviéndolo $0{,}0600\ \text{cm}$ desde su posición de equilibrio.
Calcule:

- **b)** el trabajo desarrollado por la fuerza de gravedad cuando el bloque baja
  $0{,}0600\ \text{cm}$;
- **c)** el trabajo desarrollado por la fuerza $\vec{F}$;
- **d)** el trabajo desarrollado por la fuerza que el alambre ejerce sobre el
  bloque;
- **e)** el cambio de energía potencial elástica (energía potencial asociada al
  esfuerzo de tensión del alambre) cuando el bloque baja $0{,}0600\ \text{cm}$.
- **f)** Compare las respuestas de los ítems d) y e).

{{< details "Solución" >}}

**a)** El alambre se comporta como un resorte de constante

$$
k = \frac{AY}{L} = \frac{(5{,}00\times10^{-7})(20\times10^{10})}{2{,}00} = 5{,}00\times10^{4}\ \text{N/m}
$$

$$
\Delta L = \frac{mg}{k} = \frac{39{,}2}{5{,}00\times10^{4}} = 7{,}84\times10^{-4}\ \text{m} = 0{,}784\ \text{mm}
$$

**b)** Con $x = 6{,}00\times10^{-4}\ \text{m}$:

$$
W_g = mgx = (39{,}2)(6{,}00\times10^{-4}) = 0{,}0235\ \text{J}
$$

**c)** El bloque baja lentamente, así que $F$ crece de $0$ a $kx$:

$$
W_F = \frac{1}{2}kx^2 = \frac{1}{2}(5{,}00\times10^{4})(6{,}00\times10^{-4})^2 = 0{,}0090\ \text{J}
$$

**d)** La energía cinética no cambia, y el trabajo total es cero:

$$
W_{\text{alambre}} = -(W_g + W_F) = -0{,}0325\ \text{J}
$$

**e)** El alargamiento pasa de $\Delta L$ a $\Delta L + x$:

$$
\Delta U = \frac{1}{2}k\left[(\Delta L + x)^2 - \Delta L^2\right] = 0{,}0325\ \text{J}
$$

**f)** Son iguales y de signo contrario, $\Delta U = -W_{\text{alambre}}$,
porque la fuerza elástica es conservativa.

{{< /details >}}
