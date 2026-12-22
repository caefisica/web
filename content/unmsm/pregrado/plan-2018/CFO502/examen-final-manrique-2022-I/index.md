---
title: "Física Computacional II: examen final 2022-I (Manrique)"
layout: "exam"
exam: "Examen final (Manrique)"
semester: "2022-I"
author: "erich-victor-manrique-castillo"
original: "https://drive.google.com/file/d/1oF5ndgUCgtYlwplTD6uLQDDZiwlXyAzq/view"
date: 2026-12-22
draft: false
math: true
---

La copia del examen está incompleta. Estas son las cuatro preguntas que se ven.

## Problema 1

La ecuación

$$
\ddot x+\mu\dot x^3+x = 0
$$

describe una masa puntual unida a un resorte ideal, con una fricción viscosa
proporcional al cubo de la velocidad. Resuélvala por el método de Verlet en
forma de velocidades con $\mu = 0{,}2$, $x(0) = 1$, $\dot x(0) = 1$, $dt =
0{,}001$ y $0<t<50$.

{{< details "Solución" >}}

La aceleración es $a(x,v)=-\mu v^3-x$. El método necesita $a_{n+1}$, que depende
de $v_{n+1}$. Primero se estima la velocidad con $v_n+a_n\,dt$ y luego se
corrige:

$$
\begin{aligned} x_{n+1} &= x_n+v_n\,dt+\tfrac12a_n\,dt^2\\ v_{n+1} &= v_n+\tfrac12\left[a_n+a(x_{n+1},\,v_n+a_n\,dt)\right]dt \end{aligned}
$$

```python
mu, dt = 0.2, 0.001

def acel(x, v):
    return -mu * v**3 - x

x, v = 1.0, 1.0
a = acel(x, v)
with open("oscilador.txt", "w") as archivo:
    for n in range(1, 50001):
        x += v * dt + a * dt**2 / 2
        nueva = acel(x, v + a * dt)
        v += (a + nueva) * dt / 2
        a = acel(x, v)
        print(n * dt, x, v, file=archivo)
        if n % 10000 == 0:
            print(round(n * dt), round(x, 4), round(v, 4))
```

| $t$ | $x$     | $\dot x$ |
| --- | ------- | -------- |
| 10  | −0,6948 | −0,1797  |
| 20  | 0,5194  | −0,1675  |
| 30  | −0,2910 | 0,3516   |
| 40  | 0,0484  | −0,3931  |
| 50  | 0,1553  | 0,3177   |

Las cuatro cifras coinciden con las de un integrador de alta precisión. La
oscilación se apaga cada vez más despacio, porque la fricción cúbica casi
desaparece cuando la velocidad es pequeña.

{{< /details >}}

## Problema 2

Se lanza un proyectil a 150 m/s con un ángulo de 53° respecto a la horizontal.
La fuerza del aire es $-0{,}2v^2\,\hat v$. Un observador en tierra mide que la
velocidad del viento es $-20\,\hat x$ m/s. En $t=0$, $x=0$ m. Escriba un
programa para obtener la trayectoria y guarde la posición en un archivo.

**Nota:** la hoja no da la masa del proyectil. La solución usa $m=1$ kg.

{{< details "Solución" >}}

La fuerza del aire depende de la velocidad del proyectil respecto al aire. Si
$\vec w=-20\,\hat x$ m/s es la velocidad del viento:

$$
m\frac{d\vec v}{dt} = -mg\,\hat y-0{,}2\,|\vec v-\vec w|(\vec v-\vec w)
$$

El programa usa Runge-Kutta de segundo orden para la velocidad y se detiene
cuando el proyectil vuelve al suelo:

```python
import numpy as np

m, g, dt = 1.0, 9.8, 0.001
viento = np.array([-20.0, 0.0])

def acel(v):
    rel = v - viento
    return np.array([0.0, -g]) - 0.2 * np.hypot(*rel) * rel / m

t = 0.0
r = np.array([0.0, 0.0])
v = 150 * np.array([np.cos(np.radians(53)), np.sin(np.radians(53))])
with open("trayectoria.txt", "w") as archivo:
    while r[1] >= 0:
        print(t, *r, file=archivo)
        k1 = acel(v)
        k2 = acel(v + k1 * dt)
        r = r + v * dt + k1 * dt**2 / 2
        v = v + (k1 + k2) * dt / 2
        t += dt
print(t, r, v)
```

