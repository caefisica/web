---
title: "Propiedades dieléctricas"
description:
  "Cómo responde un sólido a la luz: por qué la sal es transparente, el aluminio
  es un espejo y el oro es amarillo."
lead:
  "Cómo responde un sólido a la luz: por qué la sal es transparente, el aluminio
  es un espejo y el oro es amarillo."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 90
types: ["física"]
---

La luz es un campo eléctrico que oscila. Dentro de un sólido mueve todo lo que
tiene carga: los iones, los electrones libres y los electrones ligados. Cada uno
responde en su propio rango de frecuencias. Este capítulo describe esa respuesta
con una sola función y muestra cómo leer en ella lo que hace el sólido.

## La función dieléctrica

Un campo $E\,e^{-i\omega t}$ produce una polarización $P$ de la misma
frecuencia. Si el campo es débil, $P$ es proporcional a $E$:

$$
\varepsilon_0E + P = \varepsilon_0\,\varepsilon(\omega)\,E, \qquad \varepsilon = \varepsilon_1 + i\varepsilon_2. \tag{1}
$$

La función $\varepsilon(\omega)$ no tiene unidades. Es compleja porque la
respuesta puede atrasarse respecto del campo.

No hace falta separar las cargas ligadas de las libres. Una corriente $j =
\sigma E$ equivale a una polarización que cambia con el tiempo, $j = -i\omega
P$. Por eso una conductividad $\sigma$ suma $i\sigma/\varepsilon_0\omega$ a
$\varepsilon$.

La longitud de onda de la luz es mucho mayor que la celda, salvo en rayos X. Por
eso basta con $\varepsilon$ para vector de onda casi cero.

### El índice y la absorción

En un medio no magnético, una onda transversal cumple $k^2 =
\varepsilon\,\omega^2/c^2$. El índice de refracción también es complejo:

$$
n + i\kappa = \sqrt{\varepsilon}, \qquad \varepsilon_1 = n^2 - \kappa^2, \qquad \varepsilon_2 = 2n\kappa. \tag{2}
$$

La parte $n$ fija la longitud de onda y $\kappa$ fija la atenuación. La
intensidad cae como $e^{-\alpha x}$, con $\alpha = 2\omega\kappa/c$. La energía
que el medio absorbe por unidad de tiempo y de volumen es

$$
\frac{1}{2}\,\varepsilon_0\,\omega\,\varepsilon_2\,|E|^2. \tag{3}
$$

La parte imaginaria mide la absorción. La luz que llega de frente desde el vacío
se refleja en una fracción

$$
R = \left|\frac{\sqrt{\varepsilon} - 1}{\sqrt{\varepsilon} + 1}\right|^2 = \frac{(n - 1)^2 + \kappa^2}{(n + 1)^2 + \kappa^2}. \tag{4}
$$

Si $\varepsilon$ es real y negativa, $n = 0$ y $R = 1$. La onda no puede
propagarse en el medio, y toda la luz regresa sin que nada se absorba.

### Las dos partes van juntas

La polarización no puede adelantarse al campo que la produce. De esa condición
salen las relaciones de **Kramers y Kronig**. Una de ellas es

