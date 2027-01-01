---
title: "El átomo de Bohr"
description:
  "La dispersión de Rutherford, las líneas espectrales, los postulados de Bohr y
  los niveles de energía del hidrógeno y de los átomos hidrogenoides."
lead:
  "La dispersión de Rutherford, las líneas espectrales, los postulados de Bohr y
  los niveles de energía del hidrógeno y de los átomos hidrogenoides."
date: 2026-12-31T21:00:00-05:00
draft: false
weight: 50
types: ["física"]
---

Un gas de hidrógeno no emite cualquier color. Lo excitas con una descarga y
aparecen unas pocas líneas: roja, cian, violeta. En el espectro del Sol ocurre
lo contrario: sobre un arcoíris continuo faltan colores muy precisos. El átomo
no acepta ni entrega energía de cualquier manera.

Eso no lo explica la física clásica. El modelo de Bohr tampoco la explica del
todo, porque el electrón no es una bolita en órbita. Pero Bohr encontró la idea
decisiva: el átomo tiene niveles discretos de energía y la luz aparece en las
transiciones entre ellos.

## El espectro ya decía que había niveles

A finales del siglo XIX las líneas del hidrógeno ya estaban medidas con mucha
precisión. Balmer encontró que varias de ellas obedecen una sola fórmula. En la
forma de Rydberg,

$$
\frac1\lambda = R\left(\frac1{n_f^2}-\frac1{n_i^2}\right),
\qquad n_i>n_f. \tag{1}
$$

Aquí $R$ es la constante de Rydberg, $n_f$ el nivel final y $n_i$ el inicial. La
serie con $n_f=1$ es la de Lyman, en el ultravioleta. La serie con $n_f=2$ es la
de Balmer, con sus primeras líneas en el visible. La de Paschen empieza en
$n_f=3$ y cae en el infrarrojo.

La fórmula tiene una estructura demasiado simple para ser accidental: cada línea
es una diferencia de dos términos. Eso sugiere que el átomo posee ciertos
valores de energía $E_n$ y que la energía del fotón es la diferencia entre dos
de ellos,

$$
\frac{hc}{\lambda}=E_i-E_f. \tag{2}
$$

Pero antes de usar esa idea había que saber cómo era el átomo.

## Rutherford encontró el núcleo

Thomson imaginaba el átomo como una esfera positiva con electrones dentro. Si
eso fuera cierto, una partícula alfa rápida —un núcleo de helio, con carga
$+2e$— atravesaría una lámina de oro con desviaciones pequeñas. La carga
positiva estaría demasiado diluida para empujarla con fuerza.

Rutherford, Geiger y Marsden observaron otra cosa. La mayoría de las partículas
alfa atravesaba la lámina casi sin desviarse, pero una fracción muy pequeña
salía a ángulos grandes, y algunas volvían hacia atrás. La única explicación
sencilla es que la carga positiva y casi toda la masa están concentradas en un
núcleo pequeño. La mayoría de las alfas pasa lejos de él; la que apunta casi al
centro siente una repulsión coulombiana enorme.

La sección eficaz de Rutherford para una partícula de carga $ze$, energía
cinética $K$ y ángulo de dispersión $\theta$ es

$$
\frac{d\sigma}{d\Omega} =
\left(\frac{zZe^2}{16\pi\varepsilon_0K}\right)^2
\frac1{\operatorname{sen}^4(\theta/2)}, \tag{3}
$$

donde $Ze$ es la carga del núcleo. No hace falta memorizarla. Importa lo que
dice: a mayor energía menos dispersión; a mayor carga nuclear más dispersión; y
la dispersión hacia atrás, aunque existe, es rara.

Para una colisión frontal contra un núcleo pesado, que casi no retrocede, toda
la energía cinética inicial se convierte en energía potencial en la distancia de
máximo acercamiento $d$:

$$
K=\frac{zZe^2}{4\pi\varepsilon_0d},
\qquad
d=\frac{zZe^2}{4\pi\varepsilon_0K}. \tag{4}
$$

**Ejemplo.** Una partícula alfa de $5{,}0\ \text{MeV}$ apunta frontalmente a un
núcleo de oro, con $Z=79$. Para calcular su distancia de máximo acercamiento
conviene usar $e^2/(4\pi\varepsilon_0)=1{,}44\ \text{eV nm}$:

$$
d=\frac{2\cdot79\times1{,}44\ \text{eV nm}}{5{,}0\times10^6\ \text{eV}}
=4{,}55\times10^{-5}\ \text{nm}
=4{,}55\times10^{-14}\ \text m. \tag{5}
$$

Es una distancia miles de veces menor que el tamaño del átomo. El experimento no
midió el núcleo con una regla; midió una fuerza que solo es posible si la carga
positiva ocupa una región extraordinariamente pequeña.

