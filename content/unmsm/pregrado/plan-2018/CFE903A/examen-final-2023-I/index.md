---
title: "Teoría General de la Relatividad: examen final 2023-I"
layout: "exam"
exam: "Examen final"
semester: "2023-I"
original: "https://drive.google.com/file/d/1uHpqPgAHmILQWmu9Tc_dmIQa-60kPeTx/view"
date: 2026-12-22
draft: false
math: true
---

No está permitido el uso de apuntes de clase ni calculadoras. Las soluciones
deben ser detalladas y fundamentadas con alguna ecuación matemática cuando sea
necesario. La presentación, la ortografía y la gramática influyen en la
calificación. Puntaje total: 20 puntos.

El examen tiene un cuestionario teórico de 15 preguntas (problemas 1 a 15) y uno
práctico (problemas 16 a 20). En el original, la numeración del segundo vuelve a
empezar en 1.

Las soluciones usan la signatura $(+,-,-,-)$, salvo donde el enunciado indica
otra, y el tensor de Riemann

$$
R^\rho{}_{\sigma\mu\nu} = \partial_\mu\Gamma^\rho_{\nu\sigma} - \partial_\nu\Gamma^\rho_{\mu\sigma} + \Gamma^\rho_{\mu\lambda}\Gamma^\lambda_{\nu\sigma} - \Gamma^\rho_{\nu\lambda}\Gamma^\lambda_{\mu\sigma}
$$

## Problema 1

(0,5 puntos) Explique qué consecuencias existirían si no se cumpliese la
condición de metricidad.

{{< details "Solución" >}}

La condición es $\nabla_\lambda g_{\mu\nu} = 0$. Para dos vectores transportados
en paralelo a lo largo de una curva con tangente $u^\lambda$,

$$
\frac{d}{d\tau}(g_{\mu\nu}A^\mu B^\nu) = u^\lambda(\nabla_\lambda g_{\mu\nu})A^\mu B^\nu
$$

Si no se cumpliese:

- Las longitudes de los vectores y los ángulos entre ellos cambiarían al
  transportarlos en paralelo.
- La marcha de un reloj o el tamaño de una regla dependerían de su historia. Dos
  átomos iguales que siguen caminos distintos emitirían frecuencias distintas al
  reunirse, algo que no se observa.
- Subir y bajar índices no conmutaría con la derivada covariante:
  $\nabla_\lambda A_\mu \ne g_{\mu\nu}\nabla_\lambda A^\nu$.
- La conexión ya no quedaría determinada solo por la métrica. Las geodésicas,
  que transportan su tangente en paralelo, no coincidirían en general con las
  curvas de longitud extrema.

{{< /details >}}

## Problema 2

(0,5 puntos) Explique bajo qué condiciones una partícula no se mueve a lo largo
de una línea geodésica.

{{< details "Solución" >}}

Cuando actúa sobre ella una fuerza que no es la gravedad. Su cuadriaceleración
es entonces distinta de cero:

$$
\frac{d^2x^\mu}{d\tau^2} + \Gamma^\mu_{\alpha\beta}\frac{dx^\alpha}{d\tau}\frac{dx^\beta}{d\tau} = \frac{f^\mu}{m} \ne 0
$$

Por ejemplo, una carga en un campo electromagnético, con $f^\mu = qF^\mu{}_\nu
u^\nu$, un cohete con los motores encendidos o una persona de pie sobre el
suelo.

Tampoco siguen exactamente una geodésica los cuerpos que no son partículas de
prueba: los que tienen espín o un tamaño comparable con el radio de curvatura, y
los que tienen una masa tan grande que modifica el campo o emite ondas
gravitacionales apreciables.

{{< /details >}}

## Problema 3

(0,5 puntos) Grafique cuatro líneas que no son geodésicas sobre una esfera en
dos dimensiones.

{{< details "Solución" >}}

Las geodésicas de la esfera son los arcos de círculo máximo, cuyo plano pasa por
el centro. Cualquier otra curva no lo es. Cuatro ejemplos son un paralelo
distinto del ecuador, una circunferencia pequeña inclinada, una espiral que va
de un polo al otro (loxodroma) y una curva ondulada alrededor del ecuador.

