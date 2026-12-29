---
title: "Electrones libres"
description:
  "El modelo de Drude explica la ley de Ohm y el efecto Hall con un gas de
  electrones. Falla en el calor específico, y Sommerfeld lo corrige con la
  mecánica cuántica."
lead:
  "El modelo de Drude explica la ley de Ohm y el efecto Hall con un gas de
  electrones. Falla en el calor específico, y Sommerfeld lo corrige con la
  mecánica cuántica."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 60
types: ["física"]
---

Los capítulos anteriores tratan de dónde están los átomos. Desde aquí importa
qué hacen sus electrones. El modelo más simple olvida que los iones están
ordenados, y aun así explica buena parte de lo que hace un metal.

## El gas de Drude

En un metal, cada átomo suelta uno o más de sus electrones externos. Quedan
iones casi quietos y electrones que recorren todo el material. En 1900, Paul
Drude trató esos electrones como un gas clásico. Su modelo tiene tres reglas:

1. **Entre choques, un electrón es libre.** Solo siente los campos externos. Se
   ignora la fuerza de los iones y la de los demás electrones.
2. **Los choques ocurren al azar.** En un intervalo $dt$, un electrón choca con
   probabilidad $dt/\tau$. El tiempo $\tau$ se llama **tiempo de relajación** y
   es el tiempo medio entre choques.
3. **Un choque borra la memoria.** El electrón sale en una dirección al azar,
   con la rapidez que corresponde a la temperatura del lugar.

### Cuántos electrones hay

Si cada átomo aporta $Z$ electrones, la densidad de electrones es

$$
n = \frac{Z \rho_m N_A}{M},
$$

donde $\rho_m$ es la densidad de masa y $M$ la masa molar. El cobre aporta un
electrón por átomo, y resulta $n = 8.47\times 10^{28}\ \text{m}^{-3}$. Es unas
tres mil veces la densidad de moléculas de un gas en condiciones normales, y aun
así Drude lo trató como un gas diluido.

### La ecuación de movimiento

Sea $\mathbf{p}(t)$ el momento medio por electrón y $\mathbf{F}$ la fuerza
externa. En un intervalo $dt$, una fracción $1 - dt/\tau$ de los electrones no
choca y gana un momento $\mathbf{F}\,dt$. Los que chocan salen en direcciones al
azar, así que su momento medio es cero, salvo por un término de orden $dt^2$.
Entonces

$$
\mathbf{p}(t + dt) = \left(1 - \frac{dt}{\tau}\right)\left[\mathbf{p}(t) + \mathbf{F}\,dt\right].
$$

Si conservas solo los términos de primer orden en $dt$, obtienes

$$
\frac{d\mathbf{p}}{dt} = \mathbf{F} - \frac{\mathbf{p}}{\tau}. \tag{1}
$$

Los choques actúan como una fricción. Sin fuerza externa, el momento medio decae
como $e^{-t/\tau}$.

## La ley de Ohm

Aplica un campo eléctrico $\mathbf{E}$ constante. La fuerza sobre cada electrón
es $-e\mathbf{E}$, con $e > 0$. En el estado estacionario $d\mathbf{p}/dt = 0$,
y la ecuación (1) da la **velocidad de deriva**:

$$
\mathbf{v}_d = -\frac{e\tau}{m}\,\mathbf{E}. \tag{2}
$$

La densidad de corriente es $\mathbf{J} = -ne\,\mathbf{v}_d$. Al reemplazar,

$$
\mathbf{J} = \sigma\,\mathbf{E}, \qquad \sigma = \frac{ne^2\tau}{m}. \tag{3}
$$

Es la ley de Ohm. La conductividad $\sigma$ depende del material por medio de
$n$ y de $\tau$.

{{< svg src="deriva.typ" alt="Dos trayectorias en zigzag que empiezan en el mismo punto y chocan las mismas veces. Con el campo eléctrico hacia la izquierda, una de ellas se aparta poco a poco hacia la derecha." caption="Un electrón choca y cambia de dirección. El campo añade una deriva pequeña en sentido contrario a $\mathbf{E}$." >}}

### Los números del cobre

El modelo no predice $\tau$, pero puedes calcularlo a partir de la resistividad
medida. Para el cobre a temperatura ambiente, $\rho = 1/\sigma = 1.725\times
10^{-8}\ \Omega\,\text{m}$, y

