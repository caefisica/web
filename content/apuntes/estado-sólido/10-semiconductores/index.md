---
title: "Semiconductores"
description:
  "Cómo unas pocas impurezas deciden la corriente de un semiconductor, y cómo
  funcionan un diodo, una celda solar y un transistor."
lead:
  "Cómo unas pocas impurezas deciden la corriente de un semiconductor, y cómo
  funcionan un diodo, una celda solar y un transistor."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 100
types: ["física"]
---

Un metal tiene unos $10^{22}$ electrones libres por cm³, y no hay forma de
cambiar ese número. Un semiconductor puro tiene muchos menos, y una impureza por
cada millón de átomos multiplica su conductividad por más de un millón. Ese
control permite fabricar diodos y transistores.

Partimos de dos resultados del capítulo de
[bandas]({{< relref "/apuntes/estado-sólido/7-bandas-de-energía" >}}): cerca del
borde de una banda, los portadores se mueven como partículas libres de masa
efectiva $m^\ast$, y los estados vacíos de la banda de valencia se comportan
como **huecos** de carga $+e$.

## Cuántos portadores hay

Llama $E_c$ al borde de la banda de conducción y $E_v$ al de la banda de
valencia. El gap es $E_g = E_c - E_v$. Si el nivel de Fermi está dentro del gap,
a varios $k_BT$ de los bordes, la distribución de Fermi y Dirac se reduce a la
de Boltzmann. La densidad de electrones es

$$
n = \int_{E_c}^\infty g_c(E)\,e^{-(E - E_F)/k_BT}\,dE, \qquad g_c(E) = \frac{(2m_e^\ast)^{3/2}}{2\pi^2\hbar^3}\sqrt{E - E_c}.
$$

Con $x = (E - E_c)/k_BT$ queda $\int_0^\infty\sqrt{x}\,e^{-x}dx = \sqrt{\pi}/2$.
El cálculo para los huecos es igual:

$$
n = N_c\,e^{-(E_c - E_F)/k_BT}, \qquad p = N_v\,e^{-(E_F - E_v)/k_BT}, \tag{1}
$$

$$
N_{c,v} = 2\left(\frac{2\pi m_{e,h}^\ast k_BT}{h^2}\right)^{3/2} = 2.5\times 10^{19}\ \text{cm}^{-3}\left(\frac{m_{e,h}^\ast}{m}\right)^{3/2}\left(\frac{T}{300\ \text{K}}\right)^{3/2}. \tag{2}
$$

La banda actúa como si tuviera $N_c$ estados, todos con la energía $E_c$. Por
eso $N_c$ se llama **densidad efectiva de estados**. La masa que entra en (2)
reúne todos los mínimos de la banda. En el silicio hay seis, con masas 0.92 y
0.19, y la masa combinada es $6^{2/3}(0.92\times 0.19^2)^{1/3} = 1.06$. A 300 K
la banda ya no es una parábola exacta y se usa 1.18. Para los huecos se usa
0.81. Resulta $N_c = 3.2\times 10^{19}$ y $N_v = 1.8\times 10^{19}\
\text{cm}^{-3}$.

### Una ley de acción de masas

Al multiplicar las dos densidades, el nivel de Fermi desaparece:

$$
np = n_i^2 = N_cN_v\,e^{-E_g/k_BT}. \tag{3}
$$

Es la misma ley que la de una reacción química. El producto solo depende del
material y de la temperatura. En un cristal puro, cada electrón deja un hueco, y
$n = p = n_i$. Es el caso **intrínseco**. A 300 K:

| Cristal | $E_g$ (eV) | $n_i$ (cm⁻³)        |
| ------- | ---------- | ------------------- |
| Ge      | 0.67       | $2.4\times 10^{13}$ |
| Si      | 1.12       | $1.0\times 10^{10}$ |
| GaAs    | 1.43       | $2.1\times 10^6$    |

El gap apenas se duplica, pero $n_i$ cambia siete órdenes de magnitud.

De $n = p$ sale la posición del nivel de Fermi:

$$
E_F = \frac{E_c + E_v}{2} + \frac{3}{4}\,k_BT\,\ln\frac{m_h^\ast}{m_e^\ast}. \tag{4}
$$

Está casi en el centro del gap. Se acerca a la banda de los portadores más
ligeros, que tiene menos estados.

## El dopaje

