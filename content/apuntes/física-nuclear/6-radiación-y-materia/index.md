---
title: "Dispersión e interacción de la radiación con la materia"
description:
  "La dispersión de Rutherford, y cómo pierden energía en un material las
  partículas cargadas, los fotones y los neutrones."
lead:
  "La dispersión de Rutherford, y cómo pierden energía en un material las
  partículas cargadas, los fotones y los neutrones."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 60
types: ["física"]
---

## La dispersión de Rutherford

En 1909, Geiger y Marsden lanzaron partículas alfa contra una lámina de oro.
Casi todas pasaron de largo, pero unas pocas rebotaron. Una carga positiva
repartida por todo el átomo no puede lograr eso. Rutherford concluyó que está
concentrada en un núcleo muy pequeño.

{{< svg src="rutherford.typ" alt="Varias trayectorias de partículas alfa que llegan paralelas desde la izquierda y se desvían cerca de un núcleo. La que va casi de frente rebota y las más lejanas apenas se curvan." caption="Trayectorias de partículas alfa cerca de un núcleo, calculadas con la fuerza de Coulomb. Cuanto menor es $b$, mayor es el desvío." >}}

### De frente

Una partícula de carga $z$ y energía cinética $K$ que va directo a un núcleo de
carga $Z$ se detiene cuando toda su energía es potencial:

$$
d = \frac{1}{4\pi\varepsilon_0}\frac{zZe^2}{K} = \frac{1.44\,zZ}{K\ [\text{MeV}]}\ \text{fm}. \tag{1}
$$

Es la **distancia de máximo acercamiento**. Con una alfa de 5 MeV y oro ($Z =
79$), $d = 46$ fm. El radio del oro es 7 fm: la alfa no lo toca. Si el núcleo es
ligero, usa la energía del centro de masa en vez de $K$.

### Con un ángulo

El **parámetro de impacto** $b$ es la distancia a la que pasaría el proyectil si
no hubiera fuerza. El desvío $\theta$ cumple

$$
b = \frac{d}{2}\cot\frac{\theta}{2}. \tag{2}
$$

Todo proyectil que llega con un $b$ menor se desvía más. En una lámina de grosor
$t$ con $n$ núcleos por volumen, la fracción que se desvía más de $\theta$ es

$$
f = nt\,\pi b^2. \tag{3}
$$

**Ejemplo.** En una lámina de oro de 0.4 µm, $n = 5.90\times10^{28}\
\text{m}^{-3}$. Con alfas de 5 MeV y $\theta = 90^\circ$, $b = 22.8$ fm y $f =
3.8\times10^{-5}$: rebota una de cada 26 000.

La **sección eficaz diferencial** dice cuántas salen hacia cada dirección:

$$
\frac{d\sigma}{d\Omega} = \left(\frac{d}{4}\right)^2\frac{1}{\operatorname{sen}^4(\theta/2)}. \tag{4}
$$

Un detector de área $S$ a una distancia $r$ cubre un ángulo sólido $S/r^2$.
Recibe una fracción

$$
\frac{N}{N_0} = nt\,\frac{d\sigma}{d\Omega}\,\frac{S}{r^2}. \tag{5}
$$

## Partículas cargadas

Una alfa o un protón pierde energía en miles de choques con electrones, un poco
en cada uno. La energía perdida por unidad de longitud es el **poder de
frenado**. Mientras la partícula no sea muy rápida, crece así:

$$
-\frac{dE}{dx} \propto \frac{z^2}{v^2}. \tag{6}
$$

Como al frenar pierde cada vez más, deja casi todo al final del camino. Es el
**pico de Bragg**, y sirve para tratar tumores con protones sin dañar lo que
está delante.

La distancia que recorre es el **alcance**. La ecuación (6) depende de la
velocidad, que es función de $E/M$. Por eso dos partículas en el mismo material
se comparan con

$$
R = \frac{M}{z^2}\,F\left(\frac{E}{M}\right), \tag{7}
$$

donde $F$ es la misma función para todas.

Los **electrones** son tan ligeros que cambian de dirección en cada choque. Su
alcance es menor que el camino que recorren. También emiten rayos X al frenar
(**bremsstrahlung**), sobre todo en materiales de $Z$ alto y con mucha energía.

Si una partícula cargada va más rápido que la luz **en ese medio**, emite luz
azulada: es la **radiación de Cherenkov**. Ocurre si

$$
v > \frac{c}{n}. \tag{8}
$$

En el agua, $v > 0.75c$. Un electrón lo logra con solo 0.26 MeV.

## Fotones

Un fotón no pierde energía poco a poco. Viaja libre hasta que un choque lo
absorbe o lo desvía. Por eso no tiene alcance: la intensidad de un haz decae en
forma exponencial,

$$
I = I_0e^{-\mu x}. \tag{9}
$$

El grosor que deja pasar la mitad es la **capa hemirreductora**, $x_{1/2} =
\ln2/\mu$. Tres procesos quitan fotones del haz:

