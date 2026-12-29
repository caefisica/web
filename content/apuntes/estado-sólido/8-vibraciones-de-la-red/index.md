---
title: "Vibraciones de la red"
description:
  "Los átomos de un cristal vibran en ondas cuantizadas, los fonones, que
  explican su calor específico, su dilatación y su conductividad térmica."
lead:
  "Los átomos de un cristal vibran en ondas cuantizadas, los fonones, que
  explican su calor específico, su dilatación y su conductividad térmica."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 80
types: ["física"]
---

Los [electrones
libres]({{< relref "/apuntes/estado-sólido/6-electrones-libres" >}}) dejaron
otra pregunta: por qué el tiempo entre choques disminuye cuando el metal se
calienta. La respuesta está en el movimiento de los iones.

## La aproximación armónica

Un electrón es miles de veces más ligero que un ion y se adapta casi al instante
a su movimiento. Por eso puedes escribir la energía del cristal como una función
$\Phi$ que depende solo de las posiciones de los iones. Es la **aproximación
adiabática**.

Sea $u_{\alpha i}(\mathbf{R})$ el desplazamiento del átomo $\alpha$ de la celda
$\mathbf{R}$ en la dirección $i$. Desarrolla $\Phi$ alrededor del equilibrio. El
término lineal es cero, porque allí no hay fuerza neta, y el primero que importa
es el cuadrático:

