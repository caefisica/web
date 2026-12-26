# Exams

```bash
hugo new content --kind exam unmsm/pregrado/plan-2018/CFO405/examen-parcial-2022-II/index.md
```

Name the folder `examen-parcial-2022-II`, `examen-final-2022-II` or
`practica-1-2022-II`.

```markdown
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

## Problema 1

Una partícula de masa $m$…

{{< details "Solución" >}}

La energía se conserva…

{{< /details >}}
```

| Field      | Use                                                               |
| ---------- | ----------------------------------------------------------------- |
| `exam`     | Kind of exam: "Examen parcial", "Examen final", "Práctica 1".     |
| `semester` | Term.                                                             |
| `author`   | Slug of the lecturer who set it. `professor` is only for syllabi. |
| `original` | The file it was transcribed from.                                 |

Confirm the lecturer on the original, because two can share a surname. The build
fails when `exam` names in brackets someone who taught the course and `author`
is missing.

If the course has a file in `data/temas/`, add the exam to it: see
[topics](topics.md).

## Transcribe

- Publish only the blank paper: no solved exam, no name and no grade.
- Copy the statement without changing it. If it has an error, say so in a
  separate note.
- Write each problem under `## Problema 1`. The page takes the number for its
  table of contents.
- Put the solution in `details`, and check the result a second way. Publish a
  problem without a solution when there is none.
- Draw each figure in [Typst](figures.md) and describe it in `alt`. Keep an
  image only for a photo or a plot of measured data.

## Order and printing

Exams go by term, newest first. In a term the midterm and the final go before
the practices.

A reader prints an exam or a topic with its solutions or without them
(`layouts/_partials/docs/print.ts` and `exam.css`). Give `print:hidden` to what
is no use on paper.
