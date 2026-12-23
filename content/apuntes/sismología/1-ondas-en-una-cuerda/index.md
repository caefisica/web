---
title: "Ondas en una cuerda"
description:
  "Una cuerda tensa muestra, con una sola fuerza, casi todo lo que hacen las
  ondas sísmicas: viajar, reflejarse, llevar energía y vibrar en modos."
lead:
  "Una cuerda tensa muestra, con una sola fuerza, casi todo lo que hacen las
  ondas sísmicas: viajar, reflejarse, llevar energía y vibrar en modos."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 10
types: ["física"]
---

Dentro de la Tierra una onda se mueve en tres dimensiones y la roca responde con
varias fuerzas a la vez. Conviene empezar por algo que se dibuja en una hoja:
una cuerda tensa. Las ideas de este capítulo vuelven en todos los demás. Este
capítulo sigue la clase 2.

## Qué queremos describir

La cuerda en reposo está sobre el eje $x$. Al pulsarla, cada punto sube o baja.
Llama $u(x,t)$ a la altura del punto $x$ en el instante $t$. Es una función de
dos variables, así que tiene dos derivadas distintas:

- $\partial u/\partial x$ deja quieto el tiempo. Es la **pendiente** de la
  cuerda en una foto.
- $\partial u/\partial t$ deja quieto el punto. Es la **velocidad** con que ese
  punto sube o baja.

La segunda derivada $\partial^2u/\partial t^2$ es la aceleración del punto, y
$\partial^2u/\partial x^2$ dice cómo cambia la pendiente a lo largo de la
cuerda, es decir, cuánto se curva.

## La ecuación de onda

Buscamos la ley que une esas derivadas. Es la segunda ley de Newton para un
trozo pequeño de cuerda, entre $x$ y $x + dx$.

{{< svg src="trozo.typ" alt="Un trozo curvo de cuerda entre x y x más dx. En cada extremo tira una tensión tau a lo largo de la cuerda. A la izquierda forma un ángulo pequeño con la horizontal y a la derecha, uno mayor." caption="La tensión tira de los dos extremos. Como los ángulos son distintos, queda una fuerza neta hacia arriba." >}}

**Paso 1: la fuerza.** La cuerda tira de cada extremo con la tensión $\tau$. En
el extremo derecho tira hacia arriba con $\tau\,\text{sen}\,\theta_2$ y en el
izquierdo, hacia abajo con $\tau\,\text{sen}\,\theta_1$. La fuerza vertical neta
es

$$
F = \tau\,\text{sen}\,\theta_2 - \tau\,\text{sen}\,\theta_1.
$$

**Paso 2: ángulos pequeños.** Si la cuerda se aparta poco de la recta,
$\text{sen}\,\theta\approx\tan\theta$, y la tangente del ángulo es la pendiente:

$$
F = \tau\left[\frac{\partial u}{\partial x}(x + dx) - \frac{\partial u}{\partial x}(x)\right].
$$

**Paso 3: la diferencia de pendientes.** Lo que cambia una cantidad entre $x$ y
$x + dx$ es su derivada por $dx$. Aquí la cantidad ya es una derivada, y por eso
aparece la segunda:

$$
F = \tau\,\frac{\partial^2u}{\partial x^2}\,dx.
$$

Un trozo recto e inclinado no recibe fuerza neta. Solo la recibe un trozo curvo.

**Paso 4: masa por aceleración.** Con $\rho$ la masa por unidad de longitud, el
trozo tiene masa $\rho\,dx$. Iguala $F$ a $\rho\,dx\,\partial^2u/\partial t^2$ y
cancela $dx$:

$$
\frac{\partial^2u}{\partial x^2} = \frac{1}{v^2}\frac{\partial^2u}{\partial t^2}, \qquad v = \sqrt{\frac{\tau}{\rho}}. \tag{1}
$$

Esta es la **ecuación de onda**. La tensión devuelve la cuerda a su sitio y la
masa se resiste a moverse. Por eso más tensión da una onda más rápida y más
masa, una más lenta. En la roca pasará lo mismo: la rigidez hace de $\tau$.

