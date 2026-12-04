// 华中科技大学研究生（硕士 / 博士）学位论文模板
//
// 从 LaTeX 文档类 hustthesis v2.1.0（https://github.com/hust-latex/hustthesis）移植，
// 版面参数逐项按其 xelatex 输出（fontset = fandol）测量换算，目标是与之一比一一致。
// 用法见 master-thesis-sample.typ。

#import "variable/master-thesis-variable.typ": thesis-strings, thesis-common-strings

// ---------------------------------------------------------------------------
// 基本尺寸
// ---------------------------------------------------------------------------

// TeX 的 pt（1/72.27 in）换算成 Typst 的 pt（1/72 in）
#let tp(x) = x * 72 / 72.27 * 1pt

#let _margin-x = 2.8cm
#let _margin-top = 4.5cm
#let _margin-bottom = 2.8cm
#let _textwidth = 21cm - 2 * _margin-x
#let _topskip = tp(12)
// 正文：小四号（12bp），行距 = 12bp × 1.2 × 1.5
#let _bs = 21.6pt
#let _leading = _bs - _topskip
// 章标题后的距离（ctex：afterskip = 14bp + 10pt）
#let _chapter-after = tp(24.05249)
// 正文首行字形的典型高度，用于近似 ctex 章标题 fixskip 之后的首行位置
#let _first-line-height = tp(9.95)
// 浮动体（图、表）上方一行的典型深度，用于近似 LaTeX 中 \intextsep 的效果
#let _float-prev-depth = tp(2.25)

#let _red = rgb(255, 0, 0)

// ---------------------------------------------------------------------------
// 字体
// ---------------------------------------------------------------------------

// fake-bold：该族没有粗体字形时，用描边伪粗（对应 xeCJK 的 AutoFakeBold = 2.17）
#let fontsets = (
  fandol: (
    latin: "TeX Gyre Termes",
    sans: "TeX Gyre Heros",
    mono: "TeX Gyre Cursor",
    song: "FandolSong",
    hei: "FandolHei",
    kai: "FandolKai",
    fang: "FandolFang R",
    math: "New Computer Modern Math",
    fake-bold: (song: false, hei: false, kai: true, fang: true),
  ),
  win: (
    latin: "Times New Roman",
    sans: "Arial",
    mono: "Courier New",
    song: "SimSun",
    hei: "SimHei",
    kai: "KaiTi",
    fang: "FangSong",
    math: "New Computer Modern Math",
    fake-bold: (song: true, hei: true, kai: true, fang: true),
  ),
  mac: (
    latin: "Times New Roman",
    sans: "Arial",
    mono: "Menlo",
    song: "Songti SC",
    hei: "Heiti SC",
    kai: "Kaiti SC",
    fang: "STFangsong",
    math: "New Computer Modern Math",
    fake-bold: (song: false, hei: false, kai: false, fang: true),
  ),
)

// Fandol 各标点字形的墨迹左右边界（单位 em，取自字体轮廓）。xeCJK 据此确定标点的字形盒：
// 行末的闭标点只占到墨迹右缘，行首的开标点从墨迹左缘排起（Typst 默认按半个字宽处理）
#let _punct-bounds = (
  "FandolSong": (
    "，": (0.192, 0.308), "。": (0.144, 0.356), "、": (0.152, 0.348), "；": (0.191, 0.309), "：": (0.197, 0.303),
    "！": (0.197, 0.303), "？": (0.070, 0.430), "）": (0.134, 0.366), "》": (0.046, 0.454), "」": (0.092, 0.408),
    "』": (0.098, 0.402), "】": (0.076, 0.424), "〉": (0.112, 0.388), "”": (0.085, 0.415), "’": (0.190, 0.310),
    "（": (0.634, 0.866), "《": (0.545, 0.954), "「": (0.592, 0.907), "『": (0.598, 0.901), "【": (0.575, 0.924),
    "〈": (0.612, 0.887), "“": (0.585, 0.915), "‘": (0.690, 0.810),
  ),
  "FandolSong-Bold": (
    "，": (0.167, 0.334), "。": (0.143, 0.356), "、": (0.152, 0.347), "；": (0.166, 0.334), "：": (0.172, 0.328),
    "！": (0.172, 0.328), "？": (0.320, 0.680), "）": (0.130, 0.370), "》": (0.045, 0.455), "」": (0.092, 0.408),
    "』": (0.098, 0.402), "】": (0.076, 0.424), "〉": (0.113, 0.388), "”": (0.037, 0.463), "’": (0.165, 0.335),
    "（": (0.630, 0.870), "《": (0.545, 0.954), "「": (0.592, 0.907), "『": (0.598, 0.901), "【": (0.575, 0.924),
    "〈": (0.612, 0.887), "“": (0.537, 0.962), "‘": (0.665, 0.835),
  ),
  "FandolHei": (
    "，": (0.208, 0.292), "。": (0.144, 0.356), "、": (0.152, 0.348), "；": (0.208, 0.292), "：": (0.208, 0.292),
    "！": (0.208, 0.292), "？": (0.320, 0.680), "）": (0.124, 0.376), "》": (0.046, 0.454), "」": (0.092, 0.408),
    "』": (0.098, 0.402), "】": (0.076, 0.424), "〉": (0.112, 0.388), "”": (0.102, 0.398), "’": (0.208, 0.292),
    "（": (0.624, 0.876), "《": (0.545, 0.954), "「": (0.592, 0.907), "『": (0.598, 0.901), "【": (0.575, 0.924),
    "〈": (0.612, 0.887), "“": (0.602, 0.897), "‘": (0.708, 0.792),
  ),
  "FandolHei-Bold": (
    "，": (0.197, 0.303), "。": (0.144, 0.356), "、": (0.152, 0.348), "；": (0.196, 0.304), "：": (0.197, 0.303),
    "！": (0.197, 0.303), "？": (0.330, 0.670), "）": (0.129, 0.371), "》": (0.046, 0.454), "」": (0.092, 0.408),
    "』": (0.098, 0.402), "】": (0.076, 0.424), "〉": (0.112, 0.388), "”": (0.097, 0.403), "’": (0.197, 0.303),
    "（": (0.629, 0.871), "《": (0.545, 0.954), "「": (0.592, 0.907), "『": (0.598, 0.901), "【": (0.575, 0.924),
    "〈": (0.612, 0.887), "“": (0.597, 0.903), "‘": (0.697, 0.803),
  ),
  "FandolKai": (
    "，": (0.192, 0.308), "。": (0.144, 0.356), "、": (0.152, 0.348), "；": (0.192, 0.308), "：": (0.197, 0.303),
    "！": (0.196, 0.304), "？": (0.320, 0.680), "）": (0.134, 0.366), "》": (0.046, 0.454), "」": (0.092, 0.408),
    "』": (0.098, 0.402), "】": (0.076, 0.424), "〉": (0.112, 0.388), "”": (0.084, 0.416), "’": (0.190, 0.310),
    "（": (0.634, 0.865), "《": (0.545, 0.954), "「": (0.592, 0.907), "『": (0.598, 0.901), "【": (0.575, 0.924),
    "〈": (0.612, 0.887), "“": (0.584, 0.915), "‘": (0.690, 0.810),
  ),
)

