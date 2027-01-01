---
title: "Física Nuclear I: asignación 3 2019-II (Bravo)"
layout: "exam"
exam: "Asignación 3 (Bravo)"
semester: "2019-II"
author: "jorge-aurelio-bravo-cabrejos"
original: "https://drive.google.com/file/d/1cCrG-ygxUDUVUYOesErLjpZVbDtXiMN-/view"
date: 2027-01-01
draft: false
math: true
---

La cinética de las reacciones y el modelo de la gota líquida: la primera
herramienta cuantitativa de la física nuclear.

## Problema 1

Considere la reacción d(t,n)α con un haz de deuterones de 200 keV y tritones en
reposo.

**(a)** Calcule el Q de la reacción.

**(b)** Calcule la energía de los neutrones en función del ángulo de emisión en
el sistema de laboratorio.

{{< details "Solución" >}}

**(a)** El Q es la diferencia de masas convertida:

$$
Q=(m_d+m_t-m_n-m_\alpha)c^2=(2.014102+3.016049-1.008665-4.002603)\times931.5\approx+17.6\ \text{MeV}
$$

El famoso 17.6 MeV de la fusión DT —la reacción de los reactores de fusión,
escogida exactamente porque este Q es el más grande accesible a temperaturas
alcanzables.

**(b)** Es un problema de dos cuerpos con masa inicial en movimiento. La
conservación de energía y momento da una cuadrática para la energía del neutrón
en función del ángulo de emisión respecto al haz. En el sistema del centro de
masa el neutrón sale con energía fija —la partición del Q más la energía
cinética inicial según las masas, $\approx\frac45(Q+E_{\text{cm}})$ para el
neutrón ligero— y el paso al laboratorio mezcla esa energía con el ángulo: los
neutrones emitidos hacia adelante concentran la suma de la velocidad del centro
de masa y la propia, los emitidos hacia atrás la resta. El rango resultante va
de unos 13 a unos 15.5 MeV según el ángulo —la fuente de neutrones de 14 MeV de
los laboratorios de fusión es exactamente esta reacción.

{{< /details >}}

## Problema 2

Calcule la diferencia porcentual entre las unidades de masa de los químicos y de
los físicos, usando sus respectivas definiciones.

{{< details "Solución" >}}

Antes de 1961 las dos comunidades usaban patrones distintos: los físicos
definían la unidad con el isótopo $^{16}$O exactamente igual a 16, y los
químicos con el oxígeno natural —la mezcla isotópica— igual a 16. La mezcla
natural pesa un poco más que el isótopo puro por las fracciones de $^{17}$O y
$^{18}$O:

$$
\bar M=0.99757(15.994915)+0.00038(16.999132)+0.00205(17.999160)\approx16.00447
$$

La unidad química era entonces más pequeña que la física en la razón
$16.00447/16\approx1.00028$ —una diferencia de apenas el **0.028%**, pero
suficiente para hacer incompatible la espectroscopía de precisión con la química
analítica. La unificación en el carbono-12 terminó con el cisma: la u moderna ya
no le debe nada al oxígeno.

{{< /details >}}

## Problema 3

**(a)** Calcule el número atómico del nucleido más estable con $A=87$ utilizando
el modelo nuclear de la gota líquida.

**(b)** Compare este resultado con los valores experimentales. Y prepare una
gráfica de sus resultados.

{{< details "Solución" >}}

**(a)** A lo largo de la cadena isobárica la masa es una parábola en $Z$: el
término de Coulomb $a_cZ^2/A^{1/3}$ empuja hacia menos protones y el de
asimetría $a_a(A-2Z)^2/A$ hacia $Z=A/2$. El mínimo de $M(Z)=\alpha+\beta
Z+\gamma Z^2$ está en

$$
Z^*=\frac{A}{2+0.0155A^{2/3}}=\frac{87}{2+0.0155\times19.7}\approx37.8
$$

es decir $Z=38$, el estroncio.

**(b)** El nucleido estable de masa 87 en la naturaleza es efectivamente el
$^{87}$Sr —y su vecino $^{87}$Rb (Z=37) es radiactivo, decae al estroncio con
una vida media de 49 mil millones de años, tres veces la edad del universo. El
modelo acierta el nucleido y además explica la existencia del reloj radiactivo
rubidio-estroncio con el que se datan las rocas.

{{< /details >}}

## Problema 4

**(a)** Prepare una gráfica de la masa de isóbaros con $A=138$ en función de su
número atómico usando valores experimentales.

**(b)** Calcule el parámetro de simetría par-par.

{{< details "Solución" >}}

**(a)** Las masas experimentales de la cadena $A=138$ —del cesio al cerio y
vecinos— forman no una sino **dos** parábolas paralelas: los núcleos par-par se
asientan en la inferior y los impar-impar en la superior, separadas por el doble
del término de apareamiento. Los isóbaros radiactivos caen en cascada beta por
las ramas hasta el fondo del valle, donde se encuentran los estables $^{138}$Ba
y $^{138}$Ce.

**(b)** La separación vertical de las dos parábolas es $2\delta$ y cada una está
desplazada $\delta$ del valor sin apareamiento. Midiendo las masas de tres
isóbaros consecutivos par-impar-par se despeja

$$
\delta=\frac{M_{\text{par-par}}+M_{\text{impar-impar}}-2M_{\text{par-impar interpolado}}}{2}
$$

es decir, midiendo las masas de tres o más isóbaros consecutivos y comparando
las dos parábolas se despeja $\delta$ directamente. El ajuste empírico del
modelo da $\delta\approx12/\sqrt{A}$ MeV —para $A=138$, apenas 1 MeV, pero
suficiente para decidir qué isóbaros son estables. El apareamiento es la
consecuencia macroscópica de que los nucleones prefieren ir de a pares con
espines opuestos: la física del condensado de Cooper aparece aquí veinte años
antes de la superconductividad teórica.

{{< /details >}}

## Problema 5

Calcule la energía de enlace de los nucleidos $^{88}$Sr y $^{137}$Ba usando el
modelo de la gota líquida y compare los resultados con los valores
experimentales.

{{< details "Solución" >}}

La fórmula de Weizsäcker con los coeficientes estándar $a_v=15.8$, $a_s=18.3$,
$a_c=0.714$, $a_a=23.2$ y apareamiento $\delta=12/\sqrt{A}$ MeV:

$$
B=a_vA-a_sA^{2/3}-a_c\frac{Z^2}{A^{1/3}}-a_a\frac{(A-2Z)^2}{A}+\delta
$$

Para el $^{88}$Sr ($Z=38$, par-par, $\delta=+1.28$ MeV): el modelo da
$B\approx760$ MeV, es decir $B/A\approx8.6$ MeV por nucleón. El valor
experimental es $768.5$ MeV ($B/A=8.73$).

Para el $^{137}$Ba ($Z=56$, $A$ impar, $\delta=0$): el modelo da $B\approx1138$
MeV contra el experimental $\approx1149$ MeV.

El acuerdo es del orden del uno por ciento en ambos —notable para un modelo que
trata el núcleo como un fluido clásico. Y las discrepancias mismas son la
lección: el $^{88}$Sr con $N=50$ liga **más** de lo que la gota predice, porque
50 es un número mágico —el cascarón cerrado que el modelo de gota no puede ver.
La física nuclear avanzó históricamente leyendo exactamente estos residuos.

{{< /details >}}
