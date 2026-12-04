// 华中科技大学研究生（硕士 / 博士）学位论文模板：样例兼说明
//
// 移植自 LaTeX 文档类 hustthesis v2.1.0（https://github.com/hust-latex/hustthesis），
// 版面与其 xelatex 输出（fontset = fandol）逐项对齐。本样例的内容与 hustthesis 的测试文档相同，
// 可以与 LaTeX 版逐页对照。
//
// 编译：typst compile master-thesis-sample.typ（实时预览：typst watch master-thesis-sample.typ）
//
// 字体：默认使用开源的 Fandol（宋、黑、楷、仿宋）和 TeX Gyre（Termes、Heros、Cursor），需自行安装：
//   Fandol：https://mirrors.ctan.org/obsolete/fonts/fandol/
//   TeX Gyre：https://mirrors.ctan.org/fonts/tex-gyre/opentype/
// 装到系统字体目录，或放进某个目录后加 --font-path <目录> 编译。
//
// 写作要点：
//   - 空一行开始新段落，自动首行缩进 2 字；段内可以在汉字处随意回车折行，不会多出空格；\ 强制换行
//   - 行间公式后的文字视为同一段的延续，不缩进（即使中间空了一行）
//   - 列表后要接着写而不缩进，用 #par(first-line-indent: 0pt)[...]
//   - 引用紧跟汉字时写 #cite(<key>)；写成 @key给出了 会把后面的汉字当成标签名的一部分
//   - 图、表、公式用 <fig:xxx> 等加标签，用 @fig:xxx 引用，只显示编号（写作“如图@fig:xxx 所示”）
//   - 参考文献格式已内置（pages/hust-thesis.csl），直接 #bibliography("xxx.bib")
//
// 与 LaTeX 输出的细微差别：行间公式由 Typst 的数学引擎排布；西文句号后的空格不像 TeX 那样加宽。

#import "master-thesis-template.typ": *

// 全局设置，对应 \documentclass 选项和 \hustsetup
#show: thesis.with(
  type: "master", // 硕士学位论文: "master"，博士学位论文: "doctor"
  fontset: "fandol", // "fandol"（开源字体，默认）、"win"（Windows 字体）或 "mac"
  anonymous: false, // 盲审时设为 true，隐去作者、学号、导师
  toc-depth: 3, // 目录深度：2 只到节，3 到小节
  info: (
    title: [基于混合结构的三维数据模型与空间分析方法研究],
    title-en: [Research on 3D Data Model and Spatial Analysis Based on Hybrid Structure],
    degree: "academic", // 学术型: "academic"，专业型: "professional"
    degree-en: [Engineering],
    author: [张三],
    author-en: [ZHANG San],
    student-id: [M202312345],
    clc: [TP391], // 中图分类号
    major: [计算机科学与技术],
    major-en: [Computer Science and Technology],
    supervisor: [李四#h(1em) 教授],
    supervisor-en: [Prof.~LI Si],
    date: datetime(year: 2025, month: 5, day: 20), // 答辩日期，不写则为今天
    // 答辩委员会（博士默认生成该页；不写则为 7 行空白）。
    // 硕士也需要时：在上面加 title-pages: false，并在正文开头调用 #maketitle(committee: true)
    committee: (
      ([张三], [教授], [华中科技大学]),
      ([李四], [教授], [武汉大学]),
      ([王五], [教授], [武汉理工大学]),
      ([赵六], [副教授], [华中科技大学]),
    ),
  ),
)

// 前置部分（\frontmatter）：页码为罗马数字
#show: frontmatter

#abstract(keywords: ([三维数据模型], [空间分析], [混合结构]))[
  先帝创业未半而中道崩殂，今天下三分，益州疲弊，此诚危急存亡之秋也。然侍卫之臣不懈于内，忠志之士忘身于外者，盖追先帝之殊遇，欲报之于陛下也。诚宜开张圣听，以光先帝遗德，恢弘志士之气，不宜妄自菲薄，引喻失义，以塞忠谏之路也。

  宫中府中，俱为一体；陟罚臧否，不宜异同。若有作奸犯科及为忠善者，宜付有司论其刑赏，以昭陛下平明之理，不宜偏私，使内外异法也。
]

#abstract-en(keywords: ([3D data model], [spatial analysis], [hybrid structure]))[
  The founding emperor passed away before his endeavor was half completed, and now the empire is divided into three parts. Yizhou is exhausted and in decline, and this is truly a critical moment of survival or destruction.

  The palace and government are one entity, and punishments should be consistent.
]

#tableofcontents()

// 正文（\mainmatter）：= 章、== 节、=== 小节，图表公式按章编号
#show: mainmatter

