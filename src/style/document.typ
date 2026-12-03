#import "../state.typ": with-ctx

// Adapt named cfg overrides to the positional body passed by a show rule.
#let _setter(cfg, apply) = {
  let configured = with-ctx(cfg)(apply)
  (body, ..overrides) => configured(body: body, ..overrides)
}

#let resume-page = _setter(
  ctx => (
    page: ctx.theme.page,
  ),
  cfg => {
    set page(..cfg.page)
    cfg.body
  },
)

#let resume-text = _setter(
  ctx => (
    text: (
      font: ctx.theme.fonts.body,
      size: ctx.theme.sizes.body,
      fill: ctx.theme.colors.ink,
      lang: ctx.lang,
    ),
    mono-font: ctx.theme.fonts.mono,
  ),
  cfg => {
    set text(..cfg.text)
    show raw: set text(font: cfg.mono-font)
    cfg.body
  },
)

#let resume-paragraph = _setter(
  ctx => (
    paragraph: ctx.theme.paragraph,
  ),
  cfg => {
    set par(..cfg.paragraph)
    cfg.body
  },
)

#let resume-list = _setter(
  ctx => (
    list: ctx.theme.list,
  ),
  cfg => {
    set list(..cfg.list)
    cfg.body
  },
)

// Apply the first setter outermost, in the same order as successive show rules.
#let compose-settings(..setters) = {
  let inner-first = setters.pos().rev()
  body => inner-first.fold(body, (body, setter) => setter(body))
}

#let resume-settings = compose-settings(
  resume-page,
  resume-text,
  resume-paragraph,
  resume-list,
)