{{< img src="trayectoria.png" alt="Trayectoria del proyectil. Avanza unos 3 m, el viento lo hace retroceder mientras sube hasta 10,7 m y cae en x = −43,3 m" >}}

- Altura máxima: 10,7 m, en $t=0{,}87$ s y $x=-5{,}7$ m.
- Caída: $t=2{,}94$ s y $x=-43{,}3$ m, con velocidad (−19,6; −6,9) m/s.

Para una masa de 1 kg la fuerza del aire es enorme al inicio, unos 5300 N. El
proyectil se frena en pocos metros y después el viento lo arrastra hacia atrás.
Con otra masa se cambia el valor de `m` en el programa.

{{< /details >}}

## Problema 3

Calcule por el método de Monte Carlo el volumen de la intersección de la esfera
de radio $R = 1$ centrada en el origen y el cilindro de radio 0,5 cuyo eje pasa
por el punto $(0{,}5, 0, 0)$.

{{< details "Solución" >}}

El eje del cilindro es paralelo a $z$. Un punto está en la intersección si
cumple $x^2+y^2+z^2\le1$ y $(x-0{,}5)^2+y^2\le0{,}25$. Se usa la caja $0\le
x\le1$, $-0{,}5\le y\le0{,}5$, $-1\le z\le1$, de volumen 2.

```python
import numpy as np

rng = np.random.default_rng(1)
N = 1000000
x = rng.random(N)
y = rng.random(N) - 0.5
z = 2 * rng.random(N) - 1
dentro = (x**2 + y**2 + z**2 <= 1) & ((x - 0.5) ** 2 + y**2 <= 0.25)
p = dentro.mean()
print(2 * p, 2 * np.sqrt(p * (1 - p) / N), 2 * np.pi / 3 - 8 / 9)
```

Con un millón de puntos, $V = 1{,}206\pm0{,}001$. El valor exacto es

$$
V = \frac{2\pi}3-\frac89 = 1{,}2055
$$

{{< /details >}}

## Problema 4

**Escudo de neutrones.** Tomamos un modelo simple de neutrones penetrando en una
pared de plomo. Se supone que cada neutrón entra en la pared de plomo en un
ángulo recto con la pared y recorre una distancia unitaria. Entonces choca con
un átomo de plomo y rebota en una dirección aleatoria. Una vez más, viaja una
distancia unitaria antes de chocar con otro átomo de plomo. Rebota en una
dirección aleatoria y así sucesivamente. Supongamos que después de ocho
colisiones se gasta toda la energía de los neutrones. Supongamos también que la
pared de plomo tiene 5 unidades de espesor en la dirección $x$ y, para todos los
propósitos prácticos, espesor infinito en la dirección $y$. La pregunta es: ¿qué
porcentaje de los neutrones se puede esperar que emerjan del otro lado de la
pared de plomo?

{{< img src="neutrones.png" alt="Pared de plomo vista de lado. Un neutrón entra por la izquierda y recorre tramos de longitud 1, con un cambio de dirección en cada choque, hacia el lado de la salida" >}}

**Nota:** la parte inferior de la figura está cortada en la copia. Aquí se
completó el tramo que falta.

{{< details "Solución" >}}

Solo importa la coordenada $x$. El primer choque ocurre en $x=1$. Después de
cada choque se elige un ángulo $\theta$ uniforme entre 0 y $2\pi$, y el neutrón
avanza $\cos\theta$. En el octavo choque se detiene, así que hay 7 tramos al
azar.

Un neutrón que pasa de $x=5$ sale por el otro lado. Uno que vuelve a $x<0$ sale
por donde entró y ya no cuenta.

```python
import numpy as np

rng = np.random.default_rng(1)
N = 1000000
x = np.ones(N)
dentro = np.ones(N, dtype=bool)
salen = 0
for choque in range(1, 8):
    x = x + np.cos(2 * np.pi * rng.random(N))
    salen += np.sum(dentro & (x > 5))
    dentro &= (x >= 0) & (x <= 5)
p = salen / N
print(100 * p, 100 * np.sqrt(p * (1 - p) / N))
```

Con un millón de neutrones, el porcentaje que atraviesa la pared es

$$
1{,}89\pm0{,}01\ \%
$$

La respuesta depende de cómo se cuente el final. Si el neutrón recorriera un
tramo más después del octavo choque, saldría cerca del 2,9 %.

{{< /details >}}