= 绪论

== 研究背景

侍中、侍郎郭攸之、费伟、董允等，此皆良实，志虑忠纯，是以先帝简拔以遗陛下。愚以为宫中之事，事无大小，悉以咨之，然后施行，必能裨补阙漏，有所广益。将军向宠，性行淑均，晓畅军事，试用于昔日，先帝称之曰能，是以众议举宠为督。愚以为营中之事，悉以咨之，必能使行阵和睦，优劣得所。

亲贤臣，远小人，此先汉所以兴隆也；亲小人，远贤臣，此后汉所以倾颓也。先帝在时，每与臣论此事，未尝不叹息痛恨于桓、灵也。侍中、尚书、长史、参军，此悉贞良死节之臣，愿陛下亲之信之，则汉室之隆，可计日而待也。

=== 国内外研究现状

// 引用紧跟汉字时用 #cite(<key>)；相邻的多个引用会合并，连续编号写作 [2-4]

Typst 是一种新的基于标记的排版系统，旨在与 #LaTeX 一样强大，同时更易于学习和使用。文献#cite(<knuth1986TeXbook>)给出了 TeX 的经典描述，文献#cite(<YanMingLi2006CFGZhuang>)#cite(<chalfi1998GreenFluo>)#cite(<ZhanXiangHong2004ZhongYiY>)讨论了相关问题。

臣本布衣，躬耕于南阳，苟全性命于乱世，不求闻达于诸侯。先帝不以臣卑鄙，猥自枉屈，三顾臣于草庐之中，咨臣以当世之事，由是感激，遂许先帝以驱驰。后值倾覆，受任于败军之际，奉命于危难之间，尔来二十有一年矣#cite(<lein2007Genomewide>)。

=== 存在的问题

先帝知臣谨慎，故临崩寄臣以大事也。受命以来，夙夜忧叹，恐托付不效，以伤先帝之明，故五月渡泸，深入不毛。今南方已定，兵甲已足，当奖率三军，北定中原，庶竭驽钝，攘除奸凶，兴复汉室，还于旧都#cite(<bouxse2010Guidelines>)#cite(<yamaki2018Performanc>)#cite(<yao2017BuildingE>)。此臣所以报先帝而忠陛下之职分也。至于斟酌损益，进尽忠言，则攸之、伟、允之任也。

== 本文的主要内容

愿陛下托臣以讨贼兴复之效，不效，则治臣之罪，以告先帝之灵。若无兴德之言，则责攸之、伟、允等之慢，以彰其咎；陛下亦宜自谋，以咨诹善道，察纳雅言，深追先帝遗诏#cite(<LiuJiaLin1993DuoGongN>)#cite(<LiQingQuan1998JiYuHun>)。臣不胜受恩感激。今当远离，临表涕零，不知所言。

= 方法

== 数学公式

// 行间公式自动编号，可在 $ ... $ 后加 <eq:xxx> 标签供引用；公式后的“以及”是同一段的延续，不缩进
行内公式 $E = m c^2$ 与行间公式：
$ integral_0^infinity e^(-x^2) dif x = sqrt(pi) / 2 $
以及
$ f(x) = sum_(n=0)^infinity (f^((n))(a)) / (n!) (x - a)^n $

== 图与表

如图@fig:example 所示，示例图片居中放置。

#figure(
  rect(width: 195.71pt, height: 143.35pt, fill: luma(230), stroke: none),
  caption: [示例图片],
) <fig:example>

表@tab:example 给出了示例表格。

// 三线表：表格默认无框线，用 table.hline() 画横线
#figure(
  table(
    columns: 3,
    table.hline(),
    [名称], [数量], [单位],
    table.hline(),
    [苹果], [10], [个],
    [香蕉], [20], [根],
    table.hline(),
  ),
  caption: [示例表格],
) <tab:example>

== 列表

无序列表：
- 第一项内容；
- 第二项内容。

// 列表后接着写而不缩进时，用 #par(first-line-indent: 0pt)[...]
#par(first-line-indent: 0pt)[有序列表：]
+ 第一步；
+ 第二步。

#par(first-line-indent: 0pt)[这里有一个脚注#footnote[这是脚注的内容。]。]

// 后置部分（\backmatter）：章不编号，页码接着正文
#show: backmatter

#acknowledgements[
  感谢 hustthesis 文档类。

  感谢所有帮助过我的人。
]

#bibliography("master-thesis-ref.bib")

// 附录（\appendix）
#show: appendix

= 攻读硕士学位期间发表的论文

= 附录二#h(1em)无编号附录

附录内容。