{{< img src="no-geodesicas.png" alt="Cuatro esferas con una curva no geodésica cada una: un paralelo, una circunferencia pequeña inclinada, una loxodroma y una curva ondulada alrededor del ecuador" >}}

{{< /details >}}

## Problema 4

(0,5 puntos) Escriba las dos propiedades de simetría del tensor de Riemann.

{{< details "Solución" >}}

Con todos los índices abajo:

1. **Antisimetría** en cada par de índices: $R_{\mu\nu\alpha\beta} =
   -R_{\nu\mu\alpha\beta}$ y $R_{\mu\nu\alpha\beta} = -R_{\mu\nu\beta\alpha}$.
2. **Simetría** ante el intercambio de los dos pares: $R_{\mu\nu\alpha\beta} =
   R_{\alpha\beta\mu\nu}$.

Cumple además la identidad cíclica $R_{\mu\nu\alpha\beta} +
R_{\mu\alpha\beta\nu} + R_{\mu\beta\nu\alpha} = 0$. Con todas ellas, de las 256
componentes en cuatro dimensiones quedan 20 independientes.

{{< /details >}}

## Problema 5

(0,5 puntos) Explique la interpretación física del tensor de Riemann.

{{< details "Solución" >}}

Describe por completo la curvatura del espacio-tiempo, es decir, el campo
gravitatorio que no se puede eliminar con un cambio de coordenadas. Se ve de
tres maneras:

- Las derivadas covariantes no conmutan: $(\nabla_\alpha\nabla_\beta -
  \nabla_\beta\nabla_\alpha)A^\mu = R^\mu{}_{\nu\alpha\beta}A^\nu$. Un vector
  transportado en paralelo por un circuito cerrado vuelve girado.
- Produce las fuerzas de marea entre partículas en caída libre:
  $D^2\xi^\mu/d\tau^2 = R^\mu{}_{\nu\alpha\beta}u^\nu u^\alpha\xi^\beta$.
- El espacio-tiempo es plano en una región simplemente conexa si y solo si
  $R^\mu{}_{\nu\alpha\beta} = 0$ en toda ella.

{{< /details >}}

## Problema 6

(0,5 puntos) Explique la interpretación física del tensor de Ricci.

{{< details "Solución" >}}

Es la contracción $R_{\mu\nu} = R^\lambda{}_{\mu\lambda\nu}$. Mide cómo cambia
el **volumen** de un grupo pequeño de partículas en caída libre. Si al inicio
están en reposo unas respecto de otras,

$$
\frac{1}{\delta V}\frac{d^2\delta V}{d\tau^2} = -R_{\mu\nu}u^\mu u^\nu
$$

Es la parte de la curvatura que la materia determina en el mismo punto, según
las ecuaciones de Einstein. En presencia de materia ordinaria $R_{\mu\nu}u^\mu
u^\nu \gt 0$ y el volumen disminuye: la gravedad atrae. En el vacío
$R_{\mu\nu} = 0$ y el volumen se conserva a ese orden, aunque la forma del grupo
cambie.

{{< /details >}}

## Problema 7

(0,5 puntos) Explique la interpretación física del escalar de Ricci.

{{< details "Solución" >}}

Es la traza $R = g^{\mu\nu}R_{\mu\nu}$, un solo número por punto que da la
curvatura promedio y no depende de las coordenadas. En un espacio de dimensión
$n$ compara el volumen de una esfera pequeña de radio $r$ con el que tendría en
un espacio plano:

$$
\frac{V}{V_{\text{plano}}} \approx 1 - \frac{R\,r^2}{6(n + 2)}
$$

Si $R \gt 0$, el volumen es menor, como en la superficie de una esfera. En la
relatividad general es la densidad lagrangiana del campo gravitatorio, y las
ecuaciones de Einstein lo relacionan con la traza de la materia: $R =
-\dfrac{8\pi G}{c^4}T$.

{{< /details >}}

## Problema 8

(0,5 puntos) Explique la interpretación física del tensor de Weyl.

{{< details "Solución" >}}

