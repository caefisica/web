# Arquitectura

[English](../en/architecture.md)

El sitio es un proyecto Hugo sin tema externo: plantillas, estilos y scripts
viven aquí. `hugo` genera HTML estático en `public/`, `pagefind` lo indexa y el
Worker `web` de Cloudflare sirve esa carpeta (ver [despliegue](despliegue.md)).
No hay código de servidor.

```text
content/ + data/ + config/ ──▶ layouts/ ──▶ hugo ──▶ pagefind ──▶ public/ ──▶ Cloudflare
                               assets/ ──▶ esbuild + Tailwind CSS
```

## El camino de una página

Seguimos la guía del curso `CBE013`
([`content/unmsm/pregrado/plan-2018/CBE013/_index.md`](../../content/unmsm/pregrado/plan-2018/CBE013/_index.md)),
publicada en `/unmsm/pregrado/plan-2018/cbe013/` (Hugo pone las direcciones en
minúsculas).

**El contenido.** La guía es un branch bundle: `_index.md` lleva el front matter
(`id`, `credits`, `prerequisites`, `semester`, `contributors`) y el cuerpo en
Markdown; `material/`, los exámenes y las carpetas de semestre (`2022-I/…`) son
sus páginas hijas. Cómo se organiza `content/`: [contenido](contenido.md).

**La plantilla.** [`content/unmsm/_index.md`](../../content/unmsm/_index.md)
fija `type: docs` y `showInformationBox: true` en `cascade` para toda la
sección, y
[`content/unmsm/pregrado/plan-2018/_index.md`](../../content/unmsm/pregrado/plan-2018/_index.md)
fija `layout: "single"` para sus descendientes de tipo `section`. Hugo resuelve
`type` + `layout` a
[`layouts/docs/single.html`](../../layouts/docs/single.html), que define el
bloque `main` de [`layouts/baseof.html`](../../layouts/baseof.html). `baseof`
envuelve toda página: `head`, cabecera, el contenido dentro de
`data-pagefind-body` y los scripts del pie.

**Los parciales.** Los parciales de
[`layouts/_partials/`](../../layouts/_partials) se agrupan por función: `site/`
(cabecera, pie, `<head>`, scripts), `docs/` (guías y sílabos), `article/`
(piezas de cualquier artículo), `data/` (búsquedas en el contenido), `media/`
(imágenes y PDF), `ui/` (iconos, fechas, avatares), y `home/` y `search/` para
sus páginas. `single.html` llama a
[`docs/layout.html`](../../layouts/_partials/docs/layout.html) con el cuerpo de
[`docs/guide.html`](../../layouts/_partials/docs/guide.html):

- `docs/layout.html` arma el marco: menú de la sección, cuyo título enlaza su
  primera página (`docs/menu-root.html`); migas de pan desde debajo de esa
  sección (una línea; en pantallas angostas, solo el enlace al padre), título,
  cuerpo, pie, paginación anterior/siguiente, comentarios y, desde `xl`, el
  índice (`article/toc.html`), que `toc: false` oculta. El menú y el índice van
  pegados a los bordes de la ventana. La columna del índice se reserva aunque la
  página no tenga índice, para que el texto empiece en el mismo punto en todas.
  El texto mide 48rem como máximo. Una fórmula más ancha se desplaza en su caja;
  en `content/`, pártela en líneas con `aligned`.
- [`docs/sidebar.html`](../../layouts/_partials/docs/sidebar.html) dibuja el
  menú con [`docs/tree.html`](../../layouts/_partials/docs/tree.html), que
  recorre la sección con
  [`docs/nav-node.html`](../../layouts/_partials/docs/nav-node.html). En las
  páginas de un curso,
  [`docs/course-menu.html`](../../layouts/_partials/docs/course-menu.html)
  muestra solo ese curso: sus temas y sus exámenes. `docs/exam-menu.html` agrupa
  los exámenes por semestre y los nombra con pocas palabras
  (`docs/exam-name.html`), porque el título del curso ya está arriba.
- [`article/byline.html`](../../layouts/_partials/article/byline.html) resuelve
  cada slug de `contributors` a su página `/personas/<slug>/` con
  `data/person.html` y dibuja fecha, autores y tiempo de lectura.
- [`docs/course.html`](../../layouts/_partials/docs/course.html) es el cuerpo de
  una guía: sus datos (`docs/course-info.html`), su introducción y su temario
  (`docs/temario.html`, de `data/temas/`).
