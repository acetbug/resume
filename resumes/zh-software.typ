#import "../lib.typ": render-resume, with-theme
#import "../data/zh.typ": resume-data

// 岗位定制版：像 crate feature 一样，只组合与软件岗位相关的内容。
#let software-selection = (
  sections: ("education", "skills", "projects", "languages"),
  contacts: ("email", "github"),
  projects: ("course-project",),
  skills: ("programming", "domains", "tooling"),
  languages: ("chinese", "english"),
)

#let software-theme = with-theme((
  colors: (accent: rgb("245b78")),
))

#render-resume(
  resume-data,
  selection: software-selection,
  theme: software-theme,
)

