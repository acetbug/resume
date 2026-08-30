#let maybe(record, key, default: none) = record.at(key, default: default)

#let section-heading(title, theme) = {
  v(theme.spacing.section)
  grid(
    columns: (auto, 1fr),
    column-gutter: 8pt,
    align: horizon,
    text(
      size: theme.sizes.section,
      weight: "bold",
      fill: theme.colors.accent,
      title,
    ),
    line(length: 100%, stroke: 0.65pt + theme.colors.rule),
  )
  v(4pt)
}

#let contact-row(items, theme) = {
  set text(size: theme.sizes.small, fill: theme.colors.muted)
  items
    .map(item => {
      let value = item.value
      let url = maybe(item, "url")
      if url == none { value } else { link(url, value) }
    })
    .join(h(6pt) + [·] + h(6pt))
}

#let tag-row(items, theme) = {
  for item in items {
    box(
      fill: theme.colors.tag-fill,
      radius: 2pt,
      inset: (x: 4pt, y: 1.5pt),
      text(size: theme.sizes.small, fill: theme.colors.accent, item),
    )
    h(3pt)
  }
}

#let entry-heading(title, theme, meta: none, url: none) = {
  grid(
    columns: (1fr, auto),
    column-gutter: 8pt,
    {
      if url == none { strong(title) } else { link(url, strong(title)) }
    },
    if meta == none { [] } else {
      text(size: theme.sizes.small, fill: theme.colors.muted, meta)
    },
  )
}

#let bullet-points(items) = {
  if items.len() > 0 { list(..items) }
}

#let item-block(body, theme) = {
  block(width: 100%, breakable: false, body)
  v(theme.spacing.item)
}
