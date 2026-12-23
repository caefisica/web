---
title: "Electricidad y Magnetismo: práctica calificada 2, 2020-II"
layout: "exam"
exam: "Práctica calificada 2"
semester: "2020-II"
original: "https://drive.google.com/file/d/1VoO0CbaecMo48Qtt464uMCc4G5IEz-nN/view"
date: 2026-12-22
draft: false
math: true
---

En las soluciones, $k = 1/(4\pi\varepsilon_0)$.

## Problema 1

(2 puntos) En la figura se tiene la sección transversal de una esfera conductora
de radio $R$ y un plano conductor de longitud $L$ y espesor $d$. La esfera está
cargada positivamente con una carga $Q$, y el plano tiene una carga $-Q$. Trazar
como mínimo 6 superficies equipotenciales de este sistema de conductores.

{{< svg src="esfera-y-plano.typ" alt="Esfera conductora de radio R con carga +Q a la izquierda y placa conductora vertical de longitud L y espesor d con carga -Q a la derecha" >}}

{{< details "Solución" >}}

Tres reglas bastan para hacer el dibujo a mano:

- La superficie de cada conductor es una equipotencial. Las equipotenciales
  cercanas copian la forma del conductor: círculos alrededor de la esfera y
  curvas alargadas alrededor de la placa.
- Entre los dos conductores, las curvas pasan poco a poco de una forma a la
  otra.
- Dos equipotenciales de distinto potencial nunca se cortan. Están más juntas
  donde el campo es más intenso, en la zona entre los conductores.

La figura muestra las equipotenciales calculadas al resolver la ecuación de
Laplace con la esfera y una placa circular, vistas en un corte por el eje. Las
curvas alrededor de la esfera tienen potencial positivo y las de la placa,
negativo. La curva abierta del centro es la de potencial cero.

{{< svg src="equipotenciales.typ" alt="Equipotenciales cerradas alrededor de la esfera y alrededor de la placa, con una curva abierta entre ambas" >}}

{{< /details >}}

## Problema 2

(3 puntos) Se tienen cuatro cargas colocadas sobre un segmento de recta,
espaciadas uniformemente.

- a) Calcular la energía electrostática del sistema.
- b) Si se desplaza la carga 3 una distancia $d/2$ hacia la izquierda,
  manteniendo fijas las demás cargas, ¿es más estable la distribución anterior o
  esta nueva distribución?

{{< svg src="cuatro-cargas.typ" alt="Cuatro cargas en línea, separadas una distancia d: q, -q, q y -q, numeradas del 1 al 4" >}}

{{< details "Solución" >}}

La energía es la suma de $kq_iq_j/r_{ij}$ sobre los seis pares.

**a)** Hay tres pares vecinos de signo opuesto a distancia $d$, dos pares del
mismo signo a $2d$ y un par de signo opuesto a $3d$:

$$
U = \frac{kq^2}{d}\left(-3+\frac22-\frac13\right) = -\frac{7kq^2}{3d}
$$

**b)** La carga 3 queda a $3d/2$ de la carga 1, a $d/2$ de la 2 y a $3d/2$ de
la 4. Los pares 1-2, 1-4 y 2-4 no cambian:

$$
U' = \frac{kq^2}{d}\left(-1-\frac13+\frac12+\frac23-2-\frac23\right) = -\frac{17kq^2}{6d}
$$

Como $U' = -2{,}83\,kq^2/d$ es menor que $U = -2{,}33\,kq^2/d$, **la nueva
distribución es más estable**: hace falta más trabajo para separar sus cargas.

{{< /details >}}

## Problema 3

(3 puntos) Un disco de radio $R$ tiene una densidad superficial de carga no
uniforme $Ar^2$, donde $A$ es una constante y $r$ se mide desde el centro del
disco hasta un punto en la superficie del disco. Encuentre (por integración
directa) el potencial eléctrico en $P$.

{{< svg src="disco.typ" alt="Disco de radio R con un anillo de radio r y ancho dr. El punto P está en el eje, a distancia x del centro" >}}

{{< details "Solución" >}}

El anillo de radio $r$ y ancho $dr$ tiene carga $dq = Ar^2\,2\pi r\,dr$. Todos
sus puntos están a la misma distancia $\sqrt{r^2+x^2}$ de $P$:

