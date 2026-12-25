# Revistas científicas

[English](../en/revistas.md)

`/revistas/` lista las revistas donde publican los físicos del Perú, cada una
con un nivel, y tiene una página por revista. El sitio lista lo que publica cada
persona, y una lista larga dice poco sin las revistas que hay detrás. El
adaptador `content/revistas/_content.gotmpl` crea las páginas a partir de
`data/venues.json`.

El sitio da un nivel solo a las revistas. Nunca suma los niveles en un puntaje o
un ranking de personas: el panel que los asigna advierte contra ese uso.

## El nivel

El nivel viene del [Foro de Publicaciones](https://julkaisufoorumi.fi/en) de
Finlandia (JUFO), cuyos paneles de científicos clasifican revistas de todos los
campos. OpenAlex lo copia en la ficha de cada revista.

| `level` | Significado                                                                     |
| ------- | ------------------------------------------------------------------------------- |
| `2`     | Una de las pocas que lideran su campo.                                          |
| `1`     | Especializada en investigación, con revisión por pares y un comité de expertos. |
| `0`     | El panel no conoce la revista o no le dio un nivel.                             |

JUFO elimina su nivel 3 el 1 de enero de 2027, y esas revistas quedan en el
nivel 2. El archivo sigue la escala nueva aunque OpenAlex todavía dé un 3. Casi
ninguna revista del Perú tiene nivel, y la página dice que eso no las hace
malas.

## Datos

`data/venues.json` tiene todos los sitios donde salieron los trabajos del sitio:

| Campo    | Contenido                                                                                                                 |
| -------- | ------------------------------------------------------------------------------------------------------------------------- |
| `works`  | Dónde salió cada trabajo de `data/physicists.json`, por el id del trabajo en OpenAlex.                                    |
| `venues` | Cada revista por su id de OpenAlex. Solo tiene `slug` si tiene página, y `people` dice quién publicó ahí y cuántas veces. |
| `people` | Por el slug de una persona, `n` revistas y las seis donde más publica.                                                    |
| `team`   | No se cuentan los trabajos con más autores que este número.                                                               |

`kind` es `revista`, `congreso`, `repositorio` o `libro`. Una revista tiene
página cuando tres personas del [mapa de físicos](fisicos.md#mapa-de-físicos)
publicaron ahí, o cuando salieron ahí tres trabajos de física firmados desde el
Perú. No cuentan los trabajos de más de 50 autores, porque un artículo de una
gran colaboración le daría a una persona una revista que no eligió.

`cites` es el promedio de citas a los dos años de publicar, y `fee`, lo que la
revista cobra por publicar un artículo en abierto, en dólares. `last` es el
último año con artículos en OpenAlex, cuando ya es antiguo. A OpenAlex le faltan
números, así que la página no dice que la revista dejó de publicarse.

## Dónde se ve

- `revistas/list.html` dibuja el índice: los niveles y luego las revistas, según
  cuántas personas del mapa publicaron ahí.
- `revistas/single.html` dibuja una revista: sus datos, quiénes publicaron ahí y
  sus trabajos recientes del Perú.
- `_partials/revistas/venue.html` nombra la revista en cada lista de trabajos,
  con su nivel y un enlace. Dice cuándo un trabajo está en un repositorio, sin
  revisión por pares, o en un congreso.
- `_partials/revistas/person.html` lista las revistas en la página de una
  persona.

## Actualizar

Los datos salen de las mismas herramientas que el mapa de físicos. Actualiza
`venues.json` después de `physicists.json`: un trabajo que no esté ahí muestra
solo el nombre de la revista.
