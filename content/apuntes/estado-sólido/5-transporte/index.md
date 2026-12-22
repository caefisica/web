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
temperatura. Son
[superconductores]({{< relref "/apuntes/estado-sólido/12-superconductividad" >}}),
y este modelo no los explica.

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

## Calor que produce voltaje

Calienta un extremo de un metal. Los electrones que vienen del lado caliente
llevan más energía que los que vienen del frío, y las dos corrientes no se
cancelan. Si el circuito está abierto, se acumula carga hasta que un campo
detiene el flujo. Es el **efecto Seebeck**:

$$
\mathbf{E} = S\,\nabla T, \tag{12}
$$

donde $S$ es el **poder termoeléctrico**. La ecuación de Boltzmann permite
calcularlo. Sea $\sigma(E)$ el valor de la conductividad (5) si la superficie de
Fermi estuviera en la energía $E$. Con un campo y un gradiente de temperatura,

$$
\mathbf{J} = \int \sigma(E)\left(-\frac{\partial f_0}{\partial E}\right)\left[\mathbf{E} + \frac{E - \mu}{eT}\,\nabla T\right]dE.
$$

El gradiente empuja en sentidos opuestos a los electrones que están por encima y
por debajo de $\mu$. Solo queda la diferencia entre los dos grupos. Con
$\mathbf{J} = 0$ y el desarrollo de Sommerfeld,