Cambia un átomo de silicio por uno de fósforo. El fósforo tiene cinco electrones
de valencia, y solo cuatro caben en los
[enlaces]({{< relref "/apuntes/estado-sólido/1-enlace-químico" >}}). El quinto
queda atraído por la carga $+e$ del ion, pero el cristal debilita esa atracción
con su constante dieléctrica $\varepsilon$. Es un átomo de hidrógeno con otra
masa y otra constante:

$$
E_d = 13.6\ \text{eV}\,\frac{m^\ast/m}{\varepsilon^2}, \qquad a_d = 0.529\ \text{Å}\,\frac{\varepsilon}{m^\ast/m}. \tag{5}
$$

En el silicio, $\varepsilon = 11.7$ y $m^\ast \simeq 0.3\,m$. La energía es de
30 meV y el radio, de 21 Å. Dentro de ese radio hay unos 2000 átomos, y por eso
tiene sentido usar la constante dieléctrica del cristal completo.

El fósforo es un **donador**: con 30 meV entrega su electrón a la banda de
conducción. Un átomo de boro, con tres electrones de valencia, es un
**aceptor**. Toma un electrón de la banda de valencia y deja un hueco. Un
cristal con más donadores es de tipo $n$, y uno con más aceptores es de tipo
$p$.

{{< svg src="niveles.typ" alt="Niveles de siete impurezas dentro del gap del silicio. Bajo la banda de conducción están el fósforo, a 45 meV, el arsénico, a 54, y el antimonio, a 43. Sobre la banda de valencia están el boro, a 45 meV, el aluminio, a 67, el galio, a 74, y el indio, a 153." caption="Energías medidas de donadores (arriba) y aceptores (abajo) en el silicio. Las distancias a las bandas están a escala, pero el gap no. Las rectas a trazos son el modelo de hidrógeno." >}}

El modelo acierta en el orden de magnitud. No distingue una impureza de otra,
porque la atracción cerca del núcleo depende del elemento. El indio es el caso
extremo.

### De la congelación al régimen intrínseco

¿Cuántos donadores están ionizados? El cristal es neutro, y con $N_D$ donadores
y ningún aceptor se cumple

$$
n = p + \frac{N_D}{1 + 2\,(n/N_c)\,e^{E_d/k_BT}}, \qquad p = \frac{n_i^2}{n}. \tag{6}
$$

El 2 aparece porque el electrón ligado puede tener cualquiera de los dos
espines, pero el donador no acepta dos electrones.

{{< svg src="portadores.typ" alt="Densidad de electrones en el silicio, en escala logarítmica, contra mil sobre la temperatura, para dos dopajes. A la izquierda, con temperatura alta, las dos curvas suben juntas sobre la curva intrínseca. Luego cada una tiene una meseta igual a su densidad de donadores, y baja a la derecha, con temperatura baja." caption="Solución de (6) para el silicio con fósforo y dos densidades de donadores, en cm⁻³. La curva a trazos es la densidad intrínseca." >}}

Hay tres regímenes:

- **Congelación.** A temperatura baja, los electrones siguen en sus donadores.
  La densidad crece como $n \simeq \sqrt{N_cN_D/2}\;e^{-E_d/2k_BT}$.
- **Saturación.** Todos los donadores están ionizados y $n = N_D$, sin depender
  de la temperatura. Aquí trabajan los dispositivos.
- **Intrínseco.** A temperatura alta, $n_i$ supera a $N_D$ y el dopaje deja de
  importar. Un circuito de silicio falla si se calienta tanto.

En saturación, los huecos son $p = n_i^2/N_D$. Con $N_D = 10^{16}\
\text{cm}^{-3}$ quedan solo $10^4$ por cm³. Los electrones son los portadores
**mayoritarios** y los huecos, los **minoritarios**.

## La movilidad

Cada tipo de portador aporta a la conductividad según su movilidad $\mu =
e\tau/m^\ast$:

$$
\sigma = e\,(n\mu_e + p\mu_h). \tag{7}
$$

En un metal, solo los electrones con la energía de Fermi conducen. Aquí los
portadores siguen la distribución de Boltzmann y su velocidad típica es $v
\propto T^{1/2}$. Eso cambia la dependencia de $\tau$ con la temperatura:

- **Fonones.** La sección eficaz crece como $T$, igual que el número de fonones.
  Entonces $1/\tau \propto vT$ y $\mu \propto T^{-3/2}$.
