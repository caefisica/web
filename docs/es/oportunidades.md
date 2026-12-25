# Oportunidades

[English](../en/oportunidades.md)

`/oportunidades/` muestra las convocatorias abiertas que piden física. Dice
también quién contrata físicos en el Perú, qué carreras y habilidades pide y en
qué meses suele convocar prácticas. Guarda las convocatorias cerradas y las de
años anteriores, porque el calendario sale de ellas.

## Datos

`data/opportunities.json` no se edita a mano. Lo escribe `bun run harvest`, que
corre un script por fuente en `harvest/opportunities/`. Cada script copia su
portal y lee las bases en PDF. Las fuentes son:

- los portales de convocatorias del IGP, el SENAMHI, el INAIGEM y el ITP;
- las convocatorias en gob.pe del IPEN, el INACAL, el IMARPE, el INGEMMET, el
  INEN y el OSINERGMIN;
- las bases en PDF de la UNSA y la UNJFSC;
- los avisos de Bumeran que aceptan una carrera de física.

Cada fuente guarda su archivo en `harvest/opportunities/<fuente>.json`. Una
corrida agrega lo que el portal lista hoy y conserva lo que ya no lista, marcado
`retirado`, porque los portales solo muestran las convocatorias recientes. Cada
PDF de bases se lee una vez y queda en `~/.cache/caefisica/opportunities`, así
que la primera corrida tarda unas horas y las siguientes, minutos.

El workflow `harvest` corre cada mañana en los runners de GitHub y guarda esa
caché en la caché de Actions. Pasa los checks sobre el resultado, lo sube a
`master` con `scripts/commit.ts` y lanza la publicación. El script crea el
commit con la API de GitHub, que lo firma, porque `master` exige commits
firmados y la organización no deja que Actions abra pull requests. La app
`github-actions` está en la lista de excepciones de la regla de pull requests de
`master`, así que ese commit pasa. El SENAMHI, el ITP y el INAIGEM rechazan las
direcciones de fuera del Perú y Bumeran responde 403 a los runners de GitHub,
así que esas cuatro pasan por un proxy HTTP en Lima: el runner entra a la
tailnet como `tag:ci-harvest`, que solo alcanza ese proxy, y `OPP_PROXY` lo
nombra. Las fuentes de portales distintos corren en paralelo; las de un mismo
portal, una tras otra. `harvested.tsv` anota el último día en que terminó cada
fuente. La corrida programada de `checks` falla cuando una fuente lleva tres
días sin terminar, así que un portal que cambió de formato aparece como un job
fallido. Para correr una sola fuente:
`uvx --with pypdf --with pdfplumber python -I harvest/opportunities/run.py igp`.

Cada convocatoria tiene `id`, `source`, `employer`, `kind`, `number`, `title`,
`published`, `closes`, `place`, `stipend`, `vacancies` y `url`, que apunta a las
bases que publicó el empleador. `published` es una fecha `AAAA-MM-DD` o solo el
año, si la fuente no da más.

Una convocatoria que pide física guarda además `physics: true`, `fields` (las
carreras de la familia de la física que acepta), `skills` (las habilidades que
nombran sus bases) y `degrees`, un extracto de la formación académica sin datos
de contacto. Guarda también lo que sus bases dicen del puesto y de la selección,
cuando se pueden leer:

- `duties` y `knowledge`: hasta seis puntos de cada uno, copiados de las
  funciones y los conocimientos que piden las bases;
- `stages`: las etapas de selección que nombra, en el orden de una convocatoria
  SERVIR (evaluación curricular, de conocimientos, psicológica, entrevista),
  cada una con su `weight` en el puntaje final cuando las bases lo dan;
- `days`: los días entre la publicación y el último paso de su cronograma.

Un PDF con varios puestos da a cada puesto sus propias funciones y
conocimientos, y las etapas y el cronograma de toda la convocatoria. Las demás
guardan solo los campos de la lista anterior, porque el calendario y los conteos
por empleador no necesitan más. De Bumeran se guardan solo los avisos que piden
física.

## Cuándo pide física

La regla lee solo los pasajes de formación académica de las bases, porque el
resto del documento nombra «salud física» o «archivo físico». Acepta física,
ingeniería física, física médica, geofísica, astrofísica y biofísica. Descarta
«física» cuando la palabra de al lado dice otra cosa: terapia física, educación
física, seguridad física, persona física. Unas bases escaneadas no tienen texto
que leer y cuentan como que no piden física.