#let _cfg = state("hust-thesis-config", none)
#let _matter = state("hust-thesis-matter", "cover")

#let _cjk-chars = regex("[\p{Han}\u{3000}-\u{303F}\u{FF00}-\u{FFEF}\u{2018}-\u{201F}\u{2026}\u{2014}\u{25A1}]")

#let _family(f, cjk, sans: false) = (
  (name: if sans { f.sans } else { f.latin }, covers: "latin-in-cjk"),
  f.at(cjk),
)

// 中文加粗：字体自带粗体时直接选粗体，否则对中文字符描边伪粗
#let _bold(f, cjk, body) = {
  set text(weight: "bold")
  if f.fake-bold.at(cjk) {
    show _cjk-chars: it => context text(
      stroke: (paint: text.fill, thickness: 0.021781 * text.size),
      it,
    )
    body
  } else {
    body
  }
}

// 设置字体族、字号、粗细的文字
#let _font(f, cjk, size, bold: false, sans: false, body) = {
  set text(font: _family(f, cjk, sans: sans), size: size)
  if bold { _bold(f, cjk, body) } else { set text(weight: "regular"); body }
}

// 字形包围盒的高度 / 深度
// （按单行测量，忽略其中的换行；行内盒子如复选框也计入高度）
#let _measure-line(top, bottom, body) = measure({
  show linebreak: none
  text(top-edge: top, bottom-edge: bottom, body)
}).height
#let _bounds-height(body) = _measure-line("bounds", "baseline", body)
#let _bounds-depth(body) = _measure-line("bounds", "bounds", body) - _measure-line("bounds", "baseline", body)

// 行高为零（上下边缘都在基线）的文字，便于按基线位置精确摆放
#let _flat(body) = {
  set text(top-edge: "baseline", bottom-edge: "baseline")
  set par(first-line-indent: 0pt, spacing: 0pt, hanging-indent: 0pt, justify: false)
  body
}

// 在当前页内容区内把一段文字的首行基线放在 y 处
// （行内盒子会把行顶抬高，需要扣除；须在 context 中调用）
#let _at(y, dx: 0pt, ascent: auto, body) = place(
  top + left,
  dx: dx,
  dy: y - if ascent == auto { _measure-line("baseline", "baseline", body) } else { ascent },
  block(width: _textwidth - dx, _flat(body)),
)

// LaTeX 的 \leaders\hbox to .22em{\hss.\hss}\hfill：点与行首对齐
#let _ddotfill = box(width: 1fr, layout(size => context {
  let step = 0.22 * text.size
  let x0 = here().position().x
  let k = calc.ceil((x0 - _margin-x) / step - 1e-6)
  let first = _margin-x + k * step
  let n = calc.floor((x0 + size.width - first) / step + 1e-6)
  if n > 0 {
    h(first - x0)
    for _ in range(n) { box(width: step, align(center, ".")) }
  }
}))

// ---------------------------------------------------------------------------
// 封面、答辩委员会、声明
// ---------------------------------------------------------------------------

#let _blank-page(body) = page(header: none, footer: none, background: none, numbering: none, body)

#let _hust-logo = image("assets/master-thesis/hust-name.svg", height: 1.4cm)
// 复选框（utfsym 的 \usym{2611} / \usym{2610}），高度等于当前西文字体的大写字母高度
#let _checkbox(checked) = context box(image(
  if checked { "assets/master-thesis/checkbox-checked.svg" } else { "assets/master-thesis/checkbox-empty.svg" },
  height: measure(text(top-edge: "cap-height", bottom-edge: "baseline", "H")).height * 9.93 / 9.9327,
))

// 下划线并居中写入内容（\rule[-0.5ex]{宽}{1pt}）
#let _ul(width, ex, body) = box(width: width, {
  place(top + left, dy: 0.5 * ex - tp(0.5), line(length: width, stroke: tp(1)))
  align(center, body)
})

// 两端分散对齐，如“学\hfill位\hfill申\hfill请\hfill人”
#let _spread(width, s) = box(width: width, s.clusters().join(h(1fr)))