- **Impurezas ionizadas.** Un portador lento se desvía más. Con la fórmula de
  Rutherford, la sección eficaz es proporcional a $v^{-4}$, así que $1/\tau
  \propto v^{-3}$ y $\mu \propto T^{3/2}$.

Los dos procesos se suman en $1/\mu$. La movilidad tiene un máximo: las
impurezas mandan a baja temperatura, y los fonones, a temperatura alta. En el
silicio puro a 300 K, $\mu_e \simeq 1500\ \text{cm}^2/\text{Vs}$.

La ley de Ohm también tiene un límite. Hasta unos $2\times 10^3$ V/cm, la
velocidad es proporcional al campo. En campos mayores, los electrones ganan
energía suficiente para emitir fonones ópticos, de unos 60 meV en el silicio. La
velocidad deja de crecer y se satura cerca de $10^7$ cm/s. En el GaAs ocurre
algo más: los electrones rápidos pasan a otros mínimos de la banda, donde pesan
más. La velocidad baja al aumentar el campo, y la conductividad diferencial es
negativa.

## La unión p-n

Un mismo cristal tiene aceptores a la izquierda y donadores a la derecha. Los
electrones se difunden hacia el lado $p$ y los huecos, hacia el lado $n$, y se
recombinan. Cerca de la frontera quedan los iones fijos, sin portadores que los
compensen. Esa **zona de carga espacial** crea un campo que frena la difusión.

En equilibrio, el nivel de Fermi es igual en todo el cristal, y las bandas se
doblan. La diferencia de potencial entre los dos lados sale de (1), con $n =
N_D$ a la derecha y $p = N_A$ a la izquierda:

$$
eV_D = E_g - k_BT\ln\frac{N_cN_v}{N_AN_D} = k_BT\ln\frac{N_AN_D}{n_i^2}. \tag{8}
$$

{{< svg src="union.typ" alt="Arriba, las bandas de una unión p-n bajan del lado p al lado n una energía e por V sub D, mientras el nivel de Fermi es horizontal. Abajo, la densidad de carga: negativa y alta en una franja angosta del lado p, positiva y baja en una franja ancha del lado n." caption="Unión de silicio a 300 K, calculada con $N_A = 3\times 10^{16}$ y $N_D = 10^{16}\ \text{cm}^{-3}$. Arriba, las bandas; abajo, la carga espacial. $V_D = 0.74$ V y la zona mide 0.36 µm." >}}

### El ancho de la zona

Supón que no hay ningún portador entre $-x_p$ y $x_n$, y que fuera la carga es
cero. La ecuación de Poisson da un campo que crece en línea recta desde los
extremos y es máximo en la frontera. Debe ser continuo ahí, así que $N_Ax_p =
N_Dx_n$: las dos cargas son iguales. El potencial son dos parábolas, y al
sumarlas

$$
W = x_n + x_p = \sqrt{\frac{2\varepsilon\varepsilon_0\,(V_D - U)}{e}\left(\frac{1}{N_A} + \frac{1}{N_D}\right)}, \tag{9}
$$

donde $U$ es el voltaje externo, positivo si se aplica al lado $p$. La zona se
extiende más en el lado menos dopado. Un voltaje inverso la ensancha. La unión
es un condensador de placas a distancia $W$, y su capacidad se ajusta con el
voltaje.

### El diodo

En equilibrio, la difusión y el campo producen corrientes opuestas que se
cancelan en cada punto. Para los electrones,

$$
e\,n\,\mu_e\mathcal{E} + e\,D_e\frac{dn}{dx} = 0.
$$

El potencial $V$ cumple $\mathcal{E} = -dV/dx$ y $n \propto e^{eV/k_BT}$. De ahí
sale la **relación de Einstein** entre difusión y movilidad:

$$
D_e = \frac{k_BT}{e}\,\mu_e. \tag{10}
$$

Un voltaje directo $U$ baja la barrera. En el borde de la zona, los minoritarios
aumentan en un factor $e^{eU/k_BT}$. Se difunden y se recombinan a una distancia
típica $L$, la **longitud de difusión**. En el lado $n$,

$$
p(x) - p_n = p_n\left(e^{eU/k_BT} - 1\right)e^{-(x - x_n)/L_h}, \qquad p_n = \frac{n_i^2}{N_D}.
$$