$$
\tau = \frac{m}{ne^2\rho} = 2.4\times 10^{-14}\ \text{s}.
$$

Compara dos velocidades:

- **La térmica.** En un gas clásico, $\frac{1}{2}mv^2 = \frac{3}{2}k_BT$. A 300
  K da $v = 1.2\times 10^5\ \text{m/s}$.
- **La de deriva.** Un cable de 1 mm² que lleva 10 A tiene $J =
  10^7\ \text{A/m}^2$, y $v_d = J/(ne) = 0.74\ \text{mm/s}$.

La deriva es cien millones de veces más lenta que el movimiento térmico. La luz
se enciende al instante porque el campo se establece en todo el cable casi a la
velocidad de la luz, y todos los electrones empiezan a moverse a la vez.

La distancia media entre choques es el **recorrido libre medio**, $\ell =
v\tau$. Con la velocidad térmica resulta $\ell = 2.8\ \text{nm}$, unos diez
átomos. A Drude le pareció razonable, porque pensaba que los electrones chocaban
con los iones. Más adelante verás que ese número está mal.

## El efecto Hall

La conductividad solo te da el producto $n\tau$. Para medir $n$ por separado
necesitas un campo magnético.

Una corriente $J_x$ recorre una placa y un campo $\mathbf{B}$ apunta en la
dirección $z$. La fuerza magnética empuja los electrones hacia un borde. Allí se
acumulan, y en el borde opuesto queda carga positiva. Esa separación crea un
campo transversal $E_y$, el **campo de Hall**, que crece hasta compensar la
fuerza magnética.

{{< svg src="hall.typ" alt="Una placa vista desde arriba, con el campo magnético hacia el lector. La corriente va hacia la derecha y los electrones hacia la izquierda. Se acumulan en el borde inferior, y el borde superior queda positivo. El campo de Hall apunta hacia abajo, del borde positivo al negativo." caption="La placa vista desde arriba. Los electrones se acumulan en un borde hasta que el campo de Hall compensa la fuerza magnética." >}}

La fuerza es ahora $\mathbf{F} = -e(\mathbf{E} + \mathbf{v}\times\mathbf{B})$.
En el estado estacionario, la ecuación (1) da

$$
\begin{aligned}
0 &= -e\left(E_x + v_y B\right) - \frac{m v_x}{\tau}, \\
0 &= -e\left(E_y - v_x B\right) - \frac{m v_y}{\tau}.
\end{aligned}
$$

La corriente no puede salir por los bordes, así que $v_y = 0$. De la segunda
ecuación, $E_y = v_x B$. Como $v_x = -J_x/(ne)$,

$$
E_y = -\frac{J_x B}{ne}.
$$

El **coeficiente de Hall** es el cociente

$$
R_H = \frac{E_y}{J_x B} = -\frac{1}{ne}. \tag{4}
$$

El tiempo $\tau$ desapareció. Con medir un voltaje, una corriente y un campo
sabes cuántos portadores hay y qué signo tiene su carga. La primera ecuación
queda igual que sin campo magnético: en este modelo, $\mathbf{B}$ no cambia la
resistencia de la placa.

**Ejemplo.** Una lámina de cobre de espesor $d = 0.1\ \text{mm}$ lleva 1 A en un
campo de 1 T. El voltaje entre sus bordes es

$$
V_H = \frac{IB}{ned} = \frac{(1\ \text{A})(1\ \text{T})}{(1.36\times 10^{10}\ \text{C/m}^3)(10^{-4}\ \text{m})} = 0.74\ \mu\text{V}.
$$

Es muy pequeño. En un semiconductor $n$ es mucho menor y $V_H$ mucho mayor. Por
eso los sensores Hall se fabrican con semiconductores.

### Lo que dice el experimento

Si el modelo es correcto, $-1/(neR_H)$ vale 1. Estos son los valores medidos en
campos intensos y a temperaturas bajas (Ashcroft y Mermin, tabla 1.4):

| Metal    | Electrones por átomo | $-1/(neR_H)$ |
| -------- | -------------------- | ------------ |
| Litio    | 1                    | 0.8          |
| Sodio    | 1                    | 1.2          |
| Potasio  | 1                    | 1.1          |
| Cobre    | 1                    | 1.5          |
| Plata    | 1                    | 1.3          |
| Berilio  | 2                    | −0.2         |
| Magnesio | 2                    | −0.4         |
| Aluminio | 3                    | −0.3         |

