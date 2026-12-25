# Contenido

[English](../en/contenido.md)

Dónde va cada archivo de `content/` y cómo se nombra.

## Estructura

```text
content/
├── unmsm/
│   ├── pregrado/plan-2018/<CÓDIGO>/   guías de curso
│   ├── tramites/                      matrícula, pagos, solicitudes y directorio
│   ├── comedor/                       horarios, tickets y bandejas del comedor
│   ├── gobierno/                      consejos, elecciones y gremios
│   └── vivienda/                      la residencia y sus formatos
├── investigacion/_index.md            lo que hay en Investigación
├── investigacion/_content.gotmpl      una página por área de data/areas.yaml
├── investigacion/<guía>.md            buscar publicaciones, fondos y RENACYT
├── posgrado/                          maestría y doctorado de San Marcos
├── apuntes/<tema>/                    apuntes por tema
├── blog/<NNN-nombre>/index.md         entradas del blog
├── unmsm/docentes/_index.md           lista de quienes dictan los sílabos
├── unmsm/facultad.md                  escuelas, departamentos y docentes
├── personas/_content.gotmpl           una página por persona de los registros
├── personas/<slug>/index.md           texto escrito sobre una persona
├── fisicos/_index.md                  el mapa de los físicos peruanos
├── videos/_content.gotmpl             una página por lista de los playlists.yaml
├── posgrado/_content.gotmpl           una página por instituto de data/abroad.yaml
├── tesis/_content.gotmpl              una página por tesis de data/theses.json
├── grabaciones/_index.md              lista de data/recordings.json
├── equipo/_index.md                   el equipo, de data/team.yaml
├── contacto/, para-docentes/, privacidad/
├── redes.md
└── _index.md                          portada
```

La lista de cursos es `unmsm/_index.md` (`layout: "courses"`), que toma los
cursos de `plan-2018/` y lo que tiene cada uno. Las cinco entradas de
`config/_default/menus.toml` son la cabecera, y sus hijas las páginas de cada
sección: una página nueva se agrega ahí. El pie tiene su propio menú en el mismo
archivo, cuatro grupos de cinco enlaces: si entra una página, sale otra. Las
tarjetas de la lista de cursos (`ui/section-links.html`) muestran además su
`description`. Una entrada con `quiet` no sale en las tarjetas; la lista de
cursos la nombra al final. La portada no lee el menú: `home/hero.html` la abre
con el mapa de los cursos, `home/sections.html` escribe las demás secciones una
por una, y los problemas de examen que muestra se eligen a mano en
`data/home-problems.yaml`. El dibujo de un problema se mueve solo cuando la
pregunta trata de algo que se mueve, como un gas o una onda; los demás se mueven
cuando alguien responde. En un celular un problema tiene que caber en una
pantalla: escribe la pregunta en tres líneas como máximo, la respuesta en
cuatro, y opciones cortas. `data/careers.yaml` nombra a las personas de «Adónde
llegaron otros», que necesitan un doctorado y un trabajo en física hoy. Los
retratos que van debajo son de todos los que tienen foto en `data/photos.yaml`,
también estudiantes.

## Nombres

| Elemento          | Regla                                         | Ejemplo                                    |
| ----------------- | --------------------------------------------- | ------------------------------------------ |
| Carpeta de curso  | Código del curso en mayúsculas.               | `CBE013`                                   |
| Carpeta de sílabo | Semestre académico `AAAA-I` o `AAAA-II`.      | `2022-I`                                   |
| Slug de persona   | Nombre y apellidos en minúsculas con guiones. | `carlos-vladimir-landauro-saenz`           |
| Entrada de blog   | Número de tres cifras y nombre con guiones.   | `003-faq`                                  |
| YAML de recursos  | Cualquier nombre; el shortcode lo cita.       | `books-theoretical.yaml`, `playlists.yaml` |

Hugo pone las direcciones en minúsculas: `CBE013` se publica en
`/unmsm/pregrado/plan-2018/cbe013/`.

## Descripción

`description` dice en una frase qué contiene la página, como «Las ecuaciones de
estado térmica y calórica, y los procesos isotérmico, isobárico e isocórico».
Los buscadores la muestran, y el índice de una sección la pone bajo el título de
la página. Un curso no la muestra ahí: su fila lleva el código y los créditos.
Sin una frase así, deja el campo vacío.

