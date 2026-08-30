// English content layer. Keep ids aligned with zh.typ so one selection can be
// reused across languages.
#let resume-data = (
  meta: (
    language: "en",
    title: "Your Name - Resume",
  ),
  person: (
    name: "Your Name",
    headline: "Undergraduate · Focus / Target Role",
  ),
  contacts: (
    (id: "phone", value: "+86 138 0000 0000"),
    (id: "email", value: "name@example.com", url: "mailto:name@example.com"),
    (id: "location", value: "City, China"),
    (
      id: "github",
      value: "github.com/username",
      url: "https://github.com/username",
    ),
    (id: "website", value: "example.com", url: "https://example.com"),
  ),
  summary: "In two or three sentences, describe your technical interests, strongest evidence of ability, and the kind of problems you want to solve.",
  education: (
    (
      id: "bachelor",
      institution: "Example University",
      period: "Sep 2023 - Jun 2027 (expected)",
      degree: "B.S.",
      major: "Your Major",
      details: ("GPA: TODO", "Rank: TODO"),
      highlights: (
        "Relevant coursework: Data Structures, Computer Systems, Probability (tailor as needed)",
        "Honors or campus experience: TODO",
      ),
    ),
  ),
  experience: (),
  projects: (
    (
      id: "course-project",
      name: "Course Project",
      period: "Mar 2025 - Jun 2025",
      url: "https://github.com/username/project",
      stack: ("Language / Framework", "Tool", "Domain"),
      description: "State the problem, intended users, and your role in one sentence.",
      highlights: (
        "Describe a key design or implementation and quantify the result where possible.",
        "Explain one meaningful technical tradeoff and why it fit the project.",
      ),
    ),
    (
      id: "secondary-project",
      name: "Another Optional Project",
      period: "Sep 2024 - Dec 2024",
      stack: ("Technology A", "Technology B"),
      description: "This entry demonstrates per-role project selection.",
      highlights: (
        "Add the result that best demonstrates your individual contribution.",
      ),
    ),
  ),
  research: (),
  publications: (),
  skills: (
    (
      id: "programming",
      category: "Languages",
      items: ("Rust (add level)", "Python", "C / C++"),
    ),
    (
      id: "domains",
      category: "Domains",
      items: (
        "Systems Programming",
        "Backend Development",
        "Machine Learning (edit as needed)",
      ),
    ),
    (
      id: "tooling",
      category: "Tooling",
      items: ("Git", "Linux", "Docker", "Typst"),
    ),
  ),
  languages: (
    (id: "chinese", language: "Chinese", level: "Native"),
    (
      id: "english",
      language: "English",
      level: "TODO",
      evidence: "CET-6 / TOEFL / working experience",
    ),
  ),
  traits: (
    (id: "interests", category: "Interests", content: ("TODO", "TODO")),
    (
      id: "character",
      category: "Characteristics",
      content: "Use evidence or a sustained habit instead of adjectives alone.",
    ),
    (
      id: "motto",
      category: "Aspiration",
      content: "Keep this only when it adds to your professional story.",
    ),
  ),
  labels: (
    summary: "Profile",
    education: "Education",
    experience: "Experience",
    projects: "Projects",
    research: "Research",
    publications: "Publications",
    skills: "Technical Skills",
    languages: "Languages",
    traits: "Personal",
  ),
)

