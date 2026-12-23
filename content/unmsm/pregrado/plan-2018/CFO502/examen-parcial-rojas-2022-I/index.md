---
title: "Física Computacional II: examen parcial 2022-I (Rojas)"
layout: "exam"
exam: "Examen parcial (Rojas)"
semester: "2022-I"
author: "justo-rojas-tapia"
original: "https://drive.google.com/file/d/1Q7wjK0N81ynOiYMLc2Foj1PhDXLxsonv/view"
date: 2026-12-22
draft: false
math: true
---

Fecha: 1 de julio de 2022. Los puntos de cada parte van entre paréntesis.

## Problema 1

Considere el problema de lanzamiento en el aire de un balón de masa 400 gramos.
Asuma que la fuerza de resistencia es linealmente proporcional a la velocidad
$v$ y que el coeficiente de proporcionalidad es $k = 0{,}02$ kg/s. La persona
que lanza el balón, desde una altura de $H = z_0 = 1{,}8$ m, tiene el objetivo
de alcanzar la canastilla que se encuentra a una distancia $L = 8$ m en el eje
$x$ y a una altura de 2,5 m. Asumiendo que el ángulo inicial $\theta_0$ de
lanzamiento siempre es 45 grados, realice el experimento numérico para
determinar la velocidad inicial $v_0$ necesaria de tal manera que el balón caiga
en la canastilla.

a) (2p) Formule el modelo matemático del sistema para la solución numérica de
las ecuaciones diferenciales que gobiernan el movimiento. Defina el algoritmo de
Euler para hallar las coordenadas y velocidades.

b) (4p) Escriba un código en Python o Fortran que implemente el algoritmo de
Euler simple para hallar las coordenadas $x(t_i)$, $z(t_i)$ y velocidades
$v_x(t_i)$, $v_z(t_i)$, así como la energía mecánica total en cada instante de
tiempo discreto. El programa debe imprimir en la pantalla una tabla de datos:
$t_i$, $x_i$, $z_i$, $v_{xi}$, $v_{zi}$, $E_{tot}(t_i)$.

c) (3p) Realice el experimento numérico con paso de tiempo $dt = 0{,}02$ y
determine el valor de la velocidad inicial $v_0$. Con los datos obtenidos con la
velocidad inicial establecida presente la gráfica de la trayectoria del balón,
colocando en el título su apellido y el valor de $v_0$. ¿Cuánto tiempo demora el
balón en alcanzar el objetivo? Teniendo en cuenta el error de cálculo, indique
la posición del balón cuando se encuentre en el punto más alto, así como la
energía total.

d) (4p) Modifique el programa de tal manera que se pueda aplicar al caso en que
además aparece una fuerza horizontal constante $F_v$ (viento) en favor y en
contra del movimiento, igual en valor al 20 % del peso del cuerpo. Repita los
pasos del ítem c). ¿En cuántas veces es mayor o menor el tiempo de vuelo
$t_{favor}/t_{encontra}$ para los 2 casos considerados?

e) (2p) Modifique el programa desarrollado en el ítem b) para reemplazar el
algoritmo de Euler simple por el algoritmo de Verlet en forma de velocidades.

{{< details "Solución" >}}

a) Con $F_v$ como fuerza horizontal del viento, que es cero en las partes b) y
c):

$$
\begin{aligned} \frac{dx}{dt} &= v_x, & \qquad \frac{dv_x}{dt} &= \frac{F_v-kv_x}{m}\\ \frac{dz}{dt} &= v_z, & \qquad \frac{dv_z}{dt} &= -g-\frac{kv_z}{m} \end{aligned}
$$

Las condiciones iniciales son $x=0$, $z=1{,}8$ m y $v_x=v_z=v_0\cos45^\circ$. En
cada paso, Euler suma a cada variable su derivada por $dt$, evaluada al inicio
del paso.

b) El programa busca $v_0$ por bisección. Si el balón cruza la altura 2,5 m de
bajada antes de $x=8$ m, falta velocidad; si la cruza después, sobra.

