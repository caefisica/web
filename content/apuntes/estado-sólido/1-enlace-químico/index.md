---
title: "Enlace químico"
description:
  "Qué mantiene unidos los átomos de un cristal: el enlace covalente, el iónico,
  el metálico, el de van der Waals y el de hidrógeno, con su energía estimada."
lead:
  "Qué mantiene unidos los átomos de un cristal: el enlace covalente, el iónico,
  el metálico, el de van der Waals y el de hidrógeno, con su energía estimada."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 10
types: ["física"]
---

Los átomos de un sólido se quedan juntos aunque nada los encierre. Aquí verás
por qué y qué los une.

## Por qué se forma un sólido

Cuando el volumen y la temperatura están fijos, un sistema en equilibrio tiene
la menor **energía libre** posible,

$$
F = U - TS.
$$

Los dos términos compiten. La energía $U$ baja cuando los átomos se acercan y
forman enlaces. La entropía $S$ sube cuando se desordenan. La temperatura decide
cuánto pesa cada uno:

- **A temperatura baja** manda $U$, y los átomos forman un sólido.
- **A temperatura alta** manda $TS$, y el sólido se funde o se evapora.

{{< svg src="fusion.typ" alt="Energía libre contra temperatura para un sólido y su líquido. Las dos curvas bajan. La del sólido está por debajo hasta la temperatura de fusión, donde se cruzan, y después está por debajo la del líquido." caption="La fase estable, en línea continua, es la de menor energía libre. En $T_f$ las dos son iguales." >}}

En la fusión, las dos fases tienen la misma energía libre. A presión constante,
eso da $T_f = \Delta H/\Delta S$: funde a mayor temperatura el sólido que pierde
más energía por cada unidad de entropía que gana.

**Ejemplo.** Fundir un mol de cobre cuesta 13.3 kJ, y el cobre funde a 1358 K.
La entropía crece $\Delta S = 13\,300/1358 = 9.8$ J/mol·K, algo más que la
constante de los gases, $R = 8.3$ J/mol·K. En muchos metales simples el valor es
parecido.

### Cristales y amorfos

El estado de menor energía suele ser un **cristal**, donde un mismo patrón se
repite en todo el sólido. Es un **orden de largo alcance**. Si el líquido se
enfría muy rápido, los átomos no llegan a ordenarse y queda un sólido
**amorfo**, como el vidrio. Cada átomo conserva casi los mismos vecinos, a casi
la misma distancia, pero el patrón se pierde a los pocos átomos. Es un **orden
de corto alcance**. Un amorfo no está en equilibrio: tiene más energía libre que
el cristal, pero puede tardar siglos en cambiar.

### La energía de cohesión

La **energía de cohesión** es la que hace falta para separar el cristal en
partes aisladas y en reposo. Conviene decir siempre cuáles son esas partes:

| Cristal  | Enlace           | Energía (eV) | Se separa en            |
| -------- | ---------------- | ------------ | ----------------------- |
| Diamante | Covalente        | 7.30         | Átomos, por átomo       |
| Silicio  | Covalente        | 4.64         | Átomos, por átomo       |
| NaCl     | Iónico           | 7.95         | Iones, por par          |
| Sodio    | Metálico         | 1.11         | Átomos, por átomo       |
| Argón    | De van der Waals | 0.08         | Átomos, por átomo       |
| Hielo    | De hidrógeno     | 0.5          | Moléculas, por molécula |

Todos los enlaces tienen el mismo origen: la fuerza de Coulomb y la mecánica
cuántica de los electrones. Lo que cambia es dónde terminan los electrones.

## El enlace covalente

### La molécula más simple

El ion $\text{H}_2^+$ tiene dos protones, A y B, separados una distancia $R$, y
un electrón. Prueba una combinación de los estados $1s$ de cada átomo, $\psi =
c_A\phi_A + c_B\phi_B$, y elige los coeficientes que minimizan la energía
$\langle\psi|H|\psi\rangle/\langle\psi|\psi\rangle$. Obtienes

$$
\begin{aligned}
(H_{AA} - E)\,c_A + (H_{AB} - ES)\,c_B &= 0,\\
(H_{AB} - ES)\,c_A + (H_{BB} - E)\,c_B &= 0,
\end{aligned}
$$