| Proceso              | Qué pasa                                                              | Domina                      |
| -------------------- | --------------------------------------------------------------------- | --------------------------- |
| Efecto fotoeléctrico | Un átomo absorbe el fotón y suelta un electrón                        | Energía baja y $Z$ alto     |
| Efecto Compton       | El fotón choca con un electrón y sigue con menos energía              | Cerca de 1 MeV              |
| Creación de pares    | El fotón se convierte en un electrón y un positrón cerca de un núcleo | Muy por encima de 1.022 MeV |

El par necesita un núcleo cerca que se lleve parte del momento. En el vacío, un
electrón y un positrón siempre tienen más energía que un fotón con el mismo
momento total, así que no se pueden conservar las dos cosas. Hay una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/NuclearPhysics/PairProduction.lean),
revisada por computadora.

En los tres, el fotón libera electrones, y son ellos los que ionizan el
material. Por eso se dice que los fotones son **indirectamente ionizantes**. El
choque de Compton cambia la longitud de onda en

$$
\Delta\lambda = \frac{h}{m_ec}(1 - \cos\theta), \qquad \frac{h}{m_ec} = 2.43\ \text{pm}. \tag{10}
$$

La deducción está en las [notas de Física
Moderna]({{< relref "/apuntes/física-moderna/4-efecto-compton" >}}).

Las tablas dan el **coeficiente másico** $\mu/\rho$, que no depende de la
densidad. Para un compuesto, se promedia con la fracción de masa $w_i$ de cada
elemento:

$$
\frac{\mu}{\rho} = \sum_i w_i\left(\frac{\mu}{\rho}\right)_i. \tag{11}
$$

**Ejemplo.** Para fotones de 662 keV en plomo, $\mu/\rho = 0.110\
\text{cm}^2/\text{g}$ y $\rho = 11.35\ \text{g/cm}^3$. Entonces $\mu = 1.25\
\text{cm}^{-1}$. La mitad pasa con 0.56 cm. Para reducir el haz 100 veces hacen
falta $\ln(100)/\mu = 3.7$ cm.

## Neutrones

Un neutrón no siente a los electrones. Solo choca con núcleos, así que atraviesa
mucho material. En un choque elástico con un núcleo de número másico $A$, su
energía queda entre $E$ y

$$
E_{\min} = \left(\frac{A - 1}{A + 1}\right)^2E. \tag{12}
$$

En cada choque, el logaritmo de la energía baja, en promedio,

$$
\xi = 1 + \frac{\alpha\ln\alpha}{1 - \alpha}, \qquad \alpha = \left(\frac{A - 1}{A + 1}\right)^2. \tag{13}
$$

Para ir de $E_0$ a $E$ hacen falta $\ln(E_0/E)/\xi$ choques. Para llevar un
neutrón de 2 MeV a 0.025 eV:

| Núcleo    | $\xi$  | Choques |
| --------- | ------ | ------- |
| Hidrógeno | 1      | 18      |
| Carbono   | 0.158  | 115     |
| Plomo     | 0.0096 | 1890    |

Frenan mejor los núcleos **ligeros**, como una bola de billar que choca con otra
igual. El plomo detiene fotones, pero no neutrones. Para ellos se usa agua,
parafina o grafito.

## Preguntas

**1.** Un protón de 2 MeV recorre una distancia $R$ en un material. ¿Cuánto
recorre un deuterón de 4 MeV?

{{< details "Solución" >}}

Los dos tienen $E/M = 2$ MeV por nucleón y $z = 1$. Por (7), el alcance del
deuterón es $2R$.

{{< /details >}}

**2.** ¿Con qué energía llega una alfa a tocar un núcleo de oro?

{{< details "Solución" >}}

Los radios suman $1.2(197^{1/3} + 4^{1/3}) = 8.9$ fm. De (1), $K =
1.44\times2\times79/8.9 = 26$ MeV. Con más energía aparece la fuerza nuclear y
(4) deja de valer. Así se midieron los primeros radios nucleares.

{{< /details >}}

**3.** Un fotón de 662 keV rebota hacia atrás en un electrón. Halla la energía
del fotón y la del electrón.

{{< details "Solución" >}}

Con $\theta = 180^\circ$, la ecuación (10) equivale a

$$
E' = \frac{E}{1 + 2E/m_ec^2} = \frac{662}{1 + 2(662/511)} = 184\ \text{keV}.
$$

El electrón se lleva $662 - 184 = 478$ keV, la mayor energía posible. En un
detector se ve como el borde Compton.

{{< /details >}}

**4.** A 1 MeV, $\mu/\rho$ vale 0.1263 para el hidrógeno y 0.0637 para el
oxígeno, en $\text{cm}^2/\text{g}$. ¿Qué grosor de agua reduce el haz a la
mitad?

{{< details "Solución" >}}

En el agua, el hidrógeno es el 11.2 % de la masa y el oxígeno, el 88.8 %:

$$
\frac{\mu}{\rho} = 0.112(0.1263) + 0.888(0.0637) = 0.0707\ \text{cm}^2/\text{g}.
$$

Con $\rho = 1\ \text{g/cm}^3$, $x_{1/2} = \ln2/0.0707 = 9.8$ cm.

{{< /details >}}
