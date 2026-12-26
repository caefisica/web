# Add a blog post

```bash
hugo new content blog/014-consejos/index.md
```

The folder is a three-digit number and a name. The post is published at
`/blog/<name>/` once `draft` is `false`.

| Field          | Use                                                            |
| -------------- | -------------------------------------------------------------- |
| `title`        | Title of the post.                                             |
| `emoji`        | Emoji beside the title, in the post and its card (`":tada:"`). |
| `lead`         | Text under the title and on the card in `/blog/`.              |
| `description`  | Summary for search engines and social networks.                |
| `contributors` | Slugs of [people](people.md).                                  |
| `math`         | With `true`, draws the LaTeX [formulas](formulas.md).          |
| `weight`       | Page order, from lowest to highest.                            |

Put images in the same folder and insert them with a [shortcode](shortcodes.md):

```markdown
{{< img-simple src="captura.png" alt="Vista del panel" >}}
```
