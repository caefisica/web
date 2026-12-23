---
title: "Ondas superficiales y dispersión"
description:
  "Las ondas de Rayleigh y de Love viajan pegadas a la superficie, y su
  velocidad depende del periodo."
lead:
  "Las ondas de Rayleigh y de Love viajan pegadas a la superficie, y su
  velocidad depende del periodo."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 50
types: ["física"]
---

En el registro de un sismo lejano y poco profundo, las ondas más grandes llegan
al final. No vienen por el interior: viajan pegadas a la superficie. Este
capítulo sigue las clases 12 a 16.

¿Por qué son más grandes? Una onda de cuerpo reparte su energía en una esfera,
que crece como $r^2$. Una onda superficial la reparte en un círculo, que crece
como $r$. La energía va como la amplitud al cuadrado, así que la amplitud baja
como $1/r$ en la primera y como $1/\sqrt r$ en la segunda. De 100 a 400 km, la
de cuerpo queda en un cuarto y la superficial, en la mitad.

A miles de kilómetros la Tierra ya no parece plana. El círculo a una distancia
angular $\Delta$ mide $2\pi a\,\text{sen}\,\Delta$, con $a$ el radio de la
Tierra, y la amplitud va como $1/\sqrt{\text{sen}\,\Delta}$. Pasados los 90° el
círculo se achica y la onda vuelve a crecer.

|                      | Rayleigh                    | Love                                 |
| -------------------- | --------------------------- | ------------------------------------ |
| Está hecha de        | P y SV                      | SH                                   |
| Movimiento del suelo | Elipse en el plano vertical | Horizontal, perpendicular al avance  |
| Componentes          | Vertical y radial           | Transversal                          |
| Qué necesita         | Una superficie libre        | Una capa lenta sobre un medio rápido |

## Ondas de Rayleigh

Buscamos una onda que avance en $x$ con velocidad $c$ y se apague hacia abajo.
Ya conocemos ese comportamiento: es una onda evanescente. Si $c$ es menor que
$\beta$, también es menor que $\alpha$, y se apagan las dos, la P y la SV.

**Paso 1: escribe las dos partes.** Usa los potenciales, uno para la P y otro
para la SV:

$$
\phi = A\,e^{-qkz}e^{i(\omega t - kx)}, \qquad \psi = B\,e^{-skz}e^{i(\omega t - kx)}.
$$

Cada uno cumple su ecuación de onda. Al ponerlos en ella salen los dos ritmos de
decaimiento:

$$
q = \sqrt{1 - \frac{c^2}{\alpha^2}}, \qquad s = \sqrt{1 - \frac{c^2}{\beta^2}}.
$$

**Paso 2: el desplazamiento.** Se obtiene al derivar los potenciales:

$$
u_x = \frac{\partial\phi}{\partial x} - \frac{\partial\psi}{\partial z}, \qquad u_z = \frac{\partial\phi}{\partial z} + \frac{\partial\psi}{\partial x}.
$$

**Paso 3: la superficie libre.** En $z = 0$ la tracción es cero. Son dos
condiciones: una para $\sigma_{xz}$ y otra para $\sigma_{zz}$. Con la ley de
Hooke, cada una da una ecuación para $A$ y $B$:

$$
\begin{aligned}
2iq\,A - (1 + s^2)B &= 0, \\
(1 + s^2)A + 2is\,B &= 0.
\end{aligned}
$$

**Paso 4: una solución que no sea cero.** De la primera, $B = 2iqA/(1 + s^2)$.
En la segunda queda $(1 + s^2)^2A = 4qs\,A$. Si $A$ no es cero, y como $1 +
s^2 = 2 - c^2/\beta^2$,

$$
\left(2 - \frac{c^2}{\beta^2}\right)^2 = 4\sqrt{1 - \frac{c^2}{\alpha^2}}\sqrt{1 - \frac{c^2}{\beta^2}}. \tag{1}
$$

La única incógnita es $c$. Una P sola o una SV sola no pueden cumplir las dos
condiciones. Juntas, con esta velocidad, sí.

**Ejemplo.** En un sólido de Poisson, $\alpha^2 = 3\beta^2$. Llama $\xi =
c^2/\beta^2$, eleva (1) al cuadrado y divide entre $\xi$:

$$
\xi^3 - 8\xi^2 + \frac{56}{3}\xi - \frac{32}{3} = 0.
$$