En el índice de una sección principal, la miga del encabezado ya nombra la
sección, así que `headline` es el h1: una frase corta sobre lo que muestra la
sección, como «Quién contrata físicos en el Perú». Sin ella, el título queda
solo para lectores de pantalla y la página abre con su contenido.

`unmsm/pregrado/_index.md` no se publica (`build.render: never`): `/unmsm/`
lista los cursos de `plan-2018/`, el único plan.

## Fuentes

Enlaza cada fuente donde das el dato, no en un párrafo al final. No escribas la
fecha en que revisaste la página: el pie ya dice cuándo se modificó. Pon una
fecha solo cuando el dato cambia con el tiempo, como «al 25 de diciembre de 2026
no hay una nueva fecha». Si un consejo viene de la experiencia de estudiantes,
dilo ahí mismo.

Los PDF oficiales cambian de dirección o desaparecen. Guarda una copia en la
carpeta de la página y enlaza la copia: `resolucion-rectoral-011524-2024.pdf`.
Antes, revisa que no muestre DNI, códigos de estudiante o de docente, teléfonos
ni direcciones. Si los muestra, borra esos números del PDF (taparlos no basta) y
dilo en la página.

Una sección pone al final una tarjeta por cada página que contiene
(`docs/section-index.html`), menos las que su texto ya enlaza.

## Personas

Cada persona tiene una sola página, `/personas/<slug>/`, y el slug es su única
clave. El slug está en uno de dos registros:

- [`data/physicists.json`](../../data/physicists.json): los físicos del mapa.
  Ver [físicos](fisicos.md).
- [`data/people.toml`](../../data/people.toml): los demás, como quienes escriben
  las guías. Cada entrada lleva `slug`, `name` y, si se quiere, `about`. Un
  docente lleva también `faculty`, la facultad que lo nombra en una lista
  oficial: `/unmsm/docentes/` agrupa aparte a quienes vienen de otra.

Un slug no puede estar en los dos. Para escribir sobre una persona, crea
`content/personas/<slug>/index.md`; la plantilla agrega los datos de los
registros. La foto va en `static/images/personas/<slug>.webp` o `.jpg`, y su
origen en [`data/photos.yaml`](../../data/photos.yaml).

La página pone el nombre arriba y, debajo, una entrada que solo es texto
escrito: `role` en una página escrita, si no `about` de `data/people.toml`. Una
persona de `data/physicists.json` sin `role` no tiene entrada; su puesto actual
y su grado más alto con la institución, como «Doctorado, TU Chemnitz», son
datos. Los datos siguen en una fila de celdas de etiqueta y valor, entre dos
rayas, y las secciones vienen después. Cada sección empieza con
`<h2 id="…">Título <span class="count">N</span></h2>`. Una lista de ocho filas o
más muestra cinco y un botón con el resto.

Estos campos nombran a una persona por su slug:

| Dónde                                               | Campo          |
| --------------------------------------------------- | -------------- |
| Sílabo                                              | `professor`    |
| Guía y entrada de blog                              | `contributors` |
| Lista de `playlists.yaml`                           | `person`       |
| Expositor de `data/recordings.json`                 | `slug`         |
| Grupo de investigación (`gi.md`)                    | `head.person`  |
| Miembro de [`data/team.yaml`](../../data/team.yaml) | `person`       |

Un slug que no está en ningún registro detiene la compilación. Una lista de
videos sin `person` muestra el texto de `lecturer` sin enlace.