Es la parte del tensor de Riemann que queda al quitarle todas las trazas. Tiene
10 componentes independientes en cuatro dimensiones y cumple
$C^\lambda{}_{\mu\lambda\nu} = 0$. Mide cómo se **deforma** un grupo de
partículas en caída libre sin cambiar su volumen: lo estira en unas direcciones
y lo comprime en otras.

En el vacío $R_{\mu\nu} = 0$ y el tensor de Weyl es igual al de Riemann.
Describe entonces la gravedad que se propaga fuera de las fuentes: las mareas
alrededor de un planeta y las ondas gravitacionales.

No cambia ante transformaciones conformes, $g_{\mu\nu} \to \Omega^2g_{\mu\nu}$,
en la forma $C^\lambda{}_{\mu\alpha\beta}$. Se anula en los espacios-tiempos
conformemente planos, como los de Friedmann.

{{< /details >}}

## Problema 9

(0,5 puntos) Dos partículas se encuentran en presencia de un campo gravitacional
e inician sus movimientos en forma paralela. Explique cómo se ven afectadas las
líneas geodésicas de dichas partículas a medida que se desplazan. Presente una
gráfica ilustrativa.

{{< details "Solución" >}}

En un espacio-tiempo plano las dos geodésicas seguirían paralelas. En presencia
de gravedad la curvatura produce una aceleración relativa entre ellas:

$$
\frac{D^2\xi^\mu}{d\tau^2} = R^\mu{}_{\nu\alpha\beta}\,u^\nu u^\alpha\xi^\beta
$$

La separación $\xi^\mu$ disminuye o aumenta según el signo de la curvatura en
esa dirección. Dos partículas que caen lado a lado hacia la Tierra se acercan,
porque ambas se dirigen al centro. Si caen una encima de la otra se alejan,
porque la de abajo siente una gravedad mayor.

{{< img src="desvio-geodesico.png" alt="Dos geodésicas que empiezan paralelas: en un espacio plano mantienen su separación, con curvatura positiva se acercan y con curvatura negativa se alejan" >}}

{{< /details >}}

## Problema 10

(0,5 puntos) Explique en qué consiste el principio de correspondencia.

{{< details "Solución" >}}

Una teoría nueva debe reproducir los resultados de la anterior en el dominio
donde esta funciona bien. La relatividad general se reduce a:

- La **relatividad especial** cuando no hay gravedad: $g_{\mu\nu} \to
  \eta_{\mu\nu}$.
- La **gravedad de Newton** cuando el campo es débil y estático y las
  velocidades son pequeñas frente a $c$. En ese límite

$$
g_{00} \approx 1 + \frac{2\Phi}{c^2}
$$

la geodésica se convierte en $\ddot{\vec{r}} = -\nabla\Phi$ y las ecuaciones de
Einstein, en $\nabla^2\Phi = 4\pi G\rho$. Esta condición fija la constante $8\pi
G/c^4$.

{{< /details >}}

## Problema 11

(0,5 puntos) Explique en qué consiste el principio de equivalencia y presente el
ejemplo del ascensor acelerado.

{{< details "Solución" >}}

La masa inercial y la gravitatoria son iguales, así que todos los cuerpos caen
con la misma aceleración. Por eso, en una región pequeña, un campo gravitatorio
uniforme no se distingue de un sistema de referencia acelerado. En su versión
fuerte: en un sistema en caída libre, las leyes de la física toman localmente la
forma de la relatividad especial.

**Ascensor.**

- En reposo sobre la Tierra, un objeto que se suelta cae con aceleración $g$. En
  el espacio vacío, si el ascensor sube con aceleración $g$, el piso alcanza al
  objeto y la persona de adentro observa la misma caída. No puede distinguir los
  dos casos.
- Si se corta el cable, la persona y los objetos caen juntos y flotan: la
  gravedad desaparece localmente.
- Un rayo de luz que cruza el ascensor acelerado se ve curvo desde adentro.
  Entonces la gravedad también debe desviar la luz.

La equivalencia es local. En una región grande las mareas,
$R^\mu{}_{\nu\alpha\beta} \ne 0$, delatan el campo gravitatorio.

