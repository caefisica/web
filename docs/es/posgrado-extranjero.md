# Posgrado en el extranjero

[English](../en/posgrado-extranjero.md)

`/posgrado-extranjero/` muestra qué física se investiga en universidades e
institutos de fuera del Perú y cómo hacer ahí un posgrado. El índice agrupa los
institutos por área y por país; cada uno tiene su página, que crea el adaptador
`content/posgrado-extranjero/_content.gotmpl` a partir de `data/abroad.yaml`.

## Datos

`data/abroad.yaml` se escribe a mano.

| Campo      | Contenido                                                                           |
| ---------- | ----------------------------------------------------------------------------------- |
| `areas`    | Las áreas, en el orden en que salen. Un área que no está aquí detiene el build.     |
| `short`    | El nombre corto que lista cada área.                                                |
| `place`    | El `id` del lugar en `data/physicists.json`, si lo tiene. Enlaza las dos páginas.   |
| `country`  | Código del país. Su nombre está en `layouts/_partials/fisicos/country.html`.        |
| `research` | La página oficial de investigación.                                                 |
| `study`    | Los posgrados: nombre, página de admisión y lo que esa página pide.                 |
| `funding`  | La página de becas y lo que dice. Se omite si el instituto no publica una.          |
| `groups`   | Por área, el nombre de cada grupo en español y su página. Un grupo puede repetirse. |
| `checked`  | El día en que se leyeron las páginas del instituto. La ficha lo muestra al lector.  |

## Qué entra

Entra un instituto que publica sus grupos o líneas de investigación y la
admisión a un posgrado en física. Primero van aquellos donde ya estudiaron
físicos del Perú. Una nota dice solo lo que afirma la página que enlaza. Las
noticias y los eventos no entran.

## Actualizar

`bun run links` revisa los enlaces cada semana, pero no sabe si cambió un
requisito. Al releer las páginas de un instituto, corrige las notas y cambia
`checked`. Conviene hacerlo en julio, antes de las convocatorias que cierran en
diciembre.