Las raíces son 4, 3.155 y 0.845. Solo la última cumple $c < \beta$, y da $c =
0.919\,\beta$. La onda de Rayleigh es un poco más lenta que la S.

El valor exacto es $c = \beta\sqrt{2 - 2/\sqrt3}$. Tiene una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/Seismology/RayleighWave.lean),
revisada por computadora.

La frecuencia no aparece en (1). En un medio uniforme todos los periodos viajan
igual.

### La elipse

Con el valor de $B$ del paso 4, la parte real del desplazamiento es

$$
\begin{aligned}
u_x &= Ak\,\text{sen}(\omega t - kx)\left[e^{-0.85kz} - 0.58e^{-0.39kz}\right],\\
u_z &= Ak\cos(\omega t - kx)\left[-0.85e^{-0.85kz} + 1.47e^{-0.39kz}\right].
\end{aligned} \tag{2}
$$

Uno lleva un seno y el otro, un coseno. Cuando uno es máximo el otro es cero, y
cada punto recorre una elipse. En la superficie el eje vertical es 1.5 veces el
horizontal.

Sigue el punto $x = 0$. En $t = 0$ está en su punto más bajo, porque $z$ apunta
hacia abajo. Un cuarto de periodo después está adelante. Luego está arriba, y
después, atrás. Cuando pasa por arriba se mueve hacia la fuente. Este giro se
llama **retrógrado**, y es el contrario al de una rueda que avanza. A
$0.19\Lambda$ de profundidad el corchete de $u_x$ cambia de signo, y más abajo
el giro se invierte.

{{< svg src="rayleigh.typ" alt="Amplitud de los desplazamientos horizontal y vertical contra la profundidad en longitudes de onda. El horizontal se anula en 0.19 y cambia de signo. El vertical crece un poco y después decae. Los dos son pequeños a una longitud de onda." caption="Amplitudes de la onda de Rayleigh con la profundidad, en un sólido de Poisson." >}}

El movimiento llega hasta cerca de una longitud de onda. Un periodo largo tiene
una longitud de onda larga y siente la roca más profunda, que suele ser más
rápida. Por eso en la Tierra los periodos largos suelen viajar más rápido. Que
la velocidad dependa del periodo se llama **dispersión**.

## Ondas de Love

Una capa de espesor $h$ y velocidad $\beta_1$ está sobre un medio con $\beta_2 >
\beta_1$. Una SH que llega al fondo más allá del ángulo crítico se refleja por
completo, y en la superficie también. Queda atrapada en la capa.

**Paso 1: la capa.** La onda que sube y la que baja se suman y forman un coseno.
En la superficie no hay tracción, así que ahí la derivada en $z$ es cero:

$$
u_1 = \cos(\nu z)\,e^{i(\omega t - kx)}, \qquad \nu = \omega\sqrt{\frac{1}{\beta_1^2} - \frac{1}{c^2}}.
$$

**Paso 2: el medio de abajo.** La onda es evanescente:

$$
u_2 = C\,e^{-\gamma(z - h)}\,e^{i(\omega t - kx)}, \qquad \gamma = \omega\sqrt{\frac{1}{c^2} - \frac{1}{\beta_2^2}}.
$$

**Paso 3: el contacto, en $z = h$.** El desplazamiento continuo da $\cos\nu h =
C$. La tracción continua da $\mu_1\nu\,\text{sen}\,\nu h = \mu_2\gamma C$.
Divide la segunda entre la primera:

$$
\tan\nu h = \frac{\mu_2\gamma}{\mu_1\nu}, \qquad \beta_1 < c < \beta_2. \tag{3}
$$

El rango de $c$ es el que mantiene reales las dos raíces. Aquí la frecuencia no
se cancela: la onda de Love siempre se dispersa.

{{< svg src="love.typ" alt="Amplitud contra profundidad para dos periodos. Con 10 segundos el movimiento queda casi todo dentro de la corteza de 40 kilómetros. Con 60 segundos sigue siendo grande a más de 100 kilómetros." caption="Movimiento de la onda de Love con la profundidad. La línea horizontal es la base de la corteza del ejemplo." >}}

La figura muestra la razón. Con un periodo corto, casi todo el movimiento está
en la capa, y la onda va casi a $\beta_1$. Con uno largo, la mayor parte está
abajo y la onda va casi a $\beta_2$.

