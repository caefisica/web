---
title: "Física Estadística: práctica dirigida 2, 2023-II"
layout: "exam"
exam: "Práctica dirigida 2"
semester: "2023-II"
author: "jesus-felix-sanchez-ortiz"
original: "https://drive.google.com/file/d/1KbK88NEYFWtZ2nFtmShvyGikxoDJ4Hoh/view"
date: 2026-12-31
draft: false
math: true
---

Práctica sobre combinatoria, fundamentos de probabilidades y distribuciones,
correspondiente a la semana 2 del curso.

## Problema 1

¿De cuántas maneras pueden sentarse 10 personas en un banco si hay 4 sitios
disponibles?

{{< details "Solución" >}}

Importa el orden en que ocupan los sitios, así que es una variación de 10
personas tomadas de a 4:

$$
V_{10,4}=10\times 9\times 8\times 7=5040
$$

{{< /details >}}

## Problema 2

En una clase de 10 alumnos van a distribuirse 3 premios. Averiguar de cuántos
modos puede hacerse si:

a) los premios son diferentes;

b) los premios son iguales.

{{< details "Solución" >}}

**a)** Si los premios se distinguen entre sí, entregarlos es asignar tres
personas ordenadas a tres premios: $10\times 9\times 8=720$ modos.

**b)** Si los premios son iguales, solo importa el conjunto de ganadores:

$$
\binom{10}{3}=\frac{10!}{3!\,7!}=120
$$

{{< /details >}}

## Problema 3

Cuando se arrojan simultáneamente 4 monedas,

a) ¿cuáles son los resultados posibles que se pueden obtener?

b) ¿cuántos casos hay en que salgan 2 caras y 2 sellos?

{{< details "Solución" >}}

**a)** Cada moneda tiene 2 resultados y las monedas son independientes, de modo
que hay $2^4=16$ resultados posibles, las cadenas de cuatro símbolos $C$ y $S$
desde $CCCC$ hasta $SSSS$.

**b)** Basta elegir qué dos monedas caen en cara:

$$
\binom{4}{2}=6
$$

{{< /details >}}

## Problema 4

Un alumno tiene que elegir 7 de las 10 preguntas de un examen. ¿De cuántas
maneras puede elegirlas? ¿Y si las 4 primeras son obligatorias?

{{< details "Solución" >}}

Sin restricciones:

$$
\binom{10}{7}=\binom{10}{3}=120
$$

Si las 4 primeras son obligatorias, quedan 3 preguntas por elegir entre las 6
restantes:

$$
\binom{6}{3}=20
$$

{{< /details >}}

## Problema 5

A partir de 5 matemáticos y 7 físicos hay que constituir una comisión de 2
matemáticos y 3 físicos. ¿De cuántas formas podría hacerse si:

a) todos son elegibles;

b) un físico particular ha de estar en esa comisión;

c) dos matemáticos concretos no pueden estar juntos?

{{< details "Solución" >}}

**a)** Las elecciones de matemáticos y físicos son independientes:

$$
\binom{5}{2}\binom{7}{3}=10\times 35=350
$$

**b)** Si un físico particular ya está fijo, se eligen los otros 2 físicos entre
los 6 restantes:

$$
\binom{5}{2}\binom{6}{2}=10\times 15=150
$$

**c)** Del total se restan las comisiones en que esos dos matemáticos están
juntos. Si ambos están, ellos son exactamente la pareja de matemáticos y solo
varían los físicos: $\binom{7}{3}=35$ comisiones. Quedan

$$
350-35=315
$$

{{< /details >}}

## Problema 6

Tres atletas toman parte en una competición. ¿De cuántas maneras podrían llegar
a la meta? (Pueden llegar juntos.)

{{< details "Solución" >}}

Se cuentan los resultados según los empates:

- Sin empates: $3!=6$ órdenes de llegada.
- Un empate de exactamente dos atletas: hay $\binom{3}{2}=3$ parejas que pueden
  empatar, y el par empatado y el atleta restante pueden llegar en 2 órdenes:
  $3\times 2=6$ resultados.