La corriente de huecos en $x_n$ es $-eD_h\,dp/dx$. Con la parte de los
electrones resulta la **ecuación del diodo**, que publicó Shockley:

$$
J = J_0\left(e^{eU/k_BT} - 1\right), \qquad J_0 = e\,n_i^2\left(\frac{D_h}{L_hN_D} + \frac{D_e}{L_eN_A}\right). \tag{11}
$$

En directo, la corriente se multiplica por 10 cada 60 mV a 300 K. En inverso
solo pasa $J_0$, muy pequeña. El diodo conduce en un solo sentido.

## Luz y electricidad

### La celda solar

Un fotón con $h\nu > E_g$ crea un electrón y un hueco. Si ocurre en la zona de
carga espacial, o a menos de una longitud de difusión, el campo los separa: el
electrón va al lado $n$ y el hueco, al $p$. Es una corriente inversa $J_L$ que
se suma a la del diodo:

$$
J = J_0\left(e^{eU/k_BT} - 1\right) - J_L. \tag{12}
$$

{{< svg src="celda.typ" alt="Densidad de corriente de un diodo contra el voltaje. Sin luz, la curva pasa por el origen y sube de golpe cerca de 0.6 voltios. Con luz, la misma curva está 40 miliamperios por centímetro cuadrado más abajo. Un rectángulo entre los ejes y la curva marca la potencia máxima." caption="Ecuación (12) a 300 K, con $J_0 = 10^{-12}$ A/cm² y $J_L = 40$ mA/cm². El área del rectángulo es la potencia máxima." >}}

En el cuarto cuadrante, el voltaje es positivo y la corriente, negativa: la
celda entrega potencia. Sin carga conectada, el voltaje es

$$
U_{oc} = \frac{k_BT}{e}\ln\left(\frac{J_L}{J_0} + 1\right) = 0.63\ \text{V}.
$$

La potencia máxima de la figura es de 21 mW/cm². El Sol entrega unos 100, así
que la eficiencia es de 21 %.

Hay dos pérdidas inevitables. Los fotones con menos energía que el gap no se
absorben, y los que tienen más pierden el exceso como calor. Con una sola unión,
el límite teórico es de alrededor de 34 %. Las celdas de dos uniones, con gaps
distintos, pueden superarlo.

### El LED y el láser

En directo ocurre lo contrario: electrones y huecos se encuentran en la unión y
se recombinan. En un semiconductor de gap directo, como el GaAs, la energía sale
como un fotón de energía cercana a $E_g$. Es un **LED**. En el silicio, el gap
es indirecto. La recombinación necesita además un fonón, y casi toda la energía
acaba en calor.

Un **láser** necesita que la emisión estimulada supere a la absorción. En
equilibrio nunca ocurre. Con una corriente grande, los electrones y los huecos
tienen cada uno su propio nivel de Fermi, y la condición es que los dos niveles
estén separados más que $h\nu$.

## El transistor

Un transistor es una resistencia que se controla con una tercera conexión. El
más usado es el de efecto de campo, o **MOSFET**.

{{< svg src="transistor.typ" alt="Corte de un transistor de efecto de campo. En un bloque de silicio p hay dos regiones n muy dopadas, la fuente y el drenador. Entre ellas, sobre la superficie, hay una capa de óxido y encima una de metal, la compuerta. Bajo el óxido se forma un canal de electrones que une las dos regiones." caption="Un transistor de efecto de campo de canal $n$. El dibujo no está a escala." >}}

Sin voltaje en la compuerta, entre la fuente y el drenador hay dos uniones
opuestas, y no pasa corriente. Un voltaje positivo en la compuerta dobla las
bandas del silicio hacia abajo. Cuando el borde de conducción se acerca lo
suficiente al nivel de Fermi, aparece en la superficie una capa de electrones
dentro del silicio $p$: una **capa de inversión**. La compuerta y el canal son
las placas de un condensador, y la densidad por área es

$$
n_{2D} = \frac{\varepsilon_{ox}\varepsilon_0}{e\,d}\,(U_G - U_T), \tag{13}
$$

donde $d$ es el espesor del óxido y $U_T$, el voltaje al que se abre el canal.
Con $d = 5$ nm de SiO₂, de constante 3.9, y 1 V sobre $U_T$, hay $4.3\times
10^{12}$ electrones por cm². La compuerta controla el canal sin que pase
corriente por el óxido.