#let _zh-cover(cfg) = _blank-page(context {
  let (f, s, c, info) = (cfg.fonts, cfg.strings, thesis-common-strings, cfg.info)
  let bold-song(size, body) = _font(f, "song", size, bold: true, body)

  // 第一、二行：分类号、学号、学校代码、密级
  let ex = measure(text(font: f.latin, weight: "bold", size: 12pt, top-edge: "x-height", bottom-edge: "baseline", "x")).height
  let y1 = _topskip
  let y2 = y1 + _bs
  _at(y1, bold-song(12pt)[#c.clc#_ul(6em, ex, info.clc)#h(1fr)#c.student-id#_ul(8em, ex, info.student-id)])
  _at(y2, bold-song(12pt)[#c.school-id-label#_ul(5em, ex, info.school-id)#h(1fr)#c.secret#_ul(8em, ex, info.secret)])

  // 校名标志
  let logo-top = y2 + 0.5 * ex + 2cm + tp(1)
  place(top + center, dy: logo-top, _hust-logo)

  // “硕士学位论文”，大初号（45bp），行距 54bp
  let type-line = bold-song(45pt, text(tracking: 0.1em, s.type-zh))
  let y-type = logo-top + 1.4cm + 0.5cm + 54pt
  _at(y-type, align(center, type-line))

  // （学术型☑  专业型☐）
  let degree-text(body) = if s.degree-font == "hei" { _font(f, "hei", 15pt, body) } else { bold-song(15pt, body) }
  let degree-line = degree-text[（#c.academic-zh#_checkbox(info.degree == "academic")#h(2.5em)#c.professional-zh#_checkbox(info.degree == "professional")）]
  let y-degree = y-type + _bounds-depth(type-line) + 0.5cm + tp(1) + _bounds-height(degree-line)
  _at(y-degree, align(center, degree-line))

  // 题目：一号（26bp），行距 1.5 倍，占 4.8cm 高
  let title = bold-song(26pt, info.title)
  let title-top = y-degree + _bounds-depth(degree-line) + 1.5cm + tp(1)
  _at(title-top + _bounds-height(title), {
    set par(leading: 26pt * 1.2 * 1.5)
    align(center, title)
  })

  // 学位申请人等信息表：小三号（15bp），\arraystretch = 2
  let table-top = title-top + 4.8cm + 1cm + tp(1)
  let rows = (
    (c.author-zh, info.author),
    (c.major-zh, info.major),
    (c.supervisor-zh, info.supervisor),
    (c.date-zh, info.date-zh),
  )
  _at(table-top + 15pt * 1.2 * 0.7 * 2, ascent: 0pt, align(center, bold-song(15pt, grid(
    columns: 2,
    row-gutter: 15pt * 1.2 * 2,
    align: left,
    ..rows.map(((k, v)) => ([#_spread(5em, k)：#h(1em)], v)).flatten()
  ))))
})

#let _en-cover(cfg) = _blank-page(context {
  let (f, s, c, info) = (cfg.fonts, cfg.strings, thesis-common-strings, cfg.info)
  let bold(size, body) = _font(f, "song", size, bold: true, body)
  let pitch = 15pt * 1.2 * 1.5

  // 学位类型说明，小三号，1.5 倍行距
  let degree = bold(15pt)[#s.type-en#(if info.degree == "academic" { s.academic-en } else { s.professional-en }) #info.degree-en]
  let y-degree = calc.max(_topskip, _bounds-height(degree))
  let degree-block = {
    set par(leading: pitch)
    align(center, degree)
  }
  _at(y-degree, degree-block)
  let degree-last = y-degree + measure(block(width: _textwidth, _flat(degree-block))).height

  // 英文题目，小二号（18bp），占 3cm 高
  let title = bold(18pt, info.title-en)
  let title-top = degree-last + _bounds-depth(degree) + 5.5cm + tp(1)
  _at(title-top + _bounds-height(title), {
    set par(leading: 18pt * 1.2 * 1.5)
    align(center, title)
  })

  // 作者、专业、导师
  let table-top = title-top + 3cm + 3cm + tp(1)
  let rows = (
    (s.author-en, info.author-en),
    (c.major-en, info.major-en),
    (c.supervisor-en, info.supervisor-en),
  )
  _at(table-top + pitch * 0.7, ascent: 0pt, align(center, bold(15pt, grid(
    columns: 3,
    row-gutter: pitch,
    align: left,
    ..rows.map(((k, v)) => (k, [#h(0.5em):#h(0.5em)], v)).flatten()
  ))))

  // 校名、地址、日期
  let address = bold(15pt, c.address-en.join(linebreak()))
  let y-address = table-top + 3 * pitch + 4cm + tp(1) + _bounds-height(address)
  _at(y-address, {
    set par(leading: pitch)
    align(center, address)
  })
  _at(y-address + c.address-en.len() * pitch, align(center, bold(15pt, info.date-en)))
})

#let _committee-page(cfg) = _blank-page(context {
  let (f, c, info) = (cfg.fonts, thesis-common-strings, cfg.info)
  let title = _font(f, "hei", 16pt, bold: true, sans: true, c.committee-title)
  let y-title = calc.max(_topskip, _bounds-height(title))
  _at(y-title, align(center, title))

  // 表格：小四号 1.5 倍行距，\arraystretch = 1.5，|c|c|c|c|
  let rule = tp(0.4)
  let row-h = 14pt * 1.2 * 1.5 * 1.5
  let strut-h = row-h * 0.7
  let widths = (3, 4, 4, 12).map(n => n * 14pt + 2 * tp(6))
  let total = widths.sum()
  let xs = range(widths.len() + 1).map(i => (_textwidth - total) / 2 + widths.slice(0, i).sum(default: 0pt))
  let cell(i, y, body) = place(top + left, dx: xs.at(i), dy: y,
    box(width: widths.at(i), height: 0pt, align(center, _flat(body))))
  let hline(y, from: 0) = place(top + left, dx: xs.at(from), dy: y + rule / 2,
    line(length: xs.last() - xs.at(from), stroke: rule))
  let vline(i, y, h) = place(top + left, dx: xs.at(i), dy: y, line(angle: 90deg, length: h, stroke: rule))
  let text14(body) = _font(f, "hei", 14pt, sans: true, body)

  let members = info.committee
  let n = members.len()
  let y = y-title + 16pt * 1.2 * 1.5 + 14pt * 1.2 * 1.5 + tp(1)
  // 表头
  hline(y)
  y += rule
  for i in range(5) { vline(i, y, row-h) }
  for (i, t) in (("",) + c.committee-header).enumerate() { cell(i, y + strut-h, text14(t)) }
  y += row-h
  hline(y)
  y += rule
  let member-top = none
  for (k, m) in members.enumerate() {
    for i in range(5) { vline(i, y, row-h) }
    for (i, t) in m.enumerate() { cell(i + 1, y + strut-h, text14(t)) }
    if k == 0 {
      cell(0, y + strut-h, text14(c.committee-roles.at(0)))
      y += row-h
      hline(y)
      y += rule
      member-top = y
    } else {
      y += row-h
      if k < n - 1 { hline(y, from: 1) } else { hline(y); y += rule }
    }
  }
  // “委员”跨行居中（multirow）
  if n > 1 {
    let span = (n - 1) * row-h
    cell(0, member-top + (span - 14pt * 1.2 * 1.5) / 2 + 14pt * 1.2 * 1.5 * 0.7, text14(c.committee-roles.at(1)))
  }
})

#let _decl-page(cfg) = _blank-page(context {
  let (f, c) = (cfg.fonts, thesis-common-strings)
  let title(t) = _font(f, "hei", 16pt, bold: true, t)
  let body(t) = _font(f, "song", 12pt, t)
  let title-pitch = 16pt * 1.2 * 1.5
  // 声明正文按 hustthesis 原文的断行排版（与其 LaTeX 输出一致）
  let para(t) = {
    set par(leading: _bs, justify: true, first-line-indent: (amount: 2em, all: true))
    par(body(t.join(linebreak(justify: true))))
  }
  let lines(t) = t.len()

  // 独创性声明
  let t1 = title(c.orig-decl-title)
  let y = calc.max(_topskip, _bounds-height(t1))
  _at(y, align(center, t1))
  y += title-pitch + _bs
  _at(y, para(c.orig-decl-text))
  y += (lines(c.orig-decl-text) - 1) * _bs + 2 * _bs
  _at(y, align(right, body[学位论文作者签名：#h(2em)]))
  _at(y + _bs, align(right, body[日期：#h(2em)年#h(1.5em)月#h(1.5em)日]))
  y += _bs + 3 * _bs + 2 * title-pitch

  // 学位论文版权使用授权书
  _at(y, align(center, title(c.auth-decl-title)))
  y += title-pitch + _bs
  _at(y, para(c.auth-decl-text))
  y += (lines(c.auth-decl-text) - 1) * _bs + 0.5cm + _bs
  _at(y, dx: 2em, body[本论文属于])
  y += -1.2cm + _bs
  let blank = box(width: 3em, place(top + left, dy: tp(1.68), line(length: 3em, stroke: tp(0.48))))
  // 方框“□”与 hustthesis 的输出一致：xeCJK 把它当作西文字符，用西文字体排出（TeX Gyre Termes
  // 中没有该字形，输出为空白的 .notdef），并在其前加 0.25em 的中西文间距
  let box-char = [#h(0.25em)#box(text(font: f.latin, fallback: false, "□"))]
  _at(y, dx: 8em, body[保#h(1em)密#box-char，在#blank;年解密后适用本授权书。])
  y += _bs
  _at(y, dx: 8em, body[不保密#box-char。])
  y += _bs
  _at(y, dx: 2em, { set par(justify: true); body[（请在以上方框内打“#text(font: f.latin)[√]”）] })
  y += 2 * _bs
  _at(y, body[#h(2em)学位论文作者签名：#h(1fr)指导教师签名：#h(5em)])
  _at(y + _bs, body[#h(2em)日期：#h(2em)年#h(1.5em)月#h(1.5em)日#h(1fr)日期：#h(2em)年#h(1.5em)月#h(1.5em)日#h(1em)])
})

// 封面、答辩委员会（博士）、英文封面、声明
#let maketitle(committee: auto) = context {
  let cfg = _cfg.get()
  _zh-cover(cfg)
  if committee == true or (committee == auto and cfg.strings.has-committee) { _committee-page(cfg) }
  _en-cover(cfg)
  _decl-page(cfg)
}

// ---------------------------------------------------------------------------
// 前置部分、正文、后置部分
// ---------------------------------------------------------------------------

#let frontmatter(body) = {
  set page(numbering: "I")
  counter(page).update(1)
  _matter.update("front")
  set heading(numbering: none)
  body
}

#let mainmatter(body) = {
  set page(numbering: "1")
  counter(page).update(1)
  _matter.update("main")
  set heading(numbering: "1.1")
  body
}

#let backmatter(body) = {
  pagebreak(weak: true)
  _matter.update("back")
  set heading(numbering: none)
  body
}

// hustthesis 中 \appendix 位于 \backmatter 之后，章节不编号
#let appendix(body) = {
  pagebreak(weak: true)
  _matter.update("appendix")
  body
}

#let _keywords(f, label, sep, kws) = {
  v(_bs)
  par(first-line-indent: 0pt, [#_font(f, "hei", 12pt, bold: true, label)#kws.join(sep)])
}

// 中文摘要
#let abstract(keywords: (), body) = {
  heading(level: 1, numbering: none)[摘#h(1em)要]
  body
  if keywords.len() > 0 {
    context _keywords(_cfg.get().fonts, thesis-common-strings.keywords-zh, thesis-common-strings.keywords-sep-zh, keywords)
  }
}

// 英文摘要
#let abstract-en(keywords: (), body) = {
  heading(level: 1, numbering: none)[Abstract]
  {
    set text(lang: "en")
    body
    if keywords.len() > 0 {
      context _keywords(_cfg.get().fonts, [#thesis-common-strings.keywords-en#h(0.3333em)], thesis-common-strings.keywords-sep-en, keywords)
    }
  }
}

// 致谢
#let acknowledgements(body) = {
  heading(level: 1, numbering: none)[致#h(1em)谢]
  body
}

// 目录
#let tableofcontents() = {
  heading(level: 1, numbering: none, outlined: false, bookmarked: true)[目#h(1em)录]
  context {
    let cfg = _cfg.get()
    let f = cfg.fonts
    let entries = query(heading.where(outlined: true)).filter(e => e.level <= cfg.toc-depth)
    let pitch = 14pt * 1.2 * 1.5
    for (i, hd) in entries.enumerate() {
      let loc = hd.location()
      let matter = _matter.at(loc)
      let pg = numbering(loc.page-numbering(), ..counter(page).at(loc))
      let number = if hd.numbering != none { numbering(hd.numbering, ..counter(heading).at(loc)) }
      let entry = if hd.level == 1 {
        let fill = if matter == "main" { [#h(1fr);(#pg)] } else if matter == "front" { [#_ddotfill#pg] } else { [#_ddotfill;(#pg)] }
        [#_font(f, "hei", 14pt, bold: true)[#if number != none [#number#h(0.3em)#h(1em)]#hd.body]#_font(f, "song", 14pt, fill)]
      } else {
        _font(f, "song", 14pt)[#if number != none [#number#h(2em)]#hd.body#_ddotfill;(#pg)]
      }
      // titletoc 的条目带 \strut（行距 25.2bp 的 0.7 / 0.3），条目之间无额外间距
      block(
        above: 0pt,
        below: 0pt,
        inset: (top: if i == 0 { _topskip - _first-line-height } else { 0pt }),
        {
          set par(first-line-indent: 0pt, justify: false, leading: 0pt)
          set text(top-edge: 0.7 * pitch, bottom-edge: -0.3 * pitch)
          entry
        },
      )
    }
  }
}

// ---------------------------------------------------------------------------
// 主函数
// ---------------------------------------------------------------------------

// 内容中的纯文本（用于估计段落首行）
#let _plain(c) = {
  if type(c) == str { c } else if c.has("text") and type(c.text) == str { c.text } else if c.has("children") {
    c.children.map(_plain).join(default: "")
  } else if c.has("body") { _plain(c.body) } else if c.func() == [ ].func() { " " } else { "" }
}

#let _date-zh(d) = {
  let pad(n) = if n < 10 { "0" + str(n) } else { str(n) }
  // xeCJK 在数字与汉字间加 0.25em，年字前的间距略宽
  [#h(0.25em)#d.year()#h(0.2598em)年#h(0.25em)#pad(d.month())#h(0.25em)月#h(0.25em)#pad(d.day())#h(0.25em)日]
}

#let thesis(
  // "master"（硕士）或 "doctor"（博士）
  type: "master",
  // "fandol"（默认，与 hustthesis 的 fontset = fandol 一致）、"win" 或 "mac"；也可传入自定义字典
  fontset: "fandol",
  // 匿名评审：清空作者、学号、导师等信息
  anonymous: false,
  anonymous-list: ("author", "student-id", "supervisor", "author-en", "supervisor-en"),
  // 目录深度：2 = 节，3 = 小节
  toc-depth: 2,
  // 是否在开头生成封面与声明（等同 \maketitle）
  title-pages: true,
  info: (:),
  body,
) = {
  let s = thesis-strings.at(type)
  let f = if std.type(fontset) == str { fontsets.at(fontset) } else { fontset }
  let c = thesis-common-strings
  let info = (
    title: [],
    title-en: [],
    degree: "academic",
    degree-en: [],
    author: [],
    author-en: [],
    student-id: [],
    clc: [],
    major: [],
    major-en: [],
    supervisor: [],
    supervisor-en: [],
    date: datetime.today(),
    school-id: c.school-id,
    secret: [],
    committee: range(7).map(_ => ([], [], [])),
  ) + info
  if anonymous {
    for k in anonymous-list { info.insert(k, []) }
  }
  info.insert("date-zh", text(cjk-latin-spacing: none, _date-zh(info.date)))
  info.insert("date-en", [#c.months.at(info.date.month() - 1),#h(0.5em)#info.date.year()])

  _cfg.update((fonts: f, strings: s, info: info, toc-depth: toc-depth))

  set document(title: _plain(info.title), author: (_plain(info.author),).filter(a => a != ""))
  // 参考文献默认使用 hustthesis 的著录格式（biblatex-gb7714-2015 及其选项）
  set bibliography(style: "pages/hust-thesis.csl", title: [参考文献])

  // 页面：上 4.5cm，下、左、右 2.8cm；页眉页脚为红色
  let header-bottom = _margin-top - tp(19.8738)
  let footer-base = 29.7cm - _margin-bottom + tp(30)
  set page(
    paper: "a4",
    margin: (top: _margin-top, bottom: _margin-bottom, x: _margin-x),
    header: none,
    footer-descent: tp(30),
    footer: context _flat(align(center, _font(f, "song", 9pt, counter(page).display()))),
    background: {
      place(top + left, dx: _margin-x, dy: header-bottom - tp(6) - 5.76pt, block(width: _textwidth, _flat(align(center,
        _font(f, "kai", 16pt, bold: true, text(fill: _red, s.header.clusters().join(h(0.75em))))))))
      place(top + left, dx: _margin-x, dy: header-bottom - tp(2.5), line(length: _textwidth, stroke: tp(1) + _red))
      place(top + left, dx: _margin-x, dy: header-bottom - tp(0.5), line(length: _textwidth, stroke: tp(1) + _red))
      place(top + left, dx: _margin-x, dy: footer-base - 15.12pt, line(length: _textwidth, stroke: tp(0.5) + _red))
    },
  )

  // 正文：小四号宋体，1.5 倍行距，首行缩进 2 字符
  set text(
    font: _family(f, "song"),
    size: 12pt,
    lang: "zh",
    region: "cn",
    top-edge: _topskip,
    bottom-edge: "baseline",
  )
  // 字间距的伸长上限取 xeCJK 字间胶的 0.48816pt（0.0407em），且不回避末行孤字，
  // 这样断行与 xelatex 的结果一致
  set par(
    leading: _leading,
    spacing: _leading,
    justify: true,
    first-line-indent: (amount: 2em, all: true),
    justification-limits: (tracking: (min: 0em, max: 0.0407em)),
  )
  set text(costs: (hyphenation: 50%, runt: 0%))
  // 与 xeCJK 一样，忽略汉字（含中文标点）之间的空白：源码中在汉字处回车折行不会多出空格
  show regex("[\p{Han}\u{3000}-\u{303F}\u{FF00}-\u{FFEF}“”‘’]\s+[\p{Han}\u{3000}-\u{303F}\u{FF00}-\u{FFEF}“”‘’]"): m => {
    let cs = m.text.clusters()
    cs.first() + cs.last()
  }
  show strong: it => _bold(f, "song", it.body)
  show emph: it => {
    set text(font: _family(f, "kai"), style: "italic")
    it.body
  }
  show raw: set text(font: f.mono)
  show math.equation: set text(font: f.math)

  // 两端对齐的段落中，行末闭标点、行首开标点按 xeCJK 的方式压缩到墨迹边缘
  // （仅对已知字形边界的字体生效）
  let punct-bounds(c) = {
    let fam = text.font
    let fam = if std.type(fam) == array { fam.last() } else { fam }
    let fam = if std.type(fam) == dictionary { fam.name } else { fam }
    let bold = std.type(text.weight) == int and text.weight >= 600 or text.weight in ("semibold", "bold", "extrabold", "black")
    // text.font 中的字体名为小写
    let find(name) = _punct-bounds.pairs().find(((k, v)) => lower(k) == lower(name))
    let entry = find(fam + if bold { "-Bold" } else { "" })
    let entry = if entry == none { find(fam) } else { entry }
    let table = if entry == none { none } else { entry.at(1) }
    if table == none { none } else { table.at(c, default: none) }
  }
  show regex("[，。、；：！？）》」』】〉”’]"): it => context {
    let b = punct-bounds(it.text)
    if b == none or not par.justify { return it }
    let (x, em, right) = (here().position().x, 1em.to-absolute(), 21cm - _margin-x)
    if calc.abs(x + 0.5 * em - right) < 0.05pt or calc.abs(x + b.at(1) * em - right) < 0.05pt {
      box(width: b.at(1) * em, it)
    } else { it }
  }
  show regex("[（《「『【〈“‘]"): it => context {
    let b = punct-bounds(it.text)
    if b == none or not par.justify { return it }
    let (x, em) = (here().position().x, 1em.to-absolute())
    let starts = (_margin-x, _margin-x + 2 * 12pt)
    if starts.any(s => calc.abs(x + 0.5 * em - s) < 0.05pt or calc.abs(x - s) < 0.05pt) {
      box(width: (1 - b.at(0)) * em, [#h(-b.at(0) * em)#it])
    } else { it }
  }

  // 上标（引用、脚注标记）：8pt，抬高 4.35bp，后接 \scriptspace（0.5pt）
  set super(typographic: false, size: tp(8), baseline: -4.35pt)
  show footnote: it => [#it#h(tp(0.5))]
  // 顺序编码制引文：Typst 把“[”、编号、“,”、“]”分别排成上标。在“[”与“]”之间把它们
  // 收集起来，到“]”时整体输出，连续编号写作“9-10”“2-4”（与 gb7714-2015 相同）
  let cite-buffer = state("hust-cite-buffer", none)
  let compress(s) = {
    let ns = ()
    for part in s.split(",").filter(x => x.trim() != "") {
      let ends = part.split(regex("[–-]")).map(x => int(x.trim()))
      ns += range(ends.first(), ends.last() + 1)
    }
    let groups = ()
    for n in ns {
      if groups.len() > 0 and groups.last().last() + 1 == n { groups.last().push(n) } else { groups.push((n,)) }
    }
    groups.map(g => if g.len() > 1 { str(g.first()) + "-" + str(g.last()) } else { str(g.first()) }).join(",")
  }
  show super: it => {
    let t = _plain(it.body)
    if t == "[" { return cite-buffer.update("") }
    if t == "]" {
      return {
        context {
          let buf = cite-buffer.get()
          if buf == none or buf.trim() == "" { it } else {
            text(size: tp(8), baseline: -4.35pt)[[#compress(buf)]]
            h(tp(0.5))
          }
        }
        cite-buffer.update(none)
      }
    }
    cite-buffer.update(b => if b == none { b } else { b + t })
    context if cite-buffer.get() == none { it }
  }

  // ---- 标题 ----
  show heading: set text(top-edge: _topskip)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    counter(footnote).update(0)
    counter(math.equation).update(0)
    counter(figure.where(kind: image)).update(0)
    counter(figure.where(kind: table)).update(0)
    v(15.5pt)
    block(width: 100%, above: 0pt, below: 0pt, {
      set align(center)
      set par(first-line-indent: 0pt, justify: false, leading: 16pt * 1.2 * 1.5 - 15pt)
      set text(top-edge: "bounds", bottom-edge: "bounds")
      _font(f, "hei", 16pt, bold: true)[#if it.numbering != none [#counter(heading).display(it.numbering)#h(1em)]#it.body]
    })
    let gap = _chapter-after - (_topskip - _first-line-height)
    [#metadata((kind: "chapter", gap: gap))<hust-chapter-end>]
    v(gap, weak: true)
  }
  // 首行（或末行）文字的估计：按宽度从段落文字中截取
  let first-line(txt, avail) = {
    let cl = txt.clusters()
    if cl.len() == 0 { return "" }
    let (lo, hi) = (1, cl.len())
    while lo < hi {
      let mid = calc.div-euclid(lo + hi + 1, 2)
      if measure(cl.slice(0, mid).join()).width <= avail { lo = mid } else { hi = mid - 1 }
    }
    cl.slice(0, lo).join()
  }
  let last-line(txt, avail) = {
    let cl = txt.clusters()
    if cl.len() == 0 { return "" }
    let (lo, hi) = (1, cl.len())
    while lo < hi {
      let mid = calc.div-euclid(lo + hi + 1, 2)
      if measure(cl.slice(cl.len() - mid).join()).width <= avail { lo = mid } else { hi = mid - 1 }
    }
    cl.slice(cl.len() - lo).join()
  }

  // 紧邻 loc 之上的章标题、行间公式或浮动体。标记总是落在下一元素的顶端（间距之后），
  // 因此位置相同即为紧邻
  let previous(loc) = {
    let marks = query(selector(<hust-chapter-end>).or(<hust-eq-end>).or(<hust-float-end>).before(loc))
    if marks.len() == 0 { return none }
    let m = marks.last()
    let ml = m.location()
    // 标记落在页首说明中间换了页（TeX 在换页处丢弃间距），不算紧邻
    if ml.position().y < _margin-top + 0.5pt { return none }
    if ml.page() == loc.page() and calc.abs(loc.position().y - ml.position().y) < 0.5pt { m } else { none }
  }

  // 紧随其后、段前间距为 above 的行：按 TeX 的竖直排列规则，其基线应比 Typst 默认位置下移多少
  //   h：该行字形高度；pitch：该行行距；before：标题的段前距离（\addvspace）
  let baseline-shift(m, h, pitch, above, before: 0pt) = {
    let v = m.value
    let (target, spacing) = if v.kind == "chapter" {
      // ctex fixskip：\prevdepth = -1000pt，不加行间胶
      (_chapter-after + h, v.gap)
    } else if v.kind == "eq" {
      (calc.max(v.skip, before) + calc.max(pitch - v.depth, tp(1) + h), calc.max(v.gap, above))
    } else {
      (calc.max(tp(14), before) + calc.max(pitch - v.depth, tp(1) + h), calc.max(v.gap, above))
    }
    target - spacing - _topskip
  }

  let section(it, size, before, after) = context {
    let loc = here()
    let content = _font(f, "hei", size, bold: true)[#if it.numbering != none [#counter(heading).display(it.numbering)#h(1em)]#it.body]
    let above = before + size * 1.8 - _topskip
    let m = previous(loc)
    let shift = if m == none { 0pt } else { baseline-shift(m, _bounds-height(content), size * 1.8, above, before: before) }
    block(
      width: 100%,
      above: above,
      below: after + _bs - _topskip,
      sticky: true,
      inset: (top: shift),
      {
        set par(first-line-indent: 0pt, justify: false, leading: size * 1.8 - _topskip)
        content
      },
    )
  }
  // 节：四号黑体，段前 10bp、段后 7bp
  show heading.where(level: 2): it => section(it, 14pt, 10pt, 7pt)
  // 小节：小四号黑体，段前 7bp、段后 4bp
  show heading.where(level: 3): it => section(it, 12pt, 7pt, 4pt)
  show heading.where(level: 4): it => section(it, 12pt, 7pt, 4pt)

  // 段落：在段末放一个标记，供后面的公式、浮动体判断上一行的位置与深度；
  // 紧跟章标题、行间公式、浮动体的段落按 TeX 的规则定位首行
  let is-marked(b) = b.func() == [].func() and b.children.len() > 0 and b.children.last().func() == metadata
  show par: it => {
    if is-marked(it.body) { return it }
    let fields = it.fields()
    let body = fields.remove("body")
    let txt = _plain(body)
    let marked = body + [#metadata(txt)<hust-par-end>]
    context {
      let loc = here()
      let m = previous(loc)
      if m == none { return par(..fields, marked) }
      // 行间公式之后的文字是同一段的延续，不缩进
      let fields = if m.value.kind == "eq" { fields + (first-line-indent: 0pt) } else { fields }
      let p = par(..fields, marked)
      let indent = if m.value.kind == "eq" { 0pt } else { par.first-line-indent.amount.to-absolute() }
      let h1 = _bounds-height(first-line(txt, _textwidth - indent + 0.5em.to-absolute()))
      let shift = baseline-shift(m, h1, _bs, _leading)
      block(width: 100%, above: _leading, below: _leading, inset: (top: shift), p)
    }
  }

  // 上一段末行的深度与结束位置（用于公式、浮动体前的间距）
  let previous-line(loc) = {
    let pes = query(selector(<hust-par-end>).before(loc))
    if pes.len() == 0 { return none }
    let pe = pes.last()
    let pl = pe.location()
    if pl.page() != loc.page() or loc.position().y - pl.position().y > 40pt { return none }
    let end = pl.position().x - _margin-x
    (depth: _bounds-depth(last-line(pe.value, end + 0.01pt)), end: end)
  }

  // ---- 列表 ----
  let label-width = tp(30) - tp(6)
  set list(indent: 0pt, body-indent: tp(6), spacing: tp(10) + _leading,
    marker: box(width: label-width, align(right, text(font: f.latin)[•])))
  set enum(indent: 0pt, body-indent: tp(6), spacing: tp(10) + _leading,
    numbering: n => box(width: label-width, align(right, text(font: f.latin)[#n.])))
  show list: set block(above: tp(10) + _leading, below: tp(10) + _leading)
  show enum: set block(above: tp(10) + _leading, below: tp(10) + _leading)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)

  // ---- 脚注：小五号，标记右对齐于 1.8em 宽的盒子 ----
  set footnote.entry(
    separator: line(length: 40%, stroke: tp(0.4)),
    clearance: tp(10.8),
    gap: 14.13pt - 9pt * 1.8 * 0.7,
    indent: 0pt,
  )
  show footnote.entry: it => {
    let loc = it.note.location()
    let n = numbering(it.note.numbering, ..counter(footnote).at(loc))
    set text(size: 9pt, top-edge: 9pt * 1.8 * 0.7, bottom-edge: "baseline")
    set par(first-line-indent: 0pt, leading: 9pt * 1.8 - 9pt * 1.8 * 0.7, hanging-indent: 0pt)
    [#box(width: 1.8em, align(right, [#super(size: tp(6), baseline: -3.82pt, n)#h(tp(0.5))]))#it.note.body]
  }

  // ---- 图表：编号按章，题注“图 2.1: 标题” ----
  let chapter-number() = counter(heading).get().at(0, default: 0)
  set figure(numbering: n => [#chapter-number().#n], gap: tp(10))
  set figure.caption(separator: [:#h(0.3333em)])
  show figure.caption: it => {
    set par(first-line-indent: 0pt, justify: false)
    set text(top-edge: tp(15.17662), bottom-edge: -tp(6.50435))
    it
  }
  // 浮动体（[h] 位置）：上下各 \intextsep = 14pt，距离从上一行的深度处算起
  show figure: it => context {
    let prev = previous-line(here())
    let depth = if prev == none { _float-prev-depth } else { prev.depth }
    let below = tp(14) + _bs - depth - _topskip
    set align(center)
    set block(spacing: 0pt)
    set par(spacing: 0pt)
    block(
      width: 100%,
      breakable: false,
      above: depth + tp(14),
      below: below,
      if it.caption != none and it.kind == table {
        it.caption
        v(it.gap)
        it.body
      } else {
        it.body
        if it.caption != none {
          v(it.gap)
          it.caption
        }
      },
    )
    [#metadata((kind: "float", depth: depth, gap: below))<hust-float-end>]
  }
  show figure.where(kind: table): set figure.caption(position: top)
  set table(stroke: none, inset: (x: tp(6), y: 0pt))
  set table.hline(stroke: tp(0.4))
  show table: set text(top-edge: tp(15.17662), bottom-edge: -tp(6.50435))
  show table: set par(first-line-indent: 0pt, justify: false)
  // LaTeX 的 \hline 本身占 0.4pt 高度，而 Typst 的 table.hline 不占空间：
  // 把通栏的横线换成一行 0.4pt 高的黑色单元格（不通栏的横线对应 \cline，不占高度，保持不变）
  show table: it => {
    let full(c) = c.func() == table.hline and c.at("start", default: 0) == 0 and c.at("end", default: none) == none and c.at("y", default: auto) == auto
    if not it.children.any(full) { return it }
    let ncols = if std.type(it.columns) == int { it.columns } else { it.columns.len() }
    let fields = it.fields()
    let _ = fields.remove("children")
    let children = it.children.map(c => if full(c) {
      let stroke = c.at("stroke", default: auto)
      let thickness = if std.type(stroke) == length { stroke } else if std.type(stroke) == std.stroke and stroke.thickness != auto { stroke.thickness } else { tp(0.4) }
      table.cell(colspan: ncols, inset: 0pt, stroke: none, fill: black, block(height: thickness))
    } else { c })
    table(..fields, ..children)
  }

  // ---- 公式：编号 (章.序号)，与公式基线对齐；上下间距按 TeX 的 \abovedisplayskip 计算 ----
  set math.equation(numbering: n => [(#chapter-number().#n)])
  // 上一行较短（行末在公式左端之前）时，与 TeX 一样改用 \abovedisplayshortskip、\belowdisplayshortskip
  show math.equation.where(block: true): it => {
    // 行内形式的公式用字形包围盒作为高度（否则 Typst 按文字上下边缘计算，不含上下限）
    let inline = box({
      set text(top-edge: "bounds", bottom-edge: "bounds")
      math.equation(block: false, math.display(it.body))
    })
    context {
      // 基线以上、以下的高度（借一个零宽的字符确定基线）
      let probe = box(width: 0pt, hide[x])
      let asc = measure(text(top-edge: "baseline", bottom-edge: -1000pt)[#inline#probe]).height - 1000pt
      let desc = measure(text(top-edge: 1000pt, bottom-edge: "baseline")[#inline#probe]).height - 1000pt
      let number = if it.numbering != none {
        text(font: _family(f, "song"), numbering(it.numbering, ..counter(math.equation).get()))
      }
      let nw = if number != none { measure(number).width } else { 0pt }
      let prev = previous-line(here())
      let depth = if prev == none { _float-prev-depth } else { prev.depth }
      let short = prev != none and prev.end + 2em.to-absolute() < (_textwidth - measure(inline).width) / 2
      let above-skip = if short { 0pt } else { tp(12) }
      let below-skip = if short { tp(6.5) } else { tp(12) }
      let below = below-skip - _topskip + calc.max(_bs - desc, tp(1) + _first-line-height)
      // 上一段的段后距离会与公式的段前距离取大者，需要更小的距离时用负的内边距上移
      let above = above-skip + calc.max(_bs - asc, depth + tp(1))
      block(
        width: 100%,
        breakable: false,
        above: above,
        inset: (top: if prev == none { 0pt } else { above - calc.max(above, _leading) }),
        below: below,
        _flat[#box(width: nw)#h(1fr)#inline#h(1fr)#number],
      )
      [#metadata((kind: "eq", depth: desc, skip: below-skip, gap: below))<hust-eq-end>]
    }
  }

  // ---- 引用：图表、公式只显示编号 ----
  set ref(supplement: none)

  // ---- 参考文献 ----
  show bibliography: set par(
    justify: true,
    first-line-indent: 0pt,
    leading: _leading,
    spacing: _leading + tp(5),
    justification-limits: (tracking: (min: 0em, max: 0em)),
  )
  show bibliography: set text(lang: "en", hyphenate: true)
  show bibliography: it => {
    // 编号右对齐，与正文间隔 \labelsep = 1em（Typst 默认 0.65em）
    // 紧接章标题的第一条：首行顶端紧接字形包围盒（同章标题后的段落）。
    // 两个单元格（编号、正文）下移相同的距离，正文首行高度经由 state 传给编号单元格
    let first-entry = state("hust-bib-first-entry", 0pt)
    let first-shift(h-text) = calc.max(_bounds-height("[1]"), h-text) - _first-line-height
    show grid.cell.where(x: 1, y: 0): c => {
      if it.title == none { return c }
      context {
        let h = _bounds-height(first-line(_plain(c.body), _textwidth - measure("[10]").width - tp(12)))
        first-entry.update(h)
        block(inset: (top: first-shift(h)), c)
      }
    }
    // 编号右对齐，与正文间隔 \labelsep = 1em（Typst 默认 0.65em）
    show grid.cell.where(x: 0): c => {
      if it.title == none or c.y != 0 { return align(right, [#c#h(tp(12) - 0.65em)]) }
      context align(right, block(inset: (top: first-shift(first-entry.final())), [#c#h(tp(12) - 0.65em)]))
    }
    // TeX 允许在数字范围（如页码 1468-1486）的连字符后断行
    show regex("\d-\d"): m => [#m.text.slice(0, 2)#sym.zws#m.text.slice(2)]
    // 中文文献的版次写作“（第二版）”
    show regex("\p{Han}\(\d+(st|nd|rd|th) ed\.\)"): m => {
      let r = m.text.match(regex("^(.)\((\d+)"))
      let digits = ("零", "一", "二", "三", "四", "五", "六", "七", "八", "九", "十")
      let n = int(r.captures.at(1))
      [#r.captures.at(0)（第#(if n <= 10 { digits.at(n) } else { str(n) })版）]
    }
    it
  }

  if title-pages { maketitle() }
  body
}

// LaTeX 标志
// \LaTeX：小号的 A 与 T 顶端对齐
#let LaTeX = context {
  let small = text(size: tp(8), "A")
  let raise = measure(text(top-edge: "bounds", bottom-edge: "baseline", "T")).height - measure(text(top-edge: "bounds", bottom-edge: "baseline", small)).height
  box[L#h(-0.36em)#box(move(dy: -raise, small))#h(-0.15em)T#h(-0.1667em)#box(move(dy: 0.2155em)[E])#h(-0.125em)X]
}
#let TeX = box[T#h(-0.1667em)#box(move(dy: 0.2155em)[E])#h(-0.125em)X]