- Empate triple: 1 resultado.

En total $6+6+1=13$ maneras.

{{< /details >}}

## Problema 7

¿De cuántas formas se pueden sentar siete personas en torno a una mesa redonda
si:

a) no hay restricciones;

b) dos personas particulares no pueden sentarse juntas?

{{< details "Solución" >}}

**a)** En una mesa redonda solo importan las posiciones relativas: fijada una
persona, las otras 6 se ordenan libremente:

$$
(7-1)!=720
$$

**b)** Se restan los arreglos en que las dos personas sí están juntas. Unidas
forman un solo bloque, de modo que hay 6 objetos alrededor de la mesa, y el
bloque tiene 2 ordenaciones internas:

$$
(6-1)!\times 2=240
$$

Quedan $720-240=480$ formas.

{{< /details >}}

## Problema 8

¿Cuántos ramilletes distintos se pueden formar con 5 flores de variedades
distintas?

{{< details "Solución" >}}

Cada variedad entra o no entra en el ramillete, así que hay $2^5=32$
subconjuntos. Se excluye el conjunto vacío, que no es un ramillete:

$$
2^5-1=31
$$

{{< /details >}}

## Problema 9

Un jugador italiano expresó su sorpresa a Galileo, por observar que al jugar con
3 dados la suma 10 aparece con más frecuencia que la 9. Según el jugador los
casos favorables al 9 serían: 126, 135, 144, 225, 234 y 333; y al 10: 136, 145,
226, 235, 244 y 334. Pero Galileo vio que estas combinaciones no se pueden
considerar igualmente probables. Explicar por qué y calcular las
correspondientes probabilidades.

{{< details "Solución" >}}

Los dados son distinguibles, así que los $6^3=216$ resultados ordenados sí son
igualmente probables. Una combinación con tres valores distintos, como 126,
realiza $3!=6$ resultados ordenados; una con dos valores iguales, como 225,
realiza $3$; una triple, como 333, solo $1$. Por eso las combinaciones no
ordenadas no son igualmente probables.

Para la suma 9:

$$
\begin{aligned}
126,135,234 &\to 6\text{ c/u}, &144,225 &\to 3\text{ c/u}, &333 &\to 1\\
3\times 6+2\times 3+1 &= 25\ \text{casos}
\end{aligned}
$$

Para la suma 10:

$$
\begin{aligned}
136,145,235 &\to 6\text{ c/u}, &226,244,334 &\to 3\text{ c/u}\\
3\times 6+3\times 3 &= 27\ \text{casos}
\end{aligned}
$$

Por tanto

$$
P(9)=\frac{25}{216}\approx 0.116,\qquad P(10)=\frac{27}{216}=\frac18=0.125
$$

y la suma 10 es efectivamente más frecuente, aunque ambas tengan seis
combinaciones no ordenadas.

{{< /details >}}

## Problema 10

Un joven tiene un pleito sobre el que cree firmemente que él tiene la razón.
Sabe que hay dos tribunales:

a) Tribunal A: formado por 3 personas que, con independencia, tienen
probabilidad $p$, $p$, $1/2$ respectivamente de emitir un informe individual
correcto. El informe colectivo se obtiene mediante la regla de la mayoría entre
los tres informes individuales.

b) Tribunal B: formado por 1 persona que tiene probabilidad $p$ de emitir un
informe correcto.

¿Por cuál de los dos tribunales debería optar el joven? Razonar la respuesta
matemáticamente.

{{< details "Solución" >}}

El tribunal A acierta cuando al menos dos de sus miembros aciertan. Con
probabilidades $p$, $p$ y $1/2$, los casos favorables son:

$$
\begin{aligned}
P_A&=\underbrace{p\cdot p\cdot\tfrac12}_{\text{los tres}}
+\underbrace{p(1-p)\tfrac12}_{1\text{ y }3}
+\underbrace{(1-p)p\,\tfrac12}_{2\text{ y }3}
+\underbrace{p\cdot p\left(1-\tfrac12\right)}_{1\text{ y }2\text{ solos}}\\[4pt]
&=\frac{p^2}{2}+\frac{p(1-p)}{2}+\frac{p(1-p)}{2}+\frac{p^2}{2}
=p^2+p(1-p)=p
\end{aligned}
$$

