---
title: "Magnetismo"
description:
  "Por qué casi todos los sólidos responden muy poco a un imán, y cómo el
  principio de Pauli alinea los espines del hierro."
lead:
  "Por qué casi todos los sólidos responden muy poco a un imán, y cómo el
  principio de Pauli alinea los espines del hierro."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 110
types: ["física"]
---

La mayoría de los sólidos apenas nota un campo magnético. El hierro, en cambio,
puede tener una magnetización enorme sin ningún campo. La diferencia no está en
la fuerza magnética entre los átomos, que es muy débil. Está en la repulsión
eléctrica entre los electrones y en el principio de Pauli.

La magnetización $M$ es el momento magnético por unidad de volumen. Si $B$ es el
campo externo, la **susceptibilidad** $\chi$ se define por

$$
\mu_0M = \chi B. \tag{1}
$$

No tiene unidades. Es negativa en un material **diamagnético** y positiva en uno
**paramagnético**. En los dos casos suele ser menor que $10^{-2}$.

## Átomos en un campo

### Diamagnetismo

En un campo magnético, el momento $\mathbf{p}$ del electrón se reemplaza por
$\mathbf{p} + e\mathbf{A}$, con $\mathbf{A} = \frac{1}{2}\mathbf{B}\times
\mathbf{r}$. La energía cinética, con $B$ a lo largo de $z$, queda

$$
\frac{(\mathbf{p} + e\mathbf{A})^2}{2m} = \frac{p^2}{2m} + \frac{\mu_B}{\hbar}\,B\,L_z + \frac{e^2B^2}{8m}\,(x^2 + y^2),
$$

donde $\mu_B = e\hbar/2m = 5.79\times 10^{-5}$ eV/T es el magnetón de Bohr. El
segundo término es la energía de un momento que ya existía. El tercero está en
todos los átomos y sube la energía con $B^2$. Con $M = -n\,\partial E/\partial
B$ y un átomo esférico, donde $\langle x^2 + y^2\rangle = \frac{2}{3}\langle
r^2\rangle$, resulta

$$
\chi_d = -\frac{\mu_0ne^2}{6m}\sum_i\langle r_i^2\rangle, \tag{2}
$$

con $n$ átomos por unidad de volumen. Mandan los electrones más alejados del
núcleo. En el argón sólido, $\chi_d = -1.1\times 10^{-5}$. Los átomos de capas
cerradas solo tienen este término.

### Paramagnetismo

Un átomo con una capa incompleta puede tener un momento propio. Si su momento
angular total es $J$, los niveles en el campo son $g_J\mu_BBm_J$, con $m_J$ de
$-J$ a $J$. El **factor de Landé** es

$$
g_J = \frac{3}{2} + \frac{S(S+1) - L(L+1)}{2J(J+1)}. \tag{3}
$$

El campo ordena los momentos y la temperatura los desordena. El caso de [espín
1/2]({{< relref "/apuntes/física-estadística/7-sistemas-cuánticos#el-paramagnetismo-de-un-espín-12" >}})
da una tangente hiperbólica. Para otros valores de $J$, la suma sobre los
niveles da la función de Brillouin.

{{< svg src="saturacion.typ" alt="Momento por ion contra campo dividido entre temperatura. Las tres curvas salen del origen y se saturan: la del cromo en 3 magnetones de Bohr, la del hierro en 5 y la del gadolinio en 7. Una recta a trazos es tangente a la del gadolinio en el origen." caption="Momento medio por ion según la función de Brillouin, con espines 3/2, 5/2 y 7/2 y $g = 2$. La recta es la ley de Curie para el gadolinio." >}}

Casi siempre $\mu_BB \ll k_BT$, y basta la recta. Es la **ley de Curie**:

$$
\chi_p = \frac{\mu_0n\,p^2\mu_B^2}{3k_BT}, \qquad p = g_J\sqrt{J(J+1)}. \tag{4}
$$

La medida de $p$ dice cuántos electrones están desapareados. Las tierras raras
siguen (3), porque su capa $4f$ está protegida dentro del ion. En los metales de
transición, el campo de los iones vecinos anula en promedio el momento orbital,
y queda solo el espín: $p \simeq 2\sqrt{S(S+1)}$.

## Los electrones de un metal

Si los electrones libres siguieran la ley de Curie, su susceptibilidad sería
grande y dependería de la temperatura. No ocurre. Casi todos están en estados
llenos y no pueden invertir su espín.

