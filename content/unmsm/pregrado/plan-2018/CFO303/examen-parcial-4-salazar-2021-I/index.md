---
title: "Física Molecular: examen parcial 4, 2021-I (Salazar)"
layout: "exam"
exam: "Examen parcial 4 (Salazar)"
semester: "2021-I"
author: "luis-salazar-de-paz"
original: "https://drive.google.com/file/d/1Q0YLIOGZtTBH38_xQoldQGfPwAOFEXpb/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 1 de septiembre de 2021. Consta de dos partes. La primera corresponde
a preguntas conceptuales de respuesta corta. La segunda corresponde a la
solución de problemas.

## Parte A. Preguntas conceptuales

(10 puntos) Enuncie, describa de manera concisa y justifique explícitamente cada
una de sus respuestas.

1. Dos cuerpos en equilibrio térmico entre sí deben estar en equilibrio térmico
   con un tercer cuerpo.
2. El tamaño del kelvin es el mismo que el del grado centígrado, e igual al del
   grado Fahrenheit.
3. Dos sistemas hidrostáticos $A$ y $B$ están separados por una pared
   diatérmica. Si la presión del sistema $A$ es mayor que la del sistema $B$,
   entonces la temperatura del sistema $A$ es mayor que la del sistema $B$.
4. ¿En días fríos las tuberías de agua podrían reventar?
5. Si un gas ideal permanece a temperatura constante, entonces la presión y el
   volumen varían de manera directamente proporcional.
6. Si a una cierta cantidad de gas ideal se le duplica la temperatura (°C) a
   presión (atm) constante, entonces necesariamente se duplica su volumen.
7. Si a una cierta porción de agua se le suministra calor, entonces siempre el
   agua elevará su temperatura y parte del líquido se evaporará.
8. ¿Las papas se hornearán mejor y en menos tiempo si previamente se las
   atraviesa con un clavo?
9. Un porongo (botijo) de barro mantiene fresca el agua en su interior. ¿Por
   qué?
10. Al acabar de ducharnos sentimos frío, pero después de secarnos ya no, a
    pesar de que en el cuarto de baño la temperatura no haya variado. ¿Por qué?
11. El trabajo necesario para que un sistema hidrostático evolucione desde un
    estado $A$ hasta otro $B$ se expresa como $\int_A^B P\,dV$.
12. En todo proceso isotérmico, la energía interna se mantiene constante.
13. En un sistema termodinámico que evoluciona de un estado inicial a otro
    final, el trabajo será el mismo para todos los caminos adiabáticos posibles
    que unan ambos estados.
14. Es imposible enfriar un cuarto dejando abierta la puerta del refrigerador.
15. El segundo principio de la termodinámica afirma que es imposible que un
    sistema reciba una cierta cantidad de calor y lo convierta íntegramente en
    trabajo.
16. Todo proceso reversible es cuasiestático.
17. Todas las máquinas de Carnot son reversibles.
18. Entre dos focos térmicos $F_1$ y $F_2$ funcionan dos motores reversibles,
    $R_1$ y $R_2$. En el primero la sustancia de trabajo es vapor de agua
    (considérelo como un gas ideal) y en el segundo, una mezcla líquido-vapor de
    agua. El rendimiento del motor $R_1$ es mayor que el de $R_2$, ya que en el
    segundo parte de la energía se gasta en evaporar parte del líquido.
19. Entre dos focos térmicos $F_1$ y $F_2$ funcionan dos motores, uno reversible
    ($R$) y otro irreversible ($I$). Ambos motores extraen la misma cantidad de
    calor del foco caliente. Se cumple entonces que el calor cedido al foco frío
    por $R$ es menor que el de $I$.
20. En todo proceso adiabático la entropía del universo se mantiene constante.

{{< details "Solución" >}}

1. Falso. El principio cero dice otra cosa: si dos cuerpos están en equilibrio
   térmico con un tercero, lo están entre sí. El tercero puede tener otra
   temperatura.
2. Solo la primera parte es verdadera. Un kelvin equivale a $1{,}8$ grados
   Fahrenheit.
3. Falso. La pared diatérmica deja pasar calor hasta que las temperaturas se
   igualan, sean cuales sean las presiones.
4. Sí. El agua aumenta de volumen cerca de $9\%$ al congelarse y puede romper el
   tubo.
5. Falso. Son inversamente proporcionales: $PV$ es constante.
6. Falso. El volumen es proporcional a la temperatura absoluta. De $20$ a
   $40\ \text{°C}$ aumenta solo $7\%$.
7. Falso. En un cambio de fase, el calor no cambia la temperatura: el agua que
   hierve sigue a $100\ \text{°C}$ a $1\ \text{atm}$.
8. Sí. El metal conduce mejor que la papa y lleva calor a su interior.
9. El barro es poroso. Parte del agua sale a la superficie y se evapora, y toma
   del botijo el calor que necesita.
10. El agua sobre la piel se evapora y le quita calor al cuerpo. Al secarnos,
    ese proceso termina.
11. Vale solo si el proceso es cuasiestático. En ese caso la integral es el
    trabajo que hace el sistema. El que se hace sobre él tiene el signo
    contrario.
