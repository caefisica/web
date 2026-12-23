---
title: "Física Computacional II: examen final 2019-II"
layout: "exam"
exam: "Examen final"
semester: "2019-II"
author: "chachi-rojas-ayala"
original: "https://drive.google.com/file/d/1wPvK4tiK-IjsIj6ob912jr0kn8-nmqbU/view"
date: 2026-12-22
draft: false
math: true
---

Fecha: 12 de diciembre de 2019. El examen lleva el título "Examen final de
Análisis Numérico".

## Problema 1

La forma de un arco parabólico está dada por $y = 0{,}1x(30-x)$, en metros. Su
longitud es

$$
L = \int_0^{30}\sqrt{1+\left(\frac{dy}{dx}\right)^2}\,dx
$$

Calcule la longitud por el método de Monte Carlo y por la regla extendida de
Simpson, con 10 intervalos iguales desde $x=0$ hasta $x=30$. Discuta los
métodos.

{{< details "Solución" >}}

La derivada es $dy/dx = 3-0{,}2x$, así que el integrando es
$f(x)=\sqrt{1+(3-0{,}2x)^2}$.

En Monte Carlo se toman $N$ puntos uniformes en $[0,30]$. La integral es 30
veces el promedio de $f$, y el error estadístico es $\sigma/\sqrt N$.

```python
import numpy as np

def f(x):
    return np.sqrt(1 + (3 - 0.2 * x) ** 2)

h = 3
x = np.linspace(0, 30, 11)
c = np.array([1, 4, 2, 4, 2, 4, 2, 4, 2, 4, 1])
print("Simpson", h / 3 * np.sum(c * f(x)))

rng = np.random.default_rng(1)
for N in (100, 10000, 1000000):
    s = 30 * f(30 * rng.random(N))
    print("Monte Carlo", N, s.mean(), s.std() / np.sqrt(N))
```

El valor exacto es $L=56{,}5264$ m.

| Método                 | $L$ (m)        | Error (m) |
| ---------------------- | -------------- | --------- |
| Simpson, 10 intervalos | 56,5222        | 0,0042    |
| Monte Carlo, $N=100$   | 56,6 ± 1,9     | 0,06      |
| Monte Carlo, $N=10^4$  | 56,68 ± 0,20   | 0,16      |
| Monte Carlo, $N=10^6$  | 56,531 ± 0,020 | 0,005     |

En una dimensión y con una función suave conviene Simpson. Con 11 evaluaciones
llega a la misma precisión que Monte Carlo con un millón. El error de Simpson
baja como $1/n^4$ y el de Monte Carlo como $1/\sqrt N$: para ganar una cifra
hacen falta 100 veces más puntos. En la tabla, el error de $N=100$ es pequeño
solo por azar; lo que cuenta es la incertidumbre de ±1,9 m.

{{< /details >}}

## Problema 2

Calcule por el método de Monte Carlo y por la regla extendida de Simpson, con 10
intervalos en cada dirección, la integral

$$
I = \int_0^{\pi}\int_0^{\operatorname{sen}x}\exp(-x^2-y^2)\,dy\,dx
$$

{{< details "Solución" >}}

**Simpson.** Para cada $x_i$ se integra en $y$ desde 0 hasta
$\operatorname{sen}x_i$ con 10 intervalos. Luego se integran esos 11 resultados
en $x$.

**Monte Carlo.** Se eligen puntos uniformes en el rectángulo $0\le x\le\pi$,
$0\le y\le1$, de área $\pi$. El integrando vale 0 si $y>\operatorname{sen}x$. La
integral es $\pi$ por el promedio.

```python
import numpy as np

c = np.array([1, 4, 2, 4, 2, 4, 2, 4, 2, 4, 1])

def f(x, y):
    return np.exp(-(x**2) - y**2)

def interior(x):
    y = np.linspace(0, np.sin(x), 11)
    return np.sin(x) / 30 * np.sum(c * f(x, y))

x = np.linspace(0, np.pi, 11)
print("Simpson", np.pi / 30 * np.sum(c * np.array([interior(xi) for xi in x])))

rng = np.random.default_rng(1)
for N in (10000, 1000000):
    x, y = np.pi * rng.random(N), rng.random(N)
    s = np.pi * np.where(y < np.sin(x), f(x, y), 0)
    print("Monte Carlo", N, s.mean(), s.std() / np.sqrt(N))
```

| Método                      | $I$             |
| --------------------------- | --------------- |
| Simpson, 10 × 10 intervalos | 0,36687         |
| Monte Carlo, $N=10^4$       | 0,365 ± 0,007   |
| Monte Carlo, $N=10^6$       | 0,3662 ± 0,0007 |
| Valor de referencia         | 0,36623         |

El error de Simpson es 0,0006, igual al de Monte Carlo con un millón de puntos.
La ventaja de Simpson se reduce al pasar a dos dimensiones, y desaparece cuando
la integral tiene muchas.

{{< /details >}}

## Problema 3