{{< svg src="pauli.typ" alt="Densidad de estados de un metal en un campo magnético, separada por espín. La mitad con el momento a favor del campo baja y la otra sube, y la diferencia es 2 mu B B. Las dos están llenas hasta el mismo nivel de Fermi, así que la primera tiene más electrones." caption="Las dos mitades de la densidad de estados en un campo. El desplazamiento está muy exagerado: con 10 T es de una diezmilésima de $E_F$." >}}

El campo baja la energía de una mitad en $\mu_BB$ y sube la otra en la misma
cantidad. El exceso es $n_\uparrow - n_\downarrow = \mu_BB\,g(E_F)$, donde $g$
cuenta los dos espines. Cada electrón aporta $\mu_B$:

$$
\chi_P = \mu_0\mu_B^2\,g(E_F). \tag{5}
$$

Es el **paramagnetismo de Pauli**, que no depende de la temperatura. En el sodio
da $8.3\times 10^{-6}$. Las órbitas de los electrones también responden, con un
término diamagnético que calculó Landau:

$$
\chi = \mu_0\mu_B^2\,g(E_F)\left[1 - \frac{1}{3}\left(\frac{m}{m^\ast}\right)^2\right]. \tag{6}
$$

Con una masa efectiva pequeña gana el segundo término, y el metal es
diamagnético.

## El intercambio

Dos momentos de un magnetón a 2.5 Å tienen una energía magnética de
$\mu_0\mu_B^2/4\pi r^3$, que equivale a 0.04 K. El hierro es ferromagnético
hasta 1043 K. El origen del orden tiene que ser otro.

Toma dos electrones en dos átomos vecinos, con orbitales $\varphi_A$ y
$\varphi_B$. Por el principio de Pauli, la función de onda total cambia de signo
al intercambiarlos. Si los espines son opuestos y forman un singlete, la parte
espacial es simétrica. Si son paralelos y forman un triplete, es antisimétrica:

$$
\Psi_\pm = \varphi_A(1)\varphi_B(2) \pm \varphi_B(1)\varphi_A(2). \tag{7}
$$

$\Psi_-$ se anula cuando los dos electrones están en el mismo punto. Las dos
funciones reparten la carga de distinta manera, y por eso tienen distinta
energía eléctrica. Esa diferencia se puede escribir como si los espines
interactuaran. Es el **modelo de Heisenberg**:

$$
H = -2J\sum_{\text{pares}}\mathbf{S}_i\cdot\mathbf{S}_j, \qquad E_{\text{singlete}} - E_{\text{triplete}} = 2J. \tag{8}
$$

Desde aquí, $J$ es la **constante de intercambio**. Si $J > 0$, los espines
prefieren ser paralelos. En la molécula de hidrógeno es negativa: el [enlace
covalente]({{< relref "/apuntes/estado-sólido/1-enlace-químico" >}}) es un
singlete. En muchos óxidos, los iones magnéticos están separados por un oxígeno.
El intercambio pasa por él y también suele ser negativo.

## El hierro, el cobalto y el níquel

En estos metales, los electrones responsables del magnetismo están en la banda
$3d$ y se mueven por el cristal. Se nota en el momento por átomo, que no es un
número entero: 2.22, 1.72 y 0.61 magnetones.

En un gas de electrones, el principio de Pauli aleja a los electrones de igual
espín. Cada uno lleva a su alrededor un hueco de intercambio de unos pocos Å. La
repulsión eléctrica es menor si hay muchos electrones del mismo espín. Stoner lo
describió con un solo parámetro $I$. Si $m = (n_\uparrow - n_\downarrow)/n$ y
hay un electrón por átomo, la energía de intercambio por átomo es $-Im^2/4$.

El costo es cinético. Para pasar electrones de un espín al otro hay que ponerlos
en estados más altos. Con $\tilde g$ la densidad de estados por átomo y por
espín, el cambio total para $m$ pequeño es

$$
\Delta E = \frac{m^2}{4\,\tilde g(E_F)}\,\bigl[1 - I\,\tilde g(E_F)\bigr]. \tag{9}
$$

Si $I\,\tilde g(E_F) > 1$, el estado sin magnetización es inestable. Es el
**criterio de Stoner**.

{{< svg src="stoner.typ" alt="Cambio de energía contra la magnetización relativa m para tres valores del producto I g. Con 0.95 el mínimo está en cero. Con 1.12 hay dos mínimos simétricos cerca de más y menos 0.94. Con 1.22 los mínimos están en los extremos, más y menos 1." caption="Energía de un gas de electrones con intercambio, para tres valores de $I\tilde g(E_F)$. Los puntos son los estados de menor energía." >}}

