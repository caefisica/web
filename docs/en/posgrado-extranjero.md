# Postgraduate study abroad

[Español](../es/posgrado-extranjero.md)

`/posgrado-extranjero/` shows what physics is researched at universities and
institutes outside Peru and how to do a postgraduate degree there. The index
groups the institutes by area and by country; each has its page, created by the
adapter `content/posgrado-extranjero/_content.gotmpl` from `data/abroad.yaml`.

## Data

`data/abroad.yaml` is written by hand.

| Field      | Content                                                                              |
| ---------- | ------------------------------------------------------------------------------------ |
| `areas`    | The areas, in the order they appear. An area missing here stops the build.           |
| `short`    | The short name each area lists.                                                      |
| `place`    | The place's `id` in `data/physicists.json`, if it has one. It links the two pages.   |
| `country`  | Country code. Its name is in `layouts/_partials/fisicos/country.html`.               |
| `research` | The official research page.                                                          |
| `study`    | The degrees: name, admission page and what that page asks for.                       |
| `funding`  | The funding page and what it says. Left out when the institute does not publish one. |
| `groups`   | By area, each group's name in Spanish and its page. A group may appear in two areas. |
| `checked`  | The day the institute's pages were read. Its page shows it to the reader.            |

## What enters

An institute enters when it publishes its research groups or lines and the
admission to a postgraduate degree in physics. Those where physicists from Peru
already studied come first. A note says only what the page it links states. News
and events stay out.

## Updating

`bun run links` checks the links every week, but it cannot tell that a
requirement changed. After reading an institute's pages again, correct the notes
and change `checked`. July is a good time, before the calls that close in
December.
