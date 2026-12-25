# Investigación

[English](../en/investigacion.md)

`/investigacion/` abre con doce áreas de la física. Cada una tiene su página en
`/investigacion/<id>/` con lo que el sitio guarda sobre ella: grupos, quienes
trabajan en el Perú, tesis y quién las asesora, proyectos, artículos, charlas y
dónde estudiarla fuera. Una sección sin entradas no aparece. Cada lista muestra
lo más reciente y enlaza la lista completa, ya filtrada por el área.

## Áreas

`data/areas.yaml` lista las áreas, en el orden en que las muestra cada página.
Las tesis, la revista, los proyectos, las charlas, los grupos y el
[posgrado en el extranjero](posgrado-extranjero.md) usan las mismas doce.

| Campo     | Contenido                                                          |
| --------- | ------------------------------------------------------------------ |
| `id`      | La dirección de la página y el valor de `?area=` en las listas.    |
| `name`    | El nombre.                                                         |
| `about`   | Una frase para quien no conoce el área.                            |
| `titles`  | Expresiones regulares sobre el título, en minúsculas y sin tildes. |
| `except`  | Opcional: un título que coincide con ella no entra por `titles`.   |
| `sources` | Por lista, las etiquetas de la fuente original que son esta área.  |

`content/investigacion/_content.gotmpl` crea una página por área, y
`layouts/_partials/investigacion/items.html` reúne sus entradas. Su dibujo es
`assets/areas/<id>.svg`: un área nueva necesita el suyo, o el build se detiene.

## Cómo se ordena una entrada

`layouts/_partials/data/areas-of.html` da las áreas de cada entrada, en este
orden:

1. `data/area-fixes.yaml`, si la nombra.
2. `titles`: la entrada va a todas las áreas que coinciden con su título.
3. `sources`: la etiqueta con que llegó, solo si ningún título coincidió.

Una entrada que ninguna de las tres ordena no tiene área. Sigue en su lista y en
la búsqueda. No adivines: un área equivocada confunde más que una que falta.

Los grupos no tienen regla de título, así que cada uno está en
`data/area-fixes.yaml`. Un grupo nuevo necesita su línea ahí. Las personas usan
`sources.people`, el área que les da OpenAlex; un área sin esa etiqueta no
muestra personas.

## Corregir un área

Si una entrada está mal, agrega su id a `data/area-fixes.yaml` con las áreas
correctas, o con una lista vacía para dejarla sin área. Si varias están mal por
la misma palabra, cambia `titles` o `except` y revisa en las listas qué más se
movió.

## Guías

Cada guía es una página de `content/investigacion/` y una entrada de
`menus.toml` con `params.guide = true`: así aparece en la sección «Para
investigar».

| Página       | Qué responde                                                      |
| ------------ | ----------------------------------------------------------------- |
| `buscar.md`  | Qué buscador usar y cómo leer una revista de pago.                |
| `fondos/`    | Los concursos de ProCiencia: montos, requisitos y fechas.         |
| `renacyt.md` | Cómo se entra al registro de investigadores y con cuántos puntos. |

`buscar.md` guarda sus enlaces en `links`, por grupos. Un grupo puede llevar un
`about` que explica cómo usarlo.

Los puntos y niveles del RENACYT están en `data/renacyt.yaml`. El shortcode
`renacyt-points` los muestra y la calculadora los suma, así que un cambio del
reglamento se hace solo ahí. `bun run test:scripts` prueba la suma.

ProCiencia publica bases nuevas cada año. Al actualizar `fondos/`, reemplaza
también la copia de las bases que está en la carpeta.