El tribunal A acierta con la misma probabilidad $p$ que el tribunal B: el tercer
miembro, que acierta solo la mitad de las veces, diluye exactamente la ventaja
de la mayoría. Al joven le es indiferente cuál de los dos elija.

{{< /details >}}

## Problema 11

Se consideran dos números aleatorios elegidos uniformemente y con independencia
dentro del intervalo $[0,1]$.

a) Calcular la probabilidad de que su diferencia sea mayor que $1/6$.

b) Calcular la probabilidad de que su suma sea mayor que 1.

c) Calcular la probabilidad de que su producto sea mayor que $1/7$.

{{< details "Solución" >}}

El par $(x,y)$ se distribuye uniformemente en el cuadrado unidad, de modo que
cada probabilidad es el área de la región favorable.

**a)** La región $|x-y|>1/6$ son dos triángulos rectángulos de cateto $5/6$:

$$
P=2\times\frac12\left(\frac56\right)^2=\frac{25}{36}\approx 0.694
$$

**b)** La recta $x+y=1$ divide el cuadrado en dos triángulos iguales:

$$
P=\frac12
$$

**c)** La región $xy>c$ con $c=1/7$ queda sobre la hipérbola $y=c/x$. Su área es

$$
P=\int_c^1\left(1-\frac{c}{x}\right)\mathrm dx
=\Bigl[x-c\ln x\Bigr]_c^1=1-c+c\ln c
$$

Con $c=1/7$:

$$
P=\frac67-\frac{\ln 7}{7}=\frac{6-\ln 7}{7}\approx 0.579
$$

{{< /details >}}

## Problema 12

En una universidad se ha observado que el 60 % de los estudiantes que se
matriculan lo hacen en una carrera de Ciencias, mientras que el otro 40 % lo
hacen en carreras de Humanidades. Si un determinado día se realizan 20
matrículas, calcular la probabilidad de que:

a) haya igual número de matrículas en Ciencias y en Humanidades;

b) el número de matrículas en Ciencias sea menor que en Humanidades;

c) haya al menos 8 matrículas en Ciencias;

d) no haya más de 12 matrículas en Ciencias;

e) si las cinco primeras matrículas son de Humanidades, calcular la probabilidad
de que: e.1) en total haya igual número de matrículas en Ciencias y en
Humanidades; e.2) en total haya al menos 6 en Ciencias más que en Humanidades.

{{< details "Solución" >}}

El número $X$ de matrículas en Ciencias es binomial con $n=20$ y $p=0.6$:

$$
P(X=k)=\binom{20}{k}(0.6)^k(0.4)^{20-k}
$$

**a)** Igual número significa $X=10$:

$$
P(X=10)=\binom{20}{10}(0.6)^{10}(0.4)^{10}\approx 0.1171
$$

**b)** Ciencias menor que Humanidades es $X<10$, es decir $X\leq 9$:

$$
P(X\leq 9)=\sum_{k=0}^{9}\binom{20}{k}(0.6)^k(0.4)^{20-k}\approx 0.1275
$$

**c)** Al menos 8 en Ciencias:

$$
P(X\geq 8)=1-P(X\leq 7)\approx 0.9790
$$

**d)** No más de 12 en Ciencias:

$$
P(X\leq 12)=\sum_{k=0}^{12}\binom{20}{k}(0.6)^k(0.4)^{20-k}\approx 0.5841
$$

**e)** Si las cinco primeras son de Humanidades, quedan 15 matrículas
independientes, de las que $Y$ es binomial con $n=15$ y $p=0.6$.

e.1) Igualdad total exige 10 de Ciencias, así que $Y=10$:

$$
P(Y=10)=\binom{15}{10}(0.6)^{10}(0.4)^{5}\approx 0.1859
$$

