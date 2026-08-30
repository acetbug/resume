// 中文内容层。请保留 id 稳定，以便所有岗位入口继续正确选取。
#let resume-data = (
  meta: (
    language: "zh",
    title: "姓名 - 简历",
  ),
  person: (
    name: "你的姓名",
    headline: "本科生 · 专业方向 / 求职方向",
  ),
  contacts: (
    (id: "phone", value: "+86 138 0000 0000"),
    (id: "email", value: "name@example.com", url: "mailto:name@example.com"),
    (id: "location", value: "城市，中国"),
    (
      id: "github",
      value: "github.com/username",
      url: "https://github.com/username",
    ),
    (id: "website", value: "example.com", url: "https://example.com"),
  ),
  summary: "用两到三句话概括你的专业兴趣、核心能力，以及希望解决的问题。针对岗位制作版本时，直接在对应语言的数据文件中调整这一段。",
  education: (
    (
      id: "bachelor",
      institution: "某某大学",
      period: "2023.09 - 2027.06（预计）",
      degree: "本科",
      major: "某某专业",
      details: ("GPA：待填写", "排名：待填写"),
      highlights: (
        "相关课程：数据结构、计算机系统、概率统计（按岗位取舍）",
        "奖项或校内经历：待填写",
      ),
    ),
  ),
  // 尚无工作经历时保持空数组；以后可按下方字段结构添加。
  // (id, organization, period, role, location?, highlights?)
  experience: (),
  projects: (
    (
      id: "course-project",
      name: "课程项目名称",
      period: "2025.03 - 2025.06",
      url: "https://github.com/username/project",
      stack: ("语言 / 框架", "工具", "相关领域"),
      description: "一句话说明项目要解决的问题、使用场景与你的职责。",
      highlights: (
        "说明你完成的关键设计或实现，尽量给出规模、性能或效果等可验证结果。",
        "说明一次有代表性的技术取舍，以及它为何适合这个项目。",
      ),
    ),
    (
      id: "secondary-project",
      name: "另一个可选项目",
      period: "2024.09 - 2024.12",
      stack: ("技术 A", "技术 B"),
      description: "这个条目用于演示如何针对不同岗位选择项目。",
      highlights: ("待填写最能体现个人贡献的一项成果。",),
    ),
  ),
  // 科研字段：(id, topic, period?, mentor?, highlights?)
  research: (),
  // 论文字段：(id, title, date?, venue, authors?, url?)
  publications: (),
  skills: (
    (
      id: "programming",
      category: "编程语言",
      items: ("Rust（待标注程度）", "Python", "C / C++"),
    ),
    (
      id: "domains",
      category: "熟悉领域",
      items: ("系统编程", "后端开发", "机器学习（按实际修改）"),
    ),
    (
      id: "tooling",
      category: "工程工具",
      items: ("Git", "Linux", "Docker", "Typst"),
    ),
  ),
  languages: (
    (id: "chinese", language: "汉语", level: "母语"),
    (
      id: "english",
      language: "英语",
      level: "待填写",
      evidence: "CET-6 / TOEFL / 实际使用经历",
    ),
  ),
  traits: (
    (id: "interests", category: "兴趣爱好", content: ("待填写", "待填写")),
    (
      id: "character",
      category: "个人特点",
      content: "用事实或长期习惯描述特点，避免只有形容词。",
    ),
    (
      id: "motto",
      category: "座右铭 / 追求",
      content: "仅在它能补充职业形象时保留。",
    ),
  ),
  labels: (
    summary: "个人简介",
    education: "教育经历",
    experience: "工作经历",
    projects: "项目经历",
    research: "科研经历",
    publications: "论文与发表",
    skills: "专业能力",
    languages: "语言能力",
    traits: "个人特征",
  ),
)

