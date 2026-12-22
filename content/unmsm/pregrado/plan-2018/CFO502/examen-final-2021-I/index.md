---
title: "Física Computacional II: examen final 2021-I"
layout: "exam"
exam: "Examen final"
semester: "2021-I"
author: "justo-rojas-tapia"
original: "https://drive.google.com/file/d/1qYRLOd73CGlTpNXK5ZUVeAJnPamlOYgB/view"
date: 2026-12-22
draft: false
math: true
---

La hoja lleva el título "Segundo examen parcial". Los puntos de cada parte van
entre paréntesis.

## Problema 1

Considere un péndulo matemático, es decir, un sistema de un cuerpo de masa $m =
1$ kg fijado al final de una barra rígida de masa despreciable y de longitud
$L = 9{,}81$ m. El otro extremo de la barra está fijado en un punto y puede
girar en el plano vertical sin fricción. El sistema se encuentra en un medio que
opone resistencia a la masa $m$, y esta fuerza de resistencia es linealmente
proporcional a la velocidad, $F_r = b|v|$, donde $b$ caracteriza el
amortiguamiento del medio.

a) (2p) Formule el modelo matemático del sistema (deduzca la ecuación
diferencial en términos del ángulo $\theta$) más las condiciones iniciales
$\theta_0$, $v_a(t=0) = 0$.

b) (3p) Escriba un código o modifique lo utilizado para resolver numéricamente
las ecuaciones mediante el algoritmo de Runge-Kutta de cuarto orden, que calcule
y guarde en un archivo los siguientes datos: $t_i$, $\theta(t_i)$, velocidad
angular$(t_i)$, $E_p(t_i)$, $E_c(t_i)$ y $E_t(t_i)$.

c) (1p) Corra el programa desarrollado con paso $dt = 0{,}1$ s, $t_{max} =
10\pi$, asumiendo la fuerza de fricción despreciable, y analice los periodos de
oscilación de los casos de ecuación lineal ($\theta_0 = 10$ grados) y no lineal
($\theta_0 = 80$ grados). ¿En qué caso el periodo $T$ es mayor o menor, o son
iguales? Compruebe la conservación de la energía total.

d) (3p) Ejecute el programa con $dt = 0{,}1$ s, $t_{max} = 10\pi$ para 2 valores
del coeficiente de amortiguamiento $Q = \frac{b}{mL} = 0{,}2$ y 0,4. Presente
las gráficas de ambos casos en una sola gráfica. Para el caso de $Q = 0{,}2$
determine el tiempo de relajación $\tau$ como el tiempo en el cual la amplitud
de oscilación disminuye en $e$ veces. Para el caso de $Q = 0{,}4$, ¿en qué
momento de tiempo el valor absoluto de la velocidad angular es máximo y cuál es
el ángulo correspondiente a este tiempo? (Puede ser útil la gráfica del espacio
de fases.)

**Nota:** con $F_r=bv$, el coeficiente de $\theta'$ es $b/m$, no $b/(mL)$. La
solución toma $Q$ como ese coeficiente. La hoja tampoco da $\theta_0$ en la
parte d); aquí se usa 80°.

{{< details "Solución" >}}

a) La componente tangencial del peso es $-mg\operatorname{sen}\theta$. La
velocidad es $v=L\theta'$ y la resistencia es $-bL\theta'$. La segunda ley de
Newton da $mL\theta''=-mg\operatorname{sen}\theta-bL\theta'$, es decir

$$
\theta''+Q\theta'+\frac gL\operatorname{sen}\theta = 0, \qquad Q=\frac bm, \qquad \theta(0)=\theta_0,\quad \theta'(0)=0
$$

Como sistema de primer orden: $\theta'=\omega$ y
$\omega'=-(g/L)\operatorname{sen}\theta-Q\omega$. Las energías son
$E_p=mgL(1-\cos\theta)$ y $E_c=\frac12mL^2\omega^2$.

b) El programa guarda en un archivo por cada valor de $Q$ las columnas $t$,
$\theta$, $\omega$, $E_p$, $E_c$ y $E_t$:

```python
import numpy as np

m, L, g, dt = 1.0, 9.81, 9.81, 0.1

def F(y, Q):
    return np.array([y[1], -g / L * np.sin(y[0]) - Q * y[1]])

def pendulo(grados, Q, tmax=10 * np.pi):
    y, datos = np.array([np.radians(grados), 0.0]), []
    for i in range(round(tmax / dt) + 1):
        Ep = m * g * L * (1 - np.cos(y[0]))
        Ec = m * (L * y[1]) ** 2 / 2
        datos.append((i * dt, y[0], y[1], Ep, Ec, Ep + Ec))
        k1 = F(y, Q)
        k2 = F(y + dt / 2 * k1, Q)
        k3 = F(y + dt / 2 * k2, Q)
        k4 = F(y + dt * k3, Q)
        y = y + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
    return np.array(datos)

for grados in (10, 80):
    d = pendulo(grados, 0)
    t, th = d[:, 0], d[:, 1]
    i = np.where(th[:-1] * th[1:] < 0)[0]
    ceros = t[i] + dt * th[i] / (th[i] - th[i + 1])
    print(grados, "T =", 2 * np.diff(ceros).mean(), "E =", d[0, 5], d[-1, 5])

for Q in (0.2, 0.4):
    d = pendulo(80, Q)
    i = np.abs(d[:, 2]).argmax()
    print(Q, "máx", d[i, 0], d[i, 2], np.degrees(d[i, 1]))
    np.savetxt(f"pendulo-{Q}.txt", d)
```