e.2) Al menos 6 más en Ciencias es $X-(20-X)\geq 6$, es decir $X\geq 13$. Como
las cinco primeras fueron de Humanidades, se necesita $Y\geq 13$:

$$
P(Y\geq 13)=\sum_{k=13}^{15}\binom{15}{k}(0.6)^k(0.4)^{15-k}\approx 0.0271
$$

{{< /details >}}

## Problema 13

En un año se otorgará uno de tres premios (a la investigación, la enseñanza y el
servicio) a algunos de los estudiantes, de un grupo de 25, de posgrado del
departamento de estadística. Si cada estudiante puede recibir un premio como
máximo, ¿cuántas selecciones posibles habría?

{{< details "Solución" >}}

Los premios son distintos y van a personas distintas. El de investigación tiene
25 candidatos posibles, el de enseñanza queda con 24 y el de servicio con 23:

$$
25\times 24\times 23=13\,800
$$

{{< /details >}}

## Problema 14

A una clase de estadística para ingenieros asisten 25 estudiantes de ingeniería
industrial, 10 de ingeniería mecánica, 10 de ingeniería eléctrica y 8 de
ingeniería civil. Si el profesor elige al azar a un estudiante para que conteste
una pregunta, ¿qué probabilidades hay de que el elegido sea:

a) estudiante de ingeniería industrial;

b) estudiante de ingeniería civil o estudiante de ingeniería eléctrica?

{{< details "Solución" >}}

En total hay $25+10+10+8=53$ estudiantes.

**a)** Probabilidad de industrial:

$$
P=\frac{25}{53}\approx 0.472
$$

**b)** Civil o eléctrica. Los dos grupos son excluyentes y suman $8+10=18$
estudiantes:

$$
P=\frac{18}{53}\approx 0.340
$$

{{< /details >}}

## Problema 15

Represente en forma analítica y gráfica la función de densidad que representa la
distribución binomial, analice sus propiedades y formule un ejemplo de
aplicación a problemas de la física.

{{< details "Solución" >}}

La distribución binomial cuenta los éxitos $k$ en $n$ pruebas independientes con
probabilidad de éxito $p$:

$$
P(k)=\binom{n}{k}p^k(1-p)^{n-k},\qquad k=0,1,\dots,n
$$

Propiedades: está normalizada por el binomio de Newton, $\sum_k
P(k)=(p+(1-p))^n=1$; su media es $\langle k\rangle=np$ y su varianza
$\sigma^2=np(1-p)$. Es unimodal, casi simétrica para $p=1/2$ y sesgada en otros
casos; para $n$ grande se aproxima a una gaussiana centrada en $np$. Su gráfica
son barras sobre los enteros $0,\dots,n$ con altura máxima cerca de $np$.

Ejemplo físico: un contador detecta cada partícula con eficiencia $\varepsilon$.
Si cruzan $n$ partículas, el número de cuentas registradas es binomial con
$p=\varepsilon$, lo que permite deducir la eficiencia del detector a partir del
conteo medio y su dispersión.

{{< /details >}}

## Problema 16

Represente en forma analítica y gráfica la función de densidad que representa la
distribución de Poisson, analice sus propiedades y formule un ejemplo de
aplicación a problemas de la física.

{{< details "Solución" >}}

La distribución de Poisson es el límite de la binomial cuando $n\to\infty$ y
$p\to 0$ con $\lambda=np$ fijo:

$$
P(k)=e^{-\lambda}\frac{\lambda^k}{k!},\qquad k=0,1,2,\dots
$$

Propiedades: está normalizada porque $\sum_k\lambda^k/k!=e^\lambda$; su media y
su varianza son ambas iguales a $\lambda$. Para $\lambda$ pequeño es muy sesgada
hacia los valores bajos y al crecer $\lambda$ se vuelve casi gaussiana. Su
gráfica son barras sobre los enteros no negativos, con máximo cerca de
$k\approx\lambda$.