**Ejemplo.** Una cuerda de guitarra tiene 72 N de tensión y pesa 0.40 gramos por
metro. En unidades del SI, $\rho = 4.0\times10^{-4}$ kg/m y $v =
\sqrt{72/(4.0\times10^{-4})} = 424$ m/s.

## Por qué la solución viaja

Toma cualquier forma $f$ y escribe $u(x,t) = f(x - vt)$. Para ver que cumple
(1), llama $s = x - vt$ y usa la regla de la cadena. Al derivar con respecto a
$x$, $\partial s/\partial x = 1$. Al derivar con respecto a $t$, $\partial
s/\partial t = -v$. Dos veces cada una:

$$
\frac{\partial^2u}{\partial x^2} = f''(s), \qquad \frac{\partial^2u}{\partial t^2} = (-v)^2f''(s) = v^2f''(s).
$$

La segunda es $v^2$ veces la primera, que es lo que pide (1). Nada se dijo de
$f$: sirve cualquier forma.

¿Y por qué viaja? El valor $f(s)$ es el mismo mientras $s$ no cambie. Si pasa un
tiempo $\Delta t$, $s$ se conserva cuando $x$ aumenta $v\,\Delta t$. La forma
completa se corre a la derecha con velocidad $v$, sin deformarse. Con $f(x +
vt)$ se corre a la izquierda.

{{< svg src="pulso.typ" alt="Tres fotos de una cuerda, una debajo de otra. El mismo pulso aparece cada vez más a la derecha." caption="Tres fotos del mismo pulso. La cuerda sube y baja en cada punto. Lo que avanza es la forma." >}}

Un punto de la cuerda no avanza con la onda. Sube, baja y se queda donde estaba.

La ecuación (1) es **lineal**: si $u_1$ y $u_2$ la cumplen, $u_1 + u_2$ también.
Dos pulsos que se cruzan se suman mientras coinciden y luego siguen como si
nada. Esto es la **superposición**.

## La onda armónica

La forma más útil es un coseno:

$$
u(x,t) = A\cos(\omega t - kx). \tag{2}
$$

$A$ es la **amplitud**. Los otros dos números dicen con qué rapidez cambia el
ángulo del coseno, que se llama **fase**.

- Quédate en un punto y mira pasar el tiempo. El coseno se repite cuando $\omega
  t$ crece $2\pi$. Ese tiempo es el **periodo**, $T = 2\pi/\omega$.
- Toma una foto y recorre la cuerda. El coseno se repite cuando $kx$ crece
  $2\pi$. Esa distancia es la **longitud de onda**, $\Lambda = 2\pi/k$.

Una cresta tiene fase constante. Si $\omega t - kx$ no cambia, entonces
$\omega\,dt = k\,dx$, y la cresta avanza con $dx/dt = \omega/k$. Esa es la
velocidad $v$.

| Cantidad           | En el tiempo      | Cantidad         | En el espacio      |
| ------------------ | ----------------- | ---------------- | ------------------ |
| Periodo            | $T$ (s)           | Longitud de onda | $\Lambda$ (m)      |
| Frecuencia         | $f = 1/T$ (Hz)    |                  |                    |
| Frecuencia angular | $\omega = 2\pi f$ | Número de onda   | $k = 2\pi/\Lambda$ |

Las dos columnas se unen con la velocidad:

$$
v = \frac{\omega}{k} = \frac{\Lambda}{T} = f\Lambda. \tag{3}
$$

**Ejemplo.** Una onda sísmica de 0.5 Hz viaja a 8 km/s. Su periodo es $1/0.5 =
2$ s. En ese tiempo avanza $\Lambda = 8\times2 = 16$ km, y $k = 2\pi/16 = 0.39$
km⁻¹.

Una onda real no es un coseno infinito. Pero cualquier pulso se puede armar como
una suma de cosenos de distintas frecuencias, y por la superposición basta saber
qué hace cada uno.

### La forma compleja

Como $e^{i\varphi} = \cos\varphi + i\,\text{sen}\,\varphi$, la onda (2) es la
parte real de

$$
u = A\,e^{i(\omega t - kx)}.
$$