```python
import numpy as np

m, k, g, dt = 0.4, 0.02, 9.8, 0.02
L, H, zc = 8.0, 1.8, 2.5

def euler(v0, Fv):
    t, x, z = 0.0, 0.0, H
    vx = vz = v0 * np.cos(np.pi / 4)
    datos = []
    while vz > 0 or z > zc:
        datos.append((t, x, z, vx, vz, m * (vx**2 + vz**2) / 2 + m * g * z))
        ax, az = (Fv - k * vx) / m, -g - k * vz / m
        x, z = x + vx * dt, z + vz * dt
        vx, vz = vx + ax * dt, vz + az * dt
        t += dt
    datos.append((t, x, z, vx, vz, m * (vx**2 + vz**2) / 2 + m * g * z))
    return np.array(datos)

def cruce(d):
    s = (d[-2, 2] - zc) / (d[-2, 2] - d[-1, 2])
    return d[-2] + s * (d[-1] - d[-2])

def buscar(Fv):
    a, b = 6.0, 15.0
    while b - a > 1e-6:
        v0 = (a + b) / 2
        if cruce(euler(v0, Fv))[1] < L:
            a = v0
        else:
            b = v0
    return v0

for Fv in (0.0, 0.2 * m * g, -0.2 * m * g):
    v0 = buscar(Fv)
    d = euler(v0, Fv)
    alto = d[d[:, 2].argmax()]
    print(Fv, "v0", v0, "t", cruce(d)[0], "alto", alto[:3], "E", alto[5])
    if Fv == 0:
        print("   ti      xi      zi     vxi     vzi    Etot")
        for fila in d:
            print("%6.2f%8.3f%8.3f%8.3f%8.3f%8.3f" % tuple(fila))
```

Las primeras filas de la tabla son:

| $t_i$ | $x_i$ | $z_i$ | $v_{xi}$ | $v_{zi}$ | $E_{tot}$ |
| ----- | ----- | ----- | -------- | -------- | --------- |
| 0,00  | 0,000 | 1,800 | 6,636    | 6,636    | 24,669    |
| 0,02  | 0,133 | 1,933 | 6,629    | 6,433    | 24,642    |
| 0,04  | 0,265 | 2,061 | 6,623    | 6,231    | 24,616    |
| 0,06  | 0,398 | 2,186 | 6,616    | 6,028    | 24,592    |

c) y d) Resultados con $dt=0{,}02$ s:

| Caso             | $v_0$ (m/s) | Tiempo (s) | Punto más alto $(x, z)$ (m) | $E_{tot}$ en ese punto (J) |
| ---------------- | ----------- | ---------- | --------------------------- | -------------------------- |
| Sin viento       | 9,38        | 1,24       | (4,44; 4,06)                | 24,2                       |
| Viento a favor   | 8,69        | 1,13       | (4,12; 3,75)                | 24,9                       |
| Viento en contra | 10,34       | 1,39       | (4,80; 4,54)                | 24,1                       |

{{< svg src="trayectoria.typ" alt="Trayectorias del balón sin viento, con viento a favor y con viento en contra. Las tres salen de 1,8 m de altura y llegan a la canastilla; la de viento en contra es la más alta" >}}

La razón de los tiempos es $t_{favor}/t_{encontra} = 1{,}134/1{,}390 = 0{,}82$.
Con viento a favor el vuelo dura 18 % menos.

e) En Verlet en forma de velocidades la posición usa la aceleración del inicio
del paso, y la velocidad usa el promedio de las dos aceleraciones:

$$
\begin{aligned} \mathbf r_{i+1} &= \mathbf r_i+\mathbf v_i\,dt+\tfrac12\mathbf a_i\,dt^2\\ \mathbf v_{i+1} &= \mathbf v_i+\tfrac12(\mathbf a_i+\mathbf a_{i+1})\,dt \end{aligned}
$$

La aceleración $\mathbf a_{i+1}$ depende de $\mathbf v_{i+1}$. Como la
resistencia es lineal, esa ecuación se despeja, y de ahí sale el denominador del
programa:

```python
import numpy as np

m, k, g, dt = 0.4, 0.02, 9.8, 0.02

def verlet(v0, Fv):
    q = np.array([0.0, 1.8])
    v = v0 * np.array([1.0, 1.0]) / np.sqrt(2)
    f = np.array([Fv / m, -g])
    a = f - k * v / m
    t = 0.0
    while v[1] > 0 or q[1] > 2.5:
        antes = t, q
        q = q + v * dt + a * dt**2 / 2
        v = (v + (a + f) * dt / 2) / (1 + k * dt / (2 * m))
        a = f - k * v / m
        t += dt
    s = (antes[1][1] - 2.5) / (antes[1][1] - q[1])
    return antes[0] + s * dt, antes[1][0] + s * (q[0] - antes[1][0])

for v0, Fv in ((9.461, 0), (8.772, 0.784), (10.418, -0.784)):
    print(v0, Fv, verlet(v0, Fv))
```

Con Verlet hacen falta $v_0=9{,}46$, 8,77 y 10,42 m/s, y los tiempos son 1,23,
1,12 y 1,38 s. La comparación muestra el error de Euler con este paso: 0,08 m/s
en $v_0$ y 0,01 s en el tiempo.

{{< /details >}}
