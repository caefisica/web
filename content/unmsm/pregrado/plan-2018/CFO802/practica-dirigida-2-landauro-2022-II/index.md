---
title: "Física del Estado Sólido I: práctica dirigida 2, 2022-II (Landauro)"
layout: "exam"
exam: "Práctica dirigida 2 (Landauro)"
semester: "2022-II"
author: "carlos-vladimir-landauro-saenz"
original: "https://drive.google.com/file/d/16od8ZVoS_6rIu8OIGEhZq-SzVes49669/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Comenzando con un átomo consistente de un ion de carga $+e$ y un solo electrón
de valencia, se desea demostrar en un simple ejemplo unidimensional que
combinaciones simétricas y antisimétricas de orbitales de una partícula dan
lugar a estados _bonding_ y _anti-bonding_. El potencial de interacción
electrón-ion $V_{e-i}$ es

$$
V_{e-i} = -\frac{e^2}{|x|}
$$

(el ion se encuentra situado en $x = 0$). Considere además que la función de
onda normalizada del estado fundamental del electrón está dada por

$$
\phi_0(x) = \frac{1}{\sqrt{a}}\,e^{-|x|/a},
$$

donde $a$ es una constante.

Ahora considere dos de tales átomos. El primer ion está situado en $x = -b/2$ y
el segundo en $x = +b/2$, donde $b$ es la distancia entre ellos (también llamada
longitud de enlace).

- (a) Construya las funciones de onda simétrica $\phi^{(+)}$ y antisimétrica
  $\phi^{(-)}$ para el sistema conjunto (molécula diatómica) a partir de
  $\phi_1(x)$ (función de onda para el primer ion) y de $\phi_2(x)$ (función de
  onda para el segundo ion).
- (b) Muestre que la diferencia entre las probabilidades del electrón en los
  estados simétrico o antisimétrico y el promedio simple
  $(|\phi_1|^2+|\phi_2|^2)/2$ viene dada por la expresión de abajo.
- (c) Realizando una gráfica de $|\phi^{(\pm)}|^2$ y de la diferencia $\delta
  n^{(\pm)}$ (considere por ejemplo $b = 2{,}5a$), interprete el carácter
  _bonding_ del estado $\phi^{(+)}$ y el carácter _anti-bonding_ del estado
  $\phi^{(-)}$.

La expresión de la parte (b) es

$$
\delta n^{(\pm)} = \pm\frac{a}{\lambda^{(\pm)}}\left[2\phi_1\phi_2-e^{-b/a}\left(1+\frac{b}{a}\right)\left(|\phi_1|^2+|\phi_2|^2\right)\right],
$$

donde

$$
\lambda^{(\pm)} = 2a\left[1\pm e^{-b/a}\left(1+\frac{b}{a}\right)\right].
$$

{{< details "Solución" >}}

**(a)** Las funciones de cada ion son

$$
\phi_1(x) = \frac{1}{\sqrt{a}}\,e^{-|x+b/2|/a}, \qquad \phi_2(x) = \frac{1}{\sqrt{a}}\,e^{-|x-b/2|/a}.
$$

Las combinaciones con simetría definida son $\phi^{(\pm)} =
C_\pm(\phi_1\pm\phi_2)$. Para normalizarlas hace falta el solapamiento $s =
\int\phi_1\phi_2\,dx$. Entre los iones el producto es constante, $e^{-b/a}/a$.
Fuera decae como $e^{-2|x|/a}/a$:

$$
s = \frac{b}{a}\,e^{-b/a}+2\int_{b/2}^\infty\frac{e^{-2x/a}}{a}\,dx = e^{-b/a}\left(1+\frac{b}{a}\right).
$$

De $C_\pm^2(2\pm2s) = 1$ sale $C_\pm^2 = \dfrac{1}{2(1\pm s)} =
\dfrac{a}{\lambda^{(\pm)}}$. Entonces

$$
\phi^{(\pm)}(x) = \sqrt{\frac{a}{\lambda^{(\pm)}}}\,\big[\phi_1(x)\pm\phi_2(x)\big].
$$