$$
V = k\int\frac{dq}{\sqrt{r^2+x^2}} = \frac{A}{2\varepsilon_0}\int_0^R\frac{r^3\,dr}{\sqrt{r^2+x^2}}
$$

Con $u = \sqrt{r^2+x^2}$ se tiene $r\,dr = u\,du$ y $r^2 = u^2-x^2$:

$$
V = \frac{A}{2\varepsilon_0}\int_x^{\sqrt{R^2+x^2}}(u^2-x^2)\,du = \frac{A}{2\varepsilon_0}\left[\frac{u^3}{3}-x^2u\right]_x^{\sqrt{R^2+x^2}}
$$

Al evaluar los límites queda

$$
V = \frac{A}{6\varepsilon_0}\left[(R^2-2x^2)\sqrt{R^2+x^2}+2x^3\right]
$$

En el centro del disco, $x = 0$ y $V = AR^3/(6\varepsilon_0)$.

{{< /details >}}

## Problema 4

(3 puntos) En la figura se tiene $V = 12$ V, $C_1 = C_5 = C_6 = 6$ µF y $C_2 =
C_3 = C_4 = 4$ µF. Calcular:

- a) la carga neta almacenada sobre los condensadores.
- b) la carga del capacitor 4.

{{< svg src="condensadores.typ" alt="Batería V en serie con C1, con el grupo en paralelo C2, C3 y C4, y con el grupo en paralelo C5 y C6" >}}

{{< details "Solución" >}}

**a)** $C_2$, $C_3$ y $C_4$ están en paralelo y suman 12 µF. $C_5$ y $C_6$ están
en paralelo y también suman 12 µF. Los dos grupos quedan en serie con $C_1$:

$$
\frac{1}{C_{eq}} = \frac16+\frac1{12}+\frac1{12} = \frac13, \qquad C_{eq} = 3\ \text{μF}
$$

La carga que entrega la batería es

$$
Q = C_{eq}V = (3\ \text{μF})(12\ \text{V}) = 36\ \text{μC}
$$

**b)** Los 36 µC pasan por el grupo de $C_2$, $C_3$ y $C_4$. Las tres
capacidades son iguales y se los reparten por igual:

$$
Q_4 = \frac{36}{3} = 12\ \text{μC}
$$

{{< /details >}}

## Problema 5

(3 puntos) La figura muestra una porción de un potencial bidimensional ($E_z =
0$). Las líneas de la cuadrícula tienen una separación de 1 mm en el campo real.
Trazar líneas de campo eléctrico y determinar de manera aproximada los valores
para $\vec E$ en coordenadas cartesianas en los puntos:

- a) $a$
- b) $b$
- c) $c$

{{< svg src="../examen-final-2020-II/mapa.typ" alt="Equipotenciales de 102 a 112 voltios sobre una cuadrícula de 1 mm. El potencial crece hacia arriba. El punto a está sobre la curva de 104 V, b sobre la de 106 V y c entre las de 106 y 108 V" >}}

{{< details "Solución" >}}

**Líneas de campo.** Cortan a las equipotenciales en ángulo recto y van del
potencial mayor al menor. Aquí bajan desde la curva de 112 V hacia la de 102 V.

{{< svg src="../examen-final-2020-II/mapa-campo.typ" alt="El mismo mapa con ocho líneas de campo que bajan y cortan las equipotenciales en ángulo recto" >}}

**Valores.** En cada punto se usa $\vec E = -\vec\nabla V$. La magnitud es el
cambio de potencial dividido entre la distancia medida en la perpendicular a las
curvas. Por ejemplo, cerca de $a$ las curvas de 102 V y 106 V están separadas
unos 3,7 mm:

$$
E_a \approx \frac{106-102}{3{,}7\ \text{mm}} \approx 1{,}1\ \text{V/mm} = 1{,}1\ \text{kV/m}
$$

Un ajuste suave del potencial a las curvas de la figura da valores un poco más
precisos:

| Punto | $E_x$ (kV/m) | $E_y$ (kV/m) | $E$ (kV/m) |
| ----- | ------------ | ------------ | ---------- |
| $a$   | −0,05        | −1,04        | 1,0        |
| $b$   | −0,65        | −0,72        | 1,0        |
| $c$   | −0,53        | −0,68        | 0,9        |