- [`docs/course-tabs.html`](../../layouts/_partials/docs/course-tabs.html)
  dibuja las pestañas de un curso. Cada pestaña es una página con su layout:
  `exams` y `syllabi`, que crea `plan-2018/_content.gotmpl`, y `material`, para
  los apuntes, los videos y los libros.
- [`article/page-footer.html`](../../layouts/_partials/article/page-footer.html)
  pone la fecha del último commit y el enlace «Edita esta página».
- El sílabo `2022-I/index.md` usa `layout: "offering"`:
  [`layouts/docs/offering.html`](../../layouts/docs/offering.html) pasa a
  `docs/layout.html` el docente, de `docs/offering-lead.html`, y el cuerpo de
  `docs/offering.html`, que muestra cada `silabo*.pdf` del bundle como documento
  (`media/document.html`, ver el visor de PDF más abajo).
- El título de un sílabo o un examen no repite el curso en pantalla
  (`docs/short-title.html`). Al imprimir, en la pestaña y en el buscador sale el
  título completo.
- El examen `examen-parcial-2022-II/index.md` usa `layout: "exam"`:
  [`layouts/docs/exam.html`](../../layouts/docs/exam.html) pasa el cuerpo de
  `docs/exam.html`, que muestra los datos, el enunciado y el aviso de autoría.
  Su índice son los números de los problemas (`docs/exam-outline.html`).
  `docs/exams-list.html` lista los exámenes en la página `examenes/` del curso,
  y `docs/children.html` los deja fuera de las demás listas. La lista de cursos
  ([`layouts/docs/courses.html`](../../layouts/docs/courses.html)) dice cuántos
  tiene cada uno.

- `material/index.md` usa `layout: "material"`: `docs/material.html` reúne los
  apuntes, los videos y los libros. `docs/playlists.html` lee el
  `playlists.yaml` y dibuja una fila por lista, que enlaza su página en
  `/videos/`.

**Los shortcodes.** Las páginas de material usan `resource-table`
([`layouts/_shortcodes/`](../../layouts/_shortcodes), ver
[shortcodes](shortcodes.md)). `resource-table` llama a
`docs/resource-table.html`, que hace `Get` del YAML dentro del bundle y lo
vuelca con `transform.Unmarshal` en una fila por libro, con un botón por enlace.

**Los estilos y los scripts.**

- Un componente es dueño de sus estilos: `ui/card-link.html` tiene al lado
  `ui/card-link.css`. La plantilla los pide con
  [`css.html`](../../layouts/_partials/css.html): así, la página que llama al
  partial recibe también sus estilos, y la que no lo llama no los carga. Un
  estilo sin partial propio, como `ui/card.css`, lo pide cada plantilla que
  escribe sus clases.
- [`site/head/styles.html`](../../layouts/_partials/site/head/styles.html)
  enlaza dos hojas con huella en el nombre. La primera es la misma para toda
  página: [`assets/css/site.css`](../../assets/css/site.css) reúne los tokens
  (`tokens.css`), el aspecto de los elementos sin clase (`base.css`), nuestras
  utilidades (`utilities.css`) y las de Tailwind que usan las plantillas, que
  Hugo lista en `hugo_stats.json` (`build.buildStats.enable`). La segunda junta
  los estilos de los componentes que la página pidió: primero los de `ui/`, para
  que quien usa uno pueda ajustarlo.
- `bun run styles` falla si una página escribe una clase de un componente sin su
  hoja, y si una hoja tiene una clase que nadie escribe.
- Un componente llena el espacio que recibe. Si un contenido no cabe, se cambia
  el contenido, no el marco.

- [`site/head/scripts.html`](../../layouts/_partials/site/head/scripts.html)
  pone `site/theme-toggle.ts` en línea para aplicar el tema antes del primer
  pintado.
- Los scripts siguen la misma regla: `ui/list-tools.html` tiene al lado
  `ui/list-tools.ts`, y la plantilla lo pide con
  [`js.html`](../../layouts/_partials/js.html). Luego
  [`site/scripts.html`](../../layouts/_partials/site/scripts.html) compila una
  sola vez cada script que la página pidió, con `js.Build` (esbuild), a través
  de `site/script.html`. La compilación falla si una plantilla pide un script
  que no existe. `assets/js/` guarda solo lo que viene de un paquete.
- Dos scripts van en todas las páginas, después de `load` y del primer pintado
  (`site/load-after.html`): `site/page.ts` (el menú lateral, instant.page y el
  conteo de visitas) y `search/dialog.ts`, el buscador sobre la API de Pagefind
  con sus atajos Ctrl/⌘ K y `/`.
- Hugo colorea los bloques de código al compilar
  (`_markup/render-codeblock.html`), así que al lector no le llega ningún
  resaltador.