**(b)** La diferencia es

$$
\delta n^{(\pm)} = \frac{a}{\lambda^{(\pm)}}\left(\phi_1^2+\phi_2^2\pm2\phi_1\phi_2\right)-\frac{1}{2}\left(\phi_1^2+\phi_2^2\right).
$$

Por definición de $\lambda^{(\pm)}$, $\frac{1}{2} =
\frac{a}{\lambda^{(\pm)}}(1\pm s)$. Al sustituir se cancela $\phi_1^2+\phi_2^2$
y queda

$$
\delta n^{(\pm)} = \pm\frac{a}{\lambda^{(\pm)}}\left[2\phi_1\phi_2-s\left(\phi_1^2+\phi_2^2\right)\right],
$$

que es la expresión pedida.

**(c)** Con $b = 2{,}5a$ el solapamiento es $s = 3{,}5\,e^{-2{,}5} = 0{,}287$.

{{< svg src="enlace.typ" alt="Dos gráficas contra x sobre a, con los iones en menos 1,25 y 1,25. Arriba, las densidades de los estados simétrico y antisimétrico; la antisimétrica es cero en el centro. Abajo, la diferencia: la simétrica es positiva entre los iones y negativa cerca de ellos y fuera; la antisimétrica es lo contrario." >}}

- **Estado simétrico.** Entre los iones $\delta n^{(+)}\gt0$: en el centro vale
  $0{,}045/a$. La carga negativa se acumula ahí y atrae a los dos iones. El
  estado es _bonding_.
- **Estado antisimétrico.** La densidad es cero en $x = 0$ y $\delta
  n^{(-)}\lt0$ en el centro, con valor $-0{,}082/a$. La carga pasa de la zona
  entre los iones a los iones y a la zona exterior, y no compensa la repulsión
  entre ellos. El estado es _anti-bonding_.

{{< /details >}}

## Problema 2

¿Para qué razón de radios $r/R$ se puede colocar una esfera de radio $r$
exactamente en un arreglo tetraédrico, octaédrico o cúbico de esferas de radio
$R$?

{{< details "Solución" >}}

Las esferas grandes se tocan entre sí, de modo que la arista de cada figura es
$2R$. La esfera pequeña está en el centro y toca a todas las grandes. La
distancia del centro a un vértice es $R+r$.

- **Tetraedro.** La distancia del centro a un vértice de un tetraedro de arista
  $2R$ es $\frac{\sqrt{6}}{4}(2R) = \sqrt{\frac{3}{2}}\,R$. Entonces $r/R =
  \sqrt{3/2}-1 = 0{,}225$.
- **Octaedro.** Dos vértices opuestos forman la diagonal de un cuadrado de lado
  $2R$. La distancia es $\sqrt{2}\,R$ y $r/R = \sqrt{2}-1 = 0{,}414$.
- **Cubo.** La distancia es media diagonal de un cubo de arista $2R$,
  $\sqrt{3}\,R$. Entonces $r/R = \sqrt{3}-1 = 0{,}732$.

{{< /details >}}

## Problema 3

Determine la constante de Madelung de una cadena infinita de iones cargados como
en la siguiente figura.

{{< svg src="cadena.typ" alt="Cadena de once iones en línea, alternados: grandes negativos y pequeños positivos. La distancia a va de un ion pequeño al siguiente ion pequeño." >}}

El NaCl tiene una constante de red de $a = 5{,}64$ Å. Si fuera posible la
existencia de una cadena unidimensional de NaCl con la misma constante de red,
entonces ¿qué tan grande sería la energía de Coulomb de tal cadena percibida por
un par de iones?

Sugerencia: para el cálculo de la constante de Madelung puede ser de ayuda saber
que $\ln(1+x) = 1-(x^2/2)+(x^3/3)-(x^4/4)+\ldots$ con $-1\lt x\le1$.

{{< details "Solución" >}}

**Nota:** el primer término de la serie del enunciado debe ser $x$, no 1.

