#import "../lib.typ": render-resume
#import "../data/zh.typ": resume-data

// 通用版：顺序即最终 PDF 中的章节顺序；"all" 表示纳入该类全部条目。
#let selection = (
  sections: (
    "summary",
    "education",
    "projects",
    "skills",
    "languages",
    "traits",
  ),
  contacts: ("phone", "email", "location", "github"),
  projects: "all",
  skills: "all",
  languages: "all",
  traits: ("interests", "character"),
)

#render-resume(resume-data, selection: selection)

