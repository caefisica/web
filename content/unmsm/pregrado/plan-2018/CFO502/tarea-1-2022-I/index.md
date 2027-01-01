---
title: "Tarea 1, 2022-I"
layout: "exam"
exam: "Tarea 1"
semester: "2022-I"
author: "justo-rojas-tapia"
original: "https://drive.google.com/file/d/17nTWJKzUiIbMrcXSdzJN_fNN_aaQ0fpd/view"
date: 2027-01-01
draft: false
math: true
---

La primera asignación del 2022-I: series de Taylor con su error, el paso óptimo
de la diferencia centrada y el algebra de los operadores de diferencias hacia
atrás.

## Problema 1 (2 p)

Desarrolle la expresión $\sqrt{1+h}$ en serie de Taylor $T_4(x)$ mediante el
polinomio de grado 4 y calcule $\sqrt{1.0001}$ con el respectivo error de
truncamiento.

{{< details "Solución" >}}

Las derivadas de $f(h)=\sqrt{1+h}$ en el origen son $f'=1/2$, $f''=-1/4$,
$f'''=3/8$, $f^{(4)}=-15/16$, y la serie de Taylor a orden cuatro es el binomio
truncado:

$$
T_4(h)=1+\frac{h}{2}-\frac{h^2}{8}+\frac{h^3}{16}-\frac{5h^4}{128}
$$

Con $h=10^{-4}$:

$$
\sqrt{1.0001}\approx T_4(10^{-4})=1.0000499987500624
$$

que reproduce el valor exacto en todos los dígitos de la doble precisión. El
error de truncamiento lo acota el término siguiente: como
$f^{(5)}(0)=105/32\approx3.28$, el residuo de Lagrange da

$$
|R_4|\leq\frac{|f^{(5)}|}{5!}h^5\approx\frac{3.28}{120}\times10^{-20}\sim10^{-22}
$$

un error tan pequeño que la aritmética de máquina lo esconde por completo —el
punto del ejercicio: el error de truncamiento no es el que limita el cálculo,
sino el redondeo.

{{< /details >}}

## Problema 2 (4 p)

Considerar el problema de aproximación de la función $\cos(x)$ mediante el
desarrollo en serie de Taylor.

**(a)** Escribir un programa que calcule la aproximación de la función truncada
luego de $n=1,2,3,5,7,9$ términos $T_n(x)$ y el error de truncamiento calculado
comparado con el valor exacto de $\cos(x)$. Correr el programa con $x=\pi/12$.

**(b)** Para el caso de $n=5$ estimar el error de truncamiento mediante la
fórmula para $E_{n+1}$ y comparar con los resultados del punto (a).

**(c)** Modificar el programa desarrollado en el punto (a) que permita calcular
las aproximaciones de la función en el intervalo $x\in[-\pi/2,\pi/2]$ para
$n=1,2,3,5,7,9$ y guardar los datos $x$, $T_n(x)$ en una matriz. Graficar las
aproximaciones con diferentes $n$ en una sola gráfica. ¿En qué región es mejor
la convergencia?

{{< details "Solución" >}}

**(a)** La serie del coseno en potencias pares, $T_n(x)=\sum_{k=0}^{n-1}(-1)^k
x^{2k}/(2k)!$, corre en pocas líneas: un bucle sobre $n$, la suma término a
término —conviene actualizar cada término desde el anterior, $t_{k+1}=-t_k
x^2/((2k+1)(2k+2))$, en vez de recalcular factoriales— y la comparación con
`cos` de la librería. En $x=\pi/12$ la tabla de errores es

$$
\begin{array}{c|c}
n & |T_n-\cos x|\\\hline
1 & 3.4\times10^{-2}\\
2 & 2.0\times10^{-4}\\
3 & 4.5\times10^{-7}\\
5 & 4.2\times10^{-13}\\
7 & <10^{-15}
\end{array}
$$

**(b)** Como la serie es alternada y decreciente, el error queda acotado por el
primer término omitido —la fórmula $E_{n+1}$ del enunciado: para $n=5$ el
siguiente término es $x^{10}/10!$:

$$
E\approx\frac{(\pi/12)^{10}}{10!}=4.2\times10^{-13}
$$

que coincide con el error medido dígito a dígito —la confirmación experimental
de la cota de las series alternadas.

**(c)** Las curvas $T_n$ se separan del coseno crecientemente al alejarse del
centro: en $x\approx0$ hasta $n=1$ aproxima bien, mientras que cerca de los
extremos $\pm\pi/2$ hacen falta cinco o más términos. La lección del gráfico: la
serie converge en todo $\mathbb R$, pero **la convergencia es rápida solo cerca
del punto de expansión** —la región útil crece con $n$ desde el centro hacia
afuera, nunca al revés.

{{< /details >}}

## Problema 3 (2 p)

Si se aproxima la primera derivada de la función $f(x)=x^3-2x$ mediante el
esquema de diferencia centrada en $x=1$

$$
f'(x)=\frac{f(x+h)-f(x-h)}{2h}
$$

¿para valores de qué orden de $h$ se obtiene el mínimo error de cálculo?

{{< details "Solución" >}}

La respuesta corta: $h\sim10^{-5}$ a $10^{-6}$ en doble precisión, y la razón es
la competencia de los dos errores. El error de truncamiento de la fórmula
centrada es exactamente $h^2$ para esta función —como $f'''=6$ y las derivadas
superiores se anulan, la serie de Taylor deja un solo término— mientras que el
error de redondeo crece como $\epsilon/h$, con $\epsilon\sim10^{-16}$ el épsilon
de máquina. El total

$$
E(h)\approx h^2+\frac{\epsilon|f|}{h}
$$