El modelo funciona bien en los alcalinos y regular en los metales nobles. En el
berilio, el magnesio y el aluminio falla hasta el signo, como si la corriente la
llevaran cargas positivas.

## El calor

Un metal conduce bien el calor y la electricidad. En 1853, Wiedemann y Franz
encontraron que el cociente de las dos conductividades, $\kappa/\sigma$, es casi
el mismo en muchos metales a una misma temperatura. Después, Lorenz vio que es
proporcional a $T$. El modelo de Drude lo explica: los mismos electrones llevan
la carga y la energía.

En un gas, la conductividad térmica es $\kappa = \frac{1}{3}v^2\tau c_v$, donde
$c_v$ es el calor específico por volumen. En un gas clásico, $c_v =
\frac{3}{2}nk_B$ y $\frac{1}{2}mv^2 = \frac{3}{2}k_BT$. Al dividir entre la
ecuación (3),

$$
\frac{\kappa}{\sigma T} = \frac{3}{2}\left(\frac{k_B}{e}\right)^2 = 1.11\times 10^{-8}\ \text{W}\,\Omega/\text{K}^2. \tag{5}
$$

Este cociente se llama **número de Lorenz**. En el cobre a 0 °C se mide
$2.23\times 10^{-8}$, justo el doble. Para un modelo tan simple parece un éxito.

Pero hay un problema. Si los electrones fueran un gas clásico, sumarían
$\frac{3}{2}R = 12.5\ \text{J mol}^{-1}\,\text{K}^{-1}$ al calor específico del
cobre. A temperatura ambiente, su aporte real es de unos $0.21\ \text{J
mol}^{-1}\,\text{K}^{-1}$, **sesenta veces menor**. Entonces, ¿por qué sale casi
bien la ecuación (5)?

## La corrección de Sommerfeld

En 1927, Arnold Sommerfeld conservó las reglas de Drude y cambió una sola cosa:
los electrones son fermiones. Por el principio de exclusión de Pauli, en cada
estado de momento $\hbar\mathbf{k}$ caben dos, uno por cada espín.

### Contar los estados

Pon los electrones en un cubo de lado $L$. Sus estados son ondas planas,
$\psi_{\mathbf{k}} \propto e^{i\mathbf{k}\cdot\mathbf{r}}$, con energía
$\hbar^2k^2/2m$. Para no tratar con las paredes, pide que la onda se repita al
salir por una cara y entrar por la opuesta: $\psi(x + L, y, z) = \psi(x, y, z)$,
y lo mismo en $y$ y en $z$. Son las **condiciones de Born y von Karman**. Exigen
$e^{ik_xL} = 1$, así que

$$
k_x = \frac{2\pi}{L}\,n_x, \qquad n_x = 0, \pm 1, \pm 2, \dots
$$

Los $\mathbf{k}$ permitidos forman una red cúbica, y cada uno ocupa un volumen
$(2\pi/L)^3$.

### La esfera de Fermi

A temperatura cero, los $N$ electrones llenan los estados de menor energía, que
están dentro de una esfera de radio $k_F$. Con dos por cada $\mathbf{k}$,

$$
N = 2\,\frac{\frac{4}{3}\pi k_F^3}{(2\pi/L)^3} = \frac{k_F^3L^3}{3\pi^2}
\quad\Rightarrow\quad
k_F = \left(3\pi^2 n\right)^{1/3},
$$

con $n = N/L^3$. Solo importa la densidad, no el tamaño del metal. De $k_F$
salen la **energía de Fermi** y la velocidad de los electrones de la superficie:

$$
E_F = \frac{\hbar^2k_F^2}{2m}, \qquad v_F = \frac{\hbar k_F}{m}.
$$

En el cobre, $E_F = 7.0\ \text{eV}$ y $v_F = 1.57\times 10^6\ \text{m/s}$, aun a
temperatura cero. La energía media de los electrones es $\frac{3}{5}E_F$.

Estos son los valores de otros metales (Ibach y Lüth, tabla 6.1). La temperatura
de Fermi es $T_F = E_F/k_B$:

| Metal    | $E_F$ (eV) | $T_F$ ($10^4$ K) | $v_F$ ($10^6$ m/s) |
| -------- | ---------- | ---------------- | ------------------ |
| Sodio    | 3.14       | 3.64             | 1.05               |
| Litio    | 4.70       | 5.45             | 1.29               |
| Plata    | 5.50       | 6.38             | 1.39               |
| Cobre    | 7.03       | 8.16             | 1.57               |
| Aluminio | 11.65      | 13.52            | 2.03               |