donde $H_{ij} = \langle\phi_i|H|\phi_j\rangle$ y $S =
\langle\phi_A|\phi_B\rangle$ es el **traslape**. Los dos núcleos son iguales,
así que $H_{AA} = H_{BB}$. El determinante se anula en

$$
E_\pm = \frac{H_{AA} \pm H_{AB}}{1 \pm S}, \qquad \psi_\pm \propto \phi_A \pm \phi_B. \tag{1}
$$

Como $H_{AB}$ es negativo, $\psi_+$ tiene la menor energía. Es el estado
**enlazante**, y $\psi_-$ es el **antienlazante**. El primero acumula carga
entre los núcleos. El segundo se anula en el plano medio.

{{< svg src="molecula.typ" alt="Energía contra la distancia entre los dos protones. La curva del estado enlazante baja de cero, tiene un mínimo de menos 1.76 electronvoltios en 1.32 ángströms y vuelve a cero. La del antienlazante es siempre positiva y decreciente." caption="Energía de $\text{H}_2^+$ con los estados (1), incluida la repulsión de los protones. El cero es un átomo de hidrógeno y un protón lejano." >}}

El mínimo está en $R = 1.32\ \text{Å}$, con una energía de enlace de 1.76 eV.
Los valores exactos son 1.06 Å y 2.79 eV. La función de prueba es muy simple y,
por el principio variacional, da una energía demasiado alta.

La ecuación (1) contiene otro resultado. Por el denominador, $E_-$ sube más de
lo que baja $E_+$. Si los dos estados están llenos, con cuatro electrones, la
energía total aumenta. **Dos capas llenas que se traslapan se repelen**. Esta
repulsión, consecuencia del principio de Pauli, frena el acercamiento de los
átomos en todos los enlaces que siguen.

### Cuántos electrones enlazan

Cada estado admite dos electrones, de espín opuesto. El **orden de enlace** es
la mitad de la diferencia entre los electrones que están en estados enlazantes y
los que están en antienlazantes. Con uno a cuatro electrones resultan estas
moléculas:

| Molécula        | Enlazantes | Antienlazantes | Orden | Energía de enlace (eV) | Distancia (Å) |
| --------------- | ---------- | -------------- | ----- | ---------------------- | ------------- |
| $\text{H}_2^+$  | 1          | 0              | ½     | 2.79                   | 1.06          |
| $\text{H}_2$    | 2          | 0              | 1     | 4.75                   | 0.74          |
| $\text{He}_2^+$ | 2          | 1              | ½     | 2.47                   | 1.08          |
| $\text{He}_2$   | 2          | 2              | 0     | 0.001                  | 3.0           |

