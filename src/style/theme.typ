#let default-theme = (
  colors: (
    ink: rgb("20242b"),
    muted: rgb("667085"),
    accent: rgb("176b58"),
    rule: rgb("d7dce2"),
    tag-fill: rgb("eef5f2"),
  ),
  fonts: (
    body: ("PingFang SC",),
    mono: ("Menlo",),
  ),
  sizes: (
    body: 10pt,
    name: 24pt,
    section: 14pt,
    heading: 11pt,
    small: 8pt,
  ),
  spacing: (
    section: 10pt,
    item: 16pt,
    part: 6pt,
    compact: 3pt,
  ),
  paragraph: (justify: false, leading: 0.54em),
  list: (spacing: 0.5em, marker: [•]),
  page: (
    paper: "a4",
    margin: (top: 15mm, bottom: 15mm, left: 20mm, right: 20mm),
  ),
)

// A partial theme that can be passed directly to update-ctx.
#let blue-theme = (colors: (accent: rgb("245b78"), tag-fill: rgb("ecf3f7")))