$$
\varepsilon_1(\omega) - 1 = \frac{2}{\pi}\,\mathcal{P}\!\int_0^\infty \frac{\omega'\,\varepsilon_2(\omega')}{\omega'^2 - \omega^2}\,d\omega', \tag{5}
$$

donde $\mathcal{P}$ es el valor principal de la integral. Si conoces la
absorción a todas las frecuencias, conoces también el índice. Con $\omega = 0$,
la ecuación dice algo más: un material solo tiene $\varepsilon_1(0) > 1$ si
absorbe en alguna parte del espectro. Mientras más baja es la frecuencia a la
que absorbe, mayor es su constante dieléctrica.

## Los iones

### Un oscilador

En un cristal iónico con dos átomos por celda, la luz infrarroja mueve los iones
positivos contra los negativos. Es la [rama
óptica]({{< relref "/apuntes/estado-sólido/4-vibraciones-de-la-red#dos-átomos-por-celda" >}})
con vector de onda casi cero. Sea $u$ el desplazamiento relativo, $\mu$ la masa
reducida y $\pm Z^\ast e$ la carga efectiva de los iones. Entonces

$$
\mu\ddot{u} = -\mu\omega_T^2u - \mu\gamma\dot{u} + Z^\ast eE, \qquad P = NZ^\ast eu + \varepsilon_0(\varepsilon_\infty - 1)E, \tag{6}
$$

con $N$ celdas por unidad de volumen. El último término es la polarización de
los electrones. Responden sin atraso, porque sus frecuencias son mucho más
altas. Al despejar $u$ queda

$$
\varepsilon(\omega) = \varepsilon_\infty + \frac{(\varepsilon_{\text{st}} - \varepsilon_\infty)\,\omega_T^2}{\omega_T^2 - \omega^2 - i\gamma\omega}, \qquad \varepsilon_{\text{st}} - \varepsilon_\infty = \frac{N(Z^\ast e)^2}{\varepsilon_0\,\mu\,\omega_T^2}. \tag{7}
$$

Muy por debajo de la resonancia, $\varepsilon$ vale $\varepsilon_{\text{st}}$,
la constante estática. Muy por encima, los iones ya no siguen al campo y queda
$\varepsilon_\infty$.

{{< svg src="oscilador.typ" alt="Partes real e imaginaria de la función dieléctrica contra la frecuencia. La parte imaginaria es un pico angosto centrado en omega T, de altura 30. La parte real empieza en épsilon estática, sube cerca de la resonancia, cae de golpe a valores negativos y vuelve a cero en omega L. Después se acerca a épsilon infinito." caption="La función (7) con las constantes de la sal de mesa y $\gamma = 0.12\,\omega_T$. La parte real es negativa entre $\omega_T$ y $\omega_L$." >}}

En la sal de mesa, $\varepsilon_{\text{st}} = 5.9$, $\varepsilon_\infty = 2.25$
y $\omega_T/2\pi c = 164\ \text{cm}^{-1}$, una longitud de onda de 61 µm. De (7)
sale $Z^\ast = 1.1$: los iones se comportan casi como $\text{Na}^+$ y
$\text{Cl}^-$ completos.

En el silicio y el diamante los dos átomos de la celda son iguales. Entonces
$Z^\ast = 0$, y la luz no mueve la rama óptica aunque exista. Por eso el silicio
es casi transparente en el infrarrojo.

### Ondas longitudinales

En una onda longitudinal, $P$ apunta en la dirección de propagación y crea su
propio campo, aunque no haya luz. Sin cargas externas, $\nabla\cdot(\varepsilon
\mathbf{E}) = 0$. Un campo longitudinal solo puede existir si

$$
\varepsilon(\omega_L) = 0. \tag{8}
$$

Con (7) y sin amortiguamiento,

$$
\frac{\omega_L^2}{\omega_T^2} = \frac{\varepsilon_{\text{st}}}{\varepsilon_\infty}. \tag{9}
$$

Es la relación de **Lyddane, Sachs y Teller**. La onda longitudinal tiene mayor
frecuencia porque su campo empuja a los iones de regreso, además de los enlaces.
En la sal, $\omega_L$ equivale a $266\ \text{cm}^{-1}$. En un estudio de 1968 se
midieron las dos frecuencias y se usó (9) al revés. Dio
$\varepsilon_{\text{st}} = 5.6$, un 5 % menos que el valor de arriba.

### Luz y vibración a la vez

Las ondas transversales cumplen

$$
c^2k^2 = \omega^2\,\varepsilon(\omega). \tag{10}
$$

{{< svg src="polariton.typ" alt="Frecuencia contra vector de onda. La rama transversal inferior sale del origen como una recta y se aplana al acercarse a omega T. La rama transversal superior empieza en omega L y se acerca a la recta de la luz en el cristal. La onda longitudinal es una recta horizontal en omega L. La franja entre omega T y omega L no tiene ondas transversales." caption="Las soluciones de (10) para la sal de mesa. En la franja gris no se propaga ninguna onda transversal." >}}

Lejos de la resonancia, la solución es luz común con índice
$\sqrt{\varepsilon_{\text{st}}}$ o $\sqrt{\varepsilon_\infty}$. Cerca de ella,
la onda es mitad luz y mitad vibración. Su cuanto se llama **polaritón**. Los
fonones de la rama óptica que se miden con neutrones están muy a la derecha de
esta figura, donde la curva ya es plana.

Entre $\omega_T$ y $\omega_L$, $\varepsilon$ es negativa y no hay ondas. La luz
de esas frecuencias se refleja casi por completo.

{{< svg src="reststrahlen.typ" alt="Reflectividad contra la frecuencia. Sin amortiguamiento, vale exactamente 1 entre omega T y omega L. Con amortiguamiento, la meseta baja a un máximo de 0.88 y sus bordes se redondean. Por debajo vale 0.17 y por encima baja casi a cero." caption="Reflectividad de la sal de mesa según (4) y (7), sin amortiguamiento y con uno pequeño." >}}

Si la luz infrarroja rebota varias veces en cristales de sal, al final solo
quedan las frecuencias de esa banda. Antes de los láseres se usaba para obtener
luz infrarroja casi de un solo color. Las bandas se conocen todavía con su
nombre alemán, _Reststrahlen_, "rayos restantes".

Por encima de $\omega_L$ hay una frecuencia en la que $\varepsilon = 1$. Ahí la
sal casi no refleja. Desde allí hasta el ultravioleta no absorbe: por eso la sal
es transparente.

### En la superficie

En la frontera con el vacío puede existir una onda que se apaga hacia los dos
lados. El potencial es $\varphi = \varphi_0\,e^{iqx - q|z|}$ y la componente
normal de $\varepsilon E$ debe ser continua. Eso exige

$$
\varepsilon(\omega_S) = -1. \tag{11}
$$

En la sal da $239\ \text{cm}^{-1}$, entre $\omega_T$ y $\omega_L$. La forma del
cuerpo cambia la condición. En una esfera pequeña es $\varepsilon = -2$, como
verás en la pregunta 6.

## El campo que siente un átomo

En un gas, cada átomo siente el campo externo. En un sólido siente además el de
los dipolos vecinos. En un cristal cúbico, el campo local es

$$
E_{\text{loc}} = E + \frac{P}{3\varepsilon_0}. \tag{12}
$$

Si cada átomo tiene polarizabilidad $\alpha$, definida por $p =
4\pi\varepsilon_0\alpha E_{\text{loc}}$, y hay $n$ átomos por unidad de volumen,

$$
\frac{\varepsilon - 1}{\varepsilon + 2} = \frac{4\pi}{3}\,n\alpha. \tag{13}
$$

Es la ecuación de **Clausius y Mossotti**. En el argón, $\alpha = 1.64\
\text{Å}^3$. El sólido tiene $2.66\times 10^{22}$ átomos por cm³, y (13) da
$\varepsilon = 1.67$ y un índice de 1.29.

El campo local supone dipolos bien separados. Vale en los gases nobles sólidos
y, en parte, en los cristales iónicos. No vale para electrones repartidos por
todo el cristal, como en un metal o un semiconductor.

### Ferroeléctricos

La ecuación (13) tiene un límite. Si $4\pi n\alpha/3$ llega a 1, $\varepsilon$
se hace infinita: los dipolos se sostienen entre sí sin campo externo. Con los
iones ocurre algo parecido. El campo local empuja en contra de la fuerza que los
devuelve a su lugar y baja $\omega_T$. Si las dos fuerzas se cancelan,
$\omega_T = 0$ y la red se deforma de forma permanente. El cristal queda
polarizado. Es un **ferroeléctrico**.

Cerca de la temperatura de transición,

$$
\varepsilon_{\text{st}} = \frac{C}{T - T_c}, \tag{14}
$$

y por (9), como $\omega_L$ y $\varepsilon_\infty$ cambian poco, $\omega_T^2$ es
proporcional a $T - T_c$. La vibración se ablanda hasta que la red cede.

{{< svg src="ferroelectrico.typ" alt="Dos cantidades contra la temperatura. La polarización es máxima en cero, baja y llega a cero en Tc con pendiente vertical. El inverso de la constante dieléctrica estática vale cero en Tc y crece en línea recta hacia los dos lados, con el doble de pendiente por debajo." caption="Una transición ferroeléctrica continua en la teoría de Landau. La polarización y el inverso de la constante estática tienen escalas distintas." >}}

El titanato de bario, $\text{BaTiO}_3$, es el ejemplo clásico. Por encima de
unos 400 K es cúbico. Por debajo, el titanio se corre del centro de su octaedro
de oxígenos. Su constante $C$ es de unos $1.5\times 10^5$ K, así que
$\varepsilon_{\text{st}}$ vale miles. Su transición no es del todo continua: $P$
salta a un valor finito un poco antes de que $1/\varepsilon_{\text{st}}$ llegue
a cero.

Los ferroeléctricos sirven para condensadores pequeños de gran capacidad y para
memorias, porque la polarización tiene dos sentidos y se conserva sin energía.
También son piezoeléctricos: un voltaje los deforma, y con ellos se mueve la
punta de un microscopio de efecto túnel.

## Los electrones libres

En un metal, los electrones no tienen fuerza que los devuelva a su lugar. Es el
oscilador (6) con $\omega_T = 0$ y $\gamma = 1/\tau$:

$$
\varepsilon(\omega) = \varepsilon_\infty - \frac{ne^2/\varepsilon_0m^\ast}{\omega^2 + i\omega/\tau}, \qquad \omega_p^2 = \frac{ne^2}{\varepsilon_0\varepsilon_\infty m^\ast}. \tag{15}
$$

Si $\omega\tau \gg 1$, $\varepsilon = \varepsilon_\infty(1 -
\omega_p^2/\omega^2)$. La **frecuencia de plasma** $\omega_p$ es el cero de
$\varepsilon$. Por (8), a esa frecuencia hay una onda longitudinal: todos los
electrones se mueven juntos contra los iones. Su cuanto es el **plasmón**.

Por debajo de $\omega_p$, $\varepsilon$ es negativa y el metal refleja. Por
encima es transparente.

{{< svg src="reflectividad.typ" alt="Reflectividad de un gas de electrones libres contra la energía del fotón, de 0 a 22 electronvoltios. Vale casi 1 desde el infrarrojo, pasa por toda la luz visible y sigue así hasta 15 electronvoltios. Allí cae de golpe y se acerca a cero." caption="Reflectividad del aluminio como gas de electrones libres, con $\hbar\omega_p = 15.2$ eV y $\hbar/\tau = 0.09$ eV." >}}

En el aluminio, tres electrones por átomo dan $\hbar\omega_p = 15.8$ eV. El
valor medido está cerca de 15 eV. Todo el visible, entre 1.65 y 3.1 eV, queda
muy por debajo: el aluminio es un buen espejo. La luz penetra solo $c/\omega_p =
13$ nm. El metal real refleja un poco menos que la figura, unos puntos por
debajo de 1, porque también tiene transiciones entre bandas cerca de 1.5 eV.

Con menos electrones, $\omega_p$ baja. El óxido de indio y estaño tiene unos
$1.3\times 10^{21}$ electrones por cm³, y su $\omega_p$ cae en el infrarrojo, a
1.1 µm. Conduce como un metal y deja pasar la luz visible. Con él se hacen los
electrodos de las pantallas.

## De una banda a otra

Un fotón también puede llevar un electrón de una banda llena a una vacía. Su
vector de onda es casi cero, así que el electrón conserva $\mathbf{k}$: la
transición es **vertical**. La regla de oro de Fermi y (3) dan, contando los dos
espines,

$$
\varepsilon_2(\omega) = \frac{2\pi e^2}{\varepsilon_0m^2\omega^2}\,\frac{1}{V}\sum_{\mathbf{k}}|p_{cv}|^2\,\delta\!\left(E_c(\mathbf{k}) - E_v(\mathbf{k}) - \hbar\omega\right), \tag{16}
$$

donde $p_{cv}$ es el elemento de matriz del momento a lo largo del campo. Si
varía poco con $\mathbf{k}$, la forma del espectro la da la suma. Cuenta cuántos
pares de estados están separados por $\hbar\omega$ y se llama **densidad
conjunta de estados**.

La densidad conjunta es grande donde las dos bandas son paralelas, es decir,
donde $\nabla_{\mathbf{k}}(E_c - E_v) = 0$. Esos puntos críticos producen los
picos y quiebres del espectro. Así se comprueban las [bandas
calculadas]({{< relref "/apuntes/estado-sólido/3-bandas-de-energía" >}}).

### El borde de absorción

Cerca de un gap directo, $E_c - E_v = E_g + \hbar^2k^2/2\mu$, con la masa
reducida $\mu$ del electrón y el hueco. La densidad conjunta es la de una
partícula libre de masa $\mu$:

$$
\varepsilon_2 \propto \frac{\sqrt{\hbar\omega - E_g}}{\omega^2}. \tag{17}
$$

Si el gap es indirecto, la transición necesita también un fonón que aporte el
vector de onda. Es mucho menos probable, y la absorción crece despacio, como
$(\hbar\omega - E_g \pm \hbar\Omega)^2$, donde $\hbar\Omega$ es la energía del
fonón. Por eso una celda solar de silicio necesita más de 100 µm de espesor, y a
una de GaAs le bastan unos pocos.

### El color de los metales

En la plata, la fórmula de electrones libres da $\hbar\omega_p = 9.0$ eV. Su
reflectividad cae mucho antes, cerca de 3.8 eV. Los electrones $d$ están unos 4
eV por debajo del nivel de Fermi. Sus transiciones a la banda de conducción
aumentan $\varepsilon_1$ a frecuencias menores, como manda (5), y corren el cero
de $\varepsilon$.

Como 3.8 eV es ultravioleta, la plata refleja todo el visible y se ve blanca. En
el cobre y el oro, los estados $d$ están más cerca del nivel de Fermi, a unos 2
eV. Absorben el azul y el verde, y el metal se ve rojizo o amarillo.

### Excitones

El electrón que sube deja un hueco, y los dos se atraen. Pueden formar un par
ligado, el **excitón**, con energía menor que el gap. Es otro átomo de
hidrógeno, como el de un
[donador]({{< relref "/apuntes/estado-sólido/9-semiconductores#el-dopaje" >}}),
pero con la masa reducida $\mu$:

$$
E_n = E_g - \frac{\mu}{m}\,\frac{1}{\varepsilon^2}\,\frac{13.6\ \text{eV}}{n^2}, \qquad r = \frac{m}{\mu}\,\varepsilon\,a_0. \tag{18}
$$

En el GaAs, con $\mu = 0.058\,m$ y $\varepsilon = 12.9$, la energía de ligadura
es de 4.7 meV y el radio de 118 Å. El valor medido es 4.2 meV. Un excitón tan
extendido se llama de **Mott y Wannier**. En los gases nobles sólidos y en los
cristales moleculares, el par cabe casi en un solo átomo o molécula y su energía
de ligadura es del orden de 1 eV. Es un excitón de **Frenkel**.

{{< svg src="exciton.typ" alt="Absorción contra la energía del fotón medida desde el gap, en milielectronvoltios. Sin atracción, la absorción empieza en cero y crece como una raíz cuadrada. Con atracción hay un pico alto a −4.2 y, por encima del gap, una absorción casi constante varias veces mayor." caption="Absorción calculada cerca del gap del GaAs a baja temperatura, con las líneas ensanchadas 1 meV. La atracción crea el pico del excitón y también refuerza la absorción por encima del gap." >}}

Los excitones absorben luz, pero no conducen: el par es neutro. Para obtener
corriente hay que romperlo.

## Electrones rápidos

En lugar de luz, puedes lanzar un electrón de 20 keV a través de una lámina
delgada y medir cuánta energía pierde. Su campo es longitudinal, y dentro del
sólido queda dividido entre $\varepsilon$. La energía perdida es proporcional a

$$
\operatorname{Im}\!\left(-\frac{1}{\varepsilon}\right) = \frac{\varepsilon_2}{\varepsilon_1^2 + \varepsilon_2^2}, \tag{19}
$$

la **función de pérdida**. Tiene un pico donde $\varepsilon_1 = 0$ y
$\varepsilon_2$ es pequeña: en los plasmones. La luz es transversal y no los
excita dentro del cristal. Los electrones sí.

Un electrón que pasa cerca de la superficie excita las ondas (11), y su pérdida
sigue a $\operatorname{Im}[-1/(\varepsilon + 1)]$. En un gas de electrones
libres, el plasmón de superficie está en $\omega_p/\sqrt{2}$.

{{< svg src="perdidas.typ" alt="Dos picos de energía perdida. El del interior del metal está en 15 electronvoltios. El de la superficie está en 10.6 y tiene un tercio de la altura." caption="Funciones de pérdida de un gas de electrones con $\hbar\omega_p = 15$ eV y un ancho de 0.8 eV, parecido al aluminio." >}}

El electrón excita mejor la onda que viaja a su lado, con $\omega/q = v$. Para
perder 15 eV a 20 keV, $q = 0.028\ \text{Å}^{-1}$, muy pequeño frente a la zona
de Brillouin. Al estudiar electrones que se reflejan en una superficie con muy
poca energía se ven también las vibraciones de los átomos y moléculas de la
superficie.

## En el libro

Este capítulo sigue las secciones 11.1 a 11.12 de Ibach y Lüth. De ahí salen el
orden de los temas y los valores del aluminio, el argón y el óxido de indio y
estaño. Las constantes de la sal y del óxido de magnesio son las de Kittel. La
figura del excitón usa la fórmula de Elliott, que no está en el libro.

## Preguntas

**1.** El óxido de magnesio tiene la estructura de la sal, con lado $a = 4.21$
Å. Sus constantes son $\varepsilon_{\text{st}} = 9.8$ y $\varepsilon_\infty =
2.95$, y $\omega_T = 7.5\times 10^{13}\ \text{s}^{-1}$. ¿Entre qué longitudes de
onda refleja casi todo? ¿Qué carga efectiva tienen sus iones?

{{< details "Solución" >}}

Por (9), $\omega_L = \omega_T\sqrt{9.8/2.95} = 1.37\times 10^{14}\
\text{s}^{-1}$. Con $\lambda = 2\pi c/\omega$, la banda va de 13.8 a 25 µm.

La celda primitiva tiene volumen $a^3/4$, así que $N = 5.36\times 10^{28}\
\text{m}^{-3}$. La masa reducida del magnesio y el oxígeno es 9.65 u. De (7),

$$
Z^\ast = \frac{\omega_T}{e}\sqrt{\frac{\varepsilon_0\,\mu\,(\varepsilon_{\text{st}} - \varepsilon_\infty)}{N}} = 2.0.
$$

Es la carga de $\text{Mg}^{2+}$ y $\text{O}^{2-}$.

{{< /details >}}

**2.** A frecuencias muy altas, los electrones de valencia responden como
libres, y $\varepsilon \to 1 - \omega_p^2/\omega^2$. Usa (5) para hallar
$\int\omega\,\varepsilon_2\,d\omega$. Después supón que toda la absorción ocurre
a una sola energía $\bar{E}$ y calcúlala para el diamante, el silicio y el
germanio, con $\varepsilon = 5.7$, 11.7 y 16. Sus lados son 3.57, 5.43 y 5.66 Å.

{{< details "Solución" >}}

Si $\omega$ es mayor que toda frecuencia de absorción, el denominador de (5) es
casi $-\omega^2$. Al comparar,

$$
\int_0^\infty\omega\,\varepsilon_2\,d\omega = \frac{\pi}{2}\,\omega_p^2.
$$

Con toda la absorción en $\bar{E}$, la misma ecuación en $\omega = 0$ da

$$
\varepsilon - 1 = \left(\frac{\hbar\omega_p}{\bar{E}}\right)^2.
$$

Hay 32 electrones de valencia por celda cúbica.

| Cristal  | $\hbar\omega_p$ (eV) | $\bar{E}$ (eV) |
| -------- | -------------------- | -------------- |
| Diamante | 31.2                 | 14.4           |
| Silicio  | 16.6                 | 5.1            |
| Germanio | 15.6                 | 4.0            |

Es una separación media entre las bandas, bastante mayor que el gap. Con enlaces
más fuertes, la separación es mayor y la constante dieléctrica, menor.

{{< /details >}}

**3.** El sodio tiene $2.65\times 10^{28}$ electrones libres por m³ y el
potasio, $1.40\times 10^{28}$. ¿Desde qué longitud de onda deberían ser
transparentes? Robert Wood encontró que láminas de estos metales dejan pasar la
luz ultravioleta. En el potasio se mide una ventana cerca de 310 nm.

{{< details "Solución" >}}

$\lambda_p = 2\pi c/\omega_p$ da 205 nm para el sodio ($\hbar\omega_p = 6.0$ eV)
y 282 nm para el potasio (4.4 eV). Son transparentes por debajo de esas
longitudes.

En el potasio, el valor medido es un 10 % mayor. Los electrones internos también
se polarizan. Eso hace $\varepsilon_\infty > 1$ en (15) y baja $\omega_p$.

{{< /details >}}

**4.** Quieres cubrir una ventana con un óxido conductor que deje pasar el
visible y refleje el infrarrojo desde 1.1 µm. El material tiene
$\varepsilon_\infty = 4$ y $m^\ast = 0.35\,m$. ¿Cuántos electrones necesita? ¿Y
si solo debe reflejar el calor de una habitación, cerca de 10 µm?

{{< details "Solución" >}}

De (15), $n = \varepsilon_0\varepsilon_\infty m^\ast\omega_p^2/e^2$. Con
$\lambda_p = 1.1$ µm, $n = 1.3\times 10^{21}\ \text{cm}^{-3}$.

Como $n \propto 1/\lambda_p^2$, para 10 µm basta con $1.6\times 10^{19}\
\text{cm}^{-3}$. El primer vidrio rechaza el calor del sol, útil en un clima
cálido. El segundo deja entrar el sol y retiene el calor de la casa. En la
práctica se dopa más que este mínimo, porque con pocos electrones $\omega_p\tau$
no es grande y parte de la luz se absorbe.

{{< /details >}}

**5.** En el GaN, $\mu = 0.18\,m$ y $\varepsilon = 9.8$. Calcula la energía y el
radio de su excitón y compáralo con el del GaAs. ¿Cuál se puede ver a
temperatura ambiente?

{{< details "Solución" >}}

Por (18), la energía es $13.6\times 0.18/9.8^2 = 25$ meV y el radio, $9.8\times
0.529/0.18 = 29$ Å.

A 300 K, $k_BT = 26$ meV. En el GaAs, con 4.7 meV, las vibraciones rompen el
excitón enseguida y ensanchan la línea hasta borrarla: hay que enfriar por
debajo de unos 55 K. En el GaN las dos energías son parecidas, y el excitón
todavía influye en la absorción y en la luz que emite.

{{< /details >}}

**6.** El campo dentro de una esfera pequeña de constante $\varepsilon$ es $3E/(
\varepsilon + 2)$, donde $E$ es el campo externo. ¿A qué frecuencia absorben los
granos finos de sal? ¿Y una partícula de sodio?

{{< details "Solución" >}}

El campo crece sin límite si $\varepsilon = -2$. Con (7) sin amortiguamiento,

$$
\omega^2 = \omega_T^2\,\frac{\varepsilon_{\text{st}} + 2}{\varepsilon_\infty + 2},
$$

y la sal absorbe a $224\ \text{cm}^{-1}$. No es la frecuencia $\omega_T$ de un
cristal grande, aunque el material sea el mismo.

En un gas de electrones libres, $1 - \omega_p^2/\omega^2 = -2$ da $\omega =
\omega_p/\sqrt{3}$. Para el sodio son 3.5 eV, en el ultravioleta cercano. En el
oro, los electrones $d$ corren esta resonancia hasta el verde. Por eso el vidrio
con partículas de oro se ve rojo.

{{< /details >}}

**7.** Imagina que los iones de un metal, de masa $M$ y carga $Ze$, son un
plasma sin resortes. Los electrones los apantallan con $\varepsilon(q) = 1 +
1/\lambda^2q^2$, donde $\lambda$ es la [longitud de Thomas y
Fermi]({{< relref "/apuntes/estado-sólido/1-electrones-libres#una-carga-dentro-del-metal" >}}).
Halla la velocidad del sonido y compárala con la medida: 3200 m/s en el sodio,
2000 en el potasio y 6420 en el aluminio.

{{< details "Solución" >}}

Sin electrones, la frecuencia de los iones sería $\Omega^2 =
Zne^2/\varepsilon_0M$, donde $n$ es la densidad de electrones. El
apantallamiento divide la fuerza entre $\varepsilon(q)$:

$$
\omega^2 = \frac{\Omega^2}{1 + 1/\lambda^2q^2} \approx \Omega^2\lambda^2q^2.
$$

La frecuencia es proporcional a $q$: es sonido. Con $\lambda^2 =
\varepsilon_0/e^2g(E_F)$ y $g(E_F) = 3n/2E_F$,

$$
v = v_F\sqrt{\frac{Zm}{3M}}.
$$

| Metal    | $v_F$ (m/s)       | $v$ (m/s) | Medida (m/s) |
| -------- | ----------------- | --------- | ------------ |
| Sodio    | $1.07\times 10^6$ | 3010      | 3200         |
| Potasio  | $0.86\times 10^6$ | 1870      | 2000         |
| Aluminio | $2.03\times 10^6$ | 9140      | 6420         |

En los metales alcalinos acierta dentro del 7 %. En el aluminio falla más. Los
electrones no ven iones puntuales, sino iones con electrones internos que los
repelen, y el modelo no lo tiene en cuenta.

{{< /details >}}

**8.** Un medio tiene átomos con dos niveles, de poblaciones $N_1$ (abajo) y
$N_2$ (arriba). ¿Qué signo tiene $\varepsilon_2$ en la resonancia? ¿Puedes
construir un láser iluminándolo con luz de esa misma frecuencia?

{{< details "Solución" >}}

La luz lleva átomos hacia arriba y hacia abajo con la misma probabilidad por
átomo. La energía absorbida, y con ella $\varepsilon_2$, es proporcional a
$N_1 - N_2$. Si $N_2 > N_1$, $\varepsilon_2$ es negativa: el medio amplifica la
luz en vez de absorberla.

Con la luz de resonancia, la población de arriba cumple

$$
\frac{dN_2}{dt} = W(N_1 - N_2) - \frac{N_2}{\tau}.
$$

En estado estacionario, $N_2/N_1 = W\tau/(1 + W\tau)$, siempre menor que 1. Por
intensa que sea la luz, solo iguala las poblaciones, y el medio se vuelve
transparente. Hace falta al menos un tercer nivel, para llenar el de arriba por
otro camino.

{{< /details >}}

## Para practicar

Estos problemas de otro curso tienen solución:

- [Examen parcial 2012-I de Mecánica Cuántica
  II]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2012-I" >}}):
  el problema 3 obtiene el índice de refracción con la mecánica cuántica.
