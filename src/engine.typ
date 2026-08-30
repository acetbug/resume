#import "style/theme.typ": default-theme
#import "style/document.typ": document-style
#import "style/components.typ": section-heading
#import "style/sections.typ": *

#let default-selection = (
  sections: (
    "summary",
    "education",
    "experience",
    "projects",
    "research",
    "publications",
    "skills",
    "languages",
    "traits",
  ),
  contacts: "all",
  education: "all",
  experience: "all",
  projects: "all",
  research: "all",
  publications: "all",
  skills: "all",
  languages: "all",
  traits: "all",
)

#let merge-selection(selection) = (:..default-selection, ..selection)

#let select(items, selector, kind) = {
  if selector == "all" {
    items
  } else {
    for id in selector {
      assert(
        items.any(item => item.id == id),
        message: "unknown " + kind + " id: " + id,
      )
    }
    items.filter(item => item.id in selector)
  }
}

#let render-resume(data, selection: (:), theme: default-theme) = {
  let chosen = merge-selection(selection)
  let metadata = (
    title: data.meta.title,
    author: data.person.name,
  )

  document-style(theme, data.meta.language, metadata, {
    render-header(
      data.person,
      select(data.contacts, chosen.contacts, "contact"),
      theme,
    )

    for section in chosen.sections {
      let known = (
        section
          in (
            "summary",
            "education",
            "experience",
            "projects",
            "research",
            "publications",
            "skills",
            "languages",
            "traits",
          )
      )
      assert(known, message: "unknown section: " + section)

      let items = if section in ("summary",) {
        if data.summary == none { () } else { (data.summary,) }
      } else {
        select(data.at(section), chosen.at(section), section)
      }

      if items.len() > 0 {
        section-heading(data.labels.at(section), theme)
        if section == "summary" {
          render-summary(data.summary, theme)
        } else if section == "education" {
          render-education(items, theme)
        } else if section == "experience" {
          render-experience(items, theme)
        } else if section == "projects" {
          render-projects(items, theme)
        } else if section == "research" {
          render-research(items, theme)
        } else if section == "publications" {
          render-publications(items, theme)
        } else if section == "skills" { render-skills(items, theme) } else if (
          section == "languages"
        ) { render-languages(items, theme) } else if section == "traits" {
          render-traits(items, theme)
        }
      }
    }
  })
}