- [`media/document.html`](../../layouts/_partials/media/document.html) dibuja un
  PDF como documento: título, tamaño, «Descargar» y, con `open`, el visor
  abierto; sin `open`, «Ver» lo despliega. Pide
  [`media/document.ts`](../../layouts/_partials/media/document.ts), que importa
  pdf.js solo cuando un visor se abre y dibuja una página a la vez en un
  `<canvas>`. Encima va el texto de la página, que
  [`media/document-selection.ts`](../../layouts/_partials/media/document-selection.ts)
  (textglide) deja seleccionar y copiar. La página conserva su tamaño desde el
  primer momento. Si el PDF no carga, el visor muestra el error y deja el enlace
  «Abrir en otra pestaña».
- `module.toml` monta `pdfjs-dist` desde `node_modules` en `assets/js/vendor/`,
  y las fuentes de Jost (solo `.woff2`) en `static/fonts/jost/`.
  `assets/js/vendor/` no se edita. Las `@font-face` de Jost están en
  `tokens.css`, y `site/head/fonts.html` precarga la Jost recta. Hasta que
  llega, el texto usa una fuente del dispositivo, que `tokens.css` escala al
  ancho y a la línea de Jost, y así el cambio casi no mueve nada.
- Una página con un texto o una lista largos le pone la clase `later` y pide
  [`ui/later.css`](../../layouts/_partials/ui/later.css) y
  [`ui/later.ts`](../../layouts/_partials/ui/later.ts). El navegador calcula
  entonces solo lo que está cerca de la pantalla antes de pintar, y el script
  calcula el resto después de la carga, de a pocos elementos. Un salto a un
  título lo calcula todo de una vez, y así llega al lugar correcto.
- Un control que necesita un script está en la página desde el inicio, y su CSS
  lo oculta con `@media (scripting: none)`. Si lo mostrara el script, empujaría
  la página hacia abajo.