Se usa porque derivar una exponencial solo la multiplica: $\partial/\partial t$
da un factor $i\omega$ y $\partial/\partial x$, un factor $-ik$. Haz la cuenta
con la exponencial y toma la parte real al final.

## Una cuerda con dos partes

La Tierra tiene capas. El caso más simple es una cuerda hecha de dos, unidas en
$x = 0$, con densidades $\rho_1$ y $\rho_2$. La tensión $\tau$ es la misma en
las dos: si no lo fuera, la unión saldría disparada a un lado.

Una onda de amplitud $A$ llega por la izquierda. Una parte se refleja, con
amplitud $B$, y otra pasa, con amplitud $C$:

$$
\begin{aligned}
u_1 &= A\,e^{i(\omega t - k_1x)} + B\,e^{i(\omega t + k_1x)}, \\
u_2 &= C\,e^{i(\omega t - k_2x)}.
\end{aligned}
$$

El signo $+$ de la segunda exponencial dice que esa onda va hacia la izquierda.
Las tres comparten $\omega$, porque la unión sube y baja a un solo ritmo.
Conocemos $A$ y faltan $B$ y $C$, así que hacen falta dos condiciones.

**Primera: la cuerda no se rompe.** En $x = 0$ los dos lados tienen la misma
altura. Las exponenciales valen lo mismo y se cancelan:

$$
A + B = C.
$$

**Segunda: la unión no pesa.** Una fuerza neta sobre un punto sin masa le daría
una aceleración infinita. La fuerza vertical, $\tau\,\partial u/\partial x$,
tiene que ser igual a los dos lados. Al derivar bajan los factores $-ik_1$,
$+ik_1$ y $-ik_2$:

$$
\tau k_1(A - B) = \tau k_2C.
$$

Escribe $\tau k$ con la densidad. Como $\tau = \rho v^2$ y $k = \omega/v$,
resulta $\tau k = \omega\rho v$. El factor $\omega$ se cancela y queda

$$
Z_1(A - B) = Z_2C, \qquad Z = \rho v. \tag{4}
$$

$Z$ es la **impedancia**: dice cuánta fuerza cuesta mover la cuerda a una
velocidad dada.

Ahora resuelve. Pon $C = A + B$ en (4): $Z_1A - Z_1B = Z_2A + Z_2B$. Junta los
términos con $B$ y divide entre $A$:

$$
R = \frac{B}{A} = \frac{Z_1 - Z_2}{Z_1 + Z_2}, \qquad T = \frac{C}{A} = 1 + R = \frac{2Z_1}{Z_1 + Z_2}. \tag{5}
$$

$R$ es el **coeficiente de reflexión** y $T$, el de **transmisión**. Míralos en
los casos extremos:

| Caso                          | $R$      | Qué se ve                               |
| ----------------------------- | -------- | --------------------------------------- |
| Las dos partes son iguales    | $0$      | No hay reflexión                        |
| La segunda es más pesada      | Negativo | El reflejo vuelve invertido             |
| Extremo fijo ($Z_2\to\infty$) | $-1$     | Vuelve todo, invertido                  |
| La segunda es más ligera      | Positivo | El reflejo vuelve sin invertirse        |
| Extremo libre ($Z_2 = 0$)     | $+1$     | Vuelve todo, y el extremo sube el doble |

{{< svg src="union.typ" alt="Dos fotos de una cuerda con una unión en el centro. Antes, un pulso hacia arriba llega desde la izquierda. Después, un pulso más bajo e invertido vuelve por la izquierda y otro, hacia arriba y más angosto, sigue por la derecha." caption="Un pulso llega a una cuerda con el triple de impedancia y un tercio de la velocidad. Se refleja invertido y pasa más angosto." >}}

**Ejemplo.** Si $Z_2 = 3Z_1$, entonces $R = (1 - 3)/(1 + 3) = -0.5$ y $T = 0.5$.
Si la onda llega por el otro lado, los papeles se cambian: $R = +0.5$ y $T =
1.5$. La onda que pasa es más alta que la que llegó. ¿Se creó energía?

El pulso transmitido también cambia de largo. El frente entra y avanza a $v_2$
mientras la cola todavía viaja a $v_1$. Como $\omega$ es la misma, $\Lambda_2 =
\Lambda_1v_2/v_1$: en la cuerda lenta, la onda se acorta.