{{< /details >}}

## Problema 12

(1 punto) Para el caso de un objeto estelar, presente las ecuaciones de campo en
la gravedad de Newton y de Einstein (i) en el interior del objeto, (ii) en las
vecindades del objeto y (iii) en el infinito.

{{< details "Solución" >}}

| Región                  | Newton                      | Einstein                                                             |
| ----------------------- | --------------------------- | -------------------------------------------------------------------- |
| (i) Interior            | $\nabla^2\Phi = 4\pi G\rho$ | $R_{\mu\nu} - \frac{1}{2}g_{\mu\nu}R = \frac{8\pi G}{c^4}T_{\mu\nu}$ |
| (ii) Vecindades (vacío) | $\nabla^2\Phi = 0$          | $R_{\mu\nu} = 0$                                                     |
| (iii) Infinito          | $\Phi \to 0$                | $g_{\mu\nu} \to \eta_{\mu\nu}$, $R^\mu{}_{\nu\alpha\beta} \to 0$     |

Fuera de un objeto esférico las soluciones son $\Phi = -GM/r$ y la métrica de
Schwarzschild. En el vacío el tensor de Ricci es cero, pero el de Riemann no: el
espacio-tiempo sigue siendo curvo. Solo en el infinito es plano.

{{< /details >}}

## Problema 13

(1 punto) Utilizando el análisis dimensional, construya la acción de
Einstein-Hilbert y presente su ecuación de campo.

{{< details "Solución" >}}

La acción debe ser un escalar construido con la métrica y sus derivadas hasta
segundo orden. El candidato más simple es el escalar de Ricci, con el elemento
de volumen invariante $\sqrt{-g}\,d^4x$:

$$
S = \kappa\int R\sqrt{-g}\,d^4x
$$

**Dimensiones.** Con $x^0 = ct$ y $g_{\mu\nu}$ sin dimensiones, $[R] = L^{-2}$ y
$[d^4x] = L^4$. La integral tiene dimensión $L^2$. Una acción tiene dimensión
$ML^2T^{-1}$, así que $[\kappa] = MT^{-1}$.

La teoría solo dispone de las constantes $c$ y $G$, con $[G] = L^3M^{-1}T^{-2}$.
En $\kappa \sim G^ac^b$, la masa exige $a = -1$, y las otras dos dimensiones,
$b = 3$:

$$
\left[\frac{c^3}{G}\right] = \frac{L^3T^{-3}}{L^3M^{-1}T^{-2}} = MT^{-1}
$$

El factor numérico no sale del análisis dimensional. El límite newtoniano lo
fija en $1/16\pi$:

$$
S = \frac{c^3}{16\pi G}\int R\sqrt{-g}\,d^4x
$$

Este es el signo para la signatura $(-,+,+,+)$. Con $(+,-,-,-)$, $R$ cambia de
signo y la acción lleva un signo menos delante.

**Ecuación de campo.** Al agregar la acción de la materia y variar respecto de
$g^{\mu\nu}$ se obtiene

$$
R_{\mu\nu} - \frac{1}{2}g_{\mu\nu}R = \frac{8\pi G}{c^4}T_{\mu\nu}
$$

{{< /details >}}

## Problema 14

(0,5 puntos) Escriba las ecuaciones de campo de Einstein y explique su
interpretación física.

{{< details "Solución" >}}

$$
R_{\mu\nu} - \frac{1}{2}g_{\mu\nu}R = \frac{8\pi G}{c^4}T_{\mu\nu}
$$

El lado izquierdo, el tensor de Einstein $G_{\mu\nu}$, describe la geometría del
espacio-tiempo. El derecho, el tensor de energía-momento, describe la materia:
su energía, su momento, su presión y sus esfuerzos. La materia determina cómo se
curva el espacio-tiempo, y la curvatura determina cómo se mueve la materia.

Son diez ecuaciones diferenciales acopladas y no lineales para la métrica: el
campo gravitatorio también es fuente de gravedad. Como $\nabla^\mu G_{\mu\nu} =
0$, se cumple $\nabla^\mu T_{\mu\nu} = 0$, la conservación local de la energía y
el momento. Se puede añadir un término $\Lambda g_{\mu\nu}$, la constante
cosmológica.

