---
title: "Física Nuclear I: asignación 2 2019-II (Bravo)"
layout: "exam"
exam: "Asignación 2 (Bravo)"
semester: "2019-II"
author: "jorge-aurelio-bravo-cabrejos"
original: "https://drive.google.com/file/d/1DwK50MejmxxesW7IjX5qaUjw1DmuqURs/view"
date: 2027-01-01
draft: false
math: true
---

El átomo muónico, la cinética de colisiones y el experimento que descubrió el
problema de los neutrinos solares.

## Problema 1

Un muón negativo puede ocupar el lugar de un electrón en un átomo y formar un
átomo muónico. Como el muón es 207 veces más masivo que un electrón, los radios
de sus órbitas en un átomo son mucho más pequeños. Para un átomo pesado, las
órbitas muónicas más internas pueden llegar a tener un solape importante con el
volumen nuclear como resultado de esto.

**(a)** Calcule la fracción del muón que se encuentra dentro de un núcleo
esférico de radio $R=1.2A^{1/3}\times10^{-13}$ cm, cuando el átomo muónico está
en el estado de energía más bajo. Usar $A=56$ y $Z=26$, y suponer que la función
de onda del muón asemeja a la del electrón en un átomo hidrogénico.

**(b)** Determine el número atómico del núcleo para el cual el radio de la
órbita de Bohr del muón coincide con el radio nuclear.

{{< details "Solución" >}}

**(a)** La órbita de Bohr muónica se encoge por la masa y por la carga:

$$
a_\mu=\frac{a_0}{207\,Z}=\frac{5.29\times10^{-11}}{207\times26}\approx9.8\times10^{-15}\ \text{m}
$$

ya del tamaño del núcleo de hierro,
$R=1.2\times56^{1/3}\times10^{-15}\approx4.6\times10^{-15}$ m. La fracción
dentro del núcleo es la probabilidad radial integrada hasta $R$ de la función
hidrogenoide $1s$:

$$
P=\int_0^R\frac{4r^2}{a_\mu^3}e^{-2r/a_\mu}dr=1-e^{-x}\left(1+x+\frac{x^2}{2}\right),
\qquad
x=\frac{2R}{a_\mu}\approx0.93
$$

Evaluando: $P\approx0.069$ —el muón pasa el **7% del tiempo dentro del núcleo**.
Por eso los átomos muónicos son un instrumento: el muón informa del tamaño
nuclear desde adentro antes de ser capturado.

**(b)** Con $A\approx2Z$ la condición $a_\mu=R$ es

$$
\frac{a_0}{207Z}=1.2\times10^{-15}(2Z)^{1/3}
$$

y resolviendo numéricamente sale $Z\approx47$ —alrededor de la plata. Para
núcleos más pesados la órbita ya vive dentro de la distribución de carga nuclear
y el modelo de carga puntual deja de servir.

{{< /details >}}

## Problema 2

Considere un acelerador de colisión múltiple de dos bolas de masas $m_1=50$ g y
$m_2=25$ g respectivamente. Para el caso en que se le deja caer desde una altura
de un metro, calcule la rapidez final de la masa $m_2$ bajo las siguientes
condiciones:

**(a)** Cuando el coeficiente de restitución es 1 y 0.5 en todas las colisiones.

**(b)** Determinar la masa $m_2$, en cada caso, de manera que esta masa tenga la
mayor energía cinética final posible (caso óptimo).

{{< details "Solución" >}}

El arreglo es el clásico: la bola grande $m_1$ cae con la pequeña encima, toca
el suelo, rebota con la rapidez del impacto $v=\sqrt{2gh}=4.43$ m/s hacia arriba
y choca de frente con $m_2$, que aún baja a $v$. La colisión con coeficiente de
restitución $e$ da, resolviendo momento más restitución:

$$
v_2'=-v+\frac{m_1(1+e)(2v)}{m_1+m_2}=v\,\frac{2m_1(1+e)-(m_1+m_2)}{m_1+m_2}
$$

**(a)** Elástica ($e=1$):
$v_2'=v\frac{3m_1-m_2}{m_1+m_2}=v\frac{150-25}{75}=\frac53v\approx7.4$ m/s, que
alcanza $2.8$ m de altura —casi el triple de la caída original, con la energía
que le cede la bola grande. Con $e=0.5$: $v_2'=v(-1+2\times50\times1.5/75)=v$
exactamente —la bola chica apenas recupera la altura de partida.

**(b)** La energía cinética final de $m_2$ es $\frac12m_2(v_2')^2$ con
$v_2'\propto1/(m_1+m_2)$ —masa menor pega más alto pero lleva menos energía.
Maximizando $m_2(3m_1-m_2)^2/(m_1+m_2)^2$ en el caso elástico: derivando e
igualando a cero sale la condición algebraica óptima. La física del límite es
clara: $m_2\to0$ sube rapidísimo pero no lleva energía; $m_2$ grande apenas
rebota. El óptimo vive en medio.

{{< /details >}}

## Problema 3

La reacción de decaimiento beta inversa:

$$
\nu_e+{}^{37}\mathrm{Cl}\Rightarrow e^-+{}^{37}\mathrm{Ar}
$$

se utiliza para detectar neutrinos provenientes del Sol. El número de neutrinos
solares producidos se puede estimar de la constante solar (1350 W/m²). Suponga
que el 10% de la energía termonuclear se la llevan los neutrinos de energía
media de 1 MeV cada uno. De estos solo el 1% de los neutrinos es suficientemente
energético para convertir $^{37}$Cl en $^{37}$Ar. Si se utiliza un detector que
contiene 1000 m³ de tetracloroetileno (C₂Cl₄), calcule el número promedio de
átomos de $^{37}$Ar que se producen por día si la densidad de C₂Cl₄ es 1.3 g/cm³
y si cerca de un cuarto de los átomos de cloro son $^{37}$Cl. La sección eficaz
para la reacción se puede tomar igual a $10^{-49}$ m².

{{< details "Solución" >}}

La cadena de cálculo es el ejercicio mismo del experimento de Homestake. El
flujo de neutrinos en la Tierra:

$$
\Phi=\frac{0.10\times1350\ \text{W/m}^2}{1\ \text{MeV}\times1.602\times10^{-19}\ \text{J/eV}}\approx8.4\times10^{14}\ \frac{\nu}{\text{m}^2\text{s}}
$$

de los que el 1% supera el umbral de la reacción. Los blancos: mil metros
cúbicos a 1.3 g/cm³ son $1.3\times10^6$ kg de C₂Cl₄, con masa molar 166 g/mol:

$$
N_{^{37}\mathrm{Cl}}=\frac{1.3\times10^9\ \text{g}}{166\ \text{g/mol}}\times4\times\frac14\times N_A\approx4.7\times10^{30}\ \text{átomos}
$$

La tasa es flujo por sección eficaz por blancos:

$$
R=0.01\Phi\sigma N=8.4\times10^{12}\times10^{-49}\times4.7\times10^{30}\approx4\times10^{-6}\ \frac{\text{capturas}}{\text{s}}
$$

que en un día da $\approx0.34$ átomos —**un átomo cada tres días** en mil metros
cúbicos de detector. Es la lección central de la física de neutrinos hecha
número: la partícula que atraviesa la Tierra sin notarla exige piscinas de
líquido y meses de paciencia para dejar un puñado de átomos de argón radiactivo.
Y es exactamente la escasez que hizo tan convincente el problema de los
neutrinos solares: incluso ese goteo medido era tres veces menor de lo que el
modelo solar predecía.

{{< /details >}}
