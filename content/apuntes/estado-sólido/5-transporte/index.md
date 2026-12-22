---
title: "Transporte de carga y calor"
description:
  "La ecuación de Boltzmann explica la conductividad de un metal, su dependencia
  con la temperatura y la ley de Wiedemann y Franz."
lead:
  "La ecuación de Boltzmann explica la conductividad de un metal, su dependencia
  con la temperatura y la ley de Wiedemann y Franz."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 50
types: ["física"]
---

Drude supuso que todos los electrones conducen y que chocan con los iones. Las
dos ideas son falsas, y aun así su fórmula $\sigma = ne^2\tau/m$ funciona. En
este capítulo la deduces de nuevo con [estados de
Bloch]({{< relref "/apuntes/estado-sólido/3-bandas-de-energía" >}}), el
principio de Pauli y
[fonones]({{< relref "/apuntes/estado-sólido/4-vibraciones-de-la-red" >}}).

## La ecuación de Boltzmann

Describe los electrones de una banda con la función $f(\mathbf{r}, \mathbf{k},
t)$, la probabilidad de que el estado $\mathbf{k}$ esté ocupado cerca del punto
$\mathbf{r}$. En equilibrio es la distribución de Fermi,

$$
f_0(E) = \frac{1}{e^{(E - \mu)/k_BT} + 1}.
$$

Dar a la vez $\mathbf{r}$ y $\mathbf{k}$ solo tiene sentido para paquetes de
ondas mucho más anchos que una celda, y si los campos varían poco dentro de cada
paquete. Entre choques, un paquete cumple

$$
\dot{\mathbf{r}} = \mathbf{v}(\mathbf{k}) = \frac{1}{\hbar}\nabla_{\mathbf{k}}E, \qquad \hbar\dot{\mathbf{k}} = -e\mathbf{E}.
$$

Sin choques, $f$ sería constante a lo largo de esa trayectoria. Los choques la
cambian, y resulta la **ecuación de Boltzmann**:

$$
\frac{\partial f}{\partial t} + \mathbf{v}\cdot\nabla_{\mathbf{r}}f - \frac{e}{\hbar}\,\mathbf{E}\cdot\nabla_{\mathbf{k}}f = \left(\frac{\partial f}{\partial t}\right)_{\text{choques}}. \tag{1}
$$

