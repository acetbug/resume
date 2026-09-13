#import "../formatter.typ": get-formatter
#import "../data.typ": get-data

#let default-theme = (
  colors: (
    ink: rgb("20242b"),
    muted: rgb("667085"),
    accent: rgb("176b58"),
    rule: rgb("d7dce2"),
    tag-fill: rgb("eef5f2"),
  ),
  fonts: (
    body: ("Helvetica Neue", "PingFang SC"),
    mono: ("Menlo",),
  ),
  sizes: (
    body: 9.4pt,
    name: 24pt,
    headline: 10.5pt,
    section: 11.5pt,
    small: 8.3pt,
  ),
  spacing: (
    section: 10pt,
    item: 6pt,
    compact: 3pt,
  ),
  page: (
    paper: "a4",
    margin: (top: 13mm, bottom: 13mm, left: 16mm, right: 16mm),
  ),
)

#let resume-document(body) = {
  let formatter = get-formatter
  let data = get-data
  set page(paper: formatter.theme.page.paper, margin: formatter.theme.page.margin)
  set text(
    font: formatter.theme.fonts.body,
    size: formatter.theme.sizes.body,
    fill: formatter.theme.colors.ink,
    lang: data.lang,
  )
  show raw: set text(font: formatter.theme.fonts.mono)
  set par(justify: false, leading: 0.54em)
  set list(indent: 1em, body-indent: 0.5em, spacing: 0.22em, marker: [•])
  body
}
