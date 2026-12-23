---
title: "Física Computacional II: examen parcial 2020-I"
layout: "exam"
exam: "Examen parcial"
semester: "2020-I"
author: "justo-rojas-tapia"
original: "https://drive.google.com/file/d/1fnE0efOJNw0alsoLt-bWwADDV2tvGTxK/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada parte van entre paréntesis.

## Problema 1

Considere la caída sin velocidad inicial de un cuerpo de masa $m = 500$ g desde
una altura de 100 m, considerando la resistencia del aire al movimiento. Asuma
que la fuerza de resistencia es proporcional al cuadrado de la velocidad y que
el coeficiente de proporcionalidad es $k = 0{,}02$ kg/m.

a) (2p) Formule el modelo matemático del sistema para la solución numérica de
las ecuaciones diferenciales. Defina el algoritmo de Euler para hallar las
coordenadas y velocidades numéricamente.

b) (2p) Escriba un código en Fortran o Python que implemente el algoritmo de
Euler para hallar las coordenadas $z(t_i)$ y velocidades $v_z(t_i)$.

c) (4p) Corra el programa desarrollado con paso de tiempo $dt = 0{,}01$ y
presente los resultados en gráficas $z(t_i)$, $v_z(t_i)$, $a(t_i)$. ¿Cuánto
tiempo demora el cuerpo en caer a la superficie de la tierra? ¿En cuánto se
diferencia este tiempo de caída respecto al tiempo de caída libre? ¿Cuál es la
velocidad terminal del cuerpo?

d) (5p) Modifique el programa de tal manera que se pueda aplicar al caso en que
además aparece una fuerza horizontal constante $F_w$ en dirección del eje
positivo de $x$, igual en valor al 10 % del peso del cuerpo.

e) (2p) Luego de ejecutar el programa modificado con el mismo paso de tiempo
$dt = 0{,}01$, ¿el tiempo de caída y la velocidad terminal son diferentes o se
mantienen iguales? Fundamente la respuesta. Al caer a la superficie, ¿cuánto es
el desplazamiento del cuerpo en el eje $x$?

{{< details "Solución" >}}

a) El eje $z$ apunta hacia arriba. La resistencia tiene módulo $kv^2$ y es
opuesta a la velocidad:

$$
\frac{dz}{dt} = v_z, \qquad \frac{dv_z}{dt} = -g-\frac{k}{m}|v_z|v_z, \qquad z(0)=100\ \text{m},\quad v_z(0)=0
$$

El algoritmo de Euler avanza un paso $dt$ con las derivadas del inicio del paso:

$$
\begin{aligned} a_i &= -g-\frac{k}{m}|v_i|v_i\\ z_{i+1} &= z_i+v_i\,dt\\ v_{i+1} &= v_i+a_i\,dt \end{aligned}
$$

b) y d) Este programa sirve para las dos partes. Con $F_w=0$ es la caída
vertical. Con viento se agregan las ecuaciones de $x$ y $v_x$, y la resistencia
usa el módulo de la velocidad completa, $v=\sqrt{v_x^2+v_z^2}$:

```python
import numpy as np

m, k, g, dt = 0.5, 0.02, 9.8, 0.01

def caida(Fw):
    t, x, z, vx, vz = 0.0, 0.0, 100.0, 0.0, 0.0
    datos = []
    while z > 0:
        v = np.hypot(vx, vz)
        ax = (Fw - k * v * vx) / m
        az = -g - k * v * vz / m
        datos.append((t, x, z, vx, vz, az))
        x, z = x + vx * dt, z + vz * dt
        vx, vz = vx + ax * dt, vz + az * dt
        t += dt
    datos.append((t, x, z, vx, vz, az))
    return np.array(datos)

for Fw in (0.0, 0.1 * m * g):
    d = caida(Fw)
    print(Fw, "t =", d[-1, 0], "x =", d[-1, 1], "v =", d[-1, 3:5])
    np.savetxt(f"caida-{Fw:.2f}.txt", d)
```

c) Resultados sin viento:

{{< svg src="caida.typ" alt="Tres gráficas de la caída sin viento. La altura baja de 100 m a 0 en 7,5 s, la velocidad se estabiliza cerca de −15,7 m/s y la aceleración pasa de −9,8 m/s² a cero" >}}

- El cuerpo demora 7,50 s en caer.
- La caída libre demora $\sqrt{2(100)/9{,}8} = 4{,}52$ s. La diferencia es 2,98
  s.
- La velocidad terminal se alcanza cuando $kv^2=mg$, es decir $v_t=\sqrt{mg/k} =
  15{,}65$ m/s. El programa da 15,65 m/s.

La solución exacta de la ecuación da 7,496 s, así que el error de Euler es menor
que un paso de tiempo.

e) Los dos cambian, aunque poco. La resistencia cuadrática acopla los ejes: el
viento aumenta el módulo de $v$, y con él la resistencia vertical $kvv_z$.

El peso y el viento suman una fuerza constante de módulo $mg\sqrt{1{,}01}$,
inclinada 10 % respecto a la vertical. El cuerpo parte del reposo, así que se
mueve en línea recta en esa dirección. La velocidad terminal pasa a

$$
v_t = \sqrt{\frac{mg\sqrt{1{,}01}}{k}} = 15{,}69\ \text{m/s}
$$

con componentes $v_x=1{,}56$ m/s y $v_z=-15{,}61$ m/s. La componente vertical es
un poco menor que antes, y por eso el tiempo de caída sube a 7,51 s. El
desplazamiento horizontal es el 10 % de la altura: $x = 10{,}0$ m.

{{< /details >}}
