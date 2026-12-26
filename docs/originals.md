# Chapters with an original

A chapter that adapts another text shows the original at `/original/` plus its
own address. Do not create a page for it.

1. Put the original in `transcripts/<source>/`, split into files `pXX-cYY.md`.
2. Add `source: <source>` to the chapter's front matter.
3. In the `_index.md` of the subject, cascade `outputs: ["html", "original"]`
   and `originalCredit`, the line that heads each original.
4. State the author and the licence once, in the text of the subject.

The review bot at [review.rising.sh](https://review.rising.sh) writes the files
of `transcripts/`. Do not edit them by hand.

Each file has a `page` and a `status`:

| `status`              | What the reader sees                                     |
| --------------------- | -------------------------------------------------------- |
| `checked`             | The text. Consecutive `checked` files read as one.       |
| `machine`, `disputed` | The text, its page, its status and a link to the review. |
| `blurry`              | Its page, its status and the link, without the text.     |
