#import "../lib.typ": render-resume
#import "../data/en.typ": resume-data

// The same ids are used by zh.typ, so this selection can be shared if desired.
#let selection = (
  sections: ("summary", "education", "projects", "skills", "languages"),
  contacts: ("email", "location", "github"),
  projects: "all",
  skills: "all",
  languages: "all",
)

#render-resume(resume-data, selection: selection)

