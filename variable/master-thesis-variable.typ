// 华中科技大学研究生学位论文模板（master-thesis-template.typ）用到的固定文字。
// 内容取自 hustthesis v2.1.0 的 hustthesis-m.def / hustthesis-d.def。

#let thesis-strings = (
  master: (
    header: "华中科技大学硕士学位论文",
    type-zh: "硕士学位论文",
    type-en: "A Dissertation Submitted in Partial Fulfillment of the Requirements for ",
    academic-en: "the Master Degree in",
    professional-en: "the Professional Master Degree in",
    author-en: "Candidate",
    // 中文封面“学术型/专业型”一行的字体：硕士为宋体加粗
    degree-font: "song-bold",
    has-committee: false,
  ),
  doctor: (
    header: "华中科技大学博士学位论文",
    type-zh: "博士学位论文",
    type-en: "A Dissertation Submitted in Partial Fulfillment of The Requirements for ",
    academic-en: "The Degree of Doctor of",
    professional-en: "The Degree of Doctor of",
    author-en: "Ph.D. Candidate",
    // 博士为黑体（不加粗）
    degree-font: "hei",
    has-committee: true,
  ),
)

#let thesis-common-strings = (
  school-id: "10487",
  clc: "分类号",
  student-id: "学号",
  school-id-label: "学校代码",
  secret: "密级",
  academic-zh: "学术型",
  professional-zh: "专业型",
  author-zh: "学位申请人",
  major-zh: "学科专业",
  supervisor-zh: "指导老师",
  date-zh: "答辩日期",
  major-en: "Major",
  supervisor-en: "Supervisor",
  address-en: ("Huazhong University of Science and Technology", "Wuhan 430074, P. R. China"),
  committee-title: "答辩委员会",
  committee-header: ("姓名", "职称", "单位"),
  committee-roles: ("主席", "委员"),
  months: (
    "January", "February", "March", "April", "May", "June",
    "July", "August", "September", "October", "November", "December",
  ),
  orig-decl-title: "独创性声明",
  // 声明正文按行给出，排版时逐行断开
  orig-decl-text: (
    "本人声明所呈交的学位论文是我个人在导师指导下进行的研究工作及取得的研",
    "究成果。尽我所知，除文中已经标明引用的内容外，本论文不包含任何其他个人或",
    "集体已经发表或撰写过的研究成果。对本文的研究做出贡献的个人和集体，均已在",
    "文中以明确方式标明。本人完全意识到本声明的法律结果由本人承担。",
  ),
  auth-decl-title: "学位论文版权使用授权书",
  auth-decl-text: (
    "本学位论文作者完全了解学校有关保留、使用学位论文的规定，即：学校有权",
    "保留并向国家有关部门或机构送交论文的复印件和电子版，允许论文被查阅和借阅。",
    "本人授权华中科技大学可以将本学位论文的全部或部分内容编入有关数据库进行检",
    "索，可以采用影印、缩印或扫描等复制手段保存和汇编本学位论文。",
  ),
  abstract-zh: "摘要",
  abstract-en: "Abstract",
  keywords-zh: "关键词：",
  keywords-en: "Key words:",
  keywords-sep-zh: "；",
  keywords-sep-en: ", ",
  toc: "目录",
  acknowledgements: "致谢",
  bibliography: "参考文献",
  figure: "图",
  table: "表",
)