Conviene una banda angosta, con muchos estados en el nivel de Fermi. Estos son
los valores calculados por Janak, leídos de la gráfica del libro:

| Metal | $I$ (eV) | $\tilde g(E_F)$ (1/eV) | $I\,\tilde g(E_F)$ |
| ----- | -------- | ---------------------- | ------------------ |
| Cu    | 0.4      | 0.3                    | 0.1                |
| Pd    | 0.34     | 2.3                    | 0.8                |
| Fe    | 0.46     | 3.1                    | 1.4                |
| Ni    | 0.50     | 4.1                    | 2.0                |

El parámetro $I$ cambia poco. Lo que decide es la densidad de estados. El
cálculo da ferromagnetismo solo en el hierro, el cobalto y el níquel. El paladio
no llega, pero su respuesta a un campo aumenta:

$$
\chi = \frac{\chi_P}{1 - I\,\tilde g(E_F)}. \tag{10}
$$

## El orden y la temperatura

En la [aproximación de campo
medio]({{< relref "/apuntes/física-estadística/12-modelo-de-ising#la-aproximación-de-campo-medio" >}}),
cada espín nota solo el promedio de sus $z$ vecinos. Con (8), ese promedio actúa
como un campo

$$
B_{MF} = \frac{2zJ}{g\mu_B}\,\langle S\rangle.
$$

Si aplicas la ley de Curie a la suma $B + B_{MF}$, aparece la **ley de Curie y
Weiss**, y con ella la temperatura de Curie:

$$
\chi = \frac{C}{T - T_c}, \qquad k_BT_c = \frac{2}{3}\,zJ\,S(S+1). \tag{11}
$$

Debajo de $T_c$ hay magnetización sin campo externo. Con espín 1/2 cumple $m =
\tanh(mT_c/T)$, y el campo medio que hace falta en el níquel es $k_BT_c/\mu_B =
930$ T. Ningún campo magnético real entre átomos se le acerca.

{{< svg src="curva.typ" alt="Magnetización relativa contra temperatura relativa. Las curvas del campo medio y del níquel empiezan en 1 y caen a cero en la temperatura de Curie. A temperatura baja, la del níquel empieza a bajar antes. Cerca de la temperatura de Curie, cae de forma más brusca." caption="Campo medio con espín 1/2 y magnetización medida del níquel, representada con la fórmula de Kuz'min." >}}

El modelo acierta en la forma general y falla en los extremos:

- **Cerca de $T_c$** predice $M \propto (T_c - T)^{1/2}$. Se mide un exponente
  cercano a 1/3, porque los espines vecinos fluctúan juntos y el promedio no lo
  sabe.
- **A temperatura baja** predice una caída exponencial, $2e^{-2T_c/T}$. Se mide
  una potencia, $T^{3/2}$. El cristal tiene una forma más barata de
  desordenarse.

## Las ondas de espín

Invertir un solo espín en un ferromagneto cuesta $4zJS^2$. Es más barato
repartir ese cambio entre todos los espines. Cada uno se inclina un poco y
precesa, con un desfase constante respecto a su vecino.

{{< svg src="onda-de-espin.typ" alt="Arriba, una fila de once espines inclinados. Cada uno gira un poco más que el anterior y sus puntas forman una onda. Abajo, la energía contra el número de onda: empieza como una parábola y se aplana en el borde de la zona de Brillouin, con el valor 4J." caption="Arriba, una onda de espín con una longitud de onda de diez átomos. Abajo, su energía en una cadena de espines 1/2." >}}

Para espín 1/2 el cálculo es corto. Llama $|j\rangle$ al estado con el espín $j$
invertido. El producto $\mathbf{S}_i\cdot\mathbf{S}_j$ contiene términos que
intercambian dos espines opuestos, así que $H$ mueve la inversión a un átomo
vecino. Los estados propios son ondas, como en el [enlace
fuerte]({{< relref "/apuntes/estado-sólido/7-bandas-de-energía" >}}):

$$
|\mathbf{k}\rangle = \frac{1}{\sqrt N}\sum_j e^{i\mathbf{k}\cdot\mathbf{r}_j}\,|j\rangle, \qquad E(\mathbf{k}) = 2JS\sum_{\boldsymbol\delta}\bigl[1 - \cos(\mathbf{k}\cdot\boldsymbol\delta)\bigr], \tag{12}
$$