El otro tipo es el **transistor bipolar**, con dos uniones muy cercanas, por
ejemplo $n$-$p$-$n$. La primera, en directo, inyecta electrones en la región
$p$, que es más delgada que su longitud de difusión. Casi todos llegan a la
segunda unión, que está en inverso, y su campo los recoge. Una corriente pequeña
en la región $p$ controla una mucho mayor.

### Capas de pocos nanómetros

También se pueden apilar cristales distintos con redes parecidas, como GaAs y
AlGaAs. Una capa delgada de GaAs entre dos de AlGaAs, que tiene un gap mayor, es
un pozo para los electrones y para los huecos. Los niveles del pozo dependen del
espesor, así que el fabricante decide el color de un láser. Y si los donadores
se ponen solo en el AlGaAs, los electrones caen al GaAs, lejos de las impurezas.
A temperatura baja, su movilidad es miles de veces mayor. En esa capa se
midieron los [pasos de la
conductancia]({{< relref "/apuntes/estado-sólido/9-transporte#la-conductancia-avanza-a-pasos" >}}).

## En el libro

Este capítulo sigue las secciones 12.1 a 12.8 de Ibach y Lüth. De ahí salen los
gaps, las energías de las impurezas y los datos de velocidad. Para $n_i$ usamos
valores más recientes: el libro da $1.5\times 10^{10}$ en el silicio y $5\times
10^7\ \text{cm}^{-3}$ en el GaAs. El segundo no es compatible con la ecuación
(3) y las masas del propio libro, que dan unos $2\times 10^6$.

## Preguntas

**1.** El InSb tiene $m_e^\ast = 0.015\,m$ y $\varepsilon = 16.8$. Calcula la
energía y el radio de un donador. ¿Con qué densidad la distancia media entre
donadores es de $4a_d$? ¿Se congelan los electrones a 4 K?

{{< details "Solución" >}}

Por (5), $E_d = 0.72$ meV y $a_d = 593\ \text{Å}$. La distancia $4a_d = 237$ nm
corresponde a $N_D = (4a_d)^{-3} = 7.5\times 10^{13}\ \text{cm}^{-3}$. Casi
cualquier muestra real tiene más donadores. Sus órbitas se superponen, forman
una banda y el cristal conduce aunque $T \to 0$. No hay congelación.

{{< /details >}}

**2.** ¿A qué distancia del centro del gap está el nivel de Fermi del GaAs puro
a 300 K? Usa $m_e^\ast = 0.07\,m$ y $m_h^\ast = 0.5\,m$. ¿Vale la aproximación
de Boltzmann?

{{< details "Solución" >}}

Por (4), está $\frac{3}{4}(25.9\ \text{meV})\ln(0.5/0.07) = 38$ meV sobre el
centro. Los electrones son más ligeros, su banda tiene menos estados y $E_F$ se
acerca a ella para igualar $n$ y $p$. Hasta el borde quedan $715 - 38 = 677$
meV, unas 26 veces $k_BT$. La aproximación es excelente. Con un gap de pocos
$k_BT$ no valdría.

{{< /details >}}

**3.** Un cristal de silicio tiene $5\times 10^{15}$ donadores y $2\times
10^{15}$ aceptores por cm³. Halla $n$, $p$ y $E_c - E_F$ a 300 K, y la
resistividad con $\mu_e = 1400\ \text{cm}^2/\text{Vs}$.

{{< details "Solución" >}}

Los aceptores toman electrones de los donadores: $n = N_D - N_A = 3\times
10^{15}$ y $p = 10^{20}/n = 3.3\times 10^4\ \text{cm}^{-3}$. Por (1),

$$
E_c - E_F = k_BT\ln\frac{N_c}{n} = 0.24\ \text{eV}.
$$

La conductividad es $en\mu_e = 0.67$ S/cm, y la resistividad, 1.5 Ω·cm. El
cristal se comporta casi como uno con $3\times 10^{15}$ donadores. Pero tiene
$7\times 10^{15}$ iones que desvían a los electrones.

{{< /details >}}

**4.** ¿Qué fracción de los aceptores está ionizada a 300 K en silicio con
$10^{17}\ \text{cm}^{-3}$ de boro? ¿Y con la misma cantidad de indio? Para los
aceptores, el factor de espín es 4 en lugar de 2.