## El átomo de Rutherford no podía durar

El modelo nuclear resolvía la dispersión y creaba un problema peor. En la teoría
electromagnética clásica, toda carga acelerada radia. Un electrón en órbita
circular cambia continuamente la dirección de su velocidad, así que está
acelerado. Debería perder energía, achicar su órbita y caer al núcleo. Además,
la frecuencia de la radiación cambiaría continuamente durante esa caída.

Las consecuencias son inaceptables:

1. el átomo sería inestable;
2. el espectro sería continuo;
3. no existiría una energía mínima de ionización.

Los datos mostraban lo contrario. El hidrógeno es estable y emite líneas
discretas. Bohr no resolvió el problema derivándolo de la electrodinámica: lo
resolvió negando una parte de ella.

## Los tres postulados de Bohr

El modelo de Bohr para el hidrógeno usa tres reglas.

**1. Órbitas estacionarias.** El electrón puede moverse en ciertas órbitas
circulares sin emitir radiación. Mientras permanece en una de esas órbitas, la
energía del átomo no cambia.

**2. Cuantización del momento angular.** Las órbitas permitidas tienen momento
angular

$$
L=m_evr=n\hbar,
\qquad n=1,2,3,\ldots \tag{6}
$$

El entero $n$ es el número cuántico principal.

**3. Radiación en las transiciones.** El átomo emite o absorbe un fotón solo
cuando pasa de un nivel estacionario a otro. La frecuencia está fijada por la
diferencia de energías:

$$
h\nu=|E_i-E_f|. \tag{7}
$$

Si el electrón cae de un nivel alto a uno bajo, emite un fotón. Si sube, absorbe
uno. No hay transición si el fotón no tiene la energía justa, salvo que supere
la energía necesaria para ionizarlo desde ese nivel.

## Las órbitas permitidas

Para una órbita circular, la atracción coulombiana suministra la aceleración
centrípeta:

$$
\frac{m_ev^2}{r} =
\frac{1}{4\pi\varepsilon_0}\frac{Ze^2}{r^2}. \tag{8}
$$

La carga nuclear se escribe $Ze$ para incluir también átomos hidrogenoides:
$\text{He}^+$ tiene $Z=2$, $\text{Li}^{2+}$ tiene $Z=3$. Las ecuaciones (6) y
(8) se resuelven juntas. El radio permitido es

$$
r_n =
\frac{4\pi\varepsilon_0\hbar^2}{m_eZe^2}\,n^2 =
\frac{a_0}{Z}n^2, \tag{9}
$$

donde

$$
a_0=\frac{4\pi\varepsilon_0\hbar^2}{m_ee^2}
=5{,}29\times10^{-11}\ \text m \tag{10}
$$

es el radio de Bohr. La rapidez es

$$
v_n =
\frac{Ze^2}{4\pi\varepsilon_0\hbar}\,\frac1n =
\frac{Z\alpha c}{n}, \tag{11}
$$

con la constante de estructura fina

$$
\alpha=\frac{e^2}{4\pi\varepsilon_0\hbar c}
\approx\frac1{137}. \tag{12}
$$

En el estado fundamental del hidrógeno, $Z=1$ y $n=1$, resultan

$$
r_1=5{,}29\times10^{-11}\ \text m,
\qquad
v_1=2{,}19\times10^6\ \text{m/s}. \tag{13}
$$

El electrón se mueve a $\alpha c$, cerca de la centésima parte de la velocidad
de la luz. El radio crece como $n^2$ y la rapidez cae como $1/n$. El periodo
crece como $n^3$:

$$
T_n=\frac{2\pi r_n}{v_n}=n^3T_1,
\qquad
T_1=1{,}52\times10^{-16}\ \text s. \tag{14}
$$

## Los niveles de energía

La energía cinética y la potencial de la órbita no son independientes. De la ley
de fuerzas,

$$
K=\frac12m_ev^2=\frac{Ze^2}{8\pi\varepsilon_0r},
\qquad
V=-\frac{Ze^2}{4\pi\varepsilon_0r}. \tag{15}
$$

Por tanto $K=-E$ y $V=2E$, y la energía total es la mitad de la potencial:

$$
E=-\frac{Ze^2}{8\pi\varepsilon_0r}. \tag{16}
$$

Sustituyendo el radio permitido,

$$
E_n =
-\frac{m_eZ^2e^4}{2(4\pi\varepsilon_0)^2\hbar^2}\frac1{n^2}. \tag{17}
$$

Para el hidrógeno,

$$
\boxed{
E_n=-\frac{13{,}6\ \text{eV}}{n^2},
\qquad n=1,2,3,\ldots
} \tag{18}
$$