se minimiza donde ambos errores se equilibran: $h^3\sim\epsilon/2$, es decir
$h^\ast\sim(\epsilon)^{1/3}\sim5\times10^{-6}$. La barrido numérico lo confirma:
el error cae como $h^2$ hasta $h\approx10^{-6}$, alcanza su mínimo de
$\sim10^{-12}$ cerca de esa escala y luego crece de nuevo por redondeo. Ningún
estudiante que grafica $E(h)$ en escala log-log vuelve a creer que «paso más
chico, resultado mejor».

{{< /details >}}

## Problema 4 (3+2+4 p)

Escriba un programa que calcule las diferencias finitas hacia atrás de cualquier
orden $\nabla^r$ y para cualquier conjunto $x_k,f_k$ con $k=0,1,2,3,\ldots,m$
valores de datos en la tabla.

**(a)** Aplicar el programa desarrollado para hallar todas las diferencias
finitas usando los datos de la siguiente tabla:

$$
\begin{array}{c|ccccccccc}
x & 0 & 0.375 & 0.75 & 1.125 & 1.5 & 1.975 & 2.25 & 2.625 & 3\\\hline
f(x) & 0 & 0.366 & 0.681 & 0.902 & 0.997 & 0.954 & 0.778 & 0.493 & 0.141
\end{array}
$$

**(b)** Aplicado a los datos de la tabla, determinar numéricamente la primera
derivada $Df(x_6)/dx$ mediante la fórmula general usando el esquema de los
operadores de diferencias finitas hacia atrás con 5 términos en la serie.

{{< details "Solución" >}}

**(a)** El programa es la recursión misma del operador: $\nabla f_k=f_k-f_{k-1}$
y $\nabla^r f_k=\nabla^{r-1}f_k-\nabla^{r-1}f_{k-1}$, implementada como tabla
triangular —cada columna se calcula de la anterior restando vecinas. En el nodo
$x_6=2.25$ las primeras diferencias salen

$$
\nabla f_6=-0.176,\qquad\nabla^2f_6=-0.133,\qquad\nabla^3f_6=0.005,\qquad\nabla^4f_6=0.017
$$

**(b)** El operador derivada en diferencias hacia atrás (la fórmula del
problema 5) truncado al cuarto orden da, con $h=0.375$:

$$
Df(x_6)\approx\frac1h\left(\nabla+\frac{\nabla^2}{2}+\frac{\nabla^3}{3}+\frac{\nabla^4}{4}\right)f_6
=\frac{1}{0.375}\left(-0.176-\frac{0.133}{2}+\frac{0.005}{3}+\frac{0.017}{4}\right)\approx-0.631
$$

¿Y cuánto vale realmente? Los datos de la tabla son $\mathrm{sen}\,x$
disfrazados —compárese $\mathrm{sen}(0.375)=0.366$— así que la derivada exacta
es $\cos(2.25)=-0.628$: la fórmula de cinco términos acierta dentro del medio
por ciento. Una observación sobre el enunciado: la tabla imprime $x_5=1.975$,
que rompe el paso uniforme de $0.375$ (el valor regular sería $1.875$); las
diferencias hacia atrás de la parte (a) no dependen del espaciado, pero la
fórmula del operador de la parte (b) sí supone paso constante —con los datos
impresos el cálculo usa el $h$ nominal.

{{< /details >}}

## Problema 5 (3 p)

Demuestre o derive las fórmulas de primera y segunda derivadas de una función
usando el operador de diferencia finita hacia atrás

$$
D=\frac1h\left(\nabla+\frac{\nabla^2}{2}+\frac{\nabla^3}{3}+\cdots\right)
\qquad
D^2=\frac{1}{h^2}\left(\nabla^2+\nabla^3+\frac{11}{12}\nabla^4+\cdots\right)
$$

{{< details "Solución" >}}

Toda la estructura cuelga de una identidad: la diferencia hacia atrás y el
operador de traslación se relacionan por $\nabla=1-E^{-1}$, y la serie de Taylor
escrita con operadores dice que $E=e^{hD}$ —trasladar un paso es exponentiar la
derivada. Despejando $D$ en función de $\nabla$:

$$
E^{-1}=1-\nabla=e^{-hD}
\quad\Longrightarrow\quad
-hD=\ln(1-\nabla)
$$

y la serie del logaritmo $\ln(1-y)=-y-y^2/2-y^3/3-\cdots$ da la primera fórmula
directamente:

$$
D=-\frac1h\ln(1-\nabla)=\frac1h\left(\nabla+\frac{\nabla^2}{2}+\frac{\nabla^3}{3}+\cdots\right)
$$

La segunda derivada es el cuadrado de este operador:

$$
D^2=\frac{1}{h^2}\left[\ln(1-\nabla)\right]^2
=\frac{1}{h^2}\left(\nabla+\frac{\nabla^2}{2}+\frac{\nabla^3}{3}+\cdots\right)^2
$$

y expandiendo el cuadrado —el término $\nabla^2$ sale solo del producto
$\nabla\cdot\nabla$; el de orden tres de $2\cdot\nabla\cdot\nabla^2/2=1$; el de
orden cuatro de $2\cdot\nabla\cdot\nabla^3/3+(\nabla^2/2)^2=2/3+1/4=11/12$—
aparecen los coeficientes impresos:

$$
D^2=\frac{1}{h^2}\left(\nabla^2+\nabla^3+\frac{11}{12}\nabla^4+\cdots\right)
$$

La elegancia del asunto es que no hay interpolación de por medio: es álgebra de
operadores pura, y el mismo truco con $E=e^{hD}$ genera las fórmulas de
diferencias hacia adelante y centradas cambiando la variable del logaritmo.

{{< /details >}}