El segundo electrón casi duplica el enlace. El tercero ocupa el estado
antienlazante y lo debilita. Con el cuarto ya no queda enlace covalente: la
milésima de electronvoltio del $\text{He}_2$ viene de la
[fuerza de van der Waals](#el-enlace-de-van-der-waals).

### Cuatro enlaces por átomo

El carbono aislado tiene la configuración $2s^2\,2p^2$, con solo dos electrones
desapareados. En el diamante forma cuatro enlaces. Para eso, un electrón $2s$
pasa a un estado $2p$ y los cuatro orbitales se combinan en **híbridos** $sp^3$:

$$
\begin{aligned}
h_1 &= \tfrac{1}{2}(s + p_x + p_y + p_z),\\
h_2 &= \tfrac{1}{2}(s + p_x - p_y - p_z),\\
h_3 &= \tfrac{1}{2}(s - p_x + p_y - p_z),\\
h_4 &= \tfrac{1}{2}(s - p_x - p_y + p_z).
\end{aligned}
$$

Son ortogonales y apuntan a los vértices de un tetraedro. El ángulo entre dos de
ellos cumple $\cos\theta = -\frac{1}{3}$, es decir, $\theta = 109.5^\circ$. La
energía ganada con cuatro enlaces supera el costo de subir el electrón. Por eso
el diamante, el silicio y el germanio son tan poco compactos: importa la
dirección de los vecinos, no su número.

En el cristal, cada par de híbridos que se miran forma un estado enlazante y uno
antienlazante. Los ocho electrones de la celda llenan los cuatro enlazantes. Al
ensancharse en bandas, dan la banda de valencia y la de conducción del silicio.

El carbono también forma híbridos $sp^2$, a $120^\circ$ en un plano. Es el caso
del grafito: enlaces fuertes dentro de cada capa y una unión débil entre capas.

## Entre covalente e iónico

Si los átomos son distintos, $H_{AA} \ne H_{BB}$. Llama $\Delta = (H_{AA} -
H_{BB})/2$ a la mitad de la diferencia y desprecia $S$. Las energías son

$$
E_\pm = \frac{H_{AA} + H_{BB}}{2} \mp \sqrt{\Delta^2 + H_{AB}^2}. \tag{2}
$$

En el estado enlazante, las probabilidades de encontrar el electrón en B y en A
difieren en

$$
|c_B|^2 - |c_A|^2 = \frac{\Delta}{\sqrt{\Delta^2 + H_{AB}^2}}. \tag{3}
$$

Con $\Delta = 0$ el enlace es covalente puro. Con $\Delta \gg |H_{AB}|$, el
electrón pasa por completo al átomo B y el enlace es iónico. Los cristales
reales ocupan todo el intervalo.

La cantidad (3) se llama **polaridad** del enlace, $\alpha_p$. Su compañera es
la **covalencia**,

$$
\alpha_c = \frac{|H_{AB}|}{\sqrt{\Delta^2 + H_{AB}^2}}, \qquad \alpha_c^2 + \alpha_p^2 = 1.
$$

Las dos son iguales cuando $\Delta = |H_{AB}|$.

La **electronegatividad** mide cuánto atrae un átomo los electrones de un
enlace. En la escala de Pauling, el sodio tiene 0.9, el silicio 1.8, el carbono
2.5 y el cloro 3.0. La diferencia es 0 en el silicio, 0.7 en el SiC y 2.1 en el
NaCl.

## El enlace iónico

Quitar un electrón al sodio cuesta 5.14 eV, su **energía de ionización**. El
cloro devuelve 3.61 eV al recibirlo, su **afinidad electrónica**. La
transferencia cuesta 1.53 eV. La paga la atracción entre los iones, que en el
cristal vale varias veces más.

### La constante de Madelung

Sea $R$ la distancia entre vecinos más cercanos, y $p_{ij}R$ la distancia entre
los iones $i$ y $j$. La energía de Coulomb por par de iones es

$$
U_C = -\alpha\,\frac{e^2}{4\pi\varepsilon_0R}, \qquad \alpha = \sum_{j \ne i}\frac{\pm 1}{p_{ij}}, \tag{4}
$$

con signo positivo si $j$ tiene carga opuesta a la de $i$. El número $\alpha$ es
la **constante de Madelung** y solo depende de la estructura:

| Estructura | Vecinos | $\alpha$ |
| ---------- | ------- | -------- |
| CsCl       | 8       | 1.763    |
| NaCl       | 6       | 1.748    |
| ZnS        | 4       | 1.638    |

En el NaCl, la suma empieza con 6 vecinos opuestos, 12 iguales y 8 opuestos:

$$
\alpha = 6 - \frac{12}{\sqrt{2}} + \frac{8}{\sqrt{3}} - \cdots = 6 - 8.49 + 4.62 - \cdots
$$

La serie es condicionalmente convergente: el resultado depende del orden en que
la sumes. Hay que agrupar los iones en bloques casi neutros o usar el método de
Ewald, que separa la suma en una parte rápida en el espacio real y otra en el
recíproco.

### La repulsión y la compresibilidad

A distancias cortas, las capas llenas de los iones se repelen. Born representó
esa repulsión con una potencia:

$$
U(R) = -\frac{\alpha e^2}{4\pi\varepsilon_0R} + \frac{C}{R^n}. \tag{5}
$$

En la distancia de equilibrio $R_0$, $U'(R_0) = 0$. Esa condición elimina $C$:

$$
U(R_0) = -\frac{\alpha e^2}{4\pi\varepsilon_0R_0}\left(1 - \frac{1}{n}\right). \tag{6}
$$

Falta $n$. La compresibilidad lo da, porque depende de la curvatura de $U$. En
el NaCl, el volumen por par es $V = 2R^3$, y el módulo de compresión es

$$
K = V\frac{d^2U}{dV^2}\bigg|_{R_0} = \frac{U''(R_0)}{18R_0} = \frac{(n - 1)\,\alpha e^2}{4\pi\varepsilon_0\,18R_0^4}. \tag{7}
$$

**Ejemplo.** El NaCl tiene $R_0 = 2.82\ \text{Å}$ y $K = 24\ \text{GPa}$. Con
$e^2/4\pi\varepsilon_0 = 14.40\ \text{eV·Å}$, la ecuación (7) da $K = (n -
1)(3.54\ \text{GPa})$ y $n = 7.8$. Entonces

$$
U(R_0) = -(8.92\ \text{eV})\left(1 - \frac{1}{7.8}\right) = -7.78\ \text{eV}.
$$

El valor medido es $-7.95$ eV, una diferencia de 2 %. **Casi toda la energía del
cristal es electrostática clásica**, y la repulsión solo resta una octava parte.

{{< svg src="sal.typ" alt="Energía por par de iones contra la distancia entre vecinos. La atracción de Coulomb es negativa, la repulsión es positiva y crece muy rápido a distancias cortas. La suma tiene un mínimo de menos 7.8 electronvoltios en 2.82 ángströms." caption="La energía (5) del NaCl con $n = 7.8$. A trazos, sus dos términos." >}}

Usar la energía para hallar $n$ es mucho menos preciso. Entre $n = 8$ y $n =
12$, la ecuación (6) cambia solo un 5 %, así que un error pequeño en la energía
cambia mucho el exponente.

#### La repulsión de Born y Mayer

La potencia $1/R^n$ es una elección cómoda. La mecánica cuántica sugiere otra:
la densidad de un átomo cae de forma exponencial, y el traslape también. Si cada
ion tiene $z$ vecinos,

$$
U(R) = -\frac{\alpha e^2}{4\pi\varepsilon_0R} + z\lambda\,e^{-R/\rho},
$$

donde $\lambda$ mide la fuerza de la repulsión y $\rho$, su alcance. Los mismos
pasos dan

$$
U(R_0) = -\frac{\alpha e^2}{4\pi\varepsilon_0R_0}\left(1 - \frac{\rho}{R_0}\right), \qquad \frac{R_0}{\rho} = n + 1.
$$

La segunda igualdad sale de pedir la misma curvatura, es decir, el mismo $K$. En
el NaCl, $\rho = 2.82/8.8 = 0.32$ Å: la repulsión desaparece en una décima parte
de la distancia entre iones. La energía es $-7.91$ eV, más cerca del valor
medido que con la potencia.

### Qué estructura elige

A igual $R$, la estructura del CsCl tiene la mayor $\alpha$. Aun así, la mayoría
de los haluros alcalinos prefiere la del NaCl. La razón es el tamaño. Si el
catión es pequeño, los ocho aniones que lo rodean en el CsCl se tocan entre sí
antes de tocarlo a él, y $R$ ya no puede bajar. Con esferas rígidas, eso ocurre
si

$$
\frac{r_{\text{catión}}}{r_{\text{anión}}} < \sqrt{3} - 1 = 0.732.
$$

El límite inferior para seis vecinos es $\sqrt{2} - 1 = 0.414$. El cociente es
0.56 en el NaCl y 0.92 en el CsCl, y cada uno tiene la estructura esperada. La
regla es solo una guía: en el KF el cociente es cercano a 1, y su estructura es
la del NaCl.

## El enlace metálico

En un metal, los estados de valencia se extienden sobre muchos átomos. El enlace
no tiene dirección, y los iones se acomodan de forma compacta.

Puedes estimar el tamaño de un metal simple con un electrón por átomo. Asigna a
cada ion una esfera de radio $r_s$ con un electrón repartido de forma uniforme.
La esfera es neutra, así que no interactúa con las demás. En rydbergs
($13.6\ \text{eV}$) y con $r_s$ en radios de Bohr, la energía por electrón es

$$
E(r_s) = \frac{2.21}{r_s^2} - \frac{0.92}{r_s} - \frac{1.80}{r_s} + \frac{3r_c^2}{r_s^3}. \tag{8}
$$

Los términos son, en orden:

- **La energía cinética**, $\frac{3}{5}E_F$, que sale del modelo de [electrones
  libres]({{< relref "/apuntes/estado-sólido/6-electrones-libres" >}}).
- **El intercambio.** Los electrones de igual espín se evitan y se repelen
  menos.
- **La energía electrostática** de la esfera: la atracción del ion, $-3/r_s$,
  más la repulsión de la carga uniforme, $+1.2/r_s$.
- **El núcleo del ion.** Los electrones internos excluyen a los de valencia de
  una esfera de radio $r_c$, y allí se pierde la atracción.

Sin el último término, el mínimo está en $r_s = 1.6$ para todos los metales. Los
alcalinos tienen valores entre 3.2 y 5.6. Con $r_c = 1.67$, que corresponde al
sodio, el mínimo pasa a $r_s = 3.96$, y el valor medido es 3.93. **El tamaño del
ion fija el tamaño del metal.**

{{< svg src="sodio.typ" alt="Energía por electrón contra r_s. La curva sin el núcleo del ion tiene un mínimo profundo en 1.6. La curva del sodio tiene un mínimo menos profundo en 3.96, junto a una línea vertical que marca el valor medido, 3.93." caption="La energía (8) del sodio y, a trazos, sin el término del ion. La línea vertical marca el $r_s$ medido." >}}

La energía en el mínimo es $-5.6$ eV. La medida es $-(5.14 + 1.11) = -6.25$ eV:
la ionización más la cohesión. Falta sobre todo la **correlación**, que también
aleja a los electrones de espín opuesto. La cohesión, 1.11 eV, es una diferencia
pequeña entre números grandes. Por eso es tan difícil de calcular.

En los metales de transición hay además una banda $d$ llena en parte. Sus
electrones ocupan primero los estados enlazantes, y la cohesión es mucho mayor:
8.9 eV por átomo en el tungsteno.

## El enlace de van der Waals

Los átomos de argón tienen capas llenas y son neutros. Aun así se atraen, porque
sus electrones fluctúan incluso en el estado fundamental.

Representa cada átomo con un oscilador de frecuencia $\omega_0$ y
polarizabilidad $a$, definida por $p = 4\pi\varepsilon_0\,a\,E$. Los dipolos
paralelos a la línea que une los átomos se acoplan con energía
$-2p_1p_2/(4\pi\varepsilon_0R^3)$. Los modos normales son la suma y la
diferencia de los dos dipolos, con frecuencias

$$
\omega_\pm = \omega_0\sqrt{1 \mp \frac{2a}{R^3}}.
$$

La energía de punto cero cambia en

$$
\Delta U = \frac{\hbar}{2}(\omega_+ + \omega_- - 2\omega_0) \simeq -\frac{\hbar\omega_0\,a^2}{2R^6}. \tag{9}
$$

Los términos de primer orden se cancelan y queda una atracción que decae como
$R^{-6}$. Es un efecto cuántico: con $\hbar = 0$ desaparece. En tres dimensiones
solo cambia el factor numérico.

La repulsión entre capas llenas se suele representar con $R^{-12}$, por
comodidad. La suma es el **potencial de Lennard-Jones**:

$$
u(R) = 4\varepsilon\left[\left(\frac{\sigma}{R}\right)^{12} - \left(\frac{\sigma}{R}\right)^6\right]. \tag{10}
$$

En un cristal centrado en las caras, suma sobre todos los átomos. Con $R$ como
distancia entre vecinos, la energía por átomo es

$$
U(R) = 2\varepsilon\left[12.13\left(\frac{\sigma}{R}\right)^{12} - 14.45\left(\frac{\sigma}{R}\right)^6\right].
$$

Los 12 vecinos más cercanos aportan casi todo el primer término. El mínimo está
en $R_0 = 1.09\,\sigma$, con $U = -8.6\,\varepsilon$.

**Ejemplo.** Para el argón, medido como gas, $\varepsilon = 0.0104$ eV y
$\sigma = 3.40\ \text{Å}$. El cristal debería tener $R_0 = 3.71\ \text{Å}$ y una
cohesión de 0.089 eV. Los valores medidos son 3.76 Å y 0.080 eV. Buena parte de
la diferencia viene de la energía de punto cero de los átomos, que aquí se
ignoró.

## El enlace de hidrógeno

Cuando el hidrógeno se une a un átomo muy electronegativo, como el oxígeno, su
electrón se desplaza hacia él. El protón queda casi descubierto y atrae a un
segundo átomo negativo. Es tan pequeño que no hay lugar para un tercero, así que
el enlace une siempre dos átomos. Su energía es del orden de 0.1 eV.

En el hielo, cada oxígeno tiene cuatro oxígenos vecinos en un tetraedro, con un
protón en cada enlace. El protón está más cerca de uno de los dos extremos. Cada
oxígeno debe tener dos protones cerca y dos lejos, pero hay muchas maneras de
cumplirlo.

Cuenta esas maneras para $N$ moléculas. Hay $2N$ enlaces y $2^{2N}$
configuraciones. De las 16 que rodean a un oxígeno, solo 6 cumplen la regla. Si
tratas los oxígenos como independientes,

$$
W \simeq 2^{2N}\left(\frac{6}{16}\right)^N = \left(\frac{3}{2}\right)^N, \qquad S = Nk_B\ln\frac{3}{2}. \tag{11}
$$

Son 3.37 J/(mol·K). El hielo conserva esa entropía cerca del cero absoluto, y el
valor medido es 3.4 J/(mol·K).

## En el libro

Este capítulo sigue el capítulo 1 de Ibach y Lüth y la sección 2.5. La
estimación del módulo de compresión y la entropía del hielo responden a sus
problemas 1.2 y 1.6. La energía libre, el orden de enlace y la repulsión de Born
y Mayer siguen la unidad 1 de las clases de Carlos Landauro. El libro da 3.71 eV
para la afinidad del cloro, y aquí se usa el valor aceptado, 3.61 eV. La
estimación del metal y la del argón no están en el libro. Están en los capítulos
19 y 20 de Ashcroft y Mermin.

## Preguntas

**1.** Compara la energía electrostática de las estructuras del CsCl, el NaCl y
la blenda (ZnS) cuando el anión tiene radio $r_-$ y el catión, $r_+$. ¿Para qué
cocientes $r_+/r_-$ gana cada una? Las constantes de Madelung son 1.763, 1.748 y
1.638.

{{< details "Solución" >}}

La energía es proporcional a $-\alpha/R$. Mientras el catión toca a los aniones,
$R = r_+ + r_-$ es igual en las tres y gana la de mayor $\alpha$: el CsCl.

Si el catión es pequeño, los aniones se tocan entre sí y $R$ deja de disminuir.
En el CsCl eso ocurre cuando $R = \sqrt{3}\,r_-$, es decir, $r_+/r_- = 0.73$.
Por debajo, el NaCl lo iguala cuando

$$
\frac{1.748}{r_+ + r_-} = \frac{1.763}{\sqrt{3}\,r_-}, \qquad \frac{r_+}{r_-} = 0.717.
$$

En el NaCl, los aniones se tocan cuando $R = \sqrt{2}\,r_-$. La blenda lo iguala
cuando $1.638/(r_+ + r_-) = 1.748/(\sqrt{2}\,r_-)$, y resulta $r_+/r_- = 0.33$.
El CsCl gana por encima de 0.717, la blenda por debajo de 0.33 y el NaCl entre
los dos.

{{< /details >}}

**2.** El agua tiene una constante dieléctrica $\varepsilon = 80$. Repite el
cálculo de la ecuación (6) para el NaCl con la atracción dividida entre 80, la
misma repulsión y $n = 8$. Compara el resultado con la energía térmica a 300 K.

{{< details "Solución" >}}

En el equilibrio, $R_0^{n - 1} \propto C/\alpha e^2$. Con la atracción 80 veces
menor, $R_0$ crece en un factor $80^{1/7} = 1.87$ y pasa de 2.82 a 5.27 Å. La
energía por par es

$$
\frac{1.748\times 14.4\ \text{eV Å}}{80\times 5.27\ \text{Å}}\left(1 - \frac{1}{8}\right) = 0.052\ \text{eV}.
$$

En el cristal seco son 7.8 eV. La energía térmica de los dos iones es
$2\times\frac{3}{2}k_BT = 0.078\ \text{eV}$, mayor que la de enlace, y la sal se
disuelve. El cálculo es burdo, porque a distancias de un átomo el agua no es un
medio continuo.

{{< /details >}}

**3.** Llena los orbitales moleculares del O₂ con los ocho electrones $2p$. El
orden es $\sigma$, dos $\pi$, dos $\pi^\ast$, $\sigma^\ast$. ¿Cuántos enlaces
hay? ¿Por qué un imán atrae el oxígeno líquido? ¿Qué le pasa al enlace del ion
O₂⁺?

{{< details "Solución" >}}

Seis electrones llenan los orbitales enlazantes $\sigma$ y $\pi$. Los otros dos
van a los $\pi^*$. El orden de enlace es $(6 - 2)/2 = 2$.

Los dos orbitales $\pi^*$ tienen la misma energía. Por la regla de Hund, cada
electrón ocupa uno, con espines paralelos. La molécula tiene un momento
magnético y el oxígeno es paramagnético.

El O₂⁺ pierde un electrón $\pi^*$. Su orden sube a 2.5, y el enlace es más corto
y más fuerte.

{{< /details >}}

**4.** Phillips separó el gap medio de un cristal en una parte covalente $E_h$ y
una iónica $C$, con $E_g^2 = E_h^2 + C^2$. Relaciónalas con la ecuación (2) y
calcula la ionicidad $f = C^2/E_g^2$ del GaAs ($E_h = 4.32$, $C = 2.90$ eV) y
del ZnSe (4.29 y 5.60 eV).

{{< details "Solución" >}}

En la ecuación (2), la separación entre los dos niveles es $2\sqrt{\Delta^2 +
H_{AB}^2}$. Entonces $E_h = 2|H_{AB}|$ y $C = 2\Delta$. Por la ecuación (3), la
diferencia de carga entre los átomos es $C/E_g = \sqrt{f}$.

| Cristal | $E_g$ (eV) | $f$  | $\sqrt{f}$ |
| ------- | ---------- | ---- | ---------- |
| GaAs    | 5.20       | 0.31 | 0.56       |
| ZnSe    | 7.05       | 0.63 | 0.79       |

$E_h$ es casi igual porque los cuatro elementos están en la misma fila de la
tabla periódica. El ZnSe es más iónico porque sus átomos difieren más. Este gap
medio no es el mínimo, que en el GaAs vale 1.4 eV.

{{< /details >}}

**5.** En un cristal de gas noble centrado en las caras, cuenta solo los 12
vecinos cercanos del potencial (10). Halla $R_0$ y la energía por átomo, y
compara con la suma completa: $R_0 = 1.09\,\sigma$ y $-8.61\,\varepsilon$.

{{< details "Solución" >}}

Cada átomo tiene la mitad de 12 enlaces, así que $U = 6\,u(R)$. El mínimo es el
de un solo par, $R_0 = 2^{1/6}\sigma = 1.12\,\sigma$, con $U = -6\,\varepsilon$.
Ese mínimo es el único, y tiene una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/SolidState/LennardJones.lean),
revisada por computadora.