### El calor específico

A una temperatura $T$, la probabilidad de que un estado de energía $E$ esté
ocupado es la distribución de Fermi,

$$
f(E) = \frac{1}{e^{(E - \mu)/k_BT} + 1},
$$

donde $\mu$ es el potencial químico, casi igual a $E_F$ si $T \ll T_F$. El otro
dato es la **densidad de estados** $g(E)$: cuántos hay por volumen y por
intervalo de energía, con los dos espines. Si los estados se llenan hasta una
energía $E$, la densidad de electrones es $n(E) = k^3/3\pi^2$, con $k =
\sqrt{2mE}/\hbar$. Al derivar,

$$
g(E) = \frac{dn}{dE} = \frac{1}{2\pi^2}\left(\frac{2m}{\hbar^2}\right)^{3/2}\sqrt{E}, \qquad g(E_F) = \frac{3n}{2E_F}. \tag{6}
$$

Con $g$ y $f$ calculas cualquier suma sobre los electrones. Su número fija
$\mu$, y su energía por volumen es $u$:

$$
n = \int_0^\infty g(E)\,f(E)\,dE, \qquad u = \int_0^\infty E\,g(E)\,f(E)\,dE.
$$

Para absorber energía, un electrón necesita un estado vacío cercano. Solo lo
tienen los que están a unos $k_BT$ de la superficie de la esfera, unos
$g(E_F)\,k_BT$ por volumen, y cada uno gana cerca de $k_BT$. La energía crece
como $g(E_F)(k_BT)^2$. El desarrollo de Sommerfeld, en el capítulo [Gases de
Fermi]({{< relref "/apuntes/física-estadística/14-gases-de-fermi" >}}), da el
coeficiente exacto de $c_v = du/dT$:

$$
c_v = \frac{\pi^2}{3}\,k_B^2\,T\,g(E_F) = \frac{\pi^2}{2}\,\frac{T}{T_F}\,nk_B. \tag{7}
$$

El calor específico es lineal en $T$ y se escribe $C = \gamma T$ por mol.
Compara el $\gamma$ medido con el de los electrones libres (Ibach y Lüth, tabla
6.2):

| Metal    | $\gamma$ medido ($10^{-3}\ \text{J mol}^{-1}\,\text{K}^{-2}$) | Medido / libre |
| -------- | ------------------------------------------------------------- | -------------- |
| Plata    | 0.66                                                          | 1.02           |
| Potasio  | 2.0                                                           | 1.1            |
| Cobre    | 0.69                                                          | 1.37           |
| Sodio    | 1.7                                                           | 1.5            |
| Aluminio | 1.35                                                          | 1.6            |
| Hierro   | 4.98                                                          | 10.0           |
| Níquel   | 7.02                                                          | 15.3           |

En los metales simples, el orden de magnitud es correcto. En el hierro y el
níquel falla, y la razón está en sus electrones $d$. La verás con las [bandas de
energía]({{< relref "/apuntes/estado-sólido/7-bandas-de-energía" >}}).

### El transporte

**La ley de Ohm no cambia.** El campo empuja todos los electrones por igual y la
esfera completa se desplaza $\delta\mathbf{k} = -e\tau\mathbf{E}/\hbar$. La
velocidad media sigue siendo la de la ecuación (2), así que las ecuaciones (3) y
(4) se mantienen.

{{< svg src="esfera.typ" alt="Dos círculos del mismo radio en el plano kx, ky. El de trazos está centrado en el origen. El otro, sombreado, está desplazado hacia la derecha una distancia delta k, en sentido contrario al campo eléctrico." caption="La esfera de Fermi sin campo (a trazos) y con campo. El desplazamiento está muy exagerado." >}}

En el cable de cobre de antes, $\delta k = 6.4\ \text{m}^{-1}$ y $k_F =
1.36\times 10^{10}\ \text{m}^{-1}$. La esfera se desplaza menos de una
milmillonésima de su radio. Los estados del interior siguen ocupados. Solo
cambia la ocupación cerca de la superficie, y de ahí sale toda la corriente.

**El número de Lorenz mejora.** Si usas $v_F$ y el nuevo $c_v$, obtienes