En $a$ el campo apunta casi recto hacia abajo. En $b$ y en $c$ apunta hacia
abajo y a la izquierda. Son lecturas de una figura, con un error de alrededor
del 10 %.

{{< /details >}}

## Problema 6

(3 puntos)

- (a) Un cascarón cilíndrico cargado uniformemente, sin tapas en los extremos,
  tiene carga total $Q$, radio $R$ y longitud $L$. Determine el potencial
  eléctrico en un punto a una distancia $x$ del extremo derecho del cilindro,
  como se muestra en la figura.
- (b) Resolver el mismo problema para un cilindro sólido.

{{< svg src="cilindro.typ" alt="Cilindro de radio R y longitud L. El punto está sobre el eje, a distancia x del extremo derecho" >}}

{{< details "Solución" >}}

**(a)** El cascarón se divide en anillos de ancho $du$ y carga $dq = Q\,du/L$.
Si $u$ es la distancia del centro del anillo al punto, $u$ va de $x$ a $x+L$, y
todo el anillo está a distancia $\sqrt{u^2+R^2}$:

$$
V = \frac{kQ}{L}\int_x^{x+L}\frac{du}{\sqrt{u^2+R^2}}
$$

$$
V = \frac{kQ}{L}\ln\left[\frac{x+L+\sqrt{(x+L)^2+R^2}}{x+\sqrt{x^2+R^2}}\right]
$$

**(b)** El cilindro sólido se divide en discos de carga $dq = Q\,du/L$. El
potencial de un disco uniforme en su eje es

$$
dV = \frac{2k\,dq}{R^2}\left(\sqrt{u^2+R^2}-u\right)
$$

Se suma sobre todos los discos:

$$
V = \frac{2kQ}{R^2L}\int_x^{x+L}\left(\sqrt{u^2+R^2}-u\right)du
$$

La integral es directa:

$$
V = \frac{kQ}{R^2L}\left[u\sqrt{u^2+R^2}+R^2\ln\left(u+\sqrt{u^2+R^2}\right)-u^2\right]_x^{x+L}
$$

Lejos del cilindro, las dos expresiones tienden a $kQ/x$, el potencial de una
carga puntual.

{{< /details >}}

## Problema 7

(3 puntos) Resolver el problema anterior, calculando el potencial del cilindro
sólido en cualquier punto del espacio.

{{< details "Solución" >}}

Fuera del eje no hay una fórmula cerrada con funciones elementales. El resultado
se deja como una integral doble.

**Un anillo.** Sea $\rho$ la distancia del punto al eje y $\zeta$ su distancia,
medida a lo largo del eje, desde el extremo derecho. El potencial de un anillo
de radio $s$ y carga $dq$, a distancia axial $h$ del punto, es

$$
dV = \frac{2k\,dq}{\pi}\,\frac{K(m)}{\sqrt{(\rho+s)^2+h^2}}, \qquad m = \frac{4\rho s}{(\rho+s)^2+h^2}
$$

donde $K$ es la integral elíptica completa de primera especie:

$$
K(m) = \int_0^{\pi/2}\frac{d\phi}{\sqrt{1-m\,\operatorname{sen}^2\phi}}
$$

**El cilindro.** Un anillo de radio $s$, ancho $ds$ y espesor $dz'$, situado a
una distancia $z'$ del extremo derecho, tiene

$$
dq = \frac{Q}{\pi R^2L}\,2\pi s\,ds\,dz', \qquad h = \zeta+z'
$$

Al sumar todos los anillos:

$$
V(\rho,\zeta) = \frac{4kQ}{\pi R^2L}\int_0^Ldz'\int_0^R\frac{s\,K(m)\,ds}{\sqrt{(\rho+s)^2+(\zeta+z')^2}}
$$

**Comprobaciones.** En el eje, $\rho = 0$, $m = 0$ y $K = \pi/2$. La integral en
$s$ da $\sqrt{u^2+R^2}-u$ con $u = \zeta+z'$, y se recupera la parte (b) del
[problema 6](#problema-6).

Lejos del cilindro, con $r$ y $\theta$ medidos desde su centro,

$$
V \approx \frac{kQ}{r}\left[1+\left(\frac{L^2}{12}-\frac{R^2}{4}\right)\frac{3\cos^2\theta-1}{2r^2}\right]
$$

El primer término es el de una carga puntual y el segundo, el del cuadripolo.

{{< /details >}}