[`/equipo/`](../../layouts/equipo/list.html) dibuja el organigrama de
`data/team.yaml`, después a los demás autores con su número de publicaciones, y
cómo colaborar. [`/unmsm/docentes/`](../../layouts/docentes/list.html) lista a
cada `professor` de los sílabos y cada `author` de los exámenes con sus cursos.
[`/fisicos/`](fisicos.md#mapa-de-físicos) encuentra a todos por nombre.

## La facultad

[`/unmsm/facultad/`](../../layouts/facultad/single.html) muestra las escuelas,
los estudiantes por año y los docentes de cada departamento. Sus datos están en
tres archivos:

- [`data/schools.yaml`](../../data/schools.yaml): cada escuela, con sus
  ingresantes y egresados por año.
- [`data/departments.json`](../../data/departments.json): cada departamento con
  sus docentes, de las listas que la facultad publica cada año. `person` es el
  slug de un docente con página; los demás llevan `name`. `category` es
  principal, asociado o auxiliar, y `hours` es `exclusive` (dedicación
  exclusiva), `full` (tiempo completo) o `part` (tiempo parcial). La página de
  la persona muestra este puesto en «En San Marcos».
- [`data/directory.yaml`](../../data/directory.yaml): las oficinas y quién las
  dirige. Una escuela y un departamento nombran la suya en `office`, así que un
  cambio de director se escribe una sola vez, ahí.

## Crear un archivo

`hugo new content` copia un molde de [`archetypes/`](../../archetypes). Hugo
elige el molde por la primera carpeta del destino; para otros, indícalo con
`--kind`:

| Molde         | Cómo se elige                           |
| ------------- | --------------------------------------- |
| `blog.md`     | Automático en `content/blog/`.          |
| `pregrado.md` | `--kind pregrado`, para guías de curso. |
| `offering.md` | `--kind offering`, para sílabos.        |
| `exam.md`     | `--kind exam`, para exámenes pasados.   |
| `default.md`  | Cualquier otra carpeta.                 |

```bash
hugo new content --kind pregrado unmsm/pregrado/plan-2018/CFO999/_index.md
```

Los moldes `blog`, `pregrado` y `default` crean la página con `draft: true`;
`offering` y `exam`, con `draft: false`. `bun run dev` muestra los borradores;
la compilación del sitio (`bun run build`) no los publica.

## Capítulos con original

Un capítulo que adapta otro texto tiene dos vistas en una sola página: el
capítulo y el original, en `/original/` más su dirección. No crees una página
para el original.

1. Pon el original en `transcripts/<fuente>/`, dividido en archivos
   `pXX-cYY.md`.
2. Agrega `source: <fuente>` al front matter del capítulo.
3. En el `_index.md` del curso, pon en cascada `outputs: ["html", "original"]` y
   la línea `originalCredit` que encabeza cada original.
4. Nombra al autor y la licencia una sola vez, en el texto del curso.

Los archivos los escribe el bot de revisión de
[review.rising.sh](https://review.rising.sh); no los edites a mano. El front
matter de cada uno da `status` (`machine`, `disputed`, `blurry` o `checked`) y
`page`. El texto de un archivo `checked` es Markdown sin HTML, y los archivos
`checked` seguidos se leen como un solo texto. Cualquier otro muestra su página,
su estado y un enlace al sitio de revisión, y solo se procesan sus fórmulas; un
`blurry` no muestra texto.

## Formato del texto

El contenido es Markdown procesado por goldmark. Está activado el HTML sin
escapar (`unsafe = true`) y los identificadores de títulos al estilo de GitHub
(`markup.toml`). Para insertar tablas, imágenes, PDF y avisos usa los
[shortcodes](shortcodes.md). Para fórmulas, agrega `math: true` al front matter
y escribe LaTeX: `$...$` o `\(...\)` dentro del texto, `$$...$$` o `\[...\]` en
un bloque. Goldmark no toca lo que va entre esos delimitadores, así que escribe
`\\` y `_` sin escapar. `bun run fix` sí puede confundir una fórmula con
Markdown: escribe `\ast` para el asterisco, `\vec r_1` en vez de `\vec{r}_1` si
hay otro subíndice más adelante en el párrafo, y no empieces una línea de la
fórmula con `+` o `-`. La compilación falla si un bloque tiene una línea así o
si un subíndice se convirtió en asterisco. Cuando un bloque ocupa varias líneas,
`bun run fix` pone cada `$$` en su propia línea.

Typst dibuja las fórmulas al compilar el sitio. Si no puede leer una, la
compilación falla y nombra el archivo y la fórmula. Las ecuaciones no se numeran
solas: escribe `\tag{3}` dentro de un bloque para darle el número 3 y
`$\eqref{3}$` en el texto para enlazarlo.

Los números calculados de los apuntes tienen su cuenta en `scripts/numbers/`, un
archivo por materia. Cada entrada cita la frase con el número entre corchetes
dobles. Si cambias la frase o el número, cambia la entrada, y corre
`bun run numbers` para compararlos. Si agregas un ejemplo con números, agrega su
entrada.

Un enlace a un archivo o carpeta de Google Drive (`/file/d/…` o
`/drive/folders/…`) en el texto o en una lista de libros lleva al mismo elemento
en el índice de Drive (`driveIndex` en `params.toml`), que lo reproduce o lo
muestra. Si el índice no tiene el elemento, envía al lector a Google Drive. El
enlace se escribe tal como lo da Drive; el cambio lo hacen
[`render-link.html`](../../layouts/_markup/render-link.html) y
[`drive-url.html`](../../layouts/_partials/site/drive-url.html).