Los átomos lejanos se atraen. Aportan el 30 % de la energía y acercan los
vecinos un 3 %.

{{< /details >}}

**6.** Elimina de la ecuación (8) el término del corazón iónico, $r_c = 0$.
Halla $r_s$ en el equilibrio y la energía. ¿Qué dice el resultado sobre los
metales reales?

{{< details "Solución" >}}

Queda $E = 2.21/r_s^2 - 2.72/r_s$. El mínimo está en

$$
r_s = \frac{2\times 2.21}{2.72} = 1.6, \qquad E = -\frac{2.72^2}{4\times 2.21} = -0.84\ \text{Ry} = -11.4\ \text{eV}.
$$

Todos los metales tendrían la misma densidad, y mayor que la real: en los
alcalinos, $r_s$ va de 3 a 6. El corazón impide que los electrones se acerquen
al ion y es lo que distingue un metal de otro.

{{< /details >}}

## Para practicar

Estos problemas de prácticas del curso tienen solución:

- [Problema 6 de la práctica dirigida
  1]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-1-landauro-2022-II#problema-6" >}}):
  la superposición $S$ de dos orbitales 1s.
- [Problema 8 de la práctica dirigida
  1]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-1-landauro-2022-II#problema-8" >}}):
  las energías de los dos estados de una molécula, ecuación (1).
- [Problema 10 de la práctica dirigida
  1]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-1-landauro-2022-II#problema-10" >}}):
  una molécula con la misma covalencia que polaridad.

- [Problema 2 de la práctica dirigida
  2]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-2-landauro-2022-II#problema-2" >}}):
  los cocientes de radios para cuatro, seis y ocho vecinos.
- [Problema 3 de la práctica dirigida
  2]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-2-landauro-2022-II#problema-3" >}}):
  la constante de Madelung de una cadena.
- [Problema 4 de la práctica dirigida
  2]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-2-landauro-2022-II#problema-4" >}}):
  la convergencia de la suma en dos dimensiones.
- [Problema 5 de la práctica dirigida
  2]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-2-landauro-2022-II#problema-5" >}}):
  la energía de tres cristales iónicos, ecuación (6).
- [Problema 8 de la práctica dirigida
  2]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-2-landauro-2022-II#problema-8" >}}):
  el mínimo del potencial (10).
