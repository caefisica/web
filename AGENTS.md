# AGENTS.md

Set up, check and send a change:
[.github/CONTRIBUTING.md](.github/CONTRIBUTING.md). Code map:
[docs/architecture.md](docs/architecture.md). Manual:
[docs/readme.md](docs/readme.md).

- Finish every change with `bun run fix` and `bun run check`.
- Use Bun (`bun.lock`), not npm.
- Build and serve with the scripts of [`package.json`](package.json), not with
  `hugo`. Only `hugo new content` runs directly.
- Write what the site publishes in Spanish. Write documentation, code comments
  and commits in English.
- Write a comment only for what the code cannot say: an outside constraint, an
  invariant or a deliberate trade-off. Put it beside the code it explains.
- Change the version of a tool only in `mise.toml`.
- Name folders and the slugs of people as [names](docs/content.md#names) says.
- Do not edit `assets/js/vendor/`, `public/` or `resources/`.
- Do not commit keys or `.env` files.