$$
\frac{\kappa}{\sigma T} = \frac{\pi^2}{3}\left(\frac{k_B}{e}\right)^2 = 2.44\times 10^{-8}\ \text{W}\,\Omega/\text{K}^2,
$$

muy cerca del valor medido. Drude había cometido dos errores que casi se
cancelan. En el cobre a 300 K, su $c_v$ es unas 80 veces mayor que el correcto y
su $v^2$ es unas 180 veces menor.

**El recorrido libre medio crece.** Quienes conducen se mueven a $v_F$, no a la
velocidad térmica. Entonces $\ell = v_F\tau = 38\ \text{nm}$, unas 150 veces la
distancia entre átomos vecinos. El electrón pasa junto a muchísimos iones sin
chocar con ninguno.

## Una carga dentro del metal

Los electrones libres también se reacomodan alrededor de una carga. Pon una
impureza de carga $Q$ dentro del metal. Los electrones se acercan a ella si es
positiva, o se alejan si es negativa, hasta que el nivel de Fermi es el mismo en
todo el metal. Donde el potencial electrostático es $\varphi$, las energías
bajan $e\varphi$ y se llenan más estados. Si $e\varphi \ll E_F$, la densidad de
electrones aumenta en

$$
\delta n = g(E_F)\,e\varphi. \tag{8}
$$

La carga de estos electrones es $-e\,\delta n$. Con ella, fuera de la impureza,
la ecuación de Poisson queda

$$
\nabla^2\varphi = \frac{e\,\delta n}{\varepsilon_0} = \frac{\varphi}{\lambda^2}, \qquad \lambda^2 = \frac{\varepsilon_0}{e^2\,g(E_F)}, \tag{9}
$$

y su solución es

$$
\varphi(r) = \frac{Q}{4\pi\varepsilon_0\,r}\,e^{-r/\lambda}. \tag{10}
$$

El potencial de la carga se apaga en una distancia $\lambda$, la **longitud de
Thomas y Fermi**. Este efecto se llama **apantallamiento**. En el cobre, el gas
de electrones libres da $\lambda = 0.55\ \text{Å}$, menos que la distancia entre
átomos.

{{< svg src="apantallado.typ" alt="Energía potencial de un electrón cerca de una carga positiva, según la distancia. La curva a trazos, de la carga sola, vale unos −14 eV a 1 ångström y sigue siendo apreciable a 3. La curva del cobre sube mucho más rápido y ya es casi cero a 2 ångströms. Una línea de puntos marca la longitud de Thomas y Fermi, 0.55 ångströms." caption="Energía de un electrón junto a una carga $+e$, sola y dentro del cobre. A dos ångströms, el apantallamiento la reduce casi 40 veces." >}}

Con distancias tan cortas, la aproximación (8) solo da el orden de magnitud. Aun
así, explica por qué cada electrón puede moverse casi como si los demás no
estuvieran: a unos pocos ångströms, su carga ya no se nota.

### La transición de Mott

El apantallamiento también decide si un material es metálico. Con la densidad de
estados (6), la longitud de Thomas y Fermi es

$$
\frac{1}{\lambda^2} = 4\left(\frac{3}{\pi}\right)^{1/3}\frac{n^{1/3}}{a_0}, \tag{11}
$$

donde $a_0 = 0.529\ \text{Å}$ es el radio de Bohr. Si separas los átomos de un
metal, $n$ disminuye y $\lambda$ aumenta. Llega un momento en que el potencial
de cada ion puede volver a atrapar un electrón. Todos los electrones quedan
ligados y el material pasa de metal a aislante. Es la **transición de Mott**.

Una estimación sencilla dice que hay un estado ligado cuando $\lambda > a_0$.
Con la ecuación (11), el material es metálico si

$$
n^{-1/3} < 4\left(\frac{3}{\pi}\right)^{1/3}a_0 \simeq 4\,a_0. \tag{12}
$$

El cálculo exacto para el potencial (10) pide $\lambda > 0.84\,a_0$, y el límite
baja a $2.8\,a_0$. La estimación es burda, pero la idea se cumple: algunos
óxidos de metales de transición y el silicio con impurezas cambian de aislante a
metal cuando aumenta la densidad de electrones.

## Cómo sale un electrón del metal

Para sacar un electrón hace falta energía. La mínima, desde el nivel de Fermi
hasta el vacío, es la **función trabajo** $W$. Estos son algunos valores medidos
(Ibach y Lüth, tabla 6.3):

