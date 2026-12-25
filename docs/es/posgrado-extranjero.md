# Posgrado en el extranjero

[English](../en/posgrado-extranjero.md)

`/posgrado/` muestra qué física se investiga en universidades e institutos de
fuera del Perú y cómo hacer ahí un posgrado: los países, del más cercano a Lima
al más lejano, que se filtran por área. Cada instituto tiene su página en
`/posgrado/<id>/`, que crea el adaptador `content/posgrado/_content.gotmpl` a
partir de `data/abroad.yaml`.

## Datos

`data/abroad.yaml` se escribe a mano.

| Campo        | Contenido                                                                                                                                                                      |
| ------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `short`      | El nombre corto que lista cada área.                                                                                                                                           |
| `place`      | El `id` del lugar en `data/physicists.json`, si lo tiene. Enlaza las dos páginas.                                                                                              |
| `lat`, `lon` | Dónde está en el mapa, en grados. Solo si no hay `place`, que ya da sus coordenadas.                                                                                           |
| `country`    | Código del país. Su nombre está en `layouts/_partials/fisicos/country.html`.                                                                                                   |
| `research`   | La página oficial de investigación.                                                                                                                                            |
| `roster`     | `partial` si la lista de [profesores](#profesores) no los nombra a todos.                                                                                                      |
| `study`      | Los posgrados: nombre, página de admisión (`url`) y, en `note`, lo que esa página pide.                                                                                        |
| `funding`    | La página de becas y lo que dice. Se omite si el instituto no publica una.                                                                                                     |
| `proof`      | Frases exactas de la página de `url` que sustentan la `note`. Toda nota las necesita.                                                                                          |
| `until`      | El último día en que vale una `note` que nombra un año o una fecha de cierre.                                                                                                  |
| `groups`     | Por id de área de [`data/areas.yaml`](investigacion.md#áreas), el nombre de cada grupo en español y su página. Un grupo puede repetirse; un área desconocida detiene el build. |
| `checked`    | El día en que se leyeron las páginas del instituto. La ficha lo muestra al lector.                                                                                             |

## Qué entra

Entra un instituto que publica sus grupos o líneas de investigación y la
admisión a un posgrado en física. Primero van aquellos donde ya estudiaron
físicos del Perú. Una nota dice solo lo que afirma la página que enlaza. Las
noticias y los eventos no entran.

## Profesores

`data/abroad-people/ID.yaml` nombra, para el instituto `ID`, a quienes pueden
asesorar a un estudiante. La ficha los lista debajo de cada área, para que se
vea en qué trabaja cada uno antes de elegir.

| Campo   | Contenido                                                                           |
| ------- | ----------------------------------------------------------------------------------- |
| `list`  | La página oficial que nombra a esas personas.                                       |
| `name`  | El nombre, como lo escribe esa página.                                              |
| `areas` | Sus áreas. Cada una necesita un grupo en `data/abroad.yaml`, o el build se detiene. |
| `url`   | Su página o la de su grupo. Sin ella, el nombre no lleva enlace.                    |
| `works` | Lo que investiga, según su página o la del instituto. Sin fuente, se omite.         |

No entran eméritos, profesores adjuntos de otra institución ni quien dice que ya
no recibe estudiantes. No se guardan correos ni teléfonos.

De estas listas salen los números de profesores de `/posgrado/`, de cada área y
de cada ficha (`layouts/_partials/posgrado/professors.html`). Dentro de un país
va primero el instituto que tiene más. Quien trabaja en dos áreas cuenta en las
dos, y una vez en el total. Si la página oficial no nombra a todos, el instituto
lleva `roster: partial` en `data/abroad.yaml` y su número se muestra con un `+`.
Un área con grupos pero sin nadie en la lista no muestra número.

La revisión semanal no mira estas listas: un nombre se corrige a mano cuando
alguien avisa o relee el instituto.

## Requisitos que cambian

Un requisito se quita solo cuando su página oficial deja de decirlo.
`bun run requirements`
([`scripts/requirements.ts`](../../scripts/requirements.ts)) abre cada página,
busca las frases de `proof` y anota en `data/abroad-seen.json` el último día en
que vio cada una. La comparación no distingue mayúsculas, tildes ni puntuación.
La ficha muestra una `note` solo si todas sus frases se vieron en los últimos 28
días y `until` no ha pasado. Si no, manda al lector a la página oficial.

| Qué pasa                                 | Efecto en el sitio                      |
| ---------------------------------------- | --------------------------------------- |
| La página quita una frase o ya no existe | La nota se quita ese día                |
| Pasa la fecha de `until`                 | La nota se quita ese día                |
| El sitio no responde                     | La nota sigue 28 días                   |
| La revisión misma deja de correr         | Todas las notas se quitan a los 28 días |

`requirements.yml` la ejecuta cada lunes, publica el resultado y falla si se
quitó una nota o si nadie relee un instituto hace un año, para que GitHub mande
un correo. El registro nombra el instituto, la página y la frase.

Varias universidades nunca responden a los servidores de GitHub. Esta revisión y
`bun run links` vuelven entonces a preguntar por un proxy en Brasil, solo por
las direcciones que callaron. El secreto `FETCH_PROXY` del repositorio guarda su
dirección, un proxy rotativo de centro de datos de Geonode
(`http://usuario-country-br:clave@host:puerto`). Sin el secreto, o cuando se
acaba su tráfico, un sitio que calla sigue sin respuesta.

Algunos servidores no envían su certificado intermedio. Esta revisión y
`bun run links` lo toman de `scripts/intermediates.pem`: el de GlobalSign para
la UFABC, hasta el 21 de noviembre de 2028, el de SSL.com para la Universidad de
Texas, hasta el 18 de octubre de 2032, los dos de Sectigo para el CICESE y San
Marcos, hasta el 21 de marzo de 2036, y el de HARICA para la Universidad
Autónoma de Madrid, hasta el 31 de diciembre de 2039.

Para arreglarlo, lee la página, corrige `note`, `proof` y `until`, cambia
`checked` si releíste todo el instituto, ejecuta `bun run requirements` y sube
`data/abroad-seen.json` con el cambio. Elige para `proof` la frase que contiene
el dato: la fecha, el examen o el monto. Si la página no tiene texto que citar,
deja la `note` fuera.