### Los sobretonos

La tangente se repite cada $\pi$, así que (3) puede tener varias soluciones para
una misma $\omega$. La primera es el **modo fundamental** y las otras son los
**sobretonos**. El sobretono $n$ aparece cuando $\nu h$ alcanza $n\pi$. El mayor
valor posible de $\nu$ se da con $c = \beta_2$. Con $\omega = 2\pi/T$, el
sobretono existe solo si

$$
T < \frac{2h}{n}\sqrt{\frac{1}{\beta_1^2} - \frac{1}{\beta_2^2}}. \tag{4}
$$

**Ejemplo.** Una corteza de 40 km con $\beta_1 = 3.9$ km/s y $\rho_1 = 2.8$
g/cm³ está sobre un manto con 4.6 km/s y 3.3 g/cm³. El primer sobretono existe
para periodos menores que 10.9 s. La ecuación (3) no se despeja: se prueba con
valores de $c$ hasta que los dos lados coinciden. El modo fundamental va a 3.98
km/s con $T = 10$ s, y a 4.50 km/s con $T = 60$ s.

## Velocidad de fase y de grupo

Si cada periodo viaja a su velocidad, ¿a qué velocidad viaja el paquete? Suma
dos ondas casi iguales. Llama $\omega$ y $k$ a los promedios de sus frecuencias
y de sus números de onda. Llama $\delta\omega$ y $\delta k$ a la **mitad** de
sus diferencias:

$$
\omega_1 = \omega + \delta\omega, \quad \omega_2 = \omega - \delta\omega, \qquad k_1 = k + \delta k, \quad k_2 = k - \delta k.
$$

La identidad $\cos(a + b) + \cos(a - b) = 2\cos a\cos b$ da

$$
\cos(\omega_1t - k_1x) + \cos(\omega_2t - k_2x) = 2\cos(\omega t - kx)\cos(\delta\omega\,t - \delta k\,x). \tag{5}
$$

El primer factor son las crestas. Van a la **velocidad de fase** $c = \omega/k$.
El segundo cambia despacio y es la **envolvente**, que agranda y achica las
crestas. Va a $\delta\omega/\delta k$, la **velocidad de grupo**.

{{< svg src="paquete.typ" alt="El mismo paquete de ondas en tres instantes. Una línea sigue el centro del paquete. Otra sigue una cresta, que empieza detrás del centro y termina delante." caption="Un paquete en tres instantes. La cresta marcada va más rápido que la envolvente. La diferencia está exagerada." >}}

Para escribirla con $c$, usa $\omega = ck$ y deriva el producto. Después cambia
$k$ por $2\pi/\Lambda$:

$$
U = \frac{d\omega}{dk} = c + k\frac{dc}{dk} = c - \Lambda\frac{dc}{d\Lambda}. \tag{6}
$$

La energía viaja con el grupo. En la Tierra $c$ suele crecer con $\Lambda$, así
que $U < c$: las crestas nacen atrás del paquete, lo recorren y mueren adelante.

{{< svg src="dispersion.typ" alt="Velocidades de fase y de grupo de la onda de Love contra el periodo. La de fase sube de 3.9 a 4.5 kilómetros por segundo. La de grupo está siempre debajo y tiene un mínimo cerca de 15 segundos." caption="Modo fundamental de Love para la corteza del ejemplo." >}}

### Cómo se miden

Para $U$ basta una estación. Lee en el registro el periodo de cada tramo y
divide la distancia entre el tiempo de viaje, es decir, la hora de llegada menos
la hora del sismo.

**Ejemplo.** Un sismo frente a California se registra en Nueva York, a 4200 km.
Las ondas de 45 s tardan 1145 s. Entonces $U = 3.7$ km/s. El modelo de la figura
da casi 4.2 km/s para ese periodo. La medida dice que la roca de ese camino es
más lenta que la del modelo, y hay que cambiarlo. Así se busca el perfil
$\beta(z)$.

Para $c$ hacen falta dos estaciones sobre el mismo camino y seguir una cresta de
una a otra. El riesgo es confundir una cresta con la siguiente.

**Ejemplo.** Entre dos estaciones a 400 km, la onda de 25 s se retrasa 0.21 de
ciclo más un número entero de ciclos que no se ve. Con 3, 4 o 5 ciclos enteros,
$c$ sería 4.98, 3.80 o 3.07 km/s. Solo el segundo valor es razonable.

