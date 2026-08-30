// Central design tokens. Components receive a theme explicitly, so this file
// remains the only place that defines visual constants.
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

// Shallow overrides plus nested merging for every token group.
#let with-theme(overrides) = {
  let colors = (:..default-theme.colors, ..overrides.at("colors", default: (:)))
  let fonts = (:..default-theme.fonts, ..overrides.at("fonts", default: (:)))
  let sizes = (:..default-theme.sizes, ..overrides.at("sizes", default: (:)))
  let spacing = (:
    ..default-theme.spacing,
    ..overrides.at("spacing", default: (:)),
  )
  let page = (:..default-theme.page, ..overrides.at("page", default: (:)))

  (
    ..default-theme,
    ..overrides,
    colors: colors,
    fonts: fonts,
    sizes: sizes,
    spacing: spacing,
    page: page,
  )
}
