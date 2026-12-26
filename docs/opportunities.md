# Opportunities

```bash
bun run harvest
```

This reads the job portals and writes `data/opportunities.json`, which
`/oportunidades/` shows. The first run takes a few hours, because it reads every
PDF; later ones take minutes. The PDFs stay in
`~/.cache/caefisica/opportunities`.

To run one source:

```bash
uvx --with pypdf --with pdfplumber python -I harvest/opportunities/run.py igp
```

## Sources

Each script of `harvest/opportunities/` copies one kind of portal:

- the portals of IGP, SENAMHI, INAIGEM and ITP;
- the gob.pe calls of IPEN, INACAL, IMARPE, INGEMMET, INEN and OSINERGMIN;
- the PDF terms of UNSA and UNJFSC;
- the Bumeran ads that accept a physics degree.

The archive of a source is `harvest/opportunities/<source>.json`. A run adds the
new calls and keeps those the portal no longer lists, marked `retirado`: the
calendar is built from past years.

## The daily run

The `harvest` workflow runs every morning, checks the result, commits it to
`master` with `scripts/commit.ts` and starts the deploy. That script commits
through GitHub's API, which signs the commit, as `master` requires. The
`github-actions` app is on the bypass list of the pull request rule.

SENAMHI, ITP, INAIGEM and Bumeran refuse GitHub's runners. Those four go through
an HTTP proxy in Lima, named in `OPP_PROXY`, which the runner reaches through
the tailnet as `tag:ci-harvest`.

`harvested.tsv` records the last day each source finished. The scheduled run of
`checks` fails when one has not finished in three days, usually because the
portal changed its layout.

## `data/opportunities.json`

Every call has `id`, `source`, `employer`, `kind`, `number`, `title`,
`published` (a date, or only the year), `closes`, `place`, `stipend`,
`vacancies` and `url`, the terms the employer published.

A call that asks for physics also has `physics: true` and, when its terms can be
read:

| Field                 | Content                                                      |
| --------------------- | ------------------------------------------------------------ |
| `fields`              | Physics degrees it accepts.                                  |
| `skills`              | Skills it names.                                             |
| `degrees`             | Excerpt of the degree requirements, without contact details. |
| `duties`, `knowledge` | Up to six items each, in the words of the terms.             |
| `stages`              | Selection stages, each with its `weight` in the final score. |
| `days`                | Days from publication to the last step of its schedule.      |

## When a call asks for physics

The rule reads only the degree passages, because the rest of the terms mentions
«salud física» or «archivo físico». It accepts physics, engineering physics,
medical physics, geophysics, astrophysics and biophysics. It drops physical
therapy, physical education, physical security and «persona física».

In a Bumeran ad, which has no degree section, the word counts only when a cue
such as «bachiller», «egresado» or «carrera» comes shortly before it in the same
sentence. Scanned terms have no text and count as not asking for physics.

## Copies of the calls

Employers take their terms down, so `data/calls/<id>.json` keeps the duties,
profile, conditions, benefits and papers to send of each physics call, without
contact details. A copy is written once. After a change to the parser, make them
again from the cached PDFs:

```bash
uvx --with pypdf --with pdfplumber python -I harvest/opportunities/copies.py --again [source...]
```

Without `--again` it adds only the missing ones. Scanned terms and one-page
tables have no copy.

## The pages

| Address                             | Page                                                       |
| ----------------------------------- | ---------------------------------------------------------- |
| `/oportunidades/`                   | Open calls, the calendar, the skills and the employers.    |
| `/oportunidades/convocatoria/<id>/` | One physics call, with its copy.                           |
| `/oportunidades/<employer>/`        | An employer with a physics call, except Bumeran companies. |

`layouts/_partials/oportunidades/status.html` decides whether a call is open. A
call is closed when the portal removed or cancelled it, when `closes` has passed
or, without `closes`, two months after `published`. Before that its state is
unknown, and it is not listed as open.

A skill named by fewer than five calls is not shown.
