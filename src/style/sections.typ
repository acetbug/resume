#import "components.typ": *

#let render-header(person, contacts, theme) = {
  text(size: theme.sizes.name, weight: "bold", person.name)
  v(2pt)
  text(size: theme.sizes.headline, fill: theme.colors.accent, person.headline)
  v(4pt)
  contact-row(contacts, theme)
}

#let render-summary(summary, theme) = {
  if type(summary) == array { bullet-points(summary) } else { summary }
}

#let render-education(items, theme) = {
  for item in items {
    item-block(
      {
        entry-heading(item.institution, theme, meta: item.period)
        v(1pt)
        item.degree + [ · ] + item.major
        let details = maybe(item, "details", default: ())
        if details.len() > 0 {
          v(theme.spacing.compact)
          text(size: theme.sizes.small, fill: theme.colors.muted, details.join(
            [ · ],
          ))
        }
        bullet-points(maybe(item, "highlights", default: ()))
      },
      theme,
    )
  }
}

#let render-experience(items, theme) = {
  for item in items {
    item-block(
      {
        entry-heading(item.organization, theme, meta: item.period)
        v(1pt)
        text(fill: theme.colors.accent, item.role)
        let location = maybe(item, "location")
        if location != none {
          h(6pt)
          text(size: theme.sizes.small, fill: theme.colors.muted, location)
        }
        bullet-points(maybe(item, "highlights", default: ()))
      },
      theme,
    )
  }
}

#let render-projects(items, theme) = {
  for item in items {
    item-block(
      {
        entry-heading(
          item.name,
          theme,
          meta: maybe(item, "period"),
          url: maybe(item, "url"),
        )
        let stack = maybe(item, "stack", default: ())
        if stack.len() > 0 {
          v(2pt)
          tag-row(stack, theme)
        }
        let description = maybe(item, "description")
        if description != none {
          v(2pt)
          description
        }
        bullet-points(maybe(item, "highlights", default: ()))
      },
      theme,
    )
  }
}

#let render-research(items, theme) = {
  for item in items {
    item-block(
      {
        entry-heading(item.topic, theme, meta: maybe(item, "period"))
        let mentor = maybe(item, "mentor")
        if mentor != none {
          v(1pt)
          text(size: theme.sizes.small, fill: theme.colors.muted, mentor)
        }
        bullet-points(maybe(item, "highlights", default: ()))
      },
      theme,
    )
  }
}

#let render-publications(items, theme) = {
  for item in items {
    item-block(
      {
        entry-heading(item.title, theme, meta: maybe(item, "date"), url: maybe(
          item,
          "url",
        ))
        v(1pt)
        text(size: theme.sizes.small, fill: theme.colors.muted, item.venue)
        let authors = maybe(item, "authors")
        if authors != none {
          v(1pt)
          authors
        }
      },
      theme,
    )
  }
}

#let render-skills(items, theme) = {
  for item in items {
    grid(
      columns: (25%, 1fr),
      column-gutter: 8pt,
      strong(item.category), item.items.join([ · ]),
    )
    v(theme.spacing.compact)
  }
}

#let render-languages(items, theme) = {
  for item in items {
    grid(
      columns: (25%, 1fr),
      column-gutter: 8pt,
      strong(item.language),
      item.level
        + {
          let evidence = maybe(item, "evidence")
          if evidence == none { [] } else { [ · ] + evidence }
        },
    )
    v(theme.spacing.compact)
  }
}

#let render-traits(items, theme) = {
  for item in items {
    grid(
      columns: (25%, 1fr),
      column-gutter: 8pt,
      strong(item.category),
      if type(item.content) == array { item.content.join([ · ]) } else {
        item.content
      },
    )
    v(theme.spacing.compact)
  }
}