El nivel fundamental es $E_1=-13{,}6\ \text{eV}$. Ionizar el átomo significa
llevarlo de ese nivel a $E=0$, así que cuesta $13{,}6\ \text{eV}$. Los niveles
excitados se acumulan hacia cero: $E_2=-3{,}40\ \text{eV}$,
$E_3=-1{,}51\ \text{eV}$ y así sucesivamente.

{{< svg src="niveles.typ" alt="Niveles de energía del hidrógeno. El nivel n igual a 1 está mucho más abajo que los demás; n igual a 2 y 3 se acumulan hacia el continuo en cero. Una flecha larga baja de n igual a 2 a n igual a 1, una corta baja de n igual a 3 a n igual a 2 y una flecha sube de n igual a 1 al continuo." caption="Los niveles del hidrógeno. La separación grande es la del estado fundamental con los excitados; hacia arriba los niveles se acumulan antes del continuo." >}}

En un tratamiento más exacto hay que reemplazar la masa del electrón $m_e$ por
la masa reducida

$$
\mu=\frac{m_eM}{m_e+M} \tag{19}
$$

porque el núcleo de masa $M$ también se mueve. Para el hidrógeno el cambio es
pequeño: la energía de ionización pasa de $13{,}6057$ eV para masa nuclear
infinita a $13{,}5983$ eV. La corrección era medible en la espectroscopia de la
época y dio más fuerza al modelo.

Para un átomo hidrogenoide,

$$
E_n\approx-\frac{13{,}6Z^2\ \text{eV}}{n^2}. \tag{20}
$$

El ion $\text{He}^+$ tiene $Z=2$. Por eso su energía de ionización desde el
estado fundamental es aproximadamente $54{,}4\ \text{eV}$ y su primer radio de
Bohr es aproximadamente $a_0/2$.

## Las series espectrales salen de los niveles

Al combinar la energía (18) con la frecuencia de transición (7),

$$
\frac1\lambda =
\frac{13{,}6\ \text{eV}}{hc}
\left(\frac1{n_f^2}-\frac1{n_i^2}\right). \tag{21}
$$

Es exactamente la forma empírica de Rydberg. Para el hidrógeno, con masa
reducida,

$$
R_H=1{,}0968\times10^7\ \text{m}^{-1},
\qquad
\frac1\lambda =
R_H\left(\frac1{n_f^2}-\frac1{n_i^2}\right). \tag{22}
$$

La línea roja del hidrógeno, llamada $\text{H}_\alpha$, corresponde a la
transición $3\to2$. Su energía es

$$
\Delta E =
13{,}598\left(\frac14-\frac19\right)\ \text{eV} =
1{,}889\ \text{eV} \tag{23}
$$

y por tanto

$$
\lambda=\frac{hc}{\Delta E} =
656{,}5\ \text{nm}. \tag{24}
$$

La transición $2\to1$, la línea $\text{Ly}_\alpha$, tiene $\lambda=121{,}6\
\text{nm}$. La primera cae en el rojo visible; la segunda está en el
ultravioleta. Estas longitudes de onda son las del vacío. El modelo no solo
explica que hay líneas: calcula dónde están.

La absorción es el proceso inverso. Un fotón solo puede sacar al átomo de un
nivel $n$ si su energía coincide con una diferencia de niveles o si supera la
energía necesaria para ionizarlo. Por eso el espectro de absorción muestra
líneas oscuras en las mismas posiciones que muchas líneas de emisión, aunque no
todas aparecen igual: dependen de qué niveles estén poblados.

## Franck y Hertz lo vieron sin usar luz

La confirmación directa de los niveles no vino solo de la óptica. En el
experimento de Franck y Hertz, electrones acelerados atraviesan vapor de
mercurio. Mientras su energía es menor que la separación entre el estado
fundamental y el primer excitado, los choques son elásticos: casi no pierden
energía.

Cuando superan esa diferencia aparecen choques inelásticos. El electrón entrega
justo la energía de excitación del átomo y continúa con menos energía. En el
mercurio esa energía es aproximadamente $4{,}9\ \text{eV}$. El átomo excitado
después emite luz ultravioleta al volver al nivel fundamental.

No es necesario conocer la geometría detallada del tubo para entender la
conclusión: el átomo no acepta cualquier energía. Acepta paquetes definidos.

## Qué acertó y qué falló

El modelo de Bohr fue un paso enorme porque introdujo la cuantización de las
energías atómicas. Acertó en:

- la escala del átomo de hidrógeno;
- la energía de ionización;
- las posiciones de las líneas espectrales;
- la escala $Z^2$ de los hidrogenoides;
- la relación entre absorción, emisión y niveles discretos.