donde $\boldsymbol\delta$ recorre los vecinos. La fórmula vale para cualquier
$S$. En los tres cristales cúbicos de arista $a$, para $k$ pequeño,

$$
E = Dk^2, \qquad D = 2JSa^2. \tag{13}
$$

La energía tiende a cero cuando $k \to 0$. Girar todos los espines a la vez no
cuesta nada, porque (8) no prefiere ninguna dirección. El cuanto de estas ondas
es el **magnón**. La dispersión de neutrones mide $D \simeq 280$ meV·Å² en el
hierro y unos 400 en el níquel.

Los magnones son bosones, y cada uno resta $g\mu_B$ al momento total. Su número
a la temperatura $T$ es

$$
n_m = \int\frac{d^3k}{(2\pi)^3}\,\frac{1}{e^{Dk^2/k_BT} - 1} = 2.612\left(\frac{k_BT}{4\pi D}\right)^{3/2}. \tag{14}
$$

Es la **ley de Bloch**, $M(0) - M(T) \propto T^{3/2}$. El mismo exponente
aparece en la capacidad calorífica.

En un metal también se puede invertir un espín pasando un electrón de una banda
a la otra. Son las **excitaciones de Stoner**. Cuando la onda de espín alcanza
su energía, se deshace en ellas y su vida se acorta. En el níquel ocurre cerca
de 100 meV.

## Antiferromagnetismo

Con $J < 0$, cada espín prefiere ser opuesto a sus vecinos. En muchas redes, los
átomos se separan en dos subredes con magnetizaciones opuestas, y el total es
cero. El orden desaparece en la **temperatura de Néel**, $T_N$. El campo medio
da la misma expresión (11), con $|J|$.

{{< svg src="neel.typ" alt="Susceptibilidad de un antiferromagneto contra la temperatura. Baja hacia la derecha por encima de la temperatura de Néel. Por debajo se divide en dos: la perpendicular es constante y la paralela cae hasta cero. Un dibujo muestra espines vecinos opuestos." caption="Susceptibilidad de un antiferromagneto de espín 1/2 en campo medio. $\chi_\parallel$ corresponde a un campo a lo largo de los espines, y $\chi_\perp$, a uno perpendicular." >}}

Por encima de $T_N$, la susceptibilidad es

$$
\chi = \frac{C}{T + T_N}. \tag{15}
$$

El signo cambió respecto a (11), y $\chi$ es finita en $T_N$. Por debajo depende
de la dirección. Un campo perpendicular inclina un poco las dos subredes, y la
respuesta no depende de la temperatura. Un campo paralelo no puede inclinarlas:
solo cambia su tamaño, y a temperatura baja ya están saturadas.

Una difracción de rayos X normal casi no distingue los dos espines. Los
neutrones sí, porque tienen momento magnético. El orden duplica el periodo de la
red y crea picos nuevos.

## Dominios y paredes

El intercambio alinea los espines, pero no dice hacia dónde. Lo decide el
cristal. El espín está acoplado a la órbita, y la órbita, a la red. La energía
por volumen depende de la dirección de $M$. En un cristal cúbico, con cosenos
directores $\alpha_1$, $\alpha_2$ y $\alpha_3$, es

$$
u = K_1\left(\alpha_1^2\alpha_2^2 + \alpha_2^2\alpha_3^2 + \alpha_3^2\alpha_1^2\right) + K_2\,\alpha_1^2\alpha_2^2\alpha_3^2. \tag{16}
$$

Las direcciones de menor energía se llaman **ejes fáciles**. En el hierro,
$K_1 = 4.2\times 10^4\ \text{J/m}^3$ es positiva y los ejes son [100]. En el
níquel es negativa y son [111]. El cobalto hexagonal tiene un solo eje fácil, y
su energía es unas treinta veces mayor.

Un cristal magnetizado en una sola dirección crea un campo externo que cuesta
energía. Por eso se divide en
[dominios]({{< relref "/apuntes/física-estadística/12-modelo-de-ising#dominios-e-interacción-dipolar" >}}).
Entre dos dominios, los espines giran poco a poco en una **pared**. Si $\theta$
es el ángulo con el eje fácil y $x$ la dirección perpendicular a la pared, su
energía por área es

$$
\gamma = \int\left[A\left(\frac{d\theta}{dx}\right)^2 + K\operatorname{sen}^2\theta\right]dx, \qquad A \simeq \frac{2JS^2}{a}. \tag{17}
$$

El primer término es el intercambio, en una red cúbica centrada en el cuerpo, y
pide una pared ancha. El segundo es la anisotropía y pide una angosta. En el
mínimo los dos son iguales en cada punto:

