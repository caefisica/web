# Opportunities

[Español](../es/oportunidades.md)

`/oportunidades/` shows the open calls that ask for physics. It also shows who
hires physicists in Peru, which degrees and skills they ask for, and in which
months they usually open internships. It keeps closed calls and calls from past
years too, because the calendar is built from them.

## Data

`data/opportunities.json` is not edited by hand. `bun run harvest` writes it by
running one script per source in `harvest/opportunities/`. Each script copies
its portal and reads the PDF terms. The sources are:

- the job portals of IGP, SENAMHI, INAIGEM and ITP;
- the gob.pe calls of IPEN, INACAL, IMARPE, INGEMMET, INEN and OSINERGMIN;
- the PDF terms of UNSA and UNJFSC;
- the Bumeran ads that accept a physics degree.

Each source keeps its archive as `harvest/opportunities/<source>.json`. A run
adds what the portal lists now and keeps the calls it no longer lists, marked
`retirado`, because the portals show only recent calls. A bases PDF is read once
and cached under `~/.cache/caefisica/opportunities`, so the first run takes a
few hours and later ones take minutes.

The `harvest` workflow runs every morning on GitHub's runners and keeps that
cache in the Actions cache. It runs the checks on the result, commits it to
`master` with `scripts/commit.ts` and starts the deploy. The script creates the
commit through GitHub's API, which signs it, because `master` requires signed
commits and the organization does not let Actions open pull requests. The
`github-actions` app is on the bypass list of `master`'s pull request rule, so
that commit is allowed. SENAMHI, ITP and INAIGEM refuse addresses outside Peru
and Bumeran answers 403 to GitHub's runners, so those four go through an HTTP
proxy in Lima: the runner joins the tailnet as `tag:ci-harvest`, which reaches
only that proxy, and `OPP_PROXY` names it. Sources on different portals run in
parallel; sources on one portal run in turn. `harvested.tsv` records the last
day each source finished. The scheduled run of `checks` fails when a source has
not finished in three days, so a portal that changed its layout shows up as a
failed job. Run one source with
`uvx --with pypdf --with pdfplumber python -I harvest/opportunities/run.py igp`.

Each call has `id`, `source`, `employer`, `kind`, `number`, `title`,
`published`, `closes`, `place`, `stipend`, `vacancies` and `url`, which points
to the terms the employer published. `published` is a `YYYY-MM-DD` date, or the
year alone when the source gives nothing more.

A call that asks for physics also keeps `physics: true`, `fields` (the
physics-family degrees it accepts), `skills` (the skills its terms name) and
`degrees`, an excerpt of the degree requirements with contact details removed.
It also keeps what its terms say about the job and the selection, when they can
be read:

- `duties` and `knowledge`: up to six items each, copied from the terms'
  functions and required knowledge;
- `stages`: the selection stages it names, in the order of a SERVIR call
  (curricular review, knowledge test, psychological test, interview), each with
  its `weight` in the final score when the terms give one;
- `days`: the days from publication to the last step of its schedule.

A PDF that lists several posts gives each post its own duties and knowledge, and
the whole call's stages and schedule. Other calls keep only the fields listed
above, because the calendar and the employer counts need nothing more. Only the
Bumeran ads that ask for physics are kept.

## When a call asks for physics

The rule reads only the degree passages of the terms, because the rest of the
document mentions «salud física» or «archivo físico». It accepts physics,
engineering physics, medical physics, geophysics, astrophysics and biophysics.
It drops «física» when the word next to it means something else: physical
therapy, physical education, physical security, natural person. Scanned terms
have no text to read and count as not asking for physics.

A Bumeran ad has no degree section, so its rule is stricter: the word counts
only when a degree cue such as «bachiller», «egresado», «carrera», «docente» or
«ingeniero» comes shortly before it in the same sentence. That drops «modelo de
datos físico», «tienda física» and «información geoquímica y geofísica».

## Views

- **Abiertas**: the calls that ask for physics and are still open on the day the
  site is built, in jobs and internships. `open.html` picks them by closing date
  and state, and counts an ad once when an employer repeats it under the same
  title. A chart by week (`timeline.html`) marks each closing date, and the rows
  below are grouped by the month they close. Trabajo and Prácticas filter both.
  A call without `closes` does not appear here.
- **Calendario**: a table of employers by months (`year-round.html`) with in how
  many years each published internship calls, physics or not.
- **Habilidades**: a bar per skill with how many physics calls name it. A skill
  with fewer than five is left out.
- **Empleadores**: a bar per employer with its number of physics calls and the
  date of the last. An employer links to its own page, below.

## Copies of the calls

Employers take their terms down, so `data/calls/<id>.json` keeps what each
physics call asked for: duties, profile, conditions, benefits and the papers to
send, in the words of the terms and without contact details. The legal basis,
the schedule and the rules of the contest stay out. `copies.py` reads them from
the PDF, or from the text of a Bumeran ad, when a source finds the call. A copy
is written once and stays when the portal removes the call. `read` is the day it
was made.

After a change to the parser,
`uvx --with pypdf --with pdfplumber python -I harvest/opportunities/copies.py --again [source...]`
makes them again from the PDFs in the cache. Without `--again` it only adds the
missing ones. Scanned terms and one-page tables have no copy.

## Call pages

`content/oportunidades/_content.gotmpl` also makes a page per physics call, at
`/oportunidades/convocatoria/<id>/`. `layouts/oportunidades/call.html` draws it:
whether it still takes applications, its facts, the copy (`call-copy.html`), the
selection stages and other calls of the employer. The employer's name links its
[organisation page](organizaciones.md) when it has one
(`oportunidades/organization.html`). A call with no copy shows its `duties`,
`knowledge` and `degrees`.

`status.html` decides whether a call is open, for these pages and for the list
of open calls. A call the portal removed or cancelled is closed, and so is one
past its `closes` date. One with no `closes` is closed two months after
`published`, and unknown before that.

## Employer pages

`content/oportunidades/_content.gotmpl` makes one page per employer with a
physics call, except Bumeran companies, at `/oportunidades/<short name>/`. Its
title is the place's full name when `data/physicists.json` has one.
`layouts/oportunidades/single.html` draws it:

- the facts under the lead sum up pay, schedule length, usual months, places and
  the organisation page;
- **Qué piden** counts the degrees and skills across its physics calls;
- **Cómo es el proceso** lists the stages its terms name, how many calls name
  each and the weight that repeats most;
- **Cuándo publica** is the year-by-month table of all its calls;
- **Convocatorias** lists its physics calls. Each row opens the page of the
  call.

The sections live in `layouts/_partials/oportunidades/employer-sections.html`.
`tally.html` counts a list of names, `calendar.html` draws the year-by-month
table, and `employer-name.html` links a short name to its page.