Un circuito tiene una inductancia $L = 100$ henrys y una resistencia $R = 2$
ohms en serie con una fuente continua de 10 V. El interruptor se cierra en
$t=0$. La corriente cumple

$$
L\frac{dI}{dt}+RI = E, \qquad I(0)=0
$$

{{< svg src="circuito.typ" alt="Circuito en serie con una fuente E, un interruptor SW, una inductancia L y una resistencia R" >}}

Determine $I$ en $t = 1, 2, 3, 4$ y 5 segundos por el método de Euler hacia
adelante con $h = 0{,}01$. Evalúe el error comparando con la solución exacta
$I(t) = (E/R)(1-e^{-Rt/L})$. Estudie el efecto de $h$ repitiendo el cálculo con
$h = 0{,}1$.

{{< details "Solución" >}}

El método de Euler hacia adelante da

$$
I_{n+1} = I_n+\frac{h}{L}(E-RI_n)
$$

```python
import numpy as np

L, R, E = 100.0, 2.0, 10.0
for h in (0.01, 0.1):
    corriente = 0.0
    for n in range(1, round(5 / h) + 1):
        corriente += h * (E - R * corriente) / L
        if n % round(1 / h) == 0:
            exacta = E / R * (1 - np.exp(-R * n * h / L))
            print(h, round(n * h), round(corriente, 6), round(exacta, 6))
```

| $t$ (s) | Exacta (A) | $h=0{,}01$ | Error    | $h=0{,}1$ | Error    |
| ------- | ---------- | ---------- | -------- | --------- | -------- |
| 1       | 0,099007   | 0,099016   | 0,000009 | 0,099105  | 0,000098 |
| 2       | 0,196053   | 0,196072   | 0,000019 | 0,196245  | 0,000192 |
| 3       | 0,291177   | 0,291206   | 0,000029 | 0,291460  | 0,000283 |
| 4       | 0,384418   | 0,384455   | 0,000037 | 0,384788  | 0,000370 |
| 5       | 0,475813   | 0,475858   | 0,000045 | 0,476266  | 0,000453 |

Al multiplicar $h$ por 10, el error también se multiplica por 10. El método de
Euler es de primer orden. En los dos casos el resultado queda por encima del
exacto, porque la pendiente disminuye con el tiempo y Euler usa la del inicio de
cada paso.

{{< /details >}}

## Problema 4

Se lanza un proyectil a 45° con componentes de velocidad $u(0)=v(0)=150$ m/seg.
Las ecuaciones de movimiento son

$$
u' = -cVu, \qquad v' = -g-cVv, \qquad V=\sqrt{u^2+v^2}
$$

donde $c = 0{,}005$ es el coeficiente de arrastre y $g = 9{,}8$ m/seg². La
trayectoria se obtiene de $x'=u$, $y'=v$, o bien de

$$
x = \int_0^t u(t')\,dt', \qquad y = \int_0^t v(t')\,dt'
$$

Resuelva las ecuaciones de $u$ y $v$ por el método de Runge-Kutta de segundo
orden, evalúe $x$ e $y$, y grafique la trayectoria.

{{< details "Solución" >}}

Se reúnen las cuatro variables en un vector $\mathbf s=(x,y,u,v)$ con $\mathbf
s'=\mathbf F(\mathbf s)$. En cada paso:

$$
\mathbf k_1 = h\mathbf F(\mathbf s_n), \qquad \mathbf k_2 = h\mathbf F(\mathbf s_n+\mathbf k_1), \qquad \mathbf s_{n+1} = \mathbf s_n+\tfrac12(\mathbf k_1+\mathbf k_2)
$$

Así la posición se integra con el mismo método que la velocidad.

```python
import numpy as np

c, g, h = 0.005, 9.8, 0.01

def F(s):
    x, y, u, v = s
    V = np.hypot(u, v)
    return np.array([u, v, -c * V * u, -g - c * V * v])

s = np.array([0.0, 0.0, 150.0, 150.0])
tray = [s]
while s[1] >= 0:
    k1 = h * F(s)
    k2 = h * F(s + k1)
    s = s + (k1 + k2) / 2
    tray.append(s)
tray = np.array(tray)
i = tray[:, 1].argmax()
print("altura", i * h, tray[i, :2])
print("caída", (len(tray) - 1) * h, tray[-1])
np.savetxt("trayectoria.txt", tray)
```

{{< svg src="trayectoria.typ" alt="Trayectoria del proyectil. Sube hasta 192 m y cae a 392 m, con una bajada más empinada que la subida" >}}

- Altura máxima: 191,6 m, en $t=4{,}70$ s y $x=262{,}4$ m.
- Caída: $t=12{,}23$ s y $x=392{,}4$ m, con velocidad (8,3; −40,1) m/seg.

Sin aire, el alcance sería $2uv/g = 4592$ m. La trayectoria no es simétrica: el
proyectil pierde casi toda su velocidad horizontal y cae con mucha pendiente.

{{< /details >}}
