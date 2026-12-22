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
weight: 40
types: ["física"]
---

Queda una pregunta del [primer
capítulo]({{< relref "/apuntes/estado-sólido/1-electrones-libres" >}}): por qué
el tiempo entre choques disminuye cuando el metal se calienta. La respuesta está
en el movimiento de los iones.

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

### El modelo de Debye

Debye hizo dos aproximaciones. Usó $\omega = v_s q$ para las tres ramas, con lo
que $g(\omega) = 3\mathcal{V}\omega^2/(2\pi^2v_s^3)$ en un volumen
$\mathcal{V}$. Y cambió la zona de Brillouin por una esfera que contiene el
mismo número de valores de $\mathbf{q}$, uno por cada celda. Si hay $n$ átomos
por volumen, uno por celda, el radio de la esfera es $q_D = (6\pi^2n)^{1/3}$. La
frecuencia máxima define la **temperatura de Debye**:

$$
k_B\Theta_D = \hbar v_s q_D. \tag{7}
$$

Reemplaza $g(\omega)$ en la energía y deriva respecto a $T$:

$$
C = 9R\left(\frac{T}{\Theta_D}\right)^3\int_0^{\Theta_D/T}\frac{x^4e^x}{(e^x - 1)^2}\,dx. \tag{8}
$$

A temperaturas altas, el integrando se acerca a $x^2$ y recuperas $3R$. A
temperaturas bajas, el límite de la integral tiende a infinito, la integral vale
$4\pi^4/15$ y

$$
C = \frac{12\pi^4}{5}\,R\left(\frac{T}{\Theta_D}\right)^3. \tag{9}
$$

Es la **ley $T^3$ de Debye**. Puedes entenderla sin la integral. Solo tienen
energía los modos con $\hbar v_s q$ menor que unos $k_BT$. En el espacio de
$\mathbf{q}$ ocupan una esfera de volumen proporcional a $T^3$, y cada uno
aporta unos $k_B$ al calor específico. En ese límite la ley es exacta, porque
las ondas largas sí cumplen $\omega = v_s q$.

{{< svg src="calor.typ" alt="Calor específico contra la temperatura dividida entre la de Debye. La curva sale de cero, crece rápido y se acerca a la recta de Dulong y Petit, en 24.9 joules por mol y kelvin." caption="El calor específico según Debye. A la temperatura $\Theta_D$ ya vale el 95 % del valor clásico, la línea a trazos." >}}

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
ecuación (9) da $A = 4.8\times 10^{-5}\ \text{J mol}^{-1}\,\text{K}^{-4}$. Las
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
\langle x\rangle = \frac{3g}{4c^2}\,k_BT. \tag{10}
$$

La separación media crece en proporción a $T$. En la mayoría de los sólidos, el
coeficiente de dilatación lineal es de unos $10^{-5}\ \text{K}^{-1}$: una barra
de un metro se alarga una centésima de milímetro por kelvin.

### La conductividad térmica

En un cristal aislante, los fonones llevan el calor. Trátalos como un gas de
velocidad $v_s$ y recorrido libre medio $\ell$:

$$
\kappa = \frac{1}{3}\,c_v\,v_s\,\ell. \tag{11}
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
[siguiente]({{< relref "/apuntes/estado-sólido/5-transporte" >}}) convierte esa
idea en una resistividad.

## En el libro

Este capítulo sigue los capítulos 4 y 5 de Ibach y Lüth. El libro usa $f$ para
la constante del resorte y $\Lambda$ para el recorrido libre medio de los
fonones.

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