## La energía

Un trozo $dx$ guarda dos energías.

**Cinética.** Es $\frac{1}{2}mv^2$ con la masa $\rho\,dx$ y la velocidad del
trozo:

$$
dK = \frac{1}{2}\rho\left(\frac{\partial u}{\partial t}\right)^2dx.
$$

**Potencial.** Es la tensión por lo que se estira el trozo. Inclinado mide
$\sqrt{dx^2 + du^2}$. Para $a$ pequeño, $\sqrt{1 + a^2}\approx1 +
\frac{1}{2}a^2$, así que se estiró $\frac{1}{2}(\partial u/\partial x)^2dx$ y

$$
dU = \frac{1}{2}\tau\left(\frac{\partial u}{\partial x}\right)^2dx.
$$

Pon la onda (2). Las derivadas son $-\omega A\,\text{sen}(\omega t - kx)$ y
$kA\,\text{sen}(\omega t - kx)$. El promedio de un seno al cuadrado en un ciclo
completo es $\frac{1}{2}$, porque $\text{sen}^2$ y $\cos^2$ suman 1 y promedian
lo mismo. Queda, por unidad de longitud,

$$
\bar K = \frac{1}{4}\rho\omega^2A^2, \qquad \bar U = \frac{1}{4}\tau k^2A^2 = \frac{1}{4}\rho\omega^2A^2.
$$

Son iguales, porque $\tau k^2 = \rho v^2k^2 = \rho\omega^2$. La suma es
$\frac{1}{2}\rho\omega^2A^2$. Esa energía avanza a la velocidad $v$, y lo que
cruza un punto cada segundo es el **flujo**:

$$
\bar F = \frac{1}{2}\rho v\,\omega^2A^2 = \frac{1}{2}Z\omega^2A^2. \tag{6}
$$

Crece con el cuadrado de la amplitud y también con la impedancia. Ahí está la
respuesta a la pregunta anterior. Lo que llega a la unión tiene que ser lo que
sale:

$$
Z_1A^2 = Z_1B^2 + Z_2C^2 \quad\Rightarrow\quad R^2 + \frac{Z_2}{Z_1}T^2 = 1. \tag{7}
$$

**Ejemplo.** De la cuerda pesada a la ligera, $R = 0.5$, $T = 1.5$ y $Z_2/Z_1 =
1/3$. Se refleja $0.5^2 = 25$ % de la energía y pasa $1.5^2/3 = 75$ %. La onda
transmitida es más alta, pero mueve una cuerda más ligera. La amplitud no se
conserva. La energía, sí.

Los coeficientes de (5) y la conservación de (7) tienen una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/Seismology/WaveReflection.lean),
revisada por computadora.

Por lo mismo, una onda sísmica crece al pasar de roca dura a suelo blando, que
tiene poca impedancia. Ahí se cae más lo que se construye.

## Los modos normales

Fija ahora la cuerda en $x = 0$ y en $x = L$. La onda rebota en los extremos y
se suma consigo misma. Hay otra forma de verlo: busca los movimientos en que
toda la cuerda oscila a un solo ritmo, $u = U(x)\cos\omega t$.

Pon eso en (1). Las dos derivadas de $\cos\omega t$ dan $-\omega^2\cos\omega t$,
y el coseno se cancela:

$$
\frac{d^2U}{dx^2} = -\frac{\omega^2}{v^2}U.
$$

Una función cuya segunda derivada es ella misma con signo menos es un seno o un
coseno. El extremo $U(0) = 0$ descarta el coseno: $U = \text{sen}(\omega x/v)$.
El otro extremo pide $\text{sen}(\omega L/v) = 0$, y el seno solo se anula en
múltiplos de $\pi$. Solo sirven las frecuencias

$$
\omega_n = \frac{n\pi v}{L}, \qquad U_n(x) = \text{sen}\frac{n\pi x}{L}, \qquad n = 1, 2, 3, \ldots \tag{8}
$$

Son los **modos normales**. En el modo $n$ caben $n$ medias longitudes de onda
en la cuerda.