| Metal     | $W$ (eV) |
| --------- | -------- |
| Cesio     | 2.14     |
| Sodio     | 2.75     |
| Aluminio  | 4.28     |
| Wolframio | 4.55     |
| Cobre     | 4.65     |
| Platino   | 5.65     |

A temperatura alta, los electrones de la cola de la distribución de Fermi tienen
energía suficiente para salir. Para ellos, $E - E_F \gg k_BT$ y $f \simeq
e^{-(E - E_F)/k_BT}$. Sea $x$ la dirección perpendicular a la superficie, y mide
la energía desde el fondo de la banda. Sale quien llega con $mv_x^2/2 > E_F +
W$. La corriente por área es

$$
J = \frac{2e}{(2\pi)^3}\int_{\text{salen}} v_x\,e^{-(E - E_F)/k_BT}\,d^3k.
$$

La integral sobre $k_y$ y $k_z$ da $2\pi mk_BT/\hbar^2$. La integral sobre $k_x$
da $(k_BT/\hbar)\,e^{-W/k_BT}$. El resultado es la ecuación de **Richardson y
Dushman**:

$$
J = A\,T^2\,e^{-W/k_BT}, \qquad A = \frac{4\pi mek_B^2}{h^3}. \tag{13}
$$

La constante vale $A = 1.20\times 10^6\ \text{A}\,\text{m}^{-2}\,\text{K}^{-2}$.
Al graficar $\ln(J/T^2)$ contra $1/T$ se obtiene una recta, y su pendiente da
$W$. El $A$ medido suele ser menor, porque parte de los electrones se refleja en
la superficie y porque $W$ cambia un poco con la temperatura.

Un campo eléctrico que tira de los electrones hacia afuera baja la barrera. Un
electrón a una distancia $x$ de la superficie siente la atracción de su carga
imagen, y su energía respecto al vacío es

$$
U(x) = -\frac{e^2}{16\pi\varepsilon_0\,x} - eEx.
$$

El máximo está en $x = \sqrt{e/16\pi\varepsilon_0E}$, y la barrera disminuye en

$$
\Delta W = \sqrt{\frac{e^3E}{4\pi\varepsilon_0}}. \tag{14}
$$

{{< svg src="emision.typ" alt="Energía de un electrón cerca de la superficie de un metal. Dentro, los electrones llenan los estados hasta el nivel de Fermi. Fuera, sin campo, la energía sube hacia el nivel del vacío. Con un campo, la curva tiene un máximo a 0.6 nanómetros, por debajo del vacío, y después desciende." caption="La barrera en la superficie, con $W = 4.5$ eV. El campo de la curva naranja es de $10^9$ V/m y la baja 1.2 eV." >}}

Es el **efecto Schottky**. Con $10^7$ V/m, $\Delta W = 0.12\ \text{eV}$. Con
unos $10^9$ V/m, la barrera es tan delgada que los electrones la atraviesan por
efecto túnel, incluso en frío. Los microscopios electrónicos obtienen su haz por
estos dos caminos.

## Lo que falta explicar

El modelo de electrones libres describe bien los metales alcalinos, pero deja
cuatro preguntas:

- ¿Por qué los iones no frenan a los electrones?
- ¿Por qué el coeficiente de Hall cambia de signo en algunos metales?
- ¿Por qué el diamante es aislante y el cobre no, si los dos tienen electrones
  externos?
- ¿De qué depende $\tau$, y por qué disminuye cuando el metal se calienta?

El error está en la primera regla de Drude. Los iones sí importan, y además
están ordenados en un cristal. Las [bandas de
energía]({{< relref "/apuntes/estado-sólido/7-bandas-de-energía" >}}) que
resultan de ese orden responden las tres primeras preguntas. La última necesita
también las [vibraciones de la
red]({{< relref "/apuntes/estado-sólido/8-vibraciones-de-la-red" >}}) y se
responde en el capítulo de
[transporte]({{< relref "/apuntes/estado-sólido/9-transporte" >}}).

## En el libro

Desde la corrección de Sommerfeld, el capítulo sigue el capítulo 6 de Ibach y
Lüth. El efecto Hall está en su panel XIV. El libro casi no trata el modelo de
Drude; esa parte sigue el capítulo 1 de Ashcroft y Mermin. La unidad 4 de las
clases de Carlos Landauro cubre los dos modelos, con la misma tabla del efecto
Hall.

