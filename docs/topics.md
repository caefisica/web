# Topics

`data/temas/<code>.yaml` holds the topics of a course and sorts its exam
problems by topic:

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

The guide lists the topics as its "Temario". A topic with videos or problems has
a page, `/unmsm/pregrado/plan-2018/<code>/tema-<id>/`, with its notes, its
lessons and its problems with their solutions.

## `topics`

In the order of the course.

| Field    | Use                                                                                           |
| -------- | --------------------------------------------------------------------------------------------- |
| `id`     | Its key in `exams` and in the address.                                                        |
| `title`  | Name of the topic.                                                                            |
| `about`  | Optional sentence.                                                                            |
| `notes`  | Optional paths of the notes, which then link this topic.                                      |
| `lists`  | Exact titles of the [video courses](playlists.md) that are about the topic from start to end. |
| `videos` | Regular expression that picks single lessons of the other lists, by section and title.        |

Write `videos` in lowercase, without accents and without lookahead. Prefer
missing a lesson to showing one about something else.

## `exams`

One line per exam folder, with one word per problem in page order. Leave it out
when the course has no exams.

| Word                    | Meaning                                  |
| ----------------------- | ---------------------------------------- |
| `lagrange`              | One problem on that topic.               |
| `lagrange*2`            | Two problems in a row on the same topic. |
| `lagrange+oscilaciones` | One problem on two topics.               |

## What stops the build

- An exam of the course is missing from `exams`.
- The number of problems does not match the page.
- A word is not the `id` of a topic.
- `lists` or `videos` finds nothing.