$$
\frac{d\theta}{dx} = \frac{\operatorname{sen}\theta}{L}, \qquad L = \sqrt{\frac{A}{K}}, \qquad \cos\theta = -\tanh\frac{x}{L}. \tag{18}
$$

{{< svg src="pared.typ" alt="Arriba, quince flechas que giran de apuntar hacia arriba a apuntar hacia abajo. Abajo, las componentes de la magnetización: la paralela al eje fácil pasa de 1 a menos 1 y la perpendicular tiene un máximo en el centro de la pared." caption="Solución (18) para una pared de 180°. Arriba, la dirección de la magnetización; abajo, sus dos componentes." >}}

El ancho se define como $\pi L$, y la energía es $\gamma = 4\sqrt{AK}$. En el
cobalto, $A \simeq 3\times 10^{-11}$ J/m y $K = 4.1\times 10^5\ \text{J/m}^3$.
La pared mide 27 nm, unos 130 planos atómicos.

Un campo mueve las paredes, y los defectos las frenan. De ahí viene el [lazo de
histéresis]({{< relref "/apuntes/física-estadística/12-modelo-de-ising#el-lazo-de-histéresis" >}}).
Un imán permanente necesita una anisotropía alta y paredes que no se muevan. El
núcleo de un transformador necesita lo contrario.

## En el libro

Este capítulo sigue las secciones 8.1 a 8.9 de Ibach y Lüth. De ahí salen las
constantes de anisotropía y los datos del criterio de Stoner. La figura de la
función de Brillouin y la fórmula (3) no están en el libro.

Cuidado con la temperatura de Curie. El libro obtiene $k_BT_c = zJ/4$ para espín
1/2, la mitad de lo que da (11). Su hamiltoniano (8.57) cuenta cada par de
espines dos veces, y en el cálculo de campo medio lo cuenta una sola. En las
ondas de espín sí coincide con (12).

## Preguntas

**1.** La susceptibilidad molar del helio es $-2.4\times 10^{-11}\
\text{m}^3/\text{mol}$. Halla $\langle r^2\rangle$ de cada electrón y compárala
con la función $e^{-Zr/a_0}$, con $Z = 27/16$.

{{< details "Solución" >}}

Por (2), con dos electrones y $N_A$ átomos por mol,

$$
\langle r^2\rangle = \frac{3m\,|\chi|}{\mu_0N_Ae^2} = 3.4\times 10^{-21}\ \text{m}^2 = 1.2\,a_0^2.
$$

La función da $\langle r^2\rangle = 3a_0^2/Z^2 = 1.05\,a_0^2$. Es un 12 % menor.
Ese valor de $Z$ optimiza la energía, que depende sobre todo de la zona cercana
al núcleo. El diamagnetismo mide la parte externa, donde la función es menos
precisa.

{{< /details >}}

**2.** Con las reglas de Hund, el Cr³⁺ ($3d^3$) tiene $S = 3/2$, $L = 3$ y $J =
3/2$. El Dy³⁺ ($4f^9$) tiene $S = 5/2$, $L = 5$ y $J = 15/2$. Se miden $p = 3.8$
y $p = 10.6$. ¿Qué concluyes?

{{< details "Solución" >}}

Por (3), $g_J = 2/5$ en el cromo y $4/3$ en el disprosio. Entonces $p =
g_J\sqrt{J(J+1)}$ da 0.77 y 10.6. El disprosio coincide y el cromo no. Con solo
el espín, el cromo da $2\sqrt{S(S+1)} = 3.87$, muy cerca de lo medido.

La capa $3d$ del cromo está expuesta al campo eléctrico de los vecinos. Ese
campo rompe la simetría esférica y el momento orbital medio es cero. La capa
$4f$ del disprosio está protegida por otras más externas.

{{< /details >}}

**3.** ¿Qué fracción $m$ de los electrones del sodio, con $E_F = 3.24$ eV,
polariza un campo de 1 T? ¿Cuánto daría a 300 K un gas clásico de espines?

{{< details "Solución" >}}

Con $g(E_F) = 3n/2E_F$,

$$
m = \frac{\mu_BB\,g(E_F)}{n} = \frac{3\mu_BB}{2E_F} = 2.7\times 10^{-5}.
$$

El gas clásico da $\mu_BB/k_BT = 2.2\times 10^{-3}$, 84 veces más. El cociente
de los dos es $3k_BT/2E_F$: solo responden los electrones que están a unos
$k_BT$ del nivel de Fermi.

