# Contributing

We take study guides, notes, corrections and new resources. To report an error
or suggest something, open an
[issue](https://github.com/caefisica/web/issues/new/choose).

Write what the site publishes in Spanish. Write code comments and documentation
in English.

## Edit in the browser

1. On the page you want to change, click «Edita esta página» at the end. The
   file opens on GitHub.
2. Click the pencil and edit. The format is Markdown.
3. Click «Commit changes» and describe the change. GitHub guides you to open a
   pull request.

## Work on your computer

Install and start the site as the [README](../readme.md) shows. The scripts of
[`package.json`](../package.json) are the tasks of the project. Always run Hugo
through them: `bun run` puts the `tailwindcss` binary that Hugo calls on the
`PATH`.

The [manual](../docs/readme.md) has a page for each task, and
[architecture](../docs/architecture.md) shows where the code is.

## Check a change

```bash
bun run fix
bun run check
```

`fix` formats the files. `check` runs the same checks as the pull request.

## Send it

Open a pull request to `master` that says what changes and why.
[Workflows](../docs/workflows.md) lists what runs on it.

By taking part you accept the [Code of Conduct](../CODE_OF_CONDUCT.md) and
publish your work under the [Apache 2.0 licence](../LICENCE).
