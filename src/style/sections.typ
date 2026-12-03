#import "../state.typ": with-ctx
#import "components.typ": bullet-points, contact-row, entry-heading, item-block, section-heading, tag-row

#let render-cfg = with-ctx(ctx => (theme: ctx.theme, data: none))

// Receives a record with name and headline.
#let render-identity = render-cfg(cfg => {
  let (data: person, theme) = cfg
  text(size: theme.sizes.name, weight: "bold", person.name)
  v(2pt)
  text(size: theme.sizes.body, fill: theme.colors.accent, person.headline)
})

// Receives contact records with value and an optional url.
#let render-contacts = render-cfg(cfg => {
  let (data: contacts, theme) = cfg
  v(2pt)
  contact-row(contacts, theme)
})

// Receives a record with title.
#let render-heading = render-cfg(cfg => section-heading(
  cfg.data.title,
  cfg.theme,
))

// Receives a record whose body is prose or an array of bullet points.
#let render-summaries = render-cfg(cfg => {
  let body = cfg.data.body
  if type(body) == array { bullet-points(body, cfg.theme) } else { body }
})

// Receives records with institution, period, degree, and major.
#let render-education = render-cfg(cfg => {
  let theme = cfg.theme
  for item in cfg.data {
    item-block(
      {
        let parts = (
          entry-heading(item.institution, theme, meta: item.period),
          item.at("department", default: "") + item.degree + [ · ] + item.major,
        )
        let details = item.at("details", default: ())
        if details.len() > 0 {
          parts.push(text(size: theme.sizes.small, fill: theme.colors.muted, details.join(
            [ · ],
          )))
        }
        parts.push(bullet-points(item.at("highlights", default: ()), theme))
        stack(spacing: theme.spacing.part, ..parts)
      },
      theme,
    )
  }
})

// Receives records with organization, period, and role.
#let render-experience = render-cfg(cfg => {
  let theme = cfg.theme
  for item in cfg.data {
    item-block(
      {
        entry-heading(item.organization, theme, meta: item.period)
        v(1pt)
        text(fill: theme.colors.accent, item.role)
        let location = item.at("location", default: none)
        if location != none {
          h(6pt)
          text(size: theme.sizes.small, fill: theme.colors.muted, location)
        }
        bullet-points(item.at("highlights", default: ()), theme)
      },
      theme,
    )
  }
})

// Receives records with name and optional period, url, stack, description, and highlights.
#let render-projects = render-cfg(cfg => {
  let theme = cfg.theme
  stack(spacing: theme.spacing.item, ..cfg.data.map(item => {
    let parts = (
      entry-heading(
        item.name,
        theme,
        meta: item.at("period", default: none),
        url: item.at("url", default: none),
      ),
    )
    let tags = item.at("stack", default: ())
    if tags.len() > 0 {
      parts.push(tag-row(tags, theme))
    }
    let description = item.at("description", default: none)
    if description != none {
      parts.push(description)
    }
    let highlights = item.at("highlights", default: ())
    if highlights.len() > 0 {
      parts.push(list(..highlights))
    }
    item-block(stack(spacing: theme.spacing.part, ..parts), theme)
  }))
})

// Receives records with topic and optional period, mentor, and highlights.
#let render-research = render-cfg(cfg => {
  let theme = cfg.theme
  for item in cfg.data {
    item-block(
      {
        let parts = (entry-heading(item.topic, theme, meta: item.at("period", default: none)),)
        let mentor = item.at("mentor", default: none)
        if mentor != none {
          parts.push(text(size: theme.sizes.small, fill: theme.colors.muted, mentor))
        }
        parts.push(bullet-points(item.at("highlights", default: ()), theme))
        stack(spacing: theme.spacing.part, ..parts)
      },
      theme,
    )
  }
})

// Receives records with title and venue.
#let render-publications = render-cfg(cfg => {
  let theme = cfg.theme
  for item in cfg.data {
    item-block(
      {
        entry-heading(
          item.title,
          theme,
          meta: item.at("date", default: none),
          url: item.at("url", default: none),
        )
        v(1pt)
        text(size: theme.sizes.small, fill: theme.colors.muted, item.venue)
        let authors = item.at("authors", default: none)
        if authors != none {
          v(1pt)
          authors
        }
      },
      theme,
    )
  }
})

// Receives records with category and an items array.
#let render-skills = render-cfg(cfg => {
  let theme = cfg.theme
  for item in cfg.data {
    grid(
      columns: (25%, 1fr),
      column-gutter: 8pt,
      strong(item.category), item.items.join([ · ]),
    )
    v(theme.spacing.compact)
  }
})

// Receives records with language and level.
#let render-languages = render-cfg(cfg => {
  let theme = cfg.theme
  for item in cfg.data {
    grid(
      columns: (25%, 1fr),
      column-gutter: 8pt,
      strong(item.language),
      item.level
        + {
          let evidence = item.at("evidence", default: none)
          if evidence == none { [] } else { [ · ] + evidence }
        },
    )
    v(theme.spacing.compact)
  }
})

// Receives records with category and content (prose or an array).
#let render-traits = render-cfg(cfg => {
  let theme = cfg.theme
  for item in cfg.data {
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
})
