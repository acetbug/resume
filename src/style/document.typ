#let document-style(theme, language, metadata, body) = {
  set document(title: metadata.title, author: metadata.author)
  set page(paper: theme.page.paper, margin: theme.page.margin)
  set text(
    font: theme.fonts.body,
    size: theme.sizes.body,
    fill: theme.colors.ink,
    lang: language,
  )
  show raw: set text(font: theme.fonts.mono)
  set par(justify: false, leading: 0.54em)
  set list(indent: 1em, body-indent: 0.5em, spacing: 0.22em, marker: [•])
  body
}