{{< /details >}}

**4.** En el paladio, el intercambio multiplica la susceptibilidad por 4.5.
¿Cuánto debe crecer la densidad de estados para que sea ferromagnético? ¿Qué
harías con la red para conseguirlo?

{{< details "Solución" >}}

Por (10), $I\tilde g = 1 - 1/4.5 = 0.78$. Hay que llegar a 1, así que la
densidad de estados debe crecer un 29 %. Si estiras la red, los orbitales se
superponen menos, la banda se angosta y sus estados se concentran. Los cálculos
de bandas predicen un paladio ferromagnético si la red se expande un poco.
También ayudan unos pocos átomos de hierro disueltos: polarizan a sus vecinos de
paladio.

{{< /details >}}

**5.** El hierro tiene $D = 280$ meV·Å², $a = 2.87$ Å, ocho vecinos y $S \simeq
1.11$. Halla $J$ y la temperatura de Curie en campo medio. ¿Por qué no coincide
con 1043 K?

{{< details "Solución" >}}

Por (13), $JS = D/2a^2 = 17$ meV y $J = 15$ meV. Con (11) resulta $T_c = 2200$
K, el doble de lo medido.

El campo medio siempre exagera $T_c$, porque ignora las fluctuaciones. Además,
el hierro no es un conjunto de espines fijos con un solo $J$. Hay intercambio
con vecinos lejanos, que pesa más en $D$, y los electrones son móviles.

{{< /details >}}

**6.** ¿Cuánto baja la magnetización del hierro entre 0 y 300 K por los
magnones? Repite el cálculo en dos dimensiones.

{{< details "Solución" >}}

Por (14), con $k_BT = 25.9$ meV, $n_m = 1.6\times 10^{27}\ \text{m}^{-3}$. Cada
magnón resta $2\mu_B$, y el cristal tiene $8.5\times 10^{28}$ átomos por m³ con
$2.22\,\mu_B$. La caída es de 1.7 %, cercana a la medida.

En dos dimensiones, para $k$ pequeño,

$$
n_m \simeq \int\frac{k\,dk}{2\pi}\,\frac{k_BT}{Dk^2},
$$

que diverge en $k = 0$. Cualquier temperatura destruye el orden. Una capa de un
átomo solo puede ser ferromagnética si una anisotropía impide que las ondas de
$k$ pequeño tengan energía casi nula.

{{< /details >}}

**7.** El MnF₂ tiene $T_N = 67$ K, espín 5/2 y ocho vecinos de la otra subred.
Estima $J$. ¿Con qué campo se alinearían todos los espines a 0 K?

{{< details "Solución" >}}

De (11), $|J|/k_B = 3T_N/[2zS(S+1)] = 1.4$ K, es decir, 0.12 meV.

Un campo perpendicular inclina cada subred un ángulo $\varphi$ hacia él. La
energía por par de espines vecinos opuestos es $2|J|S^2\cos(\pi - 2\varphi)$, y
hay $z/2$ pares por espín. Por espín,

$$
E = -z|J|S^2\cos 2\varphi - g\mu_BBS\operatorname{sen}\varphi.
$$

El mínimo cumple $\operatorname{sen}\varphi = g\mu_BB/4z|J|S$. Es proporcional a
$B$, por eso $\chi_\perp$ es constante. La alineación completa pide $B =
4z|J|S/g\mu_B \simeq 86$ T.

{{< /details >}}

**8.** Una esfera de cobalto de radio $r$ puede tener un solo dominio o dos
mitades opuestas. La energía de su propio campo es $\mu_0M^2V/6$ con un dominio
y cerca de la mitad con dos. ¿Debajo de qué radio conviene un solo dominio? Usa
$M = 1.45\times 10^6$ A/m.

{{< details "Solución" >}}

La pared cuesta $\gamma = 4\sqrt{AK} = 14\ \text{mJ/m}^2$ por un área $\pi r^2$.
Los dos dominios ahorran $\mu_0M^2V/12$. Se igualan en

$$
\frac{\mu_0M^2}{12}\,\frac{4\pi r^3}{3} = \gamma\pi r^2 \quad\Rightarrow\quad r = \frac{9\gamma}{\mu_0M^2} = 48\ \text{nm}.
$$

Una partícula menor no tiene paredes que mover. Para invertirla hay que girar
todos sus espines a la vez contra la anisotropía. Por eso los imanes duros se
hacen con granos muy pequeños.

{{< /details >}}