Con estas curvas se sabe que la litosfera oceánica vieja es más rápida que la
joven. También sirve el ruido: al correlacionar meses de registro de dos
estaciones aparece la onda que viajaría de una a la otra.

## Tsunamis

Un tsunami también se dispersa, aunque poco. Empieza por el caso simple, una ola
mucho más larga que la profundidad $d$. Llama $\zeta(x,t)$ a la altura del agua
y $w(x,t)$ a su velocidad horizontal, igual de arriba abajo.

**La fuerza.** Donde el agua está más alta hay más presión, y el agua acelera
hacia donde está más baja:

$$
\frac{\partial w}{\partial t} = -g\frac{\partial\zeta}{\partial x}.
$$

**La masa.** Si por un lado entra más agua de la que sale por el otro, el nivel
sube:

$$
\frac{\partial\zeta}{\partial t} = -d\,\frac{\partial w}{\partial x}.
$$

Deriva la segunda en el tiempo y usa la primera:

$$
\frac{\partial^2\zeta}{\partial t^2} = gd\,\frac{\partial^2\zeta}{\partial x^2}.
$$

Es la ecuación de la cuerda, con $c = \sqrt{gd}$. Si la ola no es tan larga, la
ley completa es $\omega^2 = gk\tanh(kd)$, con dos límites:

- **Agua poco profunda**, $\Lambda\gg d$. Aquí $\tanh(kd)\approx kd$ y $c = U =
  \sqrt{gd}$. No hay dispersión.
- **Agua profunda**, $\Lambda\ll d$. Aquí $\tanh(kd)\approx1$, $c = \sqrt{g/k}$
  y $U = c/2$.

**Ejemplo.** Con $d = 4000$ m, $c = 198$ m/s, unos 713 km/h. Cruza 10 000 km en
14.0 h. Un tsunami mide cientos de kilómetros y está cerca del primer límite,
pero no del todo. En ese viaje, sus ondas de 10 minutos llegan unos 19 minutos
después que las más largas.

Al acercarse a la costa la ola frena. Con 50 m de agua va a 80 km/h. El flujo de
energía es proporcional a $\zeta^2\sqrt{gd}$ y se conserva, así que la altura
crece como $d^{-1/4}$. De 4000 a 50 m, crece 3.0 veces.

## Preguntas

**1.** Muestra que $u_x$ de Rayleigh se anula a $0.19\Lambda$.

{{< details "Solución" >}}

De (2), $e^{-0.85kz} = 0.58e^{-0.39kz}$. Entonces $0.46kz = -\ln0.58$ y $kz =
1.18$. Con $k = 2\pi/\Lambda$, $z = 0.19\Lambda$.

{{< /details >}}

**2.** Una onda de Love llega desde el oeste. ¿Qué componente la registra?

{{< details "Solución" >}}

La onda avanza hacia el este y el suelo se mueve de lado, en horizontal. La
registra el componente norte-sur.

{{< /details >}}

**3.** En la figura, $U$ tiene un mínimo. ¿Qué se ve en el sismograma?

{{< details "Solución" >}}

El tiempo de viaje es $x/U(T)$. En el mínimo de $U$ su derivada con respecto a
$T$ es cero: un rango de periodos tarda casi lo mismo. Se suman en un paquete
grande al final del tren de ondas. Se llama **fase de Airy**.

{{< /details >}}

**4.** Dos ondas de Love de 20 y 22 s viajan a 3.786 y 3.831 km/s. ¿A qué
velocidad va el paquete que forman?

{{< details "Solución" >}}

Con $\omega = 2\pi/T$, las frecuencias son 0.31416 y 0.28560 rad/s. Con $k =
\omega/c$, los números de onda son 0.08298 y 0.07455 km⁻¹. La razón de las
diferencias es $U = 3.39$ km/s, más lenta que las dos ondas.

{{< /details >}}

**5.** El ruido de una ciudad es una onda de Rayleigh de 1 s que va a 2 km/s.
¿Ayuda poner el sismómetro en un pozo de 200 m?

{{< details "Solución" >}}

$\Lambda = 2$ km, así que el pozo llega a $0.1\Lambda$. De (2), el movimiento
horizontal baja al 32 % del que hay en la superficie. El vertical sube un 5 %.
El pozo ayuda en los horizontales y no en el vertical.

{{< /details >}}