{{< /details >}}

## Problema 15

(0,5 puntos) Presente de forma precisa las condiciones de la solución de
Schwarzschild, escriba su métrica y enumere sus principales propiedades.

{{< details "Solución" >}}

**Condiciones.** Espacio-tiempo vacío ($T_{\mu\nu} = 0$) alrededor de una masa
$M$ con simetría esférica, estático, sin rotación ni carga, sin constante
cosmológica y plano en el infinito.

**Métrica.** Con $r_s = 2GM/c^2$:

$$
ds^2 = \left(1 - \frac{r_s}{r}\right)c^2dt^2 - \left(1 - \frac{r_s}{r}\right)^{-1}dr^2 - r^2(d\theta^2 + \sin^2\theta\,d\phi^2)
$$

**Propiedades.**

- Depende de un solo parámetro, la masa $M$.
- Es la única solución de vacío con simetría esférica, aunque la fuente pulse
  radialmente (teorema de Birkhoff).
- Se reduce a la métrica de Minkowski cuando $r \to \infty$ o $M \to 0$, y a la
  gravedad de Newton en campo débil.
- En $r = r_s$ hay un horizonte de eventos. La singularidad de la métrica en ese
  radio se debe a las coordenadas y se elimina con otras.
- En $r = 0$ hay una singularidad real:
  $R_{\mu\nu\alpha\beta}R^{\mu\nu\alpha\beta} = 12r_s^2/r^6$ diverge.
- Explica el avance del perihelio de Mercurio, la desviación de la luz y el
  corrimiento gravitacional al rojo.

{{< /details >}}

## Problema 16

(2 puntos) El elemento de línea en el espacio-tiempo de Minkowski en coordenadas
polares está dado por

$$
ds^2 = -dt^2 + dr^2 + r^2d\Sigma^2,
$$

donde $d\Sigma^2 = d\theta^2 + \sin^2\theta\,d\phi^2$ denota el elemento de
línea en la 2-esfera unitaria. Introduzca las coordenadas nulas $u = t - r$ y
$v = t + r$, luego las coordenadas compactificadas $p = \tan^{-1}u$ y $q =
\tan^{-1}v$, y finalmente $T = q + p$ y $R = q - p$. Demuestre que el elemento
de línea puede ser escrito en la forma

$$
ds^2 = \Omega^{-2}d\hat{s}^2,
$$

donde $\Omega = 2\cos p\cos q$ es un factor conforme y

$$
d\hat{s}^2 = -dT^2 + dR^2 + \sin^2R\,d\Sigma^2.
$$

{{< details "Solución" >}}

**Coordenadas nulas.** De $t = \tfrac{1}{2}(v + u)$ y $r = \tfrac{1}{2}(v - u)$:

$$
-dt^2 + dr^2 = -du\,dv
$$

$$
ds^2 = -du\,dv + \frac{1}{4}(v - u)^2d\Sigma^2
$$

**Coordenadas compactificadas.** Con $u = \tan p$ y $v = \tan q$:

$$
du = \frac{dp}{\cos^2p}, \qquad dv = \frac{dq}{\cos^2q}
$$

$$
v - u = \tan q - \tan p = \frac{\sin(q - p)}{\cos p\cos q}
$$

Al reemplazar,

$$
ds^2 = \frac{1}{4\cos^2p\cos^2q}\left[-4\,dp\,dq + \sin^2(q - p)\,d\Sigma^2\right]
$$

**Coordenadas T y R.** Como $T = q + p$ y $R = q - p$,

$$
-dT^2 + dR^2 = -(dq + dp)^2 + (dq - dp)^2 = -4\,dp\,dq
$$

Por lo tanto

$$
ds^2 = \frac{1}{(2\cos p\cos q)^2}\left(-dT^2 + dR^2 + \sin^2R\,d\Sigma^2\right) = \Omega^{-2}d\hat{s}^2
$$