## Preguntas

**1.** En la unión de dos semiconductores, GaAs y AlGaAs, los electrones se
mueven solo en un plano, con $n = 5\times 10^{15}\ \text{m}^{-2}$ y $m^* =
0.067\,m$. Halla la densidad de estados, $E_F$ y la longitud de onda de Fermi.

{{< details "Solución" >}}

En dos dimensiones, los estados por área con dos espines cumplen $n = 2\cdot\pi
k^2/(2\pi)^2 = k^2/2\pi$. Como $E = \hbar^2k^2/2m^*$,

$$
n(E) = \frac{m^*E}{\pi\hbar^2}, \qquad g(E) = \frac{m^*}{\pi\hbar^2}.
$$

La densidad de estados no depende de la energía. Entonces $E_F =
\pi\hbar^2n/m^* = 18\ \text{meV}$ y $\lambda_F = \sqrt{2\pi/n} = 35\ \text{nm}$.
A 300 K, $k_BT = 26\ \text{meV}$ es mayor que $E_F$, y el gas ya no es
degenerado. Por eso estos sistemas se estudian a pocos kelvin.

{{< /details >}}

**2.** El número de electrones no cambia al calentar el metal. Usa el desarrollo
de Sommerfeld para hallar cuánto se mueve $\mu$ en el cobre entre 0 y 300 K.

{{< details "Solución" >}}

Hasta segundo orden en $T$,

$$
n = \int_0^{\mu}g(E)\,dE + \frac{\pi^2}{6}(k_BT)^2g'(E_F).
$$

Como $n$ es fijo, $(\mu - E_F)\,g(E_F) = -\frac{\pi^2}{6}(k_BT)^2g'(E_F)$. Con
$g \propto \sqrt{E}$, $g'/g = 1/2E_F$ y

$$
\mu = E_F\left[1 - \frac{\pi^2}{12}\left(\frac{T}{T_F}\right)^2\right].
$$

Con $T_F = 8.16\times 10^4\ \text{K}$, la corrección relativa es $1.1\times
10^{-5}$, unos 78 µeV. Tomar $\mu = E_F$ es una aproximación excelente.

{{< /details >}}

**3.** A temperatura cero, la energía media por electrón es $\frac{3}{5}E_F$.
Calcula el módulo de compresión del gas para el potasio ($E_F = 2.12$ eV), el
cobre y el aluminio. Los valores medidos son 3.1, 140 y 76 GPa.

{{< details "Solución" >}}

La energía total es $U = \frac{3}{5}NE_F \propto V^{-2/3}$. La presión es $P =
-dU/dV = \frac{2}{5}nE_F$, y como $P \propto V^{-5/3}$,

$$
K = -V\frac{dP}{dV} = \frac{5}{3}P = \frac{2}{3}\,nE_F.
$$

Obtienes 3.2 GPa para el potasio, 64 GPa para el cobre y 225 GPa para el
aluminio. El acuerdo es bueno solo en el potasio. El modelo olvida la atracción
de los iones y la energía de intercambio. En el cobre olvida también la
repulsión entre las capas $d$ llenas, que lo hace más rígido.

{{< /details >}}

**4.** ¿A qué temperatura son iguales el calor específico de los electrones y el
de la red en el cobre? Usa $\gamma = 0.69\times 10^{-3}\ \text{J
mol}^{-1}\,\text{K}^{-2}$ y $\Theta_D = 343\ \text{K}$.

{{< details "Solución" >}}

A temperatura baja, el calor de la red es $\frac{12\pi^4}{5}R\,(T/\Theta_D)^3$,
como verás en el capítulo de
[vibraciones]({{< relref "/apuntes/estado-sólido/8-vibraciones-de-la-red" >}}).
Al igualarlo con $\gamma T$,

$$
T = \sqrt{\frac{5\,\gamma\,\Theta_D^3}{12\pi^4R}} = 3.8\ \text{K}.
$$

Los electrones dominan solo por debajo de unos 4 K. Por eso $\gamma$ se mide con
helio líquido.

{{< /details >}}

**5.** El betacaroteno tiene una cadena de 22 átomos de carbono, y cada uno
aporta un electrón que se mueve por toda ella. Trátala como una caja de una
dimensión, con enlaces de 1.40 Å. ¿Qué luz absorbe? La medida es cercana a 450
nm.

{{< details "Solución" >}}