La distancia entre iones vecinos es $R = a/2$. Un ion tiene a cada lado un ion
de signo contrario a la distancia $R$, uno del mismo signo a $2R$, y así
sucesivamente. La energía de Coulomb de ese ion es $-\alpha\,e^2/R$, con

$$
\alpha = 2\left(1-\frac{1}{2}+\frac{1}{3}-\frac{1}{4}+\cdots\right) = 2\ln2 = 1{,}386.
$$

Para el NaCl, $R = 2{,}82$ Å. Con $e^2 = 14{,}40\ \text{eV·Å}$ en unidades
gaussianas, la energía por par de iones es

$$
U_C = -\frac{\alpha e^2}{R} = -\frac{(1{,}386)(14{,}40)}{2{,}82} = -7{,}08\ \text{eV}.
$$

No hay que duplicarla: cada ion del par tiene la energía $-\alpha e^2/R$, pero
al sumar las de todos los iones cada interacción se cuenta dos veces.

{{< /details >}}

## Problema 4

La figura muestra una red bidimensional de iones cargados (constante de red
$a$). Determine aproximadamente el valor de la constante de Madelung $\alpha_n$
que considera la interacción del ion $i$ con todos los iones que se encuentran
dentro del cuadrado de lado $na$.

Calcule desde $\alpha_1$ hasta $\alpha_3$ para la red de la figura considerando
completamente los iones que se encuentran en la línea límite del cuadrado. ¿Se
puede reconocer una apreciable convergencia de la secuencia $\alpha_n$ cuando se
incrementa $n$?

{{< svg src="red-madelung.typ" alt="Red cuadrada de cinco por cinco iones alternados, grandes negativos y pequeños positivos. El ion i es el negativo del centro." >}}

{{< details "Solución" >}}

