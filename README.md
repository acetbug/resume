# Typst 简历系统

这是一套从零编写的三层 Typst 简历系统。`typst-resume-zh-cn/` 仅作为设计参考保留；新代码没有导入它，也不依赖 Typst 在线包、Nerd Font 或图标字体。

## 结构

```text
.
├── data/
│   ├── zh.typ                 # 中文内容
│   └── en.typ                 # 英文内容（与中文共用稳定 id）
├── resumes/
│   ├── zh-general.typ         # 中文通用版：决定章节、条目和顺序
│   ├── en-general.typ         # 英文通用版
│   └── zh-software.typ        # 面向软件岗位的定制版
├── src/
│   ├── engine.typ             # 选择、校验和组装
│   └── style/
│       ├── theme.typ          # 颜色、字号、间距、字体、页边距
│       ├── document.typ       # A4 文档级样式
│       ├── components.typ     # 标题、标签、列表等基础组件
│       └── sections.typ       # 各类信息如何显示
├── lib.typ                    # 对外入口
├── Makefile
└── build/                     # 生成的 PDF，不纳入版本控制
```

依赖方向始终是：

```text
resumes（选择） -> data（内容） + lib -> engine -> style（格式）
```

因此，样式层不知道姓名、语言或岗位；数据层不知道页面如何排版；每份 `resumes/*.typ` 只负责最终组合。

## 开始填写

先修改 [`data/zh.typ`](data/zh.typ)，再把同一信息翻译到 [`data/en.typ`](data/en.typ)。两种语言中同一条信息应使用相同 `id`，例如课程项目都叫 `course-project`。这样一套岗位选择可以原样用于两种语言。

当前数据模型包含：

- `person`、`contacts`：基本信息；
- `summary`：个人简介；
- `education`、`experience`：教育与工作经历；
- `projects`、`research`、`publications`：项目、科研与论文；
- `skills`：编程语言、熟悉领域和工程工具等专业能力；
- `languages`：汉语、英语等自然语言能力；
- `traits`：兴趣、性格、座右铭或人生追求。

没有的经历直接写成空数组 `()`。引擎不会为其输出空章节，所以本科阶段可以长期保留 `experience: ()`、`research: ()` 或 `publications: ()`。

## 制作岗位版本

复制一份较接近的 `resumes/*.typ`，只调整 `selection`：

```typst
#let selection = (
  // 此处顺序就是 PDF 中的章节顺序。
  sections: ("education", "skills", "projects", "languages"),

  // "all" 表示全部；数组表示只纳入这些 id。
  contacts: ("email", "github"),
  projects: ("course-project",),
  skills: ("programming", "tooling"),
  languages: "all",
)
```

可用章节名为 `summary`、`education`、`experience`、`projects`、`research`、`publications`、`skills`、`languages`、`traits`。入口里写错章节名或条目 `id` 时，编译会直接报错，避免悄悄漏掉内容。

只想改某份简历的视觉风格时，在入口中覆盖主题，不修改样式源码：

```typst
#import "../lib.typ": render-resume, with-theme

#let theme = with-theme((
  colors: (accent: rgb("245b78")),
  page: (margin: (top: 14mm, bottom: 14mm, left: 17mm, right: 17mm)),
))

#render-resume(resume-data, selection: selection, theme: theme)
```

全局视觉调整放在 [`src/style/theme.typ`](src/style/theme.typ)；某一种信息的具体排版只改 [`src/style/sections.typ`](src/style/sections.typ)。

## 编译

需要 Typst 0.15 或兼容版本。本机编译全部入口：

```sh
make
```

单独编译：

```sh
typst compile --root . resumes/zh-general.typ build/zh-general.pdf
```

默认字体是 macOS 自带的 `Helvetica Neue`、`PingFang SC` 和 `Menlo`。在 Linux 或 GitHub Actions 上编译时，应安装所需字体，并在 `src/style/theme.typ` 中换成对应字体名。自动发布不是系统核心；后续如需要，只需让工作流执行 `make` 并上传 `build/*.pdf`。

