# Shortcodes

[English](../en/shortcodes.md)

Los shortcodes están en [`layouts/_shortcodes/`](../../layouts/_shortcodes). Se
usan dentro del Markdown de `content/`.

## `resource-table`

Lista de libros desde un YAML de la carpeta de la página. Cada fila muestra
título, autor y editorial, y un botón por enlace con la edición y el año. Los
campos del YAML están en [cursos](cursos.md#libros).

```markdown
{{< resource-table resource="books-theoretical.yaml" >}}
```

| Parámetro  | Valores                                                         |
| ---------- | --------------------------------------------------------------- |
| `resource` | Nombre del YAML dentro de la carpeta de la página. Obligatorio. |

## `research-groups`

Grupos de investigación desde el campo `groups` del front matter de la página:
primero un índice por línea de investigación, después una fila por grupo
ordenada por sigla. Sin `groups` la compilación falla. Lo usa
`content/unmsm/facultad/gi.md`.

```yaml
groups:
  - acronym: GISICOF
    name: Grupo de Investigación de Sistemas Complejos Funcionalizados
    url: https://vrip.unmsm.edu.pe/gisicof
    head:
      { person: carlos-vladimir-landauro-saenz, email: clandauros@unmsm.edu.pe }
    lines:
      - Propiedades estructurales de las nanopartículas
```

| Campo     | Valores                                                                                                               |
| --------- | --------------------------------------------------------------------------------------------------------------------- |
| `acronym` | Sigla. Su versión en minúsculas es el ancla de la fila (`#gisicof`).                                                  |
| `name`    | Nombre del grupo. Si es igual a la sigla, se muestra una vez.                                                         |
| `url`     | Página del grupo. Opcional; con ella la fila muestra el botón «VRIP».                                                 |
| `head`    | `email` y, o bien `name`, o bien `person`: el slug de una persona, que enlaza su página. Un slug que no existe falla. |
| `lines`   | Líneas de investigación. Opcional. Escribe la misma línea con el mismo texto en cada grupo, o el índice la separa.    |

```markdown
{{< research-groups >}}
```

## `alert`

Aviso con un icono. El texto va en `text` o entre las etiquetas.

```markdown
{{< alert icon="📌" text="Este curso requiere Cálculo II." />}}
```

| Parámetro | Valores                                                                                            |
| --------- | -------------------------------------------------------------------------------------------------- |
| `icon`    | Texto o emoji que se muestra a la izquierda.                                                       |
| `context` | Variante de color: `warning` (por defecto), `info`, `danger`, `primary`, `dark`, `light` o `white` |
| `text`    | Contenido HTML. Si falta se usa el contenido interior.                                             |

## `infobox-alert`

Recuadro con un icono de información. Acepta `text` o contenido interior, que se
procesa como Markdown.

```markdown
{{< infobox-alert text="En este curso verás los conceptos básicos." />}}
```

## `details`

Bloque desplegable. El primer argumento es el título; el segundo, opcional, se
copia como atributo de `<details>` (por ejemplo `open`).

```text
{{< details "Acerca de los libros" >}}
Texto en Markdown.
{{< /details >}}
```

## `pdf`

Un PDF como documento: una fila con título, tamaño, «Ver» y «Descargar»; «Ver»
despliega el visor. La compilación falla si el archivo no existe.

```markdown
{{< pdf file="plan2018.pdf" title="Plan de estudios 2018" >}}
```

| Parámetro | Valores                                                                                                        |
| --------- | -------------------------------------------------------------------------------------------------------------- |
| `file`    | Nombre del PDF en la carpeta de la página. Una página de un solo archivo lo busca en la carpeta de su sección. |
| `title`   | Nombre del documento. Por defecto, el nombre del archivo.                                                      |
| `open`    | `true` muestra el visor abierto, para una página cuyo contenido es el documento.                               |

## `img` e `img-simple`

Imagen de la carpeta de la página. `src` se busca como fragmento del nombre de
archivo.

```markdown
{{< img src="feynmann.jpg" alt="Feynman en el CERN" caption="© CERN" class="border-0" >}}
{{< img-simple src="3Blue1Brown.png" alt="Miniatura del video" >}}
```

| Parámetro | Shortcode           | Valores                           |
| --------- | ------------------- | --------------------------------- |
| `src`     | `img`, `img-simple` | Fragmento del nombre del archivo. |
| `alt`     | `img`, `img-simple` | Texto alternativo.                |
| `class`   | `img`, `img-simple` | Clases CSS adicionales.           |
| `caption` | `img`               | Pie de imagen en HTML.            |

## `svg`

Gráfico SVG de la carpeta de la página, insertado en el HTML para que sus
colores sigan el tema claro u oscuro. En el archivo usa las variables del sitio:
`var(--accent)` para los datos, `var(--fg)` y `var(--muted)` para el texto y
`var(--line)` para la cuadrícula.

```markdown
{{< svg src="poisson.svg" alt="Barras de la distribución de Poisson" caption="Distribución de Poisson." >}}
```

Una figura dibujada en Typst es un archivo `.typ` en la carpeta de la página, y
se nombra igual en `src`:

```markdown
{{< svg src="pendulo.typ" alt="Péndulo de masa m que cuelga del techo" >}}
```

El archivo empieza con las dos líneas de abajo y dibuja con
[CeTZ](https://typst.app/universe/package/cetz). Usa los colores de
[`colores.typ`](../../assets/typst/colores.typ): `tinta`, `tenue`, `acento`,
`calido` y `fondo`. Se convierten en las variables del tema, así la figura sigue
el modo claro u oscuro. El texto de 12pt sale del tamaño del texto de la página.

```typst
#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let m = polar(3.6, -56deg)
  techo((0, 0))
  line((0, 0), m, stroke: objeto)
  masa(m, nombre: $m$)
})
```

[`dibujo.typ`](../../assets/typst/dibujo.typ) tiene las piezas que las figuras
comparten: flechas, ángulos, ejes, resortes, bloques, poleas. Úsalas antes de
dibujar las tuyas. Si dos páginas necesitan la misma figura, guarda un solo
archivo y nómbralo desde la otra página:
`src="../examen-final-2021-I/helice.typ"`.

[`graficas.typ`](../../assets/typst/graficas.typ) dibuja gráficas de funciones:
`plano` fija la escala, `marco` dibuja los ejes y `traza` dibuja una curva.
[`flujo.typ`](../../assets/typst/flujo.typ) dibuja diagramas de flujo y
[`circuitos.typ`](../../assets/typst/circuitos.typ), circuitos eléctricos: cada
pieza va de un punto a otro con sus cables.
[`esfera.typ`](../../assets/typst/esfera.typ) dibuja una esfera vista en
perspectiva: `esfera` fija la vista, `curva-esfera` traza una curva y puntea la
parte de atrás, y `boveda`, `celeste` y `astro` arman la esfera celeste de una
latitud. La figura importa esos tres archivos después de `figura.typ`.

`mise exec -- typst compile --root . --format png ARCHIVO salida.png` dibuja una
vista previa.

| Parámetro | Valores                                                 |
| --------- | ------------------------------------------------------- |
| `src`     | Nombre del archivo. Si no existe, la compilación falla. |
| `alt`     | Texto alternativo: describe lo que muestra el gráfico.  |
| `caption` | Pie del gráfico, en texto simple.                       |

| `caption` | Pie del video, en texto simple. |