c) El periodo se mide con los cruces por $\theta=0$.

| $\theta_0$ | $T$ (s) | $E_t$ inicial (J) | $E_t$ final (J) |
| ---------- | ------- | ----------------- | --------------- |
| 10°        | 6,295   | 1,46204           | 1,46204         |
| 80°        | 7,147   | 79,5249           | 79,5246         |

El periodo es mayor para 80°. La ecuación lineal da $T=2\pi\sqrt{L/g}=6{,}283$ s
para cualquier amplitud. En la ecuación no lineal
$\operatorname{sen}\theta<\theta$, la fuerza que regresa al péndulo es menor y
la oscilación tarda más. La energía total se conserva con un error relativo
menor que 5 partes por millón.

d) Las dos curvas, con $\theta_0=80^\circ$:

{{< img src="pendulo.png" alt="Ángulo del péndulo en función del tiempo para Q = 0,2 y Q = 0,4. Las dos oscilaciones se amortiguan, la segunda más rápido" >}}

**Tiempo de relajación, $Q=0{,}2$.** Para ángulos pequeños la amplitud decae
como $e^{-Qt/2}$, y entonces $\tau=2/Q=10$ s. En la curva, los máximos sucesivos
son 80°, 55,0° (3,5 s), 39,1° (6,8 s), 28,1° (10,0 s) y 20,4° (13,2 s). El valor
$80^\circ/e=29{,}4^\circ$ se alcanza cerca de los 10 s, de acuerdo con la
estimación.

**Velocidad angular máxima, $Q=0{,}4$.** Ocurre en $t=1{,}7$ s, durante la
primera bajada. Vale $|\omega|=0{,}949$ rad/s y el ángulo es
$\theta=19{,}9^\circ$. El máximo llega antes de pasar por la vertical: ahí la
aceleración ya es cero, porque la resistencia iguala a la componente tangencial
del peso.

{{< /details >}}

## Problema 2

(2p) Calcule mediante el método Monte Carlo, usando números pseudoaleatorios
distribuidos uniformemente, la integral

$$
I = \int_0^2\sqrt{4-x^2}\,dx \tag{1}
$$

con tolerancia de 0,01. También halle la varianza y la desviación estándar
$\sigma$.

{{< details "Solución" >}}

La integral es $2$ veces el promedio de $f(x)$ con $x$ uniforme en $[0,2]$. La
varianza de las muestras es cercana a 0,8. Para que el error $\sigma/\sqrt N$
sea menor que 0,01 hacen falta más de $0{,}8/0{,}01^2=8000$ puntos. Se usan
$N=20000$. El programa del [problema 3](#problema-3) calcula los dos casos. Con
números uniformes da:

$$
I = 3{,}143\pm0{,}006, \qquad \sigma^2=0{,}80, \qquad \sigma=0{,}89
$$

El valor exacto es $\pi$, un cuarto del área de un círculo de radio 2.

{{< /details >}}

## Problema 3

(4p) Modifique el programa elaborado en el punto 2 de tal manera que calcule la
integral (1) con el método Monte Carlo usando muestreo por importancia, con los
números pseudoaleatorios distribuidos de acuerdo a una $p(x)$ escogida
adecuadamente y generados con el método de rechazo.

{{< details "Solución" >}}

Conviene una $p(x)$ que baje junto con $f(x)$ y que no se anule en $[0,2]$. Se
elige la recta

$$
p(x) = \frac{4-x}{6}, \qquad \int_0^2 p(x)\,dx = 1
$$

Su máximo es $2/3$. En el método de rechazo se toma $x$ uniforme en $[0,2]$ y
$r$ uniforme en $[0,1]$, y se acepta $x$ si $\frac23r<p(x)$. Se acepta el 75 %
de los intentos.

```python
import numpy as np

rng = np.random.default_rng(1)

def f(x):
    return np.sqrt(4 - x**2)

def p(x):
    return (4 - x) / 6

def reyeccion(N):
    x = np.empty(0)
    while len(x) < N:
        prueba, r = 2 * rng.random(N), rng.random(N)
        x = np.append(x, prueba[r * 2 / 3 < p(prueba)])
    return x[:N]

def resumen(nombre, s):
    print(nombre, s.mean(), s.var(), s.std(), s.std() / np.sqrt(len(s)))

N = 20000
resumen("uniforme", 2 * f(2 * rng.random(N)))
x = reyeccion(N)
resumen("importancia", f(x) / p(x))
```

Con 20000 puntos aceptados:

$$
I = 3{,}147\pm0{,}003, \qquad \sigma^2=0{,}216, \qquad \sigma=0{,}46
$$

La diferencia con $\pi$ es 1,7 veces el error estimado, algo normal en un
cálculo al azar. La varianza baja casi 4 veces respecto al muestreo uniforme.

{{< /details >}}