El espacio-tiempo infinito de Minkowski queda dentro de una región finita: $p$ y
$q$ están entre $-\pi/2$ y $\pi/2$, con $q \ge p$. Los conos de luz no cambian,
porque un factor conforme no altera la condición $ds^2 = 0$. Es la base del
diagrama de Penrose.

{{< /details >}}

## Problema 17

(2,5 puntos) Derive la ecuación del desvío geodésico y como aplicación explique
lo que le sucede a un astronauta cerca al horizonte de un agujero negro.

{{< details "Solución" >}}

Es el mismo enunciado de la cuarta práctica. La deducción completa y la
aplicación están en el
[problema 6 de la práctica 4](../practica-4-2023-i/#problema-6). En resumen:

$$
\frac{D^2\xi^\mu}{d\tau^2} = R^\mu{}_{\nu\alpha\beta}\,u^\nu u^\alpha\xi^\beta
$$

El astronauta se estira en la dirección radial, con aceleración relativa
$2GM\xi/r^3$, y se comprime en las transversales, con $GM\xi/r^3$. En el
horizonte la marea radial por unidad de longitud es $c^6/(4G^2M^2)$. Es mortal
en un agujero negro de masa estelar e imperceptible en uno supermasivo.

{{< /details >}}

## Problema 18

(2 puntos) Derive todas las componentes no nulas del tensor de Ricci en la
métrica de Schwarzschild dada por:

$$
ds^2 = A(r)c^2dt^2 - B(r)dr^2 - r^2(d\theta^2 + \sin^2\theta\,d\phi^2).
$$

Consejo: utilice los resultados obtenidos en la práctica anterior para las
conexiones.

{{< details "Solución" >}}

Es el mismo enunciado de la cuarta práctica. El cálculo completo está en el
[problema 8 de la práctica 4](../practica-4-2023-i/#problema-8). El resultado es

$$
R_{00} = \frac{A''}{2B} - \frac{A'}{4B}\left(\frac{A'}{A} + \frac{B'}{B}\right) + \frac{A'}{rB}
$$

$$
R_{rr} = -\frac{A''}{2A} + \frac{A'}{4A}\left(\frac{A'}{A} + \frac{B'}{B}\right) + \frac{B'}{rB}
$$

$$
R_{\theta\theta} = 1 - \frac{1}{B} - \frac{r}{2B}\left(\frac{A'}{A} - \frac{B'}{B}\right)
$$

$$
R_{\phi\phi} = \sin^2\theta\,R_{\theta\theta}
$$

{{< /details >}}

## Problema 19

Considere la siguiente métrica para un espacio-tiempo de dos dimensiones:

$$
ds^2 = e^{2g\xi}(d\eta^2 - d\xi^2),
$$

donde $g$ es una constante.

- a) (0,5 puntos) Encuentre las ecuaciones de la geodésica para una partícula
  masiva en este espacio-tiempo.
- b) (1,5 puntos) Determine los valores de todas las componentes del tensor de
  Riemann.

{{< details "Solución" >}}

**a)** Usamos el lagrangiano $L = \tfrac{1}{2}e^{2g\xi}(\dot\eta^2 -
\dot\xi^2)$, con el punto como derivada respecto del tiempo propio $\tau$. La
ecuación de $\eta$ es

$$
\frac{d}{d\tau}\left(e^{2g\xi}\dot\eta\right) = 0 \quad\Longrightarrow\quad \ddot\eta + 2g\,\dot\eta\dot\xi = 0
$$

La de $\xi$ es

$$
-\frac{d}{d\tau}\left(e^{2g\xi}\dot\xi\right) = g\,e^{2g\xi}(\dot\eta^2 - \dot\xi^2) \quad\Longrightarrow\quad \ddot\xi + g(\dot\eta^2 + \dot\xi^2) = 0
$$

Como la partícula es masiva, se añade la condición $e^{2g\xi}(\dot\eta^2 -
\dot\xi^2) = 1$ (con $c = 1$).

De estas ecuaciones se leen las conexiones no nulas:

$$
\Gamma^\eta_{\eta\xi} = \Gamma^\eta_{\xi\eta} = \Gamma^\xi_{\eta\eta} = \Gamma^\xi_{\xi\xi} = g
$$