Los 22 electrones llenan 11 niveles. La caja mide $L = 21\times 1.40\ \text{Å} =
2.94\ \text{nm}$, y el salto menor va del nivel 11 al 12:

$$
\Delta E = \frac{h^2}{8mL^2}\left(12^2 - 11^2\right) = 1.0\ \text{eV}, \qquad \lambda = 1240\ \text{nm}.
$$

La absorción real es de 2.8 eV. En la molécula se alternan enlaces cortos y
largos. Ese potencial periódico abre un gap justo entre los niveles llenos y los
vacíos, como verás en el capítulo de
[bandas]({{< relref "/apuntes/estado-sólido/7-bandas-de-energía" >}}).

{{< /details >}}

**6.** Integra la densidad inducida alrededor de una impureza de carga $Q$ y
muestra que la carga total de esos electrones es $-Q$. ¿Qué fracción del
potencial queda en el átomo vecino del cobre, a 2.56 Å?

{{< details "Solución" >}}

Por la ecuación (9), la densidad de carga inducida es
$-\varepsilon_0\varphi/\lambda^2$. Entonces

$$
-\frac{\varepsilon_0}{\lambda^2}\int_0^\infty\frac{Q\,e^{-r/\lambda}}{4\pi\varepsilon_0r}\,4\pi r^2\,dr = -\frac{Q}{\lambda^2}\int_0^\infty r\,e^{-r/\lambda}\,dr = -Q.
$$

Los electrones neutralizan toda la carga. En el átomo vecino queda
$e^{-2.56/0.553} = 1\,\%$ del potencial.

{{< /details >}}

**7.** En el silicio con fósforo, el electrón de cada impureza gira en una
órbita de radio $a^* \simeq 1.7\ \text{nm}$. Usa el criterio (12) para estimar
desde qué concentración conduce como un metal.

{{< details "Solución" >}}

El radio $a^\ast$ ocupa el lugar de $a_0$. La condición $n^{-1/3} = 4a^\ast$ da

$$
n = \frac{1}{(4a^*)^3} = 3.2\times 10^{18}\ \text{cm}^{-3}.
$$

La transición se mide cerca de $3.5\times 10^{18}\ \text{cm}^{-3}$. Un acuerdo
tan bueno tiene algo de suerte, porque el criterio es una estimación.

{{< /details >}}

**8.** Un filamento de wolframio trabaja a 2500 K. Calcula la corriente por área
con la ecuación (13). ¿Cuánto cambia a 2000 K? ¿Y a 2500 K con un campo de
$10^7$ V/m? ¿Por qué se cubren los cátodos con materiales de $W$ pequeña?

{{< details "Solución" >}}

A 2500 K, $J = 5.0\times 10^3\ \text{A/m}^2$. A 2000 K baja a 16 A/m², unas 300
veces menos. El campo reduce la barrera 0.12 eV y multiplica la corriente por
$e^{\Delta W/k_BT} = 1.75$.

Con $W = 2.7\ \text{eV}$, a 1800 K se obtienen $1.1\times 10^5\ \text{A/m}^2$.
El wolframio solo daría 0.7 A/m² a esa temperatura. Una $W$ pequeña permite
trabajar más frío, y el cátodo dura más.

{{< /details >}}

## Para practicar

Estos problemas de prácticas del curso tienen solución:

- [Problema 4 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-4" >}}):
  la probabilidad de que un electrón de Drude supere cierta rapidez.
- [Problema 5 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-5" >}}):
  el tiempo medio entre choques y su dispersión.
- [Problema 2 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-2" >}}):
  la energía y la temperatura de Fermi del aluminio.
- [Problema 6 de la práctica dirigida
  2]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-2-landauro-2022-II#problema-6" >}}):
  la energía media, la presión y el módulo de compresibilidad del gas de
  electrones.
- [Problema 6 de la práctica dirigida
  5]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-5-landauro-2022-II#problema-6" >}}):
  el gas de electrones en dos dimensiones.
- [Problema 1 de la lista
  1]({{< relref "/unmsm/pregrado/plan-2018/CFO802/lista-de-problemas-1-vento-2019-II#problema-1" >}}):
  los helicones, ondas lentas de un metal en un campo magnético.
- [Problema 2 de la lista
  2]({{< relref "/unmsm/pregrado/plan-2018/CFO802/lista-de-problemas-2-vento-2019-II#problema-2" >}}):
  la dispersión de la energía de los electrones.