$$
\Phi = \Phi_0 + \frac{1}{2}\sum_{\mathbf{R}\alpha i}\,\sum_{\mathbf{R}'\beta j}\Phi_{\alpha i}^{\beta j}(\mathbf{R} - \mathbf{R}')\,u_{\alpha i}(\mathbf{R})\,u_{\beta j}(\mathbf{R}') + \dots \tag{1}
$$

Las segundas derivadas $\Phi_{\alpha i}^{\beta j}$ son las **constantes de
fuerza**. Actúan como resortes entre cada par de átomos, y por la simetría de
traslación solo dependen de $\mathbf{R} - \mathbf{R}'$.

Busca soluciones en forma de onda, $u_{\alpha i} = M_\alpha^{-1/2}\,w_{\alpha
i}\,e^{i(\mathbf{q}\cdot\mathbf{R} - \omega t)}$. Las ecuaciones de Newton de
todos los átomos se reducen a un problema de autovalores para cada $\mathbf{q}$:

$$
\omega^2w_{\alpha i} = \sum_{\beta j}D_{\alpha i}^{\beta j}(\mathbf{q})\,w_{\beta j}, \qquad D_{\alpha i}^{\beta j}(\mathbf{q}) = \frac{1}{\sqrt{M_\alpha M_\beta}}\sum_{\mathbf{R}}\Phi_{\alpha i}^{\beta j}(\mathbf{R})\,e^{-i\mathbf{q}\cdot\mathbf{R}}. \tag{2}
$$

$D$ es la **matriz dinámica**. Con $p$ átomos por celda es de $3p\times 3p$, y
da $3p$ frecuencias para cada $\mathbf{q}$. Igual que en los electrones, el
orden del cristal reduce un problema de $10^{23}$ átomos a uno del tamaño de la
celda, y basta con los $\mathbf{q}$ de la primera zona de Brillouin.

## Cadenas de átomos

### Un átomo por celda

En una cadena de masas $m$ unidas por resortes de constante $K$, separadas una
distancia $a$, la matriz dinámica es un número y

$$
\omega(q) = 2\sqrt{\frac{K}{m}}\left|\operatorname{sen}\frac{qa}{2}\right|. \tag{3}
$$

El capítulo [Fotones y
fonones]({{< relref "/apuntes/física-estadística/11-fotones-y-fonones" >}})
deduce esta relación paso a paso. Fíjate en dos límites:

- **Ondas largas**, $qa \ll 1$. Queda $\omega = v_s q$, con $v_s = a\sqrt{K/m}$.
  Es el sonido.
- **Borde de la zona**, $q = \pi/a$. La velocidad de grupo $d\omega/dq$ es cero.
  Los átomos vecinos se mueven en sentidos opuestos y la onda no avanza. Es la
  misma difracción de Bragg que abre los gaps de los electrones.

### Dos átomos por celda

Alterna ahora masas $m_1$ y $m_2$, con el mismo resorte $K$ entre vecinos y una
celda de largo $a$. Si $u_n$ y $v_n$ son los desplazamientos en la celda $n$,

$$
\begin{aligned}
m_1\ddot{u}_n &= K\left(v_n + v_{n-1} - 2u_n\right), \\
m_2\ddot{v}_n &= K\left(u_{n+1} + u_n - 2v_n\right).
\end{aligned}
$$

Con ondas de vector $q$ queda un sistema de dos ecuaciones. Su determinante debe
ser cero, y

$$
\omega_\pm^2 = K\left(\frac{1}{m_1} + \frac{1}{m_2}\right) \pm K\sqrt{\left(\frac{1}{m_1} + \frac{1}{m_2}\right)^2 - \frac{4}{m_1m_2}\operatorname{sen}^2\frac{qa}{2}}. \tag{4}
$$

{{< svg src="ramas.typ" alt="Frecuencia contra el vector de onda para una cadena con dos masas distintas. La rama acústica sale de cero y crece hasta el borde de la zona. La rama óptica está más arriba y baja un poco hacia el borde. Entre las dos queda un intervalo sin ondas." caption="Las dos ramas de una cadena en la que una masa es el doble de la otra. Entre ellas no hay ondas." >}}

- **Rama acústica**, $\omega_-$. Con $q$ pequeño, los dos átomos de la celda se
  mueven casi juntos y $\omega$ tiende a cero.
- **Rama óptica**, $\omega_+$. En $q = 0$, los dos átomos se mueven en sentidos
  opuestos, con su centro de masa quieto. La frecuencia es $\sqrt{2K/\mu}$,
  donde $\mu$ es la masa reducida. En un cristal iónico, ese movimiento separa
  cargas y absorbe luz infrarroja. De ahí su nombre.

En el borde de la zona, las frecuencias son $\sqrt{2K/m_1}$ y $\sqrt{2K/m_2}$.
En cada una se mueve una sola de las masas. Si $m_1 = m_2$, el intervalo entre
las ramas desaparece y recuperas la ecuación (3), doblada sobre una zona de la
mitad de ancho.

En tres dimensiones, de las $3p$ ramas, 3 son acústicas y $3p - 3$ son ópticas.
El cobre tiene solo las acústicas. El silicio, con dos átomos por celda, tiene
también tres ópticas.

## Fonones

La energía (1) es una suma de osciladores independientes, uno por cada rama y
cada $\mathbf{q}$. La mecánica cuántica da a cada uno los niveles $\left(n +
\frac{1}{2}\right)\hbar\omega$. Su energía cambia en pasos de $\hbar\omega$, y
cada paso se llama **fonón**. A la temperatura $T$, un modo de frecuencia
$\omega$ tiene en promedio

$$
\bar{n} = \frac{1}{e^{\hbar\omega/k_BT} - 1} \tag{5}
$$

fonones. Si $k_BT \gg \hbar\omega$, resulta $\bar{n} \simeq k_BT/\hbar\omega$, y
el número de fonones crece en proporción a $T$. Si $k_BT \ll \hbar\omega$, casi
no hay ninguno.

La ecuación (5) es la distribución de Bose y Einstein con potencial químico
cero. Los fonones son bosones, porque un modo admite cualquier número de ellos.
Y su número no se conserva: se crean y desaparecen hasta que la energía libre es
mínima, y en ese mínimo $\mu = \partial F/\partial N = 0$.

A temperatura cero no queda ningún fonón, pero cada oscilador conserva
$\frac{1}{2}\hbar\omega$. Es la **energía de punto cero**. Los átomos nunca se
quedan quietos. Como no depende de $T$, no aporta al calor específico.

### Cómo se miden las ramas

Lanza neutrones contra el cristal y mide su energía y su dirección al salir. Si
un neutrón crea o absorbe un fonón,

$$
E' = E \mp \hbar\omega(\mathbf{q}), \qquad \mathbf{k}' = \mathbf{k} \mp \mathbf{q} + \mathbf{G}. \tag{6}
$$

De cada choque obtienes un $\omega$ y su $\mathbf{q}$. Los neutrones térmicos
son ideales: con una energía de 25 meV, parecida a la de los fonones, tienen una
longitud de onda de 1.8 Å, parecida a la distancia entre átomos. Un fotón de
rayos X con esa longitud de onda tiene unos 7 keV, y el cambio de energía es
mucho más difícil de medir.

### La dispersión Raman

La luz visible también puede crear o absorber un fonón. Su vector de onda es
unas mil veces menor que la zona de Brillouin, así que solo participan fonones
con $\mathbf{q} \approx 0$. Los ópticos son los que cambian de forma apreciable
la frecuencia de la luz.

Puedes entenderlo de forma clásica. La luz, de frecuencia $\omega_0$, induce una
polarización $P = \varepsilon_0\chi E$. Si un fonón de frecuencia $\omega$
modifica la susceptibilidad, $\chi = \chi_0 + \chi_1\cos\omega t$, y

$$
P = \varepsilon_0E_0\left\{\chi_0\cos\omega_0t + \frac{\chi_1}{2}\left[\cos(\omega_0 - \omega)t + \cos(\omega_0 + \omega)t\right]\right\}. \tag{7}
$$

La luz dispersada contiene $\omega_0$ y dos frecuencias más. En la línea
**Stokes**, $\omega_0 - \omega$, la luz crea un fonón. En la **anti-Stokes**,
$\omega_0 + \omega$, absorbe uno que ya existía. La primera es proporcional a
$\bar{n} + 1$ y la segunda a $\bar{n}$, y el cociente es
$\bar{n}/(\bar{n} + 1) = e^{-\hbar\omega/k_BT}$, salvo un factor cercano a 1.
Comparar las dos líneas mide la temperatura del cristal.

{{< svg src="raman.typ" alt="Espectro Raman calculado del silicio. A 521 centímetros a la menos uno por debajo de la frecuencia del láser hay una línea alta, Stokes. A la misma distancia por encima hay una línea diez veces más baja, anti-Stokes." caption="Las dos líneas Raman del silicio a 300 K, calculadas para un láser de 532 nm. Están dibujadas más anchas que las reales." >}}

Un modo aparece en el espectro Raman si cambia la susceptibilidad, y absorbe luz
infrarroja si crea un momento dipolar. En un cristal con centro de inversión,
ningún modo hace las dos cosas. El modo óptico del silicio se ve en Raman y no
absorbe infrarrojo. En el NaCl pasa lo contrario.

## Las ondas largas y la elasticidad

Si la longitud de onda es mucho mayor que la distancia entre átomos, el cristal
se comporta como un medio continuo. Su deformación se describe con las derivadas
del desplazamiento:

$$
\varepsilon_{xx} = \frac{\partial u_x}{\partial x}, \qquad \varepsilon_{xy} = \frac{1}{2}\left(\frac{\partial u_x}{\partial y} + \frac{\partial u_y}{\partial x}\right),
$$

y lo mismo para los otros ejes. La ley de Hooke dice que cada componente de la
tensión es una combinación lineal de las seis deformaciones. En un cristal
cúbico, la [simetría]({{< relref "/apuntes/estado-sólido/3-simetría" >}}) deja
solo tres constantes:

$$
\begin{aligned}
\sigma_{xx} &= c_{11}\varepsilon_{xx} + c_{12}(\varepsilon_{yy} + \varepsilon_{zz}), \\
\sigma_{xy} &= 2c_{44}\varepsilon_{xy}.
\end{aligned} \tag{8}
$$

$c_{11}$ mide la resistencia a estirar el cubo y $c_{44}$, a inclinarlo. La
ecuación de movimiento de un medio de densidad $\rho$ es $\rho\ddot{u}_i =
\sum_j\partial\sigma_{ij}/\partial x_j$. Para una onda en la dirección $[100]$
da

$$
v_L = \sqrt{\frac{c_{11}}{\rho}}, \qquad v_T = \sqrt{\frac{c_{44}}{\rho}}, \tag{9}
$$

una velocidad para la onda longitudinal y otra para las dos transversales. En la
dirección $[110]$ son tres distintas:

$$
v_L = \sqrt{\frac{c_{11} + c_{12} + 2c_{44}}{2\rho}}, \qquad v_{T1} = \sqrt{\frac{c_{44}}{\rho}}, \qquad v_{T2} = \sqrt{\frac{c_{11} - c_{12}}{2\rho}}. \tag{10}
$$

Las velocidades son iguales en todas las direcciones solo si $2c_{44} = c_{11} -
c_{12}$. La última columna es el cociente $2c_{44}/(c_{11} - c_{12})$ y mide
cuánto se aparta cada cristal de esa condición. Las constantes están en GPa
(Ibach y Lüth, tabla 4.1):

| Cristal   | $c_{11}$ | $c_{44}$ | $c_{12}$ | Cociente |
| --------- | -------- | -------- | -------- | -------- |
| Cobre     | 168      | 75.4     | 121      | 3.2      |
| Aluminio  | 112      | 28       | 66       | 1.2      |
| Wolframio | 501      | 151      | 205      | 1.0      |
| Silicio   | 165.7    | 79.6     | 63.9     | 1.56     |
| NaCl      | 48.7     | 12.6     | 12.4     | 0.69     |

{{< svg src="sonido.typ" alt="Velocidad del sonido en el cobre según la dirección, en una cara del cubo. La curva exterior, casi longitudinal, va de 4.3 a 5.0 kilómetros por segundo. Una circunferencia marca 2.9. La tercera curva coincide con ella en los ejes y baja a 1.6 en las diagonales." caption="Velocidad del sonido en el cobre, en km/s, para cada dirección dentro de una cara del cubo. En la dirección $[110]$, una de las ondas transversales es casi dos veces más lenta que la otra." >}}

Un sólido real suele estar hecho de muchos granos orientados al azar, y por eso
parece igual en todas las direcciones.

## El calor específico

En la física clásica, cada átomo oscila en tres direcciones y tiene una energía
media $3k_BT$. El calor específico por mol es

$$
C = 3R = 24.9\ \text{J mol}^{-1}\,\text{K}^{-1}.
$$

Es la **ley de Dulong y Petit**. Se cumple bien en muchos sólidos a temperatura
ambiente, pero a temperaturas bajas el valor medido tiende a cero. Al enfriar el
cristal, los modos de frecuencia alta dejan de recibir energía, porque $k_BT$ no
alcanza para un fonón.

La energía de la red es

$$
U = \int \hbar\omega\,\bar{n}(\omega)\,g(\omega)\,d\omega,
$$

donde $g(\omega)$ es la densidad de modos. Se calcula igual que la de los
electrones y también tiene singularidades de van Hove, donde las ramas son
planas.

### El modelo de Einstein

En 1907, Einstein supuso que cada átomo vibra por su cuenta y que todos los
modos tienen la misma frecuencia $\omega_E$. La energía de un mol es
$3N_A\hbar\omega_E\,\bar{n}(\omega_E)$. Con $\Theta_E = \hbar\omega_E/k_B$, su
derivada es

$$
C = 3R\left(\frac{\Theta_E}{T}\right)^2\frac{e^{\Theta_E/T}}{\left(e^{\Theta_E/T} - 1\right)^2}.
$$

A temperaturas altas recuperas $3R$. Al enfriar, $C$ tiende a cero, y esa fue la
primera prueba de que las vibraciones de un sólido están cuantizadas. Pero cae
como $e^{-\Theta_E/T}$, y los valores medidos bajan mucho más despacio, como
$T^3$.

El error está en la frecuencia única. Para excitar cualquier modo hace falta la
misma energía $\hbar\omega_E$. En un cristal, las ramas acústicas empiezan en
$\omega = 0$, y siempre hay ondas largas que se excitan con muy poca energía. El
modelo describe mejor las ramas ópticas, que son casi planas.

### El modelo de Debye

Debye hizo dos aproximaciones. Usó $\omega = v_s q$ para las tres ramas, con lo
que $g(\omega) = 3\mathcal{V}\omega^2/(2\pi^2v_s^3)$ en un volumen
$\mathcal{V}$. Y cambió la zona de Brillouin por una esfera que contiene el
mismo número de valores de $\mathbf{q}$, uno por cada celda. Si hay $n$ átomos
por volumen, uno por celda, el radio de la esfera es $q_D = (6\pi^2n)^{1/3}$. La
frecuencia máxima define la **temperatura de Debye**:

$$
k_B\Theta_D = \hbar v_s q_D. \tag{11}
$$

Reemplaza $g(\omega)$ en la energía y deriva respecto a $T$:

$$
C = 9R\left(\frac{T}{\Theta_D}\right)^3\int_0^{\Theta_D/T}\frac{x^4e^x}{(e^x - 1)^2}\,dx. \tag{12}
$$

A temperaturas altas, el integrando se acerca a $x^2$ y recuperas $3R$. A
temperaturas bajas, el límite de la integral tiende a infinito, la integral vale
$4\pi^4/15$ y

$$
C = \frac{12\pi^4}{5}\,R\left(\frac{T}{\Theta_D}\right)^3. \tag{13}
$$

Es la **ley $T^3$ de Debye**. Puedes entenderla sin la integral. Solo tienen
energía los modos con $\hbar v_s q$ menor que unos $k_BT$. En el espacio de
$\mathbf{q}$ ocupan una esfera de volumen proporcional a $T^3$, y cada uno
aporta unos $k_B$ al calor específico. En ese límite la ley es exacta, porque
las ondas largas sí cumplen $\omega = v_s q$.

{{< svg src="calor.typ" alt="Calor específico contra la temperatura dividida entre la de Debye. La recta clásica vale siempre 24.9 joules por mol y kelvin. Las curvas de Debye y de Einstein salen de cero y se acercan a ella. A temperaturas altas coinciden, y por debajo de 0.2 la de Einstein cae antes." caption="El calor específico según los modelos clásico, de Debye y de Einstein, con $\Theta_E = \sqrt{3/5}\,\Theta_D$ para que los dos últimos coincidan a temperaturas altas. A la temperatura $\Theta_D$, el de Debye ya vale el 95 % del valor clásico." >}}

A $T = 0.05\,\Theta_D$, el calor específico de Einstein es unas 200 veces menor
que el de Debye.

La temperatura de Debye mide qué tan rígido es el cristal y qué tan ligeros son
sus átomos (Ibach y Lüth, tabla 5.1):

| Cristal  | $\Theta_D$ (K) |
| -------- | -------------- |
| Plomo    | 105            |
| Cobre    | 343            |
| Aluminio | 428            |
| Silicio  | 640            |
| Diamante | 2230           |

A temperatura ambiente, el plomo es un sólido clásico. El diamante no: su calor
específico está muy por debajo de $3R$.

### La red y los electrones

En un metal, el calor específico a temperaturas bajas suma dos partes:

$$
C = \gamma T + AT^3.
$$

La primera es la de los electrones y la segunda, la de la red. En el cobre se
mide $\gamma = 6.9\times 10^{-4}\ \text{J mol}^{-1}\,\text{K}^{-2}$, y la
ecuación (13) da $A = 4.8\times 10^{-5}\ \text{J mol}^{-1}\,\text{K}^{-4}$. Las
dos partes son iguales a

$$
T = \sqrt{\frac{\gamma}{A}} = 3.8\ \text{K}.
$$

Por encima domina la red. Por eso el aporte de los electrones solo se ve a unos
pocos kelvin. Si dibujas $C/T$ contra $T^2$, los datos forman una recta: el
corte con el eje da $\gamma$ y la pendiente da $A$.

## Más allá de los resortes

Un cristal armónico tendría dos propiedades que ningún cristal real tiene: no se
dilataría al calentarse, y su conductividad térmica sería infinita. Las dos se
corrigen con los términos que la ecuación (1) dejó fuera.

### La dilatación

La repulsión entre dos átomos crece más rápido que su atracción. Para una
separación $x$ medida desde el equilibrio, el potencial es aproximadamente

$$
\Phi(x) = cx^2 - gx^3, \qquad c, g > 0.
$$

Con el término cuadrático solo, $x$ y $-x$ son igual de probables y $\langle
x\rangle = 0$. El término cúbico favorece las separaciones grandes. Si promedias
con el factor de Boltzmann, a primer orden en $g$,

$$
\langle x\rangle = \frac{3g}{4c^2}\,k_BT. \tag{14}
$$

La separación media crece en proporción a $T$. En la mayoría de los sólidos, el
coeficiente de dilatación lineal es de unos $10^{-5}\ \text{K}^{-1}$: una barra
de un metro se alarga una centésima de milímetro por kelvin.

### La conductividad térmica

En un cristal aislante, los fonones llevan el calor. Trátalos como un gas de
velocidad $v_s$ y recorrido libre medio $\ell$:

$$
\kappa = \frac{1}{3}\,c_v\,v_s\,\ell. \tag{15}
$$

En un cristal armónico y perfecto, los fonones no chocan y $\ell$ es infinito.
El término cúbico permite que dos fonones se unan en uno, o que uno se divida en
dos:

$$
\omega_1 + \omega_2 = \omega_3, \qquad \mathbf{q}_1 + \mathbf{q}_2 = \mathbf{q}_3 + \mathbf{G}.
$$

Si $\mathbf{G} = 0$, el choque conserva el cuasimomento total y no frena la
corriente de calor. Solo la frenan los **procesos umklapp**, con $\mathbf{G}
\neq 0$: los dos fonones suman un vector fuera de la primera zona, y el
resultante puede ir en sentido contrario. La conductividad tiene entonces tres
regímenes:

- **Temperaturas altas.** El número de fonones es proporcional a $T$, así que
  $\ell \propto 1/T$ y $\kappa$ baja al calentar.
- **Temperaturas menores que $\Theta_D$.** Un proceso umklapp necesita fonones
  con $q$ cercano a la mitad de la zona, de energía próxima a $k_B\Theta_D/2$.
  Su número cae como $e^{-\Theta_D/2T}$, y $\ell$ crece de forma exponencial.
- **Temperaturas muy bajas.** $\ell$ llega al tamaño de la muestra y ya no
  crece. Queda $\kappa \propto c_v \propto T^3$.

Entre el segundo y el tercer régimen, $\kappa$ tiene un máximo. Como $\Theta_D$
es tan alta en el diamante, a temperatura ambiente conduce el calor mejor que el
cobre, sin electrones libres.

## Lo que falta

Un electrón también puede absorber o emitir un fonón. Al calentar un metal hay
más fonones, y los electrones se desvían más veces. El capítulo
[siguiente]({{< relref "/apuntes/estado-sólido/9-transporte" >}}) convierte esa
idea en una resistividad.

## En el libro

Este capítulo sigue los capítulos 4 y 5 de Ibach y Lüth. El libro usa $f$ para
la constante del resorte y $\Lambda$ para el recorrido libre medio de los
fonones. El modelo de Einstein y su comparación con el de Debye siguen la unidad
5 de las clases de Carlos Landauro.

## Preguntas

**1.** Une los átomos de una red centrada en las caras con resortes de constante
$K$ entre vecinos cercanos. Calcula $c_{11}$ y $c_{12}$.

{{< details "Solución" >}}

Cada resorte tiene longitud $a/\sqrt{2}$. Si estiras el cristal
$\varepsilon_{xx}$, un resorte de dirección $\hat{\mathbf{n}}$ se alarga
$\frac{a}{\sqrt{2}}\,\varepsilon_{xx}n_x^2$. Hay 24 resortes por cubo, y 16 de
ellos tienen $n_x^2 = 1/2$. La energía por volumen es

$$
\frac{16}{a^3}\cdot\frac{K}{2}\left(\frac{a\,\varepsilon_{xx}}{2\sqrt{2}}\right)^2 = \frac{K}{a}\,\varepsilon_{xx}^2.
$$

Debe ser igual a $\frac{1}{2}c_{11}\varepsilon_{xx}^2$, así que $c_{11} = 2K/a$.

Si estiras también en $y$, los 8 resortes del plano $xy$ se alargan
$\frac{a}{2\sqrt{2}}(\varepsilon_{xx} + \varepsilon_{yy})$. El término cruzado
de la energía es $\frac{K}{a}\varepsilon_{xx}\varepsilon_{yy}$, y $c_{12} =
K/a$. Un cálculo parecido da $c_{44} = K/a$.

{{< /details >}}

**2.** Con fuerzas dirigidas a lo largo de la línea entre átomos, un cristal
cúbico con un átomo por celda, o con la estructura de la sal, cumple $c_{12} =
c_{44}$. ¿Qué cristales de la tabla lo cumplen? ¿Qué te dice eso de sus enlaces?

{{< details "Solución" >}}

Solo el NaCl, con 12.4 y 12.6 GPa. La fuerza entre dos iones apunta en la
dirección que los une.

En los metales, $c_{12}$ es mucho mayor. Los electrones libres se oponen a los
cambios de volumen, pero no a los de forma. En el silicio, $c_{44}$ es mayor,
porque los enlaces covalentes también resisten que cambie el ángulo entre ellos.

{{< /details >}}

**3.** La frecuencia máxima del níquel es 8.85 THz. En el modelo de la pregunta
1, la rama longitudinal en la dirección $[100]$ es $\omega =
\sqrt{8K/m}\,|\operatorname{sen}(qa/4)|$. Calcula $K$ y las dos velocidades del
sonido. Usa $a = 3.52$ Å.

{{< details "Solución" >}}

La masa es $58.7\ \text{u} = 9.75\times 10^{-26}$ kg y $\omega = 5.56\times
10^{13}\ \text{s}^{-1}$. Entonces $K = m\omega^2/8 = 37.7$ N/m.

Con $q$ pequeño, $v_L = a\sqrt{K/2m} = 4900$ m/s. Como $c_{44} = c_{11}/2$,
$v_T = v_L/\sqrt{2} = 3460$ m/s. Los valores medidos son 5300 y 3800 m/s. Un
solo resorte acierta con un error menor que 10 %.

{{< /details >}}

**4.** Iluminas silicio con un láser de 532 nm. El fonón óptico tiene 521
cm$^{-1}$. ¿En qué longitudes de onda están las dos líneas Raman? ¿Qué cociente
de intensidades esperas a 300 K?

{{< details "Solución" >}}

El láser tiene $10^7/532 = 18797\ \text{cm}^{-1}$. La línea Stokes está en
$18276\ \text{cm}^{-1}$, que son 547.2 nm. La anti-Stokes está en
$19318\ \text{cm}^{-1}$, que son 517.7 nm.

La energía del fonón es 64.6 meV, y $e^{-64.6/25.9} = 0.082$. La intensidad
dispersada también crece como la cuarta potencia de la frecuencia, lo que añade
un factor $(19318/18276)^4 = 1.25$. El cociente es 0.10.

{{< /details >}}

**5.** En una cadena de masas $m$, una sola se cambia por otra de masa $m' < m$.
Busca un modo localizado de la forma $u_n = (-1)^n u_0e^{-\kappa|n|}$ y halla su
frecuencia.

{{< details "Solución" >}}

Sea $z = e^{-\kappa}$. Lejos del defecto y en el defecto,

$$
m\omega^2 = K\left(2 + z + \frac{1}{z}\right), \qquad m'\omega^2 = 2K(1 + z).
$$

Divide las dos: $m'/m = 2z/(1 + z)$, de donde $z = m'/(2m - m')$. Es menor que 1
solo si $m' < m$. La frecuencia es

$$
\omega^2 = \frac{4K}{m}\cdot\frac{m^2}{m'(2m - m')}.
$$

Queda por encima de la frecuencia máxima de la cadena, y por eso la onda no
puede propagarse. Con $m' = m/2$ es 15 % mayor.

{{< /details >}}

**6.** ¿Por debajo de qué temperatura el calor específico del diamante es menor
que el 1 % de $3R$?

{{< details "Solución" >}}

De la ley $T^3$, $C/3R = \frac{4\pi^4}{5}(T/\Theta_D)^3 = 0.01$. Resulta
$T/\Theta_D = 0.050$ y $T = 112$ K. En el plomo, la misma cuenta da 5 K.

{{< /details >}}

## Para practicar

Estos problemas de prácticas del curso tienen solución:

- [Problema 1 de la práctica
  1]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-1-vento-2019-II#problema-1" >}}):
  la energía potencial en la aproximación armónica.
- [Problema 3 de la práctica
  1]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-1-vento-2019-II#problema-3" >}}):
  las dos ramas de una cadena con masas alternadas.
- [Problema 4 de la práctica
  1]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-1-vento-2019-II#problema-4" >}}):
  una cadena de masas iguales con dos tipos de resorte.
- [Problema 5 de la práctica
  1]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-1-vento-2019-II#problema-5" >}}):
  el movimiento de los dos átomos en una onda óptica con $q = 0$.