**b)** En dos dimensiones el tensor de Riemann tiene una sola componente
independiente. Calculamos

$$
R^\xi{}_{\eta\xi\eta} = \partial_\xi\Gamma^\xi_{\eta\eta} - \partial_\eta\Gamma^\xi_{\xi\eta} + \Gamma^\xi_{\xi\lambda}\Gamma^\lambda_{\eta\eta} - \Gamma^\xi_{\eta\lambda}\Gamma^\lambda_{\xi\eta}
$$

Las conexiones son constantes y sus derivadas se anulan. En los productos,

$$
R^\xi{}_{\eta\xi\eta} = \Gamma^\xi_{\xi\xi}\Gamma^\xi_{\eta\eta} - \Gamma^\xi_{\eta\eta}\Gamma^\eta_{\xi\eta} = g^2 - g^2 = 0
$$

**Todas las componentes del tensor de Riemann son cero**: el espacio-tiempo es
plano. En efecto, con

$$
t = \frac{e^{g\xi}}{g}\sinh g\eta, \qquad x = \frac{e^{g\xi}}{g}\cosh g\eta
$$

la métrica se convierte en $ds^2 = dt^2 - dx^2$. Son las coordenadas de Rindler,
las de observadores con aceleración constante en el espacio-tiempo de Minkowski.
Las geodésicas de a) son rectas en las coordenadas $t$ y $x$.

{{< /details >}}

## Problema 20

Las cosmologías de Bianchi tipo I representan un Universo espacialmente
homogéneo, anisotrópico y sin rotación. En un sistema de coordenadas adecuado,
la métrica de este espacio-tiempo toma la forma diagonal

$$
ds^2 = c^2dt^2 - A(t)^2dx^2 - B(t)^2dy^2 - C(t)^2dz^2.
$$

- a) (0,5 puntos) Determine todas las conexiones no nulas en la métrica de
  Bianchi tipo I.
- b) (1 punto) Determine todas las componentes no nulas del tensor de Ricci en
  la métrica de Bianchi tipo I.
- c) (1,5 puntos) Demuestre que el análogo de las ecuaciones de Friedmann para
  una cosmología de Bianchi tipo I en presencia de un fluido ideal son

$$
\frac{\dot{A}\dot{B}}{AB} + \frac{\dot{B}\dot{C}}{BC} + \frac{\dot{C}\dot{A}}{CA} = 8\pi G\rho
$$

$$
\frac{\ddot{A}B + \dot{A}\dot{B} + A\ddot{B}}{AB} = -\frac{8\pi G}{c^2}p
$$

$$
\frac{\ddot{B}C + \dot{B}\dot{C} + B\ddot{C}}{BC} = -\frac{8\pi G}{c^2}p
$$

$$
\frac{\ddot{C}A + \dot{C}\dot{A} + C\ddot{A}}{CA} = -\frac{8\pi G}{c^2}p,
$$

donde $\rho$ y $p$ representan la densidad de materia y de presión del fluido
ideal, respectivamente.

{{< details "Solución" >}}

Usamos $x^0 = ct$ y el punto como derivada respecto de $t$.

**a)** La métrica es diagonal y solo depende del tiempo, igual que la de
Friedmann, pero con un factor distinto en cada eje:

$$
\Gamma^0_{xx} = \frac{A\dot{A}}{c}, \qquad \Gamma^0_{yy} = \frac{B\dot{B}}{c}, \qquad \Gamma^0_{zz} = \frac{C\dot{C}}{c}
$$

$$
\Gamma^x_{0x} = \frac{\dot{A}}{cA}, \qquad \Gamma^y_{0y} = \frac{\dot{B}}{cB}, \qquad \Gamma^z_{0z} = \frac{\dot{C}}{cC}
$$

y las que resultan de intercambiar los índices de abajo.

**b)** Usamos $R_{\mu\nu} = \partial_\lambda\Gamma^\lambda_{\mu\nu} +
\Gamma^\lambda_{\mu\nu}\,\partial_\lambda\ln\sqrt{-g} -
\partial_\mu\partial_\nu\ln\sqrt{-g} -
\Gamma^\lambda_{\mu\sigma}\Gamma^\sigma_{\nu\lambda}$, con $\sqrt{-g} = ABC$. La
componente temporal es