$$
S = -\frac{\pi^2}{3}\,\frac{k_B^2T}{e}\,\frac{\sigma'(E_F)}{\sigma(E_F)}. \tag{13}
$$

Para electrones libres con $\tau$ constante, $\sigma \propto E^{3/2}$ y

$$
S = -\frac{\pi^2}{2}\,\frac{k_B}{e}\,\frac{k_BT}{E_F}. \tag{14}
$$

El factor $k_B/e$ vale 86 µV/K, pero $k_BT/E_F$ es muy pequeño. A 300 K, la
ecuación (14) da $-0.9$ µV/K para el aluminio y $-1.6$ µV/K para el cobre. Los
valores medidos son cercanos a $-1.8$ y $+1.8$ µV/K. El orden de magnitud es
correcto, pero **el signo del cobre no**. Según la ecuación (13), eso significa
que en el cobre $\sigma(E)$ disminuye al aumentar la energía, por la forma de su
superficie de Fermi y por cómo varía $\tau$. A temperaturas bajas hay otra
contribución: los fonones también van del lado caliente al frío y arrastran a
los electrones.

En un semiconductor, la energía de los portadores se aparta de $\mu$ mucho más
que $k_BT$, y $S$ llega a cientos de µV/K. Su signo indica si conducen
electrones o huecos.

**El termopar.** No puedes medir $S$ con dos cables del mismo metal, porque sus
voltajes se cancelan. Con dos metales distintos queda la diferencia:

$$
|U| = \left|\int_{T_1}^{T_2}(S_A - S_B)\,dT\right|. \tag{15}
$$

La temperatura $T_0$ del voltímetro no importa. El cobre y el constantán, una
aleación de cobre y níquel, dan unos 42 µV por kelvin cerca de la temperatura
ambiente.

{{< svg src="termopar.typ" alt="Circuito de un termopar. Un alambre del metal A une dos contactos a temperaturas T1 y T2. De cada contacto sale un alambre del metal B hacia un voltímetro, que está a temperatura T0." caption="Un termopar. El voltaje depende de $T_1$, de $T_2$ y de los dos metales." >}}

**El efecto Peltier** es el inverso. Una corriente $I$ transporta calor $\Pi I$,
y $\Pi$ es distinto en cada metal. En el contacto, la diferencia $(\Pi_A -
\Pi_B)I$ se absorbe o se libera según el sentido de la corriente. Thomson
relacionó los dos efectos:

$$
\Pi = S\,T. \tag{16}
$$

Así funcionan los refrigeradores sin partes móviles, hechos de semiconductores.

## Saltos entre estados localizados

En un [sólido
amorfo]({{< relref "/apuntes/estado-sólido/3-bandas-de-energía#sólidos-amorfos" >}}),
el nivel de Fermi puede caer entre estados localizados. A cero kelvin no hay
corriente. A mayor temperatura, un fonón puede dar a un electrón la energía para
saltar de un estado a otro.

Un salto de longitud $R$ exige que las dos funciones de onda se solapen, y eso
aporta un factor $e^{-\alpha R}$. También exige una energía $\Delta E$, que
aporta $e^{-\Delta E/k_BT}$. Si buscas en una esfera de radio $R$, la diferencia
menor que esperas encontrar es

$$
\Delta E \simeq \frac{3}{4\pi R^3\,g(E_F)}.
$$

Un salto corto cuesta más energía, y uno largo tiene menos solapamiento. La suma
de los dos exponentes es mínima en

$$
R = \left[\frac{9}{4\pi\alpha\,g(E_F)\,k_BT}\right]^{1/4},
$$

y la conductividad queda como la **ley de Mott**:

$$
\sigma \propto e^{-(T_0/T)^{1/4}}, \qquad T_0 = \frac{64\,\alpha^3}{9\pi\,k_B\,g(E_F)}. \tag{17}
$$

Al enfriar, los saltos se alargan. La conductividad baja, al revés que en un
metal, y más despacio que en un semiconductor cristalino.

## Conductores muy pequeños

La ley de Ohm supone que la muestra es mucho más grande que el recorrido libre
medio. Hay dos longitudes que conviene separar:

- **Recorrido elástico.** Es la distancia entre choques con defectos. Cambian la
  dirección del electrón, pero no su energía, y su fase sigue siendo predecible.
- **Longitud de coherencia de fase.** Es la distancia que recorre antes de un
  choque inelástico, con un fonón o con otro electrón, que borra su fase. A
  temperaturas menores que 1 K puede superar un micrómetro.

### La conductancia avanza a pasos

Une dos contactos con un canal más corto que el recorrido libre medio. No hay
choques, pero la corriente no es infinita. El ancho $a$ del canal limita los
estados posibles, como en una caja: $k_y = n\pi/a$. Cada valor de $n$ es un
canal de una dimensión. En él, el número de estados por energía es inversamente
proporcional a la velocidad, y la velocidad se cancela en la corriente. Con un
voltaje $U$ entre los contactos,

$$
I = \frac{2e}{h}\,(eU) \quad \text{por canal}, \qquad G = \frac{2e^2}{h}\sum_nT_n, \tag{18}
$$

donde $T_n$ es la probabilidad de que el electrón cruce por el canal $n$. Si
$T_n = 1$, cada canal aporta el **cuanto de conductancia**, $G_0 = 2e^2/h =
7.75\times 10^{-5}\ \text{S}$, es decir, una resistencia de 12.9 kΩ. No depende
del material. Al ensanchar el canal, la conductancia sube un paso cada vez que
el ancho aumenta media longitud de onda de Fermi.

{{< svg src="pasos.typ" alt="Conductancia de un canal estrecho, en unidades de dos e cuadrado sobre h, según el ancho en medias longitudes de onda de Fermi. Es una escalera: sube un paso cada vez que el ancho crece media longitud de onda. Una recta a trazos marca la tendencia." caption="Conductancia (18) de un canal de ancho $a$, calculada con una transmisión que pasa de 0 a 1 de forma suave. La recta a trazos es $2a/\lambda_F$." >}}

Estos pasos se midieron en 1988 en el gas de electrones de dos dimensiones del
GaAs.

### Interferencia en un anillo

{{< svg src="anillo.typ" alt="Un anillo conductor entre dos contactos. La corriente entra por la izquierda, se divide en un camino superior y otro inferior, y sale por la derecha. Un flujo magnético atraviesa el agujero." caption="Dos caminos alrededor de un flujo $\Phi$. El campo cambia la fase de uno respecto al otro." >}}

En un anillo más pequeño que la longitud de coherencia, el electrón pasa por los
dos brazos a la vez y las dos ondas interfieren. Un flujo magnético $\Phi$ en el
agujero cambia la diferencia de fase en

$$
\Delta\phi = 2\pi\,\frac{\Phi}{h/e}. \tag{19}
$$

La resistencia oscila con el campo, y el periodo es un flujo $h/e$. Es el
**efecto Aharonov y Bohm**. En 1985 se midió en un anillo de oro de 0.82 µm de
diámetro. Su área pide un periodo de 7.8 mT, y el espectro de las oscilaciones
tiene su pico cerca de $131\ \text{T}^{-1}$, es decir, 7.6 mT.

La interferencia también actúa en un metal con defectos. Un electrón puede dar
una vuelta cerrada en los dos sentidos. Los dos caminos tienen la misma longitud
y siempre se refuerzan en el punto de partida. El electrón regresa con más
probabilidad de la que da la ecuación de Boltzmann, y la resistencia sube un
poco. Es la **localización débil**, y un campo magnético pequeño la destruye.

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
el [capítulo
siguiente]({{< relref "/apuntes/estado-sólido/6-enlace-químico" >}}).

## En el libro

Este capítulo sigue las secciones 9.3 a 9.9 de Ibach y Lüth. El efecto Hall con
dos portadores está en el panel XIV.

## Preguntas

**1.** En cada choque elástico, un electrón se desvía un ángulo $\theta$.
Muestra que el tiempo que decide la conductividad es $\tau = \tau_c/(1 -
\langle\cos\theta\rangle)$, donde $\tau_c$ es el tiempo entre choques. ¿Cuánto
vale $\tau/\tau_c$ si todas las desviaciones son de 10°?

{{< details "Solución" >}}

Un choque deja en promedio una fracción $\langle\cos\theta\rangle$ de la
velocidad en la dirección inicial. Por unidad de tiempo se pierde

$$
\frac{d\langle v_x\rangle}{dt} = -\frac{1 - \langle\cos\theta\rangle}{\tau_c}\,\langle v_x\rangle,
$$

y esa es la definición de $1/\tau$. Con 10°, $\tau/\tau_c = 1/(1 - 0.985) = 66$.
Los choques de ángulo pequeño casi no frenan la corriente.

{{< /details >}}

**2.** En un campo magnético, los electrones giran con frecuencia $\omega_c =
eB/m^\ast$. Un cristal absorbe microondas de 23 GHz cuando $B = 0.16$ T. Halla
$m^\ast$ y la movilidad mínima para ver la absorción.

{{< details "Solución" >}}

$$
m^* = \frac{eB}{2\pi\nu} = 0.19\,m.
$$

El electrón debe girar antes de chocar: $\omega_c\tau > 1$, así que $\tau >
6.9\times 10^{-12}\ \text{s}$. La movilidad mínima es $e\tau/m^* = 1/B = 6.2\
\text{m}^2/\text{Vs}$. El silicio a temperatura ambiente tiene 0.15. Por eso se
usan cristales puros y helio líquido.

{{< /details >}}

**3.** La resistividad de un alambre de cobre baja 100 veces entre 300 K y 4 K.
A 300 K, $\ell = 38$ nm. ¿Cuánto vale $\ell$ a 4 K y qué lo limita? ¿Qué pasa si
el alambre mide 1 µm de diámetro?

{{< details "Solución" >}}

Como $\rho \propto 1/\ell$, a 4 K $\ell = 3.8$ µm. A esa temperatura casi no hay
fonones, y solo queda el término de los defectos de la ecuación (9). En un
alambre de 1 µm, los electrones chocarían antes con la superficie, y la
resistividad sería mayor.

{{< /details >}}

**4.** En el silicio puro a 300 K hay $10^{16}$ electrones y otros tantos huecos
por metro cúbico, con $\mu_e = 0.15$ y $\mu_h = 0.045\ \text{m}^2/\text{Vs}$.
Calcula $\sigma$ y $R_H$. ¿Por qué $R_H$ no es cero?

{{< details "Solución" >}}

$$
\sigma = ne(\mu_e + \mu_h) = 3.1\times 10^{-4}\ \text{S/m}, \qquad R_H = \frac{1}{ne}\,\frac{\mu_h - \mu_e}{\mu_h + \mu_e} = -336\ \text{m}^3/\text{C}.
$$

Hay igual número de portadores, pero los electrones se mueven más rápido y el
campo los desvía más. Domina su signo.

{{< /details >}}

**5.** Un termopar de cobre y constantán tiene un contacto a 20 °C y marca 1.2
mV. ¿A qué temperatura está el otro? ¿Qué error causa que el voltímetro se
caliente 10 °C?

{{< details "Solución" >}}

Con 42 µV/K, la diferencia es $1200/42 = 29\ \text{K}$. El otro contacto está a
49 °C, si es el caliente. Si los dos cables que llegan al voltímetro son del
mismo metal y sus terminales están a igual temperatura, calentarlo no cambia
nada: por la ecuación (15), $T_0$ se cancela.

{{< /details >}}

**6.** En un sólido amorfo, $\alpha = 10^9\ \text{m}^{-1}$ y $g(E_F) = 10^{18}$
estados por eV y cm³. Calcula la longitud del salto a 300 K. ¿Cuánto baja
$\sigma$ al enfriar a 150 K?

{{< details "Solución" >}}

La longitud es $R = 13\ \text{nm}$, mucho mayor que la distancia entre átomos.
El exponente $(T_0/T)^{1/4} = \frac{4}{3}\alpha R$ vale 17.2. A 150 K crece en
$2^{1/4} = 1.19$ y vale 20.5. La conductividad baja $e^{3.3} \simeq 26$ veces.

{{< /details >}}

**7.** Un canal de 200 nm de ancho se abre en un gas de dos dimensiones con $n =
3.6\times 10^{15}\ \text{m}^{-2}$. ¿Cuántos canales conducen? ¿Cuál es la
resistencia?

{{< details "Solución" >}}

$\lambda_F = \sqrt{2\pi/n} = 42\ \text{nm}$ y $2a/\lambda_F = 9.6$. Conducen 9
canales, y $R = 12.9\ \text{kΩ}/9 = 1.43\ \text{kΩ}$, aunque el electrón no
choque dentro del canal.

{{< /details >}}

**8.** Un electrón se mueve en un anillo de radio $r = 50$ nm con $m^* =
0.026\,m$ y un flujo $\Phi$ en su centro. Halla sus energías. ¿Con qué periodo
cambian al variar $B$? ¿A qué temperatura se borra el efecto?

{{< details "Solución" >}}

La función de onda gana una fase $2\pi\Phi/(h/e)$ en cada vuelta. Los niveles
son

$$
E_l = \frac{\hbar^2}{2m^*r^2}\left(l + \frac{\Phi}{h/e}\right)^2, \qquad l = 0, \pm 1, \pm 2, \ldots
$$

Al sumar un flujo $h/e$, el conjunto de niveles se repite. El periodo es $\Delta
B = (h/e)/\pi r^2 = 0.53\ \text{T}$. El factor de energía es 0.59 meV, que
equivale a 6.8 K. Hay que medir muy por debajo de esa temperatura.

{{< /details >}}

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