Ejemplo físico: el número de desintegraciones de una fuente radiactiva en un
intervalo fijo. Los núcleos son muchos y cada uno tiene probabilidad pequeñísima
de decaer en el intervalo, así que el conteo sigue a Poisson; por eso la
fluctuación relativa del conteo es $1/\sqrt{\lambda}$, la base de la estadística
de detección de radiación.

{{< /details >}}

## Problema 17

Represente en forma analítica y gráfica la función de densidad que representa la
distribución uniforme o rectangular, analice sus propiedades y formule un
ejemplo de aplicación a problemas de la física.

{{< details "Solución" >}}

La densidad uniforme en $[a,b]$ es constante dentro del intervalo y nula fuera:

$$
f(x)=\begin{cases}\dfrac{1}{b-a}, & a\leq x\leq b\\[4pt] 0, & \text{en otro caso}\end{cases}
$$

Propiedades: está normalizada porque el rectángulo tiene área $(b-a)/(b-a)=1$;
su media es $(a+b)/2$ y su varianza $(b-a)^2/12$. Su gráfica es un rectángulo de
altura $1/(b-a)$ entre $a$ y $b$.

Ejemplo físico: la fase de una onda muestreada en instantes aleatorios, o la
posición angular del cierre de un contacto respecto del ciclo de la red
eléctrica. Al no haber fase privilegiada, la distribución es uniforme en
$[0,2\pi]$; de ahí que el valor cuadrático medio del seno muestreado sea $1/2$.

{{< /details >}}

## Problema 18

Represente en forma analítica y gráfica la función de densidad que representa la
distribución exponencial, analice sus propiedades y formule un ejemplo de
aplicación a problemas de la física.

{{< details "Solución" >}}

La densidad exponencial describe el tiempo de espera hasta el primer evento de
un proceso de Poisson de tasa $\lambda$:

$$
f(t)=\begin{cases}\lambda e^{-\lambda t}, & t\geq 0\\ 0, & t<0\end{cases}
$$

Propiedades: está normalizada; su media y su desviación estándar son ambas
$1/\lambda$. No tiene memoria: $P(t>s+u\mid t>s)=P(t>u)$, de modo que la espera
restante no depende de lo ya esperado. Su gráfica es una curva que decrece desde
$f(0)=\lambda$ con vida media $1/\lambda$.

Ejemplo físico: el tiempo de vida de un núcleo radiactivo, con $\lambda=\ln
2/T_{1/2}$. La ley de decaimiento $N(t)=N_0e^{-\lambda t}$ es la fracción de
núcleos cuyo tiempo de vida supera $t$, es decir, la función de supervivencia de
esta distribución.

{{< /details >}}

## Problema 19

Represente en forma analítica y gráfica la función de densidad que representa la
distribución normal o gaussiana, analice sus propiedades y formule un ejemplo de
aplicación a problemas de la física.

{{< details "Solución" >}}

La densidad normal de media $\mu$ y varianza $\sigma^2$ es

$$
f(x)=\frac{1}{\sqrt{2\pi}\,\sigma}
\exp\left[-\frac{(x-\mu)^2}{2\sigma^2}\right]
$$

Propiedades: es simétrica alrededor de $\mu$, donde tiene su máximo; los puntos
de inflexión están en $\mu\pm\sigma$; cerca del 68 % de la probabilidad cae en
$\mu\pm\sigma$ y el 95 % en $\mu\pm2\sigma$. Por el teorema central del límite,
la suma de muchas variables independientes tiende a esta distribución, sea cual
sea la ley de cada una. Su gráfica es la campana de Gauss centrada en $\mu$ con
anchura $\sigma$.

Ejemplo físico: la distribución de velocidades de Maxwell en una dimensión. La
componente $v_x$ de la velocidad de las moléculas de un gas en equilibrio es
gaussiana con $\mu=0$ y $\sigma^2=k_{\mathrm BT}/m$, resultado que sigue de la
estadística de Boltzmann y que se verifica en la anchura Doppler de las líneas
espectrales.

{{< /details >}}