Como en el [problema 3](#problema-3), la constante de red $a$ une iones del
mismo tipo y los vecinos más cercanos están a $R = a/2$. El cuadrado de lado
$na$ centrado en $i$ abarca $n$ iones a cada lado. En unidades de $R$, el ion
$(p,q)$ está a la distancia $\sqrt{p^2+q^2}$ y tiene signo contrario al de $i$
si $p+q$ es impar:

$$
\alpha_n = -\sum_{p,q=-n}^{n}{}^{'}\,\frac{(-1)^{p+q}}{\sqrt{p^2+q^2}}.
$$

La prima indica que se omite $p = q = 0$. Cada cuadrado añade un borde al
anterior:

$$
\alpha_1 = 4-\frac{4}{\sqrt{2}} = 1{,}172,
$$

$$
\alpha_2 = \alpha_1-\frac{4}{2}+\frac{8}{\sqrt{5}}-\frac{4}{\sqrt{8}} = 1{,}335,
$$

$$
\alpha_3 = \alpha_2+\frac{4}{3}-\frac{8}{\sqrt{10}}+\frac{8}{\sqrt{13}}-\frac{4}{\sqrt{18}} = 1{,}415.
$$

**Convergencia.** Es lenta. La sucesión sigue con $1{,}459$, $1{,}487$ y
$1{,}507$, y el límite es $1{,}616$. Con $n = 3$ el error todavía es de 12 %. La
causa es que los cuadrados no son neutros: el borde siempre añade carga neta.

Si cada ion del borde se cuenta solo con la fracción que está dentro del
cuadrado, $\frac{1}{2}$ en los lados y $\frac{1}{4}$ en las esquinas, los
cuadrados son casi neutros y la convergencia es rápida: $1{,}293$, $1{,}607$ y
$1{,}611$.

{{< /details >}}

## Problema 5

Energía de cohesión de cristales iónicos.

- (a) La constante de Madelung de la estructura NaCl tiene el valor de
  $\alpha_M^{\text{NaCl}} = 1{,}7476$. Calcule la energía de Coulomb sobre un
  par de iones para las estructuras LiCl ($a = 5{,}14$ Å), NaCl ($a = 5{,}64$ Å)
  y RbF ($a = 5{,}63$ Å).
- (b) La energía potencial total de iones en una estructura cristalina se
  compone de un término atractivo $U_C$ (energía de Coulomb) y una parte
  repulsiva de la forma $U_{BM}(r_{ij}) = B\,e^{-r_{ij}/\rho}$. La distancia
  entre dos iones $i$ y $j$ está dada por $r_{ij}$, mientras que $B$ y $\rho$
  dependen de la sustancia en consideración. Sabiendo que la energía de enlace
  por ion $E_B$ tiene los valores $E_B(\text{LiCl}) = 8{,}93\ \text{eV}$,
  $E_B(\text{NaCl}) = 8{,}23\ \text{eV}$ y $E_B(\text{RbF}) =
  8{,}17\ \text{eV}$, y empleando los valores de $U_C$ calculados en (a), estime
  el orden de magnitud del parámetro $\rho$. Como el potencial repulsivo es de
  corto alcance, es suficiente considerar contribuciones solo de vecinos más
  próximos.
- (c) Para el término repulsivo se emplea alternativamente $U_{BL}(r_{ij}) =
  B/r_{ij}^n$. ¿Qué exponente $n$ es el más adecuado para tener un mayor acuerdo
  con los datos experimentales para la energía de enlace?

{{< details "Solución" >}}

**(a)** La distancia entre vecinos es $R_0 = a/2$ y $U_C = -\alpha_Me^2/R_0$,
con $e^2 = 14{,}40\ \text{eV·Å}$. Los resultados están en la tabla del final.

**(b)** Cada ion tiene 6 vecinos próximos. La energía por par de iones es

$$
U(R) = -\frac{\alpha_Me^2}{R}+6B\,e^{-R/\rho}.
$$

En el equilibrio $U'(R_0) = 0$, y de ahí $6B\,e^{-R_0/\rho} =
\dfrac{\rho}{R_0}\dfrac{\alpha_Me^2}{R_0}$. Entonces

$$
E_B = -U(R_0) = |U_C|\left(1-\frac{\rho}{R_0}\right) \quad\Rightarrow\quad \rho = R_0\left(1-\frac{E_B}{|U_C|}\right).
$$

Los valores de $E_B$ del enunciado son comparables con $|U_C|$, así que los
tomamos por par de iones.

**(c)** Con $U(R) = -\alpha_Me^2/R+6B/R^n$, la condición de equilibrio da
$6B/R_0^n = \dfrac{1}{n}\dfrac{\alpha_Me^2}{R_0}$. Entonces

$$
E_B = |U_C|\left(1-\frac{1}{n}\right) \quad\Rightarrow\quad n = \frac{|U_C|}{|U_C|-E_B}.
$$

| Cristal | $R_0$ (Å) | $U_C$ (eV) | $E_B$ (eV) | $\rho$ (Å) |   $n$    |
| :------ | :-------: | :--------: | :--------: | :--------: | :------: |
| LiCl    | $2{,}57$  | $-9{,}79$  |  $8{,}93$  |  $0{,}23$  | $11{,}4$ |
| NaCl    | $2{,}82$  | $-8{,}92$  |  $8{,}23$  |  $0{,}22$  | $12{,}9$ |
| RbF     | $2{,}815$ | $-8{,}94$  |  $8{,}17$  |  $0{,}24$  | $11{,}6$ |

El parámetro $\rho$ es del orden de $0{,}2$ Å, unas doce veces menor que $R_0$:
la repulsión es de muy corto alcance. El exponente más adecuado es $n\approx12$.

{{< /details >}}

## Problema 6

Para un gas de electrones libres con un número fijo de electrones que ocupan un
volumen $V$ y con la energía de Fermi $E_F$, muestre que:

- (a) $\frac{\partial E_F}{\partial V} = -\frac{2E_F}{3V}$.
- (b) La energía cinética promedio de los electrones es $3E_F/5$.
- (c) La presión del gas de electrones es $2E_T/(3V)$, donde $E_T$ es la energía
  cinética electrónica total.
- (d) El módulo _bulk_ del gas de electrones es $10E_T/(9V)$.

{{< details "Solución" >}}

**(a)** Los $N$ electrones llenan una esfera de radio $k_F$ en el espacio $k$,
con dos estados de espín en cada volumen $(2\pi)^3/V$. De ahí $k_F =
(3\pi^2N/V)^{1/3}$ y

$$
E_F = \frac{\hbar^2}{2m}\left(\frac{3\pi^2N}{V}\right)^{2/3}\propto V^{-2/3}.
$$

Al derivar con $N$ fijo, $\dfrac{\partial E_F}{\partial V} =
-\dfrac{2}{3}\dfrac{E_F}{V}$.

**(b)** Los estados están distribuidos de manera uniforme en la esfera de Fermi:

$$
\langle E\rangle = \frac{\displaystyle\int_0^{k_F}\frac{\hbar^2k^2}{2m}\,4\pi k^2\,dk}{\displaystyle\int_0^{k_F}4\pi k^2\,dk} = \frac{\hbar^2}{2m}\,\frac{k_F^5/5}{k_F^3/3} = \frac{3}{5}E_F.
$$

**(c)** La energía total es $E_T = \frac{3}{5}NE_F$. A temperatura cero, con la
parte (a),

$$
P = -\frac{\partial E_T}{\partial V} = -\frac{3}{5}N\,\frac{\partial E_F}{\partial V} = \frac{3}{5}N\,\frac{2E_F}{3V} = \frac{2E_T}{3V}.
$$

**(d)** Como $E_T\propto V^{-2/3}$, la presión es proporcional a $V^{-5/3}$.
Entonces

$$
B = -V\,\frac{\partial P}{\partial V} = \frac{5}{3}P = \frac{10E_T}{9V}.
$$

{{< /details >}}

## Problema 7

Demuestre que la energía de un electrón que se encuentra en el estado _bonding_
($\Psi_b(\vec{r})$) de la molécula de hidrógeno está dada por

$$
\varepsilon_b = |c_b|^2\,\frac{\hbar^2}{ma_B^2}\left[1+\frac{2}{\bar{d}}-2\left(1+\frac{1}{\bar{d}}\right)e^{-2\bar{d}}+3\left(1+\bar{d}+\frac{\bar{d}^2}{9}\right)e^{-\bar{d}}\right]
$$

donde $c_b$ es la constante de normalización de $\Psi_b(\vec{r})$; es decir,
$c_b = \{2[1+(1+\bar{d})e^{-\bar{d}}]\}^{-1/2}$ y $\bar{d} = d/a_B$.

(Sugerencia: puede iniciar calculando $\varepsilon_b =
\langle\Psi_b|H|\Psi_b\rangle$, donde $H$ es el hamiltoniano del electrón).

{{< details "Solución" >}}

**Nota:** en el enunciado hay dos erratas. Falta un signo menos delante de la
expresión, pues la energía de un electrón ligado es negativa. Además, en $c_b$
falta el término $\bar{d}^2/3$, como se vio en el
[problema 6 de la práctica 1](../practica-dirigida-1-landauro-2022-ii/#problema-6).
Demostramos la expresión corregida.

El electrón es atraído por los dos núcleos:

$$
H = -\frac{\hbar^2}{2m}\nabla^2-\frac{e^2}{r_1}-\frac{e^2}{r_2}.
$$

Usamos $\varepsilon_0 = \hbar^2/(ma_B^2) = e^2/a_B$ como unidad de energía. Los
orbitales 1s cumplen

$$
\left(-\frac{\hbar^2}{2m}\nabla^2-\frac{e^2}{r_1}\right)\psi_1 = -\frac{\varepsilon_0}{2}\psi_1,
$$

y lo mismo con el índice 2. Como $\Psi_b = c_b(\psi_1+\psi_2)$, por simetría

$$
\varepsilon_b = 2|c_b|^2\big(\langle1|H|1\rangle+\langle1|H|2\rangle\big).
$$

**Elemento diagonal.** Falta la atracción del otro núcleo sobre la carga
$\psi_1^2$. Esta carga es esférica, y su potencial a la distancia $d$ del centro
es conocido:

$$
\langle1|\frac{e^2}{r_2}|1\rangle = \varepsilon_0\left[\frac{1}{\bar{d}}-\left(1+\frac{1}{\bar{d}}\right)e^{-2\bar{d}}\right].
$$

**Elemento no diagonal.** Aparecen el solapamiento $S =
\left(1+\bar{d}+\bar{d}^2/3\right)e^{-\bar{d}}$ y la integral del
[problema 5 de la práctica 1](../practica-dirigida-1-landauro-2022-ii/#problema-5):

$$
\langle1|H|2\rangle = -\frac{\varepsilon_0}{2}S-\varepsilon_0(1+\bar{d})\,e^{-\bar{d}}.
$$

**Suma.**

$$
\varepsilon_b = -|c_b|^2\varepsilon_0\left[1+\frac{2}{\bar{d}}-2\left(1+\frac{1}{\bar{d}}\right)e^{-2\bar{d}}+S+2(1+\bar{d})\,e^{-\bar{d}}\right].
$$

Los dos últimos términos se juntan en
$\left(3+3\bar{d}+\frac{\bar{d}^2}{3}\right)e^{-\bar{d}}$:

$$
\varepsilon_b = -|c_b|^2\,\frac{\hbar^2}{ma_B^2}\left[1+\frac{2}{\bar{d}}-2\left(1+\frac{1}{\bar{d}}\right)e^{-2\bar{d}}+3\left(1+\bar{d}+\frac{\bar{d}^2}{9}\right)e^{-\bar{d}}\right],
$$

con $|c_b|^2 = \dfrac{1}{2(1+S)}$.

**Comprobación.** Si $\bar{d}\to\infty$, $\varepsilon_b\to-\varepsilon_0/2 =
-13{,}6\ \text{eV}$, la energía del átomo de hidrógeno. Si $\bar{d}\to0$, el
corchete tiende a 6 y $|c_b|^2$, a $\frac{1}{4}$:
$\varepsilon_b\to-\frac{3}{2}\varepsilon_0$, que es la energía de un electrón en
un orbital 1s del hidrógeno frente a una carga $2e$.

{{< /details >}}

## Problema 8

Considere una molécula diatómica formada por un enlace de van der Waals
(potencial tipo Lennard-Jones). (a) Muestre que la distancia interatómica de
equilibrio es $R_0 = 2^{1/6}a$ y (b) encuentre la intensidad del potencial de
atracción en la molécula (es decir, en el equilibrio).

{{< details "Solución" >}}

Escribimos el potencial de Lennard-Jones como

$$
U(R) = 4\varepsilon\left[\left(\frac{a}{R}\right)^{12}-\left(\frac{a}{R}\right)^6\right].
$$

**(a)** En el equilibrio la derivada es cero:

$$
U'(R) = \frac{4\varepsilon}{R}\left[-12\left(\frac{a}{R}\right)^{12}+6\left(\frac{a}{R}\right)^6\right] = 0 \quad\Rightarrow\quad \left(\frac{a}{R_0}\right)^6 = \frac{1}{2}.
$$

Entonces $R_0 = 2^{1/6}a\approx1{,}12\,a$. Es un mínimo, porque $U$ es positivo
a distancias cortas y tiende a cero desde valores negativos a distancias largas.

**(b)** En el equilibrio

$$
U(R_0) = 4\varepsilon\left(\frac{1}{4}-\frac{1}{2}\right) = -\varepsilon.
$$

La intensidad del enlace es $\varepsilon$, la profundidad del pozo.

{{< /details >}}

## Problema 9

La interacción entre los dos átomos en una molécula diatómica está dada
hipotéticamente por

$$
U(R) = g\left[\frac{\rho}{R}\,e^{\rho/R}-\left(\frac{\rho}{R}\right)^6\right]
$$

donde $g$ y $\rho$ son constantes positivas y $R$ es la distancia entre los dos
átomos.

- (a) Grafique $U(R)/g$ versus $R/\rho$ para $R/\rho$ en los rangos
  $[0{,}076;\ 0{,}2]$ y $[0{,}72;\ 5]$.
- (b) Encuentre la ecuación que determina la longitud de enlace $R_0$.
- (c) Exprese la intensidad del enlace $e_0$ en términos de los parámetros $g$,
  $\rho$ y $R_0$. (La función exponencial no debería aparecer en la expresión
  final para $e_0$).

{{< details "Solución" >}}

**(a)** Las escalas de energía de los dos rangos son muy distintas.

{{< svg src="potencial.typ" alt="Dos gráficas de U sobre g contra R sobre rho. En el rango corto hay un pozo profundo, de unos menos 1,2 millones, cerca de 0,087. En el rango largo hay una barrera baja, de altura 1,73, cerca de 1,03, y luego la curva baja hacia cero." >}}

En el primer rango hay un mínimo profundo: es la longitud de enlace. En el
segundo hay un máximo bajo, una barrera que los átomos deben pasar para
enlazarse.

**(b)** Sea $u = \rho/R$. La condición $dU/dR = 0$ equivale a $dU/du = 0$:

$$
(1+u)\,e^u = 6u^5 \quad\Rightarrow\quad \left(1+\frac{\rho}{R_0}\right)e^{\rho/R_0} = 6\left(\frac{\rho}{R_0}\right)^5.
$$

La ecuación tiene dos raíces. La que corresponde al mínimo es $\rho/R_0 =
11{,}47$, es decir, $R_0 = 0{,}0872\,\rho$. La otra, $R = 1{,}03\,\rho$, es la
posición de la barrera.

**(c)** La intensidad es $e_0 = -U(R_0)$. Con la ecuación de la parte (b),
$e^{u_0} = \dfrac{6u_0^5}{1+u_0}$:

$$
e_0 = g\left[u_0^6-\frac{6u_0^6}{1+u_0}\right] = g\,u_0^6\,\frac{u_0-5}{u_0+1}.
$$

En términos de $R_0$,

$$
e_0 = g\left(\frac{\rho}{R_0}\right)^6\frac{\rho-5R_0}{\rho+R_0}.
$$

Con $R_0 = 0{,}0872\,\rho$ resulta $e_0\approx1{,}2\times10^6\,g$.

{{< /details >}}

## Problema 10

Considere un cristal molecular ficticio formado por una secuencia de cubos que
se teselan en las tres direcciones tal que en cada vértice del cubo hay un
átomo. Asuma que cada átomo en dicho cristal solo interacciona con sus vecinos
más cercanos a través del potencial de Morse

$$
V(r) = V_0\left[e^{-2\kappa(r-\lambda)}-2e^{-\kappa(r-\lambda)}\right],
$$

donde $V_0$, $\kappa$ y $\lambda$ son los parámetros que caracterizan al
potencial de Morse.

- (a) Encuentre el lado del cubo (constante de red) que forma el cristal y que
  equilibra las interacciones entre los átomos.
- (b) Determine la energía de enlace total del cristal. Asuma que hay $N$ átomos
  en el cristal y que la energía cinética de los átomos es cero.

{{< details "Solución" >}}

El cristal es cúbico simple. Cada átomo tiene 6 vecinos a la distancia $a$ y
cada enlace es de dos átomos. Con $N$ grande hay $3N$ enlaces:

$$
U(a) = 3N\,V(a) = 3NV_0\left[e^{-2\kappa(a-\lambda)}-2e^{-\kappa(a-\lambda)}\right].
$$

**(a)** En el equilibrio

$$
U'(a) = 6NV_0\kappa\left[e^{-\kappa(a-\lambda)}-e^{-2\kappa(a-\lambda)}\right] = 0 \quad\Rightarrow\quad e^{-\kappa(a-\lambda)} = 1.
$$

La constante de red es $a = \lambda$.

**(b)** En el equilibrio $V(\lambda) = -V_0$ y

$$
U = -3NV_0.
$$

La energía de enlace, la necesaria para separar todos los átomos, es $3NV_0$, es
decir, $3V_0$ por átomo.

{{< /details >}}