También falló en puntos esenciales. No explica los átomos con varios electrones,
ni las intensidades de las líneas, ni la estructura fina, ni los efectos de
campos eléctricos y magnéticos sin reglas adicionales. Además, la imagen de una
trayectoria circular definida no es correcta. En mecánica cuántica el estado
fundamental del hidrógeno tiene momento angular orbital cero, no $\hbar$.

La parte duradera no es la órbita planetaria. Son los niveles $E_n$, la
cuantización del momento angular como idea central y la relación de Bohr
$\nu=(E_i-E_f)/h$. De Broglie después interpretó la condición $mvr=n\hbar$ como
una onda que cierra sobre sí misma,

$$
2\pi r=n\lambda, \qquad \lambda=\frac hp, \tag{25}
$$

y esa interpretación abrió el camino a la ecuación de Schrödinger.

## En las clases

Este capítulo sigue el hilo de las unidades
[El núcleo atómico](https://drive.google.com/file/d/1IDE_vCHxVE8tmordjLhORNBAdwAq4_Kl/view)
y
[Espectros de emisión: el átomo de Bohr](https://drive.google.com/file/d/14VBgwL2A3hmLUw9JVln6gwh_dH39hhQ4/view)
de Sthy Flores Daorta: el experimento de Rutherford, la inestabilidad clásica
del átomo nuclear, los postulados de Bohr, la masa reducida y los átomos
hidrogenoides. Los láseres, rayos X y la dispersión de Compton que aparecen en
la segunda unidad corresponden a temas posteriores y no se repiten aquí.

## Problemas de práctica

- [Examen final
  2022-I]({{< relref "/unmsm/pregrado/plan-2018/CFO505/examen-final-2022-I#problema-3" >}}),
  problema 3: la rapidez, el periodo orbital y el número de órbitas de Bohr en
  los niveles $n=1,2,3$.
- [Examen final
  2022-I]({{< relref "/unmsm/pregrado/plan-2018/CFO505/examen-final-2022-I#problema-2" >}}),
  problema 2: la energía interna de un átomo después de absorber o emitir un
  fotón.
- [Examen final 2020-I
  A]({{< relref "/unmsm/pregrado/plan-2018/CFO505/examen-final-a-2020-I#problema-7" >}}),
  problemas 7 y 8: las consecuencias de la radiación clásica y los postulados de
  Bohr.
- [Práctica 2,
  2020-I]({{< relref "/unmsm/pregrado/plan-2018/CFO505/practica-2-2020-I#problema-4" >}}),
  problema 4: el escalamiento del número de partículas dispersadas en la fórmula
  de Rutherford.

## Preguntas

**1.** Una partícula alfa choca frontalmente con un núcleo de oro. ¿Qué energía
cinética inicial necesita para alcanzar una distancia de $10\ \text{fm}$ del
centro del núcleo, en el modelo puramente coulombiano?

{{< details "Solución" >}}

Invertimos la distancia de máximo acercamiento:

$$
K=\frac{2\cdot79e^2}{4\pi\varepsilon_0(10^{-14}\ \text m)}
=22{,}8\ \text{MeV}.
$$

Es mucho mayor que los $5$ a $8\ \text{MeV}$ de las fuentes alfa naturales. Por
eso las primeras dispersiones ponían una cota al tamaño nuclear; no medían aún
el radio nuclear como se conoce hoy.

{{< /details >}}

**2.** ¿Cuál es la longitud de onda más corta posible de la serie de Balmer?

{{< details "Solución" >}}

En la serie de Balmer el nivel final es $n_f=2$. La línea más energética ocurre
cuando $n_i\to\infty$:

$$
\frac1{\lambda_{\min}}=R_H\left(\frac14-0\right),
\qquad
\lambda_{\min}=\frac4{R_H}=364{,}7\ \text{nm}.
$$

Por debajo de esa longitud de onda hay un continuo: el excedente queda como
energía cinética del electrón libre.

{{< /details >}}

**3.** Un fotón de $11{,}0\ \text{eV}$ incide sobre hidrógeno en su estado
fundamental. ¿Puede excitar el átomo?

{{< details "Solución" >}}

No. Desde $n=1$, las energías de excitación posibles son

$$
13{,}6\left(1-\frac1{n^2}\right)\ \text{eV}.
$$

Para $n=2$ son $10{,}2\ \text{eV}$ y para $n=3$ son $12{,}1\ \text{eV}$. No hay
ningún nivel a $11{,}0\ \text{eV}$. El fotón tampoco puede ionizar, porque eso
exige al menos $13{,}6\ \text{eV}$. En la aproximación ideal, no ocurre la
transición.

{{< /details >}}