El término de choques suma los electrones que entran al estado $\mathbf{k}$ y
resta los que salen. Si $w_{\mathbf{k}'\mathbf{k}}$ es la probabilidad por
tiempo de pasar de $\mathbf{k}$ a $\mathbf{k}'$,

$$
\left(\frac{\partial f}{\partial t}\right)_{\text{choques}} = \sum_{\mathbf{k}'}\left[w_{\mathbf{k}\mathbf{k}'}f_{\mathbf{k}'}(1 - f_{\mathbf{k}}) - w_{\mathbf{k}'\mathbf{k}}f_{\mathbf{k}}(1 - f_{\mathbf{k}'})\right].
$$

Los factores $1 - f$ son el principio de Pauli: el estado final debe estar
vacío. Con esta suma, la ecuación (1) es integro-diferencial y casi nunca se
resuelve de forma exacta.

### El tiempo de relajación

La aproximación habitual supone que los choques devuelven $f$ al equilibrio a un
ritmo proporcional a lo que se ha apartado:

$$
\left(\frac{\partial f}{\partial t}\right)_{\text{choques}} = -\frac{f - f_0}{\tau(\mathbf{k})}. \tag{2}
$$

Si apagas el campo, la diferencia $f - f_0$ decae como $e^{-t/\tau}$. Por eso
$\tau$ se llama tiempo de relajación. Esta forma es exacta si los choques son
elásticos y el sistema es isótropo. En los demás casos es un modelo.

## La conductividad

Aplica un campo uniforme y constante, y espera al estado estacionario. Los dos
primeros términos de (1) son cero. A primer orden en $\mathbf{E}$ puedes
reemplazar $f$ por $f_0$ en el gradiente:

$$
f(\mathbf{k}) \simeq f_0(\mathbf{k}) + \frac{e\tau}{\hbar}\,\mathbf{E}\cdot\nabla_{\mathbf{k}}f_0 \simeq f_0\!\left(\mathbf{k} + \frac{e\tau}{\hbar}\mathbf{E}\right). \tag{3}
$$

Es la distribución de equilibrio desplazada $\delta\mathbf{k} =
-e\tau\mathbf{E}/\hbar$, la [esfera del primer
capítulo]({{< relref "/apuntes/estado-sólido/1-electrones-libres" >}}).

Ahora calcula la corriente. Cada estado aporta $-e\mathbf{v}$, y con dos espines
hay $1/4\pi^3$ estados por volumen y por unidad de volumen en el espacio de
$\mathbf{k}$. El término $f_0$ no aporta corriente, porque
$\mathbf{v}(-\mathbf{k}) = -\mathbf{v}(\mathbf{k})$. Queda el segundo, con
$\nabla_{\mathbf{k}}f_0 = \hbar\mathbf{v}\,\partial f_0/\partial E$. En un
cristal cúbico, donde $\sigma$ es un escalar,

$$
\sigma = \frac{e^2}{4\pi^3}\int \tau\,v_x^2\left(-\frac{\partial f_0}{\partial E}\right)d^3k. \tag{4}
$$

La derivada $-\partial f_0/\partial E$ es un pico de unos $4k_BT$ de ancho
alrededor de $E_F$. En un metal, $k_BT \ll E_F$ y puedes tratarla como una
delta. La integral se reduce a la superficie de Fermi:

$$
\sigma = \frac{e^2}{12\pi^3\hbar}\oint_{E = E_F}\tau\,v\,dS = \frac{1}{3}\,e^2v_F^2\,\tau\,g(E_F). \tag{5}
$$

La segunda forma supone que $v$ y $\tau$ son iguales en toda la superficie.
**Solo conducen los electrones de la superficie de Fermi.** Son pocos y muy
rápidos. En el cuadro de Drude son muchos y muy lentos.

Para una banda parabólica de masa $m^{\ast}$, $v_F = \hbar k_F/m^{\ast}$, el
área es $4\pi k_F^2$ y $k_F^3 = 3\pi^2n$. La ecuación (5) da

$$
\sigma = \frac{ne^2\tau(E_F)}{m^*}. \tag{6}
$$

La densidad total $n$ aparece por la integral, no porque conduzcan todos los
electrones. Por eso Drude acertó con la fórmula. Además, ahora sabes qué
significan sus parámetros: $\tau$ es el de los electrones con energía $E_F$, y
la masa es la masa efectiva.

### Dos tipos de portadores

En un semiconductor, o en un metal con dos bandas parcialmente llenas, conducen
electrones y huecos. Define la **movilidad** $\mu = e\tau/m^*$ de cada uno. Las
conductividades se suman,

$$
\sigma = e\left(n\mu_e + p\mu_h\right),
$$

donde $p$ es la densidad de huecos. En campos magnéticos débiles, el coeficiente
de Hall es

$$
R_H = \frac{p\mu_h^2 - n\mu_e^2}{e\left(p\mu_h + n\mu_e\right)^2}. \tag{7}
$$

Con un solo tipo de portador recuperas $\mp 1/(ne)$. Con dos, el signo depende
también de las movilidades. En un semiconductor puro $n = p$, y $R_H$ suele ser
negativo porque los electrones son más móviles que los huecos.

## Qué desvía a un electrón

Un estado de Bloch es estacionario, así que un cristal perfecto no produce
choques. Los produce una perturbación $H'$ que rompe la periodicidad. A primer
orden, la regla de oro de Fermi da

$$
w_{\mathbf{k}'\mathbf{k}} \propto \left|\langle\mathbf{k}'|H'|\mathbf{k}\rangle\right|^2,
$$

y la energía total se conserva. Hay tres causas:

- **Defectos e impurezas.** No dependen del tiempo. El choque es elástico:
  cambia la dirección de $\mathbf{k}$ y no la energía.
- **Fonones.** El electrón absorbe o emite un fonón, y

  $$
  E(\mathbf{k}') = E(\mathbf{k}) \pm \hbar\omega(\mathbf{q}), \qquad \mathbf{k}' = \mathbf{k} \pm \mathbf{q} + \mathbf{G}. \tag{8}
  $$

  En el cobre, $\hbar\omega$ no pasa de unos $k_B\Theta_D = 0.03\ \text{eV}$,
  muy poco comparado con $E_F = 7\ \text{eV}$. El electrón sale con casi la
  misma energía, pero $\mathbf{q}$ puede ser tan grande como $k_F$ y la
  dirección cambia mucho.

- **Otros electrones.** Su repulsión es intensa, pero Pauli casi la anula.

### Por qué los electrones casi no chocan entre sí

Un electrón con energía apenas mayor que $E_F$, en $E_F + \varepsilon_1$, choca
con otro que está dentro de la esfera. Los dos deben terminar en estados vacíos,
fuera de ella. Por conservación de la energía, el segundo solo puede venir de
una capa de espesor $\varepsilon_1$ bajo la superficie, y los estados finales
están en una capa igual. Cada restricción aporta un factor $\varepsilon_1/E_F$.
A la temperatura $T$, $\varepsilon_1 \sim k_BT$ y la sección eficaz se reduce en

$$
\left(\frac{k_BT}{E_F}\right)^2.
$$

En el cobre a 300 K es $1.4\times 10^{-5}$. Esto justifica el modelo de
electrones independientes: hay cerca de un electrón por átomo, y casi nunca
chocan entre sí.

## La resistividad y la temperatura

Si los defectos y los fonones actúan de forma independiente, sus probabilidades
de choque se suman:

$$
\frac{1}{\tau} = \frac{1}{\tau_{\text{def}}} + \frac{1}{\tau_{\text{fon}}(T)}, \qquad \rho = \rho_{\text{def}} + \rho_{\text{fon}}(T). \tag{9}
$$

Es la **regla de Matthiessen**, y es una aproximación. La parte de los defectos
no depende de $T$. Es la **resistividad residual**, la que queda cerca del cero
absoluto, y mide la pureza de la muestra.

La parte de los fonones tiene dos límites.

**Temperaturas altas**, $T \gtrsim \Theta_D$. La probabilidad de choque es
proporcional al cuadrado medio del desplazamiento de los iones. Por el teorema
de equipartición, $M\omega^2\langle u^2\rangle \propto k_BT$. Entonces $1/\tau$
y $\rho$ crecen en proporción a $T$.

**Temperaturas bajas**, $T \ll \Theta_D$. Se juntan dos efectos:

- Solo quedan fonones con $q$ menor que unos $k_BT/\hbar v_s$, y su número es
  proporcional a $T^3$.
- Cada uno desvía poco al electrón. Un choque de ángulo $\theta$ reduce la
  corriente en proporción a $1 - \cos\theta \simeq \theta^2/2$. Como $\theta
  \simeq q/k_F$, aporta otro factor $T^2$.

El resultado es $\rho_{\text{fon}} \propto T^5$. La **fórmula de Bloch y
Grüneisen** une los dos límites con el modelo de Debye:

$$
\rho_{\text{fon}}(T) \propto \left(\frac{T}{\Theta_D}\right)^5\int_0^{\Theta_D/T}\frac{x^5\,dx}{(e^x - 1)(1 - e^{-x})}. \tag{10}
$$

{{< svg src="resistividad.typ" alt="Resistividad contra la temperatura dividida entre la de Debye. La curva del metal puro sale de cero, casi plana, y se vuelve una recta. Las dos curvas con impurezas tienen la misma forma, pero empiezan más arriba." caption="La ecuación (10) para un metal puro y para dos muestras con impurezas. Los defectos desplazan la curva completa." >}}

A $T = \Theta_D/10$, la resistividad de los fonones es 200 veces menor que a
$\Theta_D$, y no 10 veces menor como daría una recta. La ecuación (10) describe
con un solo parámetro, $\Theta_D$, los datos de muchos metales simples.

Algunos metales, como el plomo, pierden toda la resistencia por debajo de cierta
temperatura. Son **superconductores**, y este modelo no los explica.

## El calor y la ley de Wiedemann y Franz

Los mismos electrones transportan energía. Su conductividad térmica tiene la
forma de la de un gas, con la velocidad y el tiempo de relajación de la
superficie de Fermi:

$$
\kappa = \frac{1}{3}\,v_F^2\,\tau\,c_v = \frac{\pi^2}{3}\,\frac{nk_B^2T}{m^*}\,\tau.
$$

Al dividir entre la ecuación (6), se cancelan $n$, $\tau$ y $m^*$:

$$
L = \frac{\kappa}{\sigma T} = \frac{\pi^2}{3}\left(\frac{k_B}{e}\right)^2 = 2.44\times 10^{-8}\ \text{W}\,\Omega/\text{K}^2. \tag{11}
$$

Es la **ley de Wiedemann y Franz**, y $L$ es el número de Lorenz. Estos son los
valores medidos a 0 °C (Ibach y Lüth, tabla 9.1):

| Metal   | $L$ ($10^{-8}\ \text{W}\,\Omega/\text{K}^2$) |
| ------- | -------------------------------------------- |
| Sodio   | 2.10                                         |
| Cobre   | 2.23                                         |
| Plata   | 2.31                                         |
| Oro     | 2.35                                         |
| Plomo   | 2.47                                         |
| Platino | 2.51                                         |

### Cuándo falla

La ecuación (11) supone que la corriente eléctrica y la de calor se relajan con
el mismo $\tau$. A temperaturas bajas, si dominan los fonones, no es así:

- La corriente eléctrica es un desplazamiento de la esfera. Para anularla hay
  que llevar electrones de un lado al otro, con un cambio de $\mathbf{k}$
  cercano a $2k_F$. Un fonón de $q$ pequeño no alcanza.
- La corriente de calor existe porque los electrones que van en un sentido están
  más calientes que los que van en el otro. Para anularla basta con que cambien
  su energía en unos $k_BT$, y un solo fonón puede hacerlo.

El calor se relaja más rápido y $L$ disminuye. En el cobre a 15 K, es unas diez
veces menor que a 0 °C. A temperaturas aún más bajas dominan los defectos. Sus
choques son elásticos, relajan las dos corrientes por igual y la ley vuelve a
cumplirse.

## Las cuatro preguntas

El modelo de electrones libres dejó cuatro preguntas. Estas son las respuestas:

- **Por qué los iones no frenan a los electrones.** En una red perfecta, los
  estados de Bloch tienen velocidad constante.
- **Por qué cambia el signo de Hall.** En una banda casi llena, los huecos
  llevan la corriente.
- **Por qué el diamante es aislante.** Sus electrones llenan bandas completas y
  un gap de 5.5 eV las separa de las vacías.
- **De qué depende $\tau$.** De los defectos y de los fonones, y el número de
  fonones crece con la temperatura.

Queda una pregunta anterior a todas: qué mantiene unido el cristal. La responde
el [último capítulo]({{< relref "/apuntes/estado-sólido/6-enlace-químico" >}}).

## En el libro

Este capítulo sigue las secciones 9.3 a 9.5 y 9.7 de Ibach y Lüth. El efecto
Hall con dos portadores está en el panel XIV.

## Para practicar

Estos problemas de exámenes del curso tienen solución:

- [Problema 1 del examen parcial
  2019-II]({{< relref "/unmsm/pregrado/plan-2018/CFO802/examen-parcial-vento-2019-II#problema-1" >}}):
  la estadística de los choques en el modelo de Drude.
- [Problema 5 del examen final
  2019-II]({{< relref "/unmsm/pregrado/plan-2018/CFO802/examen-final-vento-2019-II#problema-5" >}}):
  por qué $g(E_F)$ aparece en tantas propiedades.
- [Problema 6 del examen final
  2019-II]({{< relref "/unmsm/pregrado/plan-2018/CFO802/examen-final-vento-2019-II#problema-6" >}}):
  la velocidad de los electrones que conducen.
