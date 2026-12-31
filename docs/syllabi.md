# Syllabi

```bash
hugo new content --kind offering unmsm/pregrado/plan-2018/CFO601/2024-I/index.md
```

The folder is the [term](content.md#names). Put the PDF beside `index.md`, with
a name that starts with `silabo`:

```yaml
---
title: "Electromagnetismo I — 2024-I"
professor: "fulgencio-villegas-silva"
semester: "2024-I"
date: 2024-04-01T00:00:00
draft: false
layout: "offering"
---
```

The page is titled "Sílabo 2024-I" and shows the lecturer and the PDF.
`professor` is the slug of a [person](people.md); leave it out when nobody
knows. Without a PDF the page says there is no syllabus for that term.

Before you publish a PDF, remove personal emails from it, including those in its
links and metadata. `bun run syllabi` checks every published syllabus.

## Several syllabi in one term

`syllabi` replaces `professor`:

```yaml
syllabi:
  - file: "silabo_ramirez.pdf"
    label: "Ramírez"
    professors: ["soledad-ramirez-carrasco"]
  - file: "silabo_saldana.pdf"
    label: "Saldaña"
    professors: ["jose-saldana-tovar"]
```

The page has a tab for each `label`. `#docente-2` at the end of the address
opens the second. The build fails when a listed file is missing, or when a PDF
in the folder is not listed.

## Where a lecturer appears

The person's page lists their courses, with one link per term, and the
[exams](exams.md) they set. `/unmsm/docentes/` lists everyone named in a
syllabus or an exam.