**Las fórmulas.** Hugo no puede ejecutar Typst, así que
[`scripts/math.ts`](../../scripts/math.ts) corre antes. Busca cada fórmula LaTeX
de `content/`, de `transcripts/` y de los títulos de publicaciones de `data/`,
la traduce con el paquete [MiTeX](https://typst.app/universe/package/mitex) y la
exporta como MathML con Typst. Después,
[`scripts/mathml.ts`](../../scripts/mathml.ts) corrige lo que los navegadores
dibujan distinto de Typst. El resultado es `assets/math.json`, que git ignora:
el MathML de cada fórmula, con una clave que sale de su tipo y su texto.

- [`_markup/render-passthrough.html`](../../layouts/_markup/render-passthrough.html)
  recibe de goldmark las fórmulas de una página con `math: true`, y
  `math/formula.html` pone el MathML de cada una. En las transcripciones,
  `math/text.html` las busca en el texto. Su patrón y la clave se repiten en
  `scripts/math.ts`: cámbialos juntos. `research/title.html` dibuja igual las
  fórmulas del título de una publicación.
- El navegador dibuja las fórmulas sin ningún script. Su texto se puede
  seleccionar y un lector de pantalla lee el MathML. El LaTeX va en `data-tex`:
  `math/formula.ts` lo pone en el texto copiado.
- Las fuentes de `static/fonts/math/` son partes de New Computer Modern Math que
  [`scripts/math-font.py`](../../scripts/math-font.py) corta según el
  `unicode-range` de cada regla de `math/formula.css`. Una página carga solo las
  partes que usa. Un carácter fuera de los rangos se ve en otra fuente: agrégalo
  a un rango y vuelve a ejecutar el script. El script también apoya cada acento
  en la línea base y le da un ancho, y engrosa a un píxel las líneas de
  fracciones y raíces: sin eso, Safari y Chrome dibujan un `\vec` al lado de su
  letra y Safari no muestra las líneas. El ancho de cada carácter va en la tabla
  `hmtx` y en su trazo, y el script los iguala: Windows lee el del trazo. El
  nombre de cada archivo lleva un hash de su contenido, porque el navegador
  guarda las fuentes un mes.
- Ningún navegador parte una línea dentro de `<math>`, así que
  `scripts/mathml.ts` divide en varias una fórmula larga dentro del texto. Una
  fórmula en bloque más ancha que la columna se desplaza.
- El buscador del sitio omite las fórmulas, porque sus letras seguidas no son
  palabras. Los lectores de feeds quitan el MathML, así que el RSS usa la
  `description` de una página cuando su resumen tiene fórmulas.
- Una fórmula que Typst no puede leer detiene la compilación. En una
  transcripción o en el título de una publicación se muestra su código fuente:
  la primera todavía está en revisión y el segundo viene del editor.
- La salida HTML de Typst es experimental. Al subir la versión de Typst en
  `mise.toml` o la de MiTeX en `scripts/math.ts`, mira una página con fórmulas.

**Las figuras.** [`scripts/figures.ts`](../../scripts/figures.ts) compila cada
archivo `.typ` de `content/` a un SVG en `assets/figuras/`, con la misma ruta,
que git ignora. Cambia los colores de
[`assets/typst/colores.typ`](../../assets/typst/colores.typ) por las variables
del tema, antepone un prefijo a los ids del SVG, para que dos figuras de una
página no choquen, y redondea sus coordenadas a una centésima de punto, lo que
le quita un tercio del peso. Omite una figura cuyo SVG es más nuevo que ella y
que los archivos de `assets/typst/`. El shortcode `svg` inserta el resultado
([shortcodes](shortcodes.md#svg)). Una figura que Typst no puede compilar
detiene la compilación.

**La compilación.** `bun run build` ejecuta `scripts/math.ts`,
`scripts/figures.ts`, `hugo --gc --minify` y `pagefind --site public`.
`bun run dev` deja `scripts/math.ts` vigilando `content/` y `transcripts/`, y
`scripts/figures.ts` vigilando `content/` y `assets/typst/`, junto al servidor
de Hugo. Hugo escribe las páginas, `_headers` y `sitemap.xml` en `public/`;
Pagefind indexa `data-pagefind-body` y escribe `public/pagefind/`. El menú, las
migas de pan, el pie y la paginación llevan `data-pagefind-ignore="all"`, así
los resultados muestran solo el texto de la página.

**El servidor.** [`wrangler.toml`](../../wrangler.toml) define el Worker `web`:
`assets.directory = "./public"` lo sirve. Su script, `worker/index.ts`, responde
`/api/search` y `/api/visit`, que registran búsquedas y visitas, y las rutas sin
archivo, que devuelven `404.html`. El host sale de `baseURL` en
[`config/_default/config.toml`](../../config/_default/config.toml). Detalles:
[despliegue](despliegue.md).

## Mapa del código

| Ruta            | Responsabilidad                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| --------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `content/`      | Páginas en Markdown, YAML de recursos y PDF. Ver [contenido](contenido.md).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| `transcripts/`  | Los originales que adaptan los capítulos, escritos por el bot de revisión. Ver [contenido](contenido.md#capítulos-con-original).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| `layouts/`      | Plantillas Go de Hugo, shortcodes y parciales.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| `assets/`       | CSS, TypeScript, fuentes e iconos que Hugo compila.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| `static/`       | Archivos que se copian tal cual: favicons, imágenes, fuentes.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| `data/`         | JSON y YAML leídos con `hugo.Data`: cabeceras CSP, meses, portada y miembros.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| `config/`       | Configuración de Hugo por entorno.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| `archetypes/`   | Moldes de `hugo new`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| `scripts/`      | `openalex.ts` y `playlists.ts` escriben `data/researchers/` y `data/playlists/`, el segundo con un archivo para cada sitio de videos en `playlists/`; `landmask.ts`, `assets/maps/land.bin`; `outlines.ts`, `data/outlines.json`, ambos con el atlas que lee `atlas.ts`; `math.ts` y `mathml.ts` escriben las fórmulas en `assets/math.json`, y `math-font.py`, sus fuentes; `figures.ts` compila las figuras de Typst en `assets/figuras/`; `csp.ts` revisa las páginas generadas contra la CSP; `formulas.ts` revisa que los apuntes y los exámenes no muestren ninguna fórmula como LaTeX; `numbers.ts` recalcula los números de los ejemplos con las cuentas de `numbers/` y falla si el texto da otro; `images.ts` revisa que Markdown no rompa la etiqueta de ninguna imagen; `views.ts` revisa que `ui/views.css` muestre cada radio de vista; `links.ts` revisa los enlaces externos de las páginas y de `data/abroad.yaml` cuando cambian; `harvest-age.ts` falla si una fuente de oportunidades lleva más de tres días sin recolectarse; `searches.ts` y `visits.ts` imprimen los registros de búsquedas y visitas. |
| `worker/`       | El script del Worker: `/api/search` y `/api/visit` escriben los registros de búsquedas y visitas. Ver [despliegue](despliegue.md).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| `.github/`      | Flujos de trabajo, plantillas de incidencias y `CONTRIBUTING.md`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| `wrangler.toml` | Despliegue. Ver [despliegue](despliegue.md).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |

## Configuración

`config/_default/` tiene `config.toml` (salidas, permalinks), `markup.toml`,
`menus.toml`, `module.toml` y `params.toml`.

- El sitio no usa taxonomías (`disableKinds`). El permalink de `blog` está en
  `[permalinks]`.
- `home` produce además `_headers` (formato de salida `HEADERS`), generado por
  `layouts/index.headers`. La política CSP sale de `data/fixes/headers.yml`.
- `layouts/sitemap.xml` genera `/sitemap.xml`. Una página con
  `sitemap_exclude: true` en el front matter no entra.
- `params.toml` activa las funciones del sitio en `options` (modo oscuro,
  resaltado).
- Las imágenes de Markdown (`_markup/render-image.html`) y del shortcode `img`
  pasan por [`media/picture.html`](../../layouts/_partials/media/picture.html),
  que arma el `srcset` con los anchos de `params.toml` y usa la carga diferida
  del navegador (`loading="lazy"`).
- Una foto que abre en grande es un enlace a su archivo con `data-photo`,
  `data-width` y `data-height`. La página que tiene uno carga el visor
  ([`media/viewer.html`](../../layouts/_partials/media/viewer.html) y
  `media/viewer.ts`), que pasa por todas sus fotos. El valor de `data-photo` es
  el pie; si está vacío, vale el `figcaption`. `media/picture.html` ya lo pone.

Otras carpetas de `layouts/`: cada sección usa la carpeta con su nombre.
`personas` no tiene archivos de contenido salvo las páginas escritas: su
adaptador `content/personas/_content.gotmpl` crea una página por persona de
`data/physicists.json` y `data/people.toml` (ver
[personas](contenido.md#personas)). Esa página reúne sus cursos con
`data/person-courses.html` y numera sus fuentes con `data/cite-marks.html`.
`equipo` y `docentes` (`/unmsm/docentes/`) listan personas; `fisicos` es el
mapa. `facultad` es la página de la facultad (ver
[la facultad](contenido.md#la-facultad)). `videos` no tiene archivos de
contenido: su adaptador `content/videos/_content.gotmpl` crea una página por
lista de los `playlists.yaml` de los cursos (ver
[cursos](cursos.md#listas-de-reproducción)), y `layouts/_partials/ui/player.ts`
reproduce cada clase en la misma página. `grabaciones` tampoco: su adaptador
crea una página por serie y una por charla a partir de `data/recordings.json`
(ver [charlas](grabaciones.md)). `organizaciones` crea una página por lugar de
`data/physicists.json` (ver [organizaciones](organizaciones.md)), y `grupos`,
una por grupo de `data/groups.json` (ver [grupos de investigación](grupos.md)).
`posgrado` crea una por instituto de `data/abroad.yaml` (ver
[posgrado en el extranjero](posgrado-extranjero.md)). `revista` es una sola
página que lista `data/journal.json` (ver [revista](revista.md)), `revistas`
crea una por revista de `data/venues.json` (ver
[revistas científicas](revistas.md)), `oportunidades`, una que lista
`data/opportunities.json` y, con su adaptador, una más por empleador con
convocatorias de física (ver [oportunidades](oportunidades.md)), y `proyectos`,
una que lista `data/grants.json` (ver [proyectos](proyectos.md)).

## Glosario

| Término                | Significado                                                                                               |
| ---------------------- | --------------------------------------------------------------------------------------------------------- |
| bundle                 | Carpeta con un `index.md` y sus recursos (YAML, PDF, imágenes). Un branch bundle usa `_index.md`.         |
| guía                   | El `_index.md` de un curso: sus datos, su introducción y su temario.                                      |
| sílabo (`offering`)    | Un semestre de un curso: carpeta `2022-I/` con `layout: "offering"` y sus `silabo*.pdf`.                  |
| examen (`exam`)        | Un examen pasado transcrito: carpeta `examen-parcial-2022-II/` con `layout: "exam"`.                      |
| parcial                | Plantilla reutilizable de `layouts/_partials/`, llamada con `partial`.                                    |
| shortcode              | Etiqueta del cuerpo de Markdown, definida en `layouts/_shortcodes/`.                                      |
| adaptador de contenido | `_content.gotmpl`: crea páginas desde un archivo de `data/` en vez de un `.md` por página.                |
| `cascade`              | Front matter que una sección pasa a todos sus descendientes.                                              |
| slug                   | La clave de una persona en `data/physicists.json` o `data/people.toml`; su página es `/personas/<slug>/`. |