Un aviso de Bumeran no tiene sección de formación académica, así que la regla es
más estricta: la palabra cuenta solo cuando, en la misma oración y poco antes,
hay una señal de carrera, como «bachiller», «egresado», «carrera», «docente» o
«ingeniero». Así quedan fuera «modelo de datos físico», «tienda física» o
«información geoquímica y geofísica».

## Vistas

- **Abiertas**: las convocatorias que piden física y siguen abiertas el día de
  la publicación del sitio, en trabajo y prácticas. `open.html` las elige por su
  fecha de cierre y su estado, y cuenta una vez el aviso que un empleador repite
  con el mismo título. Un gráfico por semanas (`timeline.html`) marca cada fecha
  de cierre, y las filas de abajo van por el mes en que cierran. Trabajo y
  Prácticas filtran los dos. Una convocatoria sin `closes` no aparece aquí.
- **Calendario**: una tabla de empleadores por meses (`year-round.html`) con en
  cuántos años publicó cada uno convocatorias de prácticas, pidan o no física.
- **Habilidades**: una barra por habilidad con cuántas convocatorias que piden
  física la nombran. Las de menos de cinco no salen.
- **Empleadores**: una barra por empleador con su número de convocatorias que
  piden física y la fecha de la última. Un empleador enlaza su propia página,
  abajo.

## Copias de las convocatorias

Los empleadores retiran sus bases, así que `data/calls/<id>.json` guarda lo que
pidió cada convocatoria de física: funciones, perfil, condiciones, beneficios y
los documentos por presentar, con las palabras de las bases y sin datos de
contacto. La base legal, el cronograma y las reglas del concurso quedan fuera.
`copies.py` las lee del PDF, o del texto de un aviso de Bumeran, cuando una
fuente encuentra la convocatoria. Una copia se escribe una vez y se queda aunque
el portal retire la convocatoria. `read` es el día en que se hizo.

Después de un cambio en el lector,
`uvx --with pypdf --with pdfplumber python -I harvest/opportunities/copies.py --again [fuente...]`
las hace de nuevo con los PDF de la caché. Sin `--again` solo agrega las que
faltan. Las bases escaneadas y las tablas de una página no tienen copia.

## Páginas de convocatoria

`content/oportunidades/_content.gotmpl` crea también una página por convocatoria
de física, en `/oportunidades/convocatoria/<id>/`.
`layouts/oportunidades/call.html` la dibuja: si todavía recibe postulaciones,
sus datos, la copia (`call-copy.html`), las etapas de la selección y otras
convocatorias del empleador. El nombre del empleador enlaza su
[página de organización](organizaciones.md) si la tiene
(`oportunidades/organization.html`). Una convocatoria sin copia muestra sus
`duties`, `knowledge` y `degrees`.

`status.html` decide si una convocatoria está abierta, para estas páginas y para
la lista de abiertas. Está cerrada la que el portal retiró o canceló, y la que
pasó su fecha `closes`. Una sin `closes` se cierra dos meses después de
`published`, y antes de eso no se sabe.

## Páginas de empleador

`content/oportunidades/_content.gotmpl` crea una página por empleador con una
convocatoria que pide física, salvo las empresas de Bumeran, en
`/oportunidades/<nombre corto>/`. Su título es el nombre completo del lugar
cuando `data/physicists.json` lo tiene. `layouts/oportunidades/single.html` la
dibuja:

- los datos bajo la entrada resumen el pago, la duración del cronograma, los
  meses habituales, las sedes y la página de organización;
- **Qué piden** cuenta las carreras y habilidades de sus convocatorias de
  física;
- **Cómo es el proceso** lista las etapas que nombran sus bases, en cuántas
  convocatorias aparece cada una y el peso que más se repite;
- **Cuándo publica** es la tabla de años por meses de todas sus convocatorias;
- **Convocatorias** lista sus convocatorias de física. Cada fila abre la página
  de la convocatoria.

Las secciones están en `layouts/_partials/oportunidades/employer-sections.html`.
`tally.html` cuenta una lista de nombres, `calendar.html` dibuja la tabla de
años por meses, y `employer-name.html` enlaza un nombre corto con su página.