12. Falso en general. Se cumple en un gas ideal. En un cambio de fase a
    temperatura constante, la energía interna cambia.
13. Verdadero. Con $Q = 0$, el trabajo es el cambio de energía interna, que
    depende solo de los dos estados.
14. Verdadero. El refrigerador entrega al cuarto el calor que extrae más el
    trabajo del motor, y el cuarto se calienta.
15. Falso tal como está escrito. Eso es imposible si es el único efecto de un
    ciclo. En una expansión isotérmica, un gas ideal convierte todo el calor en
    trabajo, pero termina en otro estado.
16. Verdadero. Pasa por estados de equilibrio. Lo contrario no siempre se
    cumple, por ejemplo si hay fricción.
17. Verdadero. El ciclo de Carnot se define con dos isotermas y dos adiabáticas
    reversibles.
18. Falso. Por el teorema de Carnot, todos los motores reversibles entre los
    mismos focos tienen el mismo rendimiento, sin importar la sustancia.
19. Verdadero. El reversible tiene mayor rendimiento, produce más trabajo con el
    mismo calor y cede menos al foco frío.
20. Falso. Solo si es reversible. En uno irreversible, como la expansión libre,
    la entropía aumenta.

{{< /details >}}

## Problema 1

(3 puntos) Un estudiante de física observa que los postes de cableado telefónico
en Puno están separados $35\ \text{m}$ y que en una zona el cable entre dos
postes está pandeado. Se pregunta: ¿en cuánto será más largo el alambre de cobre
un día de verano, cuando la temperatura sea de $35\ \text{°C}$, respecto a otro
día de invierno, cuando la temperatura sea de $-10\ \text{°C}$?
($\alpha_{\text{Cu}} = 16{,}6\times10^{-6}\ \text{°C}^{-1}$).

{{< details "Solución" >}}

Se toma como longitud inicial la distancia entre postes:

$$
\Delta L = \alpha L\,\Delta T = (16{,}6\times10^{-6})(35)(45) = 0{,}026\ \text{m} = 2{,}6\ \text{cm}
$$

El cable pandeado es algo más largo que $35\ \text{m}$, pero la diferencia
apenas cambia el resultado.

{{< /details >}}

## Problema 2

(4 puntos) El calor específico de determinada sustancia es $C(T) = C_1 +
C_2T^2$, donde $T$ está en $\text{°C}$, y $C_1$ y $C_2$ son constantes. Halle la
cantidad de calor $\Delta Q$ por unidad de masa necesaria para elevar la
temperatura de la sustancia desde $0\ \text{°C}$ hasta $10\ \text{°C}$. Si se
supone que el calor específico a la temperatura de $5\ \text{°C}$ proporciona
una buena aproximación dentro del intervalo de temperatura, obtenga una
expresión para el error que se causa en el cálculo de $\Delta Q$ utilizando esta
aproximación.

{{< details "Solución" >}}

El calor exacto y el aproximado, por unidad de masa, son

$$
\Delta Q = \int_0^{10}(C_1 + C_2T^2)\,dT = 10\,C_1 + \frac{1000}{3}C_2
$$

$$
\Delta Q' = 10\,C(5) = 10\,C_1 + 250\,C_2
$$

El error es

$$
\Delta Q - \Delta Q' = \frac{250}{3}C_2 = 83{,}3\,C_2
$$

El error relativo está en la
[práctica dirigida 5, problema 7](../practica-dirigida-5-2021-i/#problema-7).

{{< /details >}}

## Problema 3

(3 puntos) Estudiantes de física construyen un horno para una panadería casera,
cuyas paredes hacen con ladrillos refractarios de espesor $15\ \text{cm}$ y
conductividad térmica de $0{,}14\ \text{W/(m °C)}$. Un día de operación la
temperatura en el interior del horno es de $400\ \text{°C}$ y en el exterior,
$20\ \text{°C}$.

- **a)** Halle la pérdida de calor por unidad de superficie del horno y por
  unidad de tiempo a través de las paredes.
- **b)** Para reducir las pérdidas de calor al $50\%$ recubren las paredes del
  horno con amianto, el cual tiene una conductividad térmica de
  $0{,}04\ \text{W/(m °C)}$. Determine el espesor de la capa de amianto.
- **c)** Si la capa de amianto recubre el interior del horno, ¿cuál sería la
  temperatura en la superficie de separación entre el amianto y el ladrillo?

{{< details "Solución" >}}

**a)** Por conducción a través del ladrillo:

$$
q = \frac{k_1\,\Delta T}{L_1} = \frac{(0{,}14)(400 - 20)}{0{,}15} = 355\ \text{W/m}^2
$$

**b)** Las resistencias térmicas de las dos capas se suman. Para que el flujo
baje a la mitad, la del amianto debe ser igual a la del ladrillo:

$$
\frac{L_2}{k_2} = \frac{L_1}{k_1} \qquad L_2 = \frac{(0{,}04)(0{,}15)}{0{,}14} = 0{,}043\ \text{m} = 4{,}3\ \text{cm}
$$

**c)** Con resistencias iguales, cada capa tiene la mitad de la diferencia de
temperatura:

$$
T = 400 - \frac{380}{2} = 210\ \text{°C}
$$

{{< /details >}}