{{< svg src="modos.typ" alt="Los tres primeros modos de una cuerda fija en los extremos, con una, dos y tres medias ondas. La línea punteada es la posición opuesta." caption="Los tres primeros modos. Cada punto oscila entre la línea continua y la punteada. Los nodos no se mueven." >}}

**Ejemplo.** La cuerda de guitarra de antes mide 65 cm entre los apoyos. Su modo
más grave tiene $f_1 = v/2L = 424/1.30 = 326$ Hz, muy cerca de la nota mi. Los
siguientes son 653 y 979 Hz, el doble y el triple.

Los extremos eligen las frecuencias. La Tierra también es un cuerpo finito y
también tiene las suyas, con [periodos de hasta 54
minutos]({{< relref "/apuntes/sismología/6-modos-normales" >}}).

### Ondas y modos son lo mismo

Cualquier movimiento de la cuerda es una suma de modos:

$$
u(x,t) = \sum_n A_n\,\text{sen}\frac{n\pi x}{L}\cos\omega_nt.
$$

Si la pulsas en un punto, muchos modos empiezan a la vez. Lejos de ese punto se
cancelan entre sí y cerca se suman. El pulso que viaja es esa suma. Puedes
describir la cuerda con ondas, y medir cuánto tardan, o con modos, y medir a qué
frecuencias suena. Las dos cosas te dan $v$.

El punto donde la pulsas importa. $A_n$ es proporcional a $\text{sen}(n\pi
x_s/L)$, con $x_s$ ese punto. Si cae en un nodo del modo $n$, ese modo no suena.
En la Tierra, un sismo muy profundo casi no mueve las ondas que viven cerca de
la superficie.

## Preguntas

**1.** Un pulso tiene la forma $u = 2e^{-(x - 3t)^2}$, en centímetros y
segundos. ¿Hacia dónde va, con qué velocidad y cuánto sube como máximo un punto
de la cuerda?

{{< details "Solución" >}}

Depende solo de $x - 3t$, así que va a la derecha a 3 cm/s. La exponencial vale
como mucho 1, cuando $x = 3t$. Cada punto sube 2 cm al pasar la cresta.

{{< /details >}}

**2.** Dos cuerdas con 50 N de tensión tienen densidades de $3.5\times10^{-3}$ y
$5\times10^{-4}$ kg/m. Por la primera llega una onda de 1 mm de amplitud y 5 cm
de longitud de onda. Halla las amplitudes reflejada y transmitida, la longitud
de onda en la segunda cuerda y la potencia en cada onda.

{{< details "Solución" >}}

**Velocidades.** Con $v = \sqrt{\tau/\rho}$ salen 119.5 y 316.2 m/s.

**Impedancias.** Con $Z = \rho v$ salen 0.418 y 0.158 kg/s.

**Amplitudes.** De (5), $R = 0.451$ y $T = 1.451$. La reflejada mide 0.451 mm y
la transmitida, 1.451 mm.

**Longitud de onda.** La frecuencia no cambia, así que $\Lambda_2 =
5(316.2/119.5) = 13.2$ cm.

**Potencia.** $\omega = 2\pi v_1/\Lambda_1 = 15020$ rad/s. De (6) llegan 47.2 W.
Se reflejan $47.2R^2 = 9.6$ W y pasan los 37.6 W que faltan. La onda transmitida
es más alta y lleva menos energía que la incidente.

{{< /details >}}

**3.** Pulsas una cuerda justo en el centro. ¿Qué modos no suenan?

{{< details "Solución" >}}

Con $x_s = L/2$, $A_n$ es proporcional a $\text{sen}(n\pi/2)$, que vale cero si
$n$ es par. Los modos 2, 4, 6… tienen un nodo en el centro y quedan callados.

{{< /details >}}

**4.** Una onda de amplitud $A$ llega al extremo libre de una cuerda. ¿Cuánto se
mueve ese extremo?

{{< details "Solución" >}}

$2A$. Con $R = +1$, la onda que llega y la que vuelve coinciden en el extremo y
se suman. La superficie de la Tierra es un extremo libre: un sismómetro en el
suelo registra más movimiento que uno enterrado.

{{< /details >}}
