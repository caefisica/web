# Agregar un curso

[English](../en/cursos.md)

```bash
hugo new content --kind pregrado unmsm/pregrado/plan-2018/CFO601/_index.md
```

Una guía de curso es una carpeta de `content/unmsm/pregrado/plan-2018/` con el
código del curso. La guía muestra los datos del curso y su temario. Lo que crece
cada año tiene su propia página, y las pestañas bajo el título las enlazan:

```text
content/unmsm/pregrado/plan-2018/CFO601/
├── _index.md                    guía del curso (pestaña «Temario»)
├── material/
│   ├── index.md                 pestaña «Material»
│   ├── books-theoretical.yaml
│   └── playlists.yaml
├── examen-parcial-2022-II/      un examen
└── 2022-II/
    ├── index.md                 sílabo del semestre
    └── silabo.pdf
```

`plan-2018/_content.gotmpl` crea `examenes/` («Exámenes») y `silabos/`
(«Sílabos») en cada curso que tiene alguno. Una pestaña sin página no aparece.

## La guía

Campos del front matter que usan las plantillas:

| Campo           | Uso                                                                              |
| --------------- | -------------------------------------------------------------------------------- |
| `title`         | Nombre del curso.                                                                |
| `lead`          | Texto de apertura bajo el título.                                                |
| `description`   | Resumen para buscadores y redes sociales.                                        |
| `id`            | Código del curso. Sin `id` la página no es una guía: no lleva datos ni pestañas. |
| `credits`       | Créditos.                                                                        |
| `prerequisites` | Títulos de los cursos que requiere. Un título igual al de otra guía la enlaza.   |
| `semester`      | Número de ciclo. La lista de cursos los agrupa por este valor.                   |
| `notes`         | Rutas de `/apuntes/`: un tema o un capítulo. Ver abajo.                          |
| `contributors`  | Slugs de personas. Ver [personas](contenido.md#personas).                        |
| `working`       | Con `true`, muestra el aviso «Estamos trabajando en este curso».                 |
| `organization`  | Id de una organización en `/organizaciones/`, cuya página enlaza esta.           |
| `math`          | Con `true`, dibuja las fórmulas LaTeX.                                           |
| `weight`        | Orden de la página; Hugo ordena de menor a mayor.                                |
| `draft`         | Con `true`, la página no se publica. `bun run dev` la muestra.                   |

Los datos van en una línea: código, créditos, ciclo, los cursos que requiere y
los apuntes. Un dato que falta no se dibuja.

`notes` une el curso, sus exámenes y sus apuntes. La guía y cada examen enlazan
esos apuntes, y los apuntes enlazan los exámenes del curso. Escribe la ruta solo
en la guía. Una ruta que no existe detiene la compilación.

El cuerpo es una introducción corta, y puede faltar. No pongas ahí la lista de
temas, los prerrequisitos ni los libros: los temas van en
[`data/temas/`](#temas), que dibuja el temario.

El material va en `material/index.md`. La página dibuja, en este orden, los
apuntes de `notes`, las listas de `playlists.yaml` y el cuerpo, que son los
libros y documentos, con el shortcode `resource-table`:

```markdown
---
title: "Material de Electromagnetismo I"
linkTitle: "Material"
description: "Videos y libros para estudiar Electromagnetismo I."
layout: "material"
weight: 2
---

{{< resource-table resource="books-theoretical.yaml" >}}
```

`resource` es el nombre de un archivo YAML en esa carpeta. Si hay varias listas
de libros, separa cada una con un título `##`.

El campo `videos` es opcional: una o dos frases en Markdown sobre con qué lista
empezar.

## Libros

Cada elemento de la lista es un libro:

```yaml
- author: Mesherski
  title: Problemas de mecánica teórica
  editorial: Mir Moscú
  year: "1974"
  edition: 1ra ed.
  url: https://drive.google.com/file/d/…/view
```

Si un libro tiene varias ediciones, reemplaza `url`, `edition` y `year` por una
lista `links`; cada enlace lleva `url`, `edition` y `year`:

```yaml
- author: Autor
  title: Título
  editorial: Editorial
  links:
    - url: https://example.com/2da
      edition: 2da ed.
      year: "2010"
    - url: https://example.com/3ra
      edition: 3ra ed.
      year: "2015"
```

## Listas de reproducción

Cada elemento de `material/playlists.yaml` es una lista:

```yaml
- title: "Physics I: Classical Mechanics (1999)"
  channel: CosmoLearning
  lecturer: Walter Lewin
  videos: "35"
  url: https://www.youtube.com/playlist?list=…
  description: >-
    Las clases de 8.01 que Walter Lewin dictó en el MIT en 1999…
```

La página de material muestra cada lista con la imagen de su primera clase, su
`description` y su duración. Escribe siempre `description`: es lo que ayuda a
elegir.

Una lista de YouTube (una `url` con `list=`), una carpeta compartida de Google
Drive (una `url` con `/drive/folders/`) o un curso de NPTEL
(`https://nptel.ac.in/courses/` y su número) tiene su propia página bajo
`/videos/`: un reproductor, sus clases con su duración y `description`, que se
escribe en Markdown y dice qué cubre la lista, a qué nivel y en qué idioma.
`person`, el slug de quien dicta (ver [personas](contenido.md#personas)),
reemplaza a `lecturer`: la página enlaza a la persona y la página de la persona
lista la clase. Las subcarpetas de una carpeta de Drive son secciones de la
lista, en el orden de los números con que empiezan sus nombres. Si las carpetas
de primer nivel no llevan número, `sections` las lista en el orden de la clase:

```yaml
- title: Mecánica
  url: https://drive.google.com/drive/folders/…
  sections:
    - Vectores
    - Cinemática
```

Un canal que reparte un curso en una lista por tema se escribe como un solo
elemento. `lists` nombra las listas en el orden del curso, cada una con el
título de su sección, y `url` enlaza el canal:

```yaml
- title: "Física II: elasticidad, fluidos y ondas"
  lecturer: Cesar A. Izquierdo Merlo
  url: https://www.youtube.com/user/IzquierdoCesar/playlists
  lists:
    - PLgeh_RfSoZhKFNfGzKY_luz9tRlFxLtuJ: Elasticidad
    - PLgeh_RfSoZhI8jkChMIdSVtcsuE6WSXtA: Oscilaciones
```

Su `<id>` es el de la primera lista. Un video repetido queda en la primera
sección que lo tiene.

Una carpeta que `sections` no nombra va después, por nombre. Una lista que
varios cursos citan tiene una sola página, con el título y la descripción del
primer curso. Cualquier otro enlace (un canal, una página con enlaces) se lista
y abre donde está.

Las clases salen de `data/playlists/<id>.json`, que escribe `bun run playlists`
con [yt-dlp](https://github.com/yt-dlp/yt-dlp); el `<id>` es el de la lista, el
de la carpeta o `nptel-` y el número del curso. `bun run playlists <id>…`
actualiza solo esas listas. En Drive y NPTEL, solo consulta la duración de los
videos que el JSON aún no tiene: no cambia, y Drive y YouTube cortan una ráfaga
de consultas con un error 429. Ante ese error el script no escribe la lista. El
script omite los videos privados o eliminados, y en Drive los archivos que no
son video. También omite los que `skip` nombra por su id: videos que el autor
subió a la lista y no son del curso, porque la lista se descarga entera cada
vez. Una lista sin JSON se lista como enlace externo. Una lista que YouTube o
Drive ya no sirve se borra del `playlists.yaml`. `videos` solo se muestra para
los enlaces sin página; para las demás cuenta el JSON.

## Sílabos

Un sílabo es una carpeta de semestre dentro del curso
([nombre](contenido.md#nombres)), con un `index.md` y, opcionalmente, un PDF
cuyo nombre empiece por `silabo`:

```bash
hugo new content --kind offering unmsm/pregrado/plan-2018/CFO601/2024-I/index.md
```

```yaml
---
title: "Electromagnetismo I — 2024-I"
professor: "fulgencio-villegas-silva"
semester: "2024-I"
date: 2022-08-01T00:00:00
draft: false
layout: "offering"
---
```

`professor` es el slug de una persona (ver [personas](contenido.md#personas)).
Sin `professor` el sílabo no nombra al docente. La página se titula «Sílabo
2022-I» y muestra el docente y el archivo `silabo.pdf` en un visor. Sin PDF
muestra «No hay sílabo disponible para este semestre».

Si el curso tuvo varios sílabos ese semestre, la lista `syllabi` reemplaza a
`professor`:

```yaml
syllabi:
  - file: "silabo_ramirez.pdf"
    label: "Ramírez"
    professors: ["soledad-ramirez-carrasco"]
  - file: "silabo_saldana.pdf"
    label: "Saldaña"
    professors: ["jose-saldana-tovar"]
```

La página muestra un sílabo a la vez y una pestaña por cada uno, con su `label`.
`#docente-2` al final de la dirección abre el segundo. La compilación falla si
falta un archivo de la lista o si un PDF de la carpeta no está en ella. Antes de
publicar un sílabo, quita del PDF los correos personales, también los que quedan
en enlaces y metadatos.

La página de la persona lista los cursos de los sílabos que la nombran en
`professor` o en `syllabi`, con un enlace por semestre, y los exámenes que la
nombran en `author`. `/unmsm/docentes/` lista a todos los que aparecen en uno de
los dos. `/para-docentes/` les dice cómo enviar un sílabo, corregir una solución
o pedir que se retire un examen.

## Exámenes

Un examen pasado es una página dentro de la carpeta de su curso. La carpeta se
llama `examen-parcial-2022-II`, `examen-final-2022-II` o `practica-1-2022-II`:

```bash
hugo new content --kind exam unmsm/pregrado/plan-2018/CFO405/examen-parcial-2022-II/index.md
```

```yaml
---
title: "Mecánica Clásica I: examen parcial 2022-II"
exam: "Examen parcial"
semester: "2022-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/ID/view"
date: 2026-12-22
draft: false
math: true
layout: "exam"
---
```

`author` es el slug del docente que lo tomó. No uses `professor`: ese campo
marca un sílabo. Si `exam` nombra a un docente entre paréntesis y falta
`author`, la compilación falla cuando alguien con ese apellido dictó el curso.
Confirma el nombre en el original, porque dos docentes pueden compartir
apellido. `original` enlaza el archivo del que se transcribió. La pestaña
«Exámenes» los lista por semestre, del más reciente al más antiguo, y la lista
de cursos dice cuántos tiene cada uno. En un semestre van primero el parcial y
el final, y después las prácticas por número. Los enlaces «Anterior» y
«Siguiente» de un examen siguen ese orden, y también el menú lateral, donde una
serie numerada del mismo docente ocupa una sola fila. Escribe cada problema como
`## Problema 1`: la página lo dibuja como una etiqueta y pone su número en el
índice.

Un examen y un tema se imprimen con sus soluciones o sin ellas.
`layouts/_partials/docs/print.ts` las abre o las cierra mientras imprime, y
`docs/exam.css` deja fuera las cerradas. Lo que no sirve en papel, como la
navegación, lleva la utilidad `print:hidden`.

- Publica solo el enunciado en blanco. Un examen resuelto por un estudiante, con
  nombre o con nota, no se publica.
- Copia el enunciado sin cambiarlo. Si tiene un error, dilo en una nota aparte.
- Escribe cada problema bajo `## Problema 1`.
- Escribe la solución dentro de `{{< details "Solución" >}}`, para que el
  estudiante intente el problema antes de verla. Comprueba el resultado por un
  segundo camino. Un problema sin solución se publica sin ella.
- Dibuja cada figura en Typst, en la carpeta, y descríbela en `alt`. Mira cómo
  en [`svg`](shortcodes.md#svg). Deja como imagen solo una foto o un gráfico con
  datos medidos.

## Temas

`data/temas/<código>.yaml` es el temario de un curso y reparte por tema los
problemas de sus exámenes. Un tema con videos o problemas tiene una página con
sus apuntes, las clases que lo cubren y sus problemas con solución,
`/unmsm/pregrado/plan-2018/<código>/tema-<id>/`:

```yaml
topics:
  - id: lagrange
    title: "Ecuaciones de Lagrange"
    notes: ["/apuntes/mecánica-clásica/ecuaciones-de-lagrange"]
    lists: ["Mecánica analítica 2. Lagrange"]
    videos: "lagrang|coordenadas generalizadas"
  - id: oscilaciones
    title: "Oscilaciones pequeñas"
    about: "Modos normales de sistemas acoplados."
exams:
  examen-parcial-2022-II: lagrange*2 oscilaciones
  examen-final-2022-II: oscilaciones lagrange+oscilaciones
```

- `topics` va en el orden del curso. `about` y `notes` son opcionales. Los
  apuntes de `notes` enlazan el tema en vez de la lista de exámenes. Un tema sin
  videos ni problemas aparece en el temario, sin página.
- `lists` lleva los títulos exactos de los cursos en video que tratan solo de
  ese tema. `videos` es una expresión regular, sin lookahead, que elige clases
  sueltas de los demás por sección y título, en minúsculas y sin tildes. Es
  mejor omitir una clase que mostrar una de otro tema. La compilación se detiene
  si alguno no encuentra nada. Un curso de `lists` abre en su primera clase. Los
  demás abren en la primera clase que coincide, con las otras debajo.
- `exams` falta si el curso no tiene exámenes. Si los tiene, lleva una línea por
  carpeta de examen, con una palabra por problema en el orden de la página.
  `lagrange*2` son dos problemas seguidos del mismo tema y
  `lagrange+oscilaciones`, un problema de dos temas.
- La compilación se detiene si falta un examen, si el número de problemas no
  coincide o si un tema no está en la lista. Al agregar un examen a un curso con
  temas, agrega su línea.
- `_content.gotmpl` crea las páginas. El texto se corrige en el examen.