{{< details "Solución" >}}

Sin contar los electrones, $p = N_A/(1 + p/K)$, con $K =
\frac{1}{4}N_v\,e^{-E_a/k_BT}$. Es una ecuación de segundo grado:

$$
p = \frac{K}{2}\left(\sqrt{1 + \frac{4N_A}{K}} - 1\right).
$$

Con el boro, $E_a = 45$ meV, $K = 8.0\times 10^{17}$ y se ioniza el 90 %. Con el
indio, $E_a = 153$ meV, $K = 1.2\times 10^{16}$ y se ioniza el 29 %. Por eso se
usa boro.

{{< /details >}}

**5.** Una unión de silicio tiene $N_A = 10^{17}$ y $N_D = 10^{16}\
\text{cm}^{-3}$. Calcula a 300 K $V_D$, el ancho de la zona y el campo máximo,
sin voltaje y con 10 V en inverso. ¿Cómo mides $V_D$ con la capacidad?

{{< details "Solución" >}}

Por (8), $V_D = 0.77$ V. Por (9), $W = 0.33$ µm sin voltaje y 1.24 µm con $U =
-10$ V. El campo tiene perfil triangular, así que su máximo es $2(V_D - U)/W$:
$4.7\times 10^4$ y $1.7\times 10^5$ V/cm.

La capacidad por área es $C = \varepsilon\varepsilon_0/W$, y $1/C^2$ es
proporcional a $V_D - U$. Se dibuja $1/C^2$ contra $U$: es una recta que corta
el eje en $U = V_D$, y su pendiente da el dopaje.

{{< /details >}}

**6.** Iluminas un semiconductor y se crean $G$ pares por unidad de volumen y de
tiempo. La recombinación es $r\,np$. Halla cómo decaen los portadores al apagar
la luz si la muestra es (a) intrínseca y muy iluminada, y (b) de tipo $n$ con
poca luz.

{{< details "Solución" >}}

(a) Con $n = p \gg n_i$, la ecuación es $\dot n = G - rn^2$. En régimen
estacionario, $n_0 = \sqrt{G/r}$. Sin luz,

$$
n(t) = \frac{n_0}{1 + rn_0t}.
$$

(b) Ahora $n \simeq N_D$ no cambia, y el exceso de huecos cumple $\dot{\delta
p} = G - rN_D\,\delta p$. En régimen estacionario, $\delta p_0 = G\tau$, con
$\tau = 1/rN_D$, y decae como $e^{-t/\tau}$. La fotocorriente es proporcional a
$\sqrt{G}$ en el primer caso y a $G$ en el segundo.

{{< /details >}}

**7.** La celda de la figura mide 100 cm². ¿Qué resistencia recibe la potencia
máxima y cuánta es? ¿Cuál es la mayor longitud de onda que aprovecha? ¿Cuánto
baja $U_{oc}$ si los defectos multiplican $J_0$ por 100?

{{< details "Solución" >}}

El máximo está en 0.551 V y 38.2 mA/cm². La corriente es de 3.82 A, la
resistencia, de 0.144 Ω, y la potencia, de 2.1 W. La longitud de onda máxima es
$hc/E_g = 1240/1.12 = 1107$ nm. El voltaje baja $(k_BT/e)\ln 100 = 0.12$ V, casi
una quinta parte.

{{< /details >}}

**8.** Una capa de GaAs de 10 nm está entre dos capas de AlGaAs. Estima la
longitud de onda de la luz que emite a 300 K, con paredes infinitas y las masas
de la pregunta 2. ¿El valor real es mayor o menor?

{{< details "Solución" >}}

Cada portador tiene la energía $\hbar^2\pi^2/2m^\ast L^2$: 54 meV el electrón y
7.5 meV el hueco. El fotón tiene $1.43 + 0.061 = 1.49$ eV, es decir, 831 nm en
lugar de los 867 nm del cristal grande.

Las paredes reales son finitas. La función de onda entra en el AlGaAs, los
niveles bajan y la longitud de onda queda entre 831 y 867 nm.

{{< /details >}}

## Para practicar

Estos problemas de otro curso tienen solución:

- [Examen final 2023-I de Física
  Estadística]({{< relref "/unmsm/pregrado/plan-2018/CFO704/examen-final-2023-I" >}}):
  un gas de electrones de dos dimensiones entre dos semiconductores.