$$
R_{00} = -\frac{1}{c^2}\left[\frac{d}{dt}\left(\frac{\dot{A}}{A} + \frac{\dot{B}}{B} + \frac{\dot{C}}{C}\right) + \frac{\dot{A}^2}{A^2} + \frac{\dot{B}^2}{B^2} + \frac{\dot{C}^2}{C^2}\right]
$$

$$
R_{00} = -\frac{1}{c^2}\left(\frac{\ddot{A}}{A} + \frac{\ddot{B}}{B} + \frac{\ddot{C}}{C}\right)
$$

Para la componente $xx$:

$$
R_{xx} = \frac{1}{c^2}\left[A\ddot{A} + \dot{A}^2 + A\dot{A}\left(\frac{\dot{A}}{A} + \frac{\dot{B}}{B} + \frac{\dot{C}}{C}\right) - 2\dot{A}^2\right]
$$

$$
R_{xx} = \frac{A^2}{c^2}\left(\frac{\ddot{A}}{A} + \frac{\dot{A}\dot{B}}{AB} + \frac{\dot{A}\dot{C}}{AC}\right)
$$

Las otras dos se obtienen al permutar las letras:

$$
R_{yy} = \frac{B^2}{c^2}\left(\frac{\ddot{B}}{B} + \frac{\dot{A}\dot{B}}{AB} + \frac{\dot{B}\dot{C}}{BC}\right)
$$

$$
R_{zz} = \frac{C^2}{c^2}\left(\frac{\ddot{C}}{C} + \frac{\dot{A}\dot{C}}{AC} + \frac{\dot{B}\dot{C}}{BC}\right)
$$

**c)** El escalar de Ricci es $R = R_{00} - R_{xx}/A^2 - R_{yy}/B^2 -
R_{zz}/C^2$:

$$
R = -\frac{2}{c^2}\left(\frac{\ddot{A}}{A} + \frac{\ddot{B}}{B} + \frac{\ddot{C}}{C} + \frac{\dot{A}\dot{B}}{AB} + \frac{\dot{B}\dot{C}}{BC} + \frac{\dot{C}\dot{A}}{CA}\right)
$$

Para un fluido ideal en reposo en estas coordenadas, $T^\mu{}_\nu =
\operatorname{diag}(\rho c^2, -p, -p, -p)$. Las ecuaciones de Einstein son
$R^\mu{}_\nu - \tfrac{1}{2}\delta^\mu_\nu R = \dfrac{8\pi G}{c^4}T^\mu{}_\nu$.

**Componente 00.** Las segundas derivadas se cancelan:

$$
R_{00} - \frac{1}{2}R = \frac{1}{c^2}\left(\frac{\dot{A}\dot{B}}{AB} + \frac{\dot{B}\dot{C}}{BC} + \frac{\dot{C}\dot{A}}{CA}\right) = \frac{8\pi G}{c^4}\rho c^2
$$

Al multiplicar por $c^2$ se obtiene la primera ecuación.

**Componente zz.** Con $R^z{}_z = -R_{zz}/C^2$:

$$
-\frac{R_{zz}}{C^2} - \frac{1}{2}R = \frac{1}{c^2}\left(\frac{\ddot{A}}{A} + \frac{\ddot{B}}{B} + \frac{\dot{A}\dot{B}}{AB}\right) = -\frac{8\pi G}{c^4}p
$$

que es la segunda ecuación:

$$
\frac{\ddot{A}B + \dot{A}\dot{B} + A\ddot{B}}{AB} = -\frac{8\pi G}{c^2}p
$$

La componente $xx$ da la tercera y la $yy$, la cuarta, con el mismo cálculo.

**Comprobación.** Si $A = B = C = a$, la primera ecuación se reduce a
$3\dot{a}^2/a^2 = 8\pi G\rho$, la ecuación de Friedmann para un universo plano,
y las otras tres a $2\ddot{a}/a + \dot{a}^2/a^2 = -8\pi Gp/c^2$.

{{< /details >}}
