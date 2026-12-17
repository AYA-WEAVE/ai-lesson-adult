#let g = rgb("#6CB67F")
#let gd = rgb("#2F7A48")
#let gl = rgb("#EAF5ED")
#set text(font: ("Mamelon 4 Hi", "Hiragino Sans"), lang: "ja", size: 21pt, fill: rgb("#222"))
#set par(leading: 0.9em)
#show strong: set text(font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")
#set page(
  width: 1280pt, height: 720pt, margin: (x: 80pt, top: 70pt, bottom: 80pt),
  footer: context [
    #set text(size: 14pt, fill: rgb("#777"))
    #line(length: 100%, stroke: 0.5pt + rgb("#ccc"))
    #v(-4pt)
    ©2026 AYA WEAVE All Rights Reserved #h(1fr) #counter(page).display()
  ],
)

// 節の見出し: 「章.節 / タイトル」(章扉と同じ手法のスラッシュ)。章に属さないページは番号なし
#let FB = ("Mamelon 5 Hi", "Hiragino Sans")
#let sec-head(title) = context {
  let c = counter("ch").get().first()
  let s = counter("sec").get().first()
  if c > 0 {
    // 数字・スラッシュ・タイトルを同じ行に置き、文字のベースライン(下端)をそろえる
    text(size: 64pt, font: FB, weight: "regular", fill: g)[#c.#s]
    h(14pt)
    box(width: 26pt, height: 64pt, place(top + left, line(start: (4pt, 65pt), end: (22pt, 1pt), stroke: 4pt + g)))
    h(14pt)
    text(size: 48pt, font: FB, weight: "regular")[#title]
  } else {
    text(size: 64pt, font: FB, weight: "regular")[#title]
  }
}

// 通常スライド: 見出し + 本文(中央)
#let slide(title, body) = {
  pagebreak(weak: true)
  counter("sec").step()
  sec-head(title)
  v(1fr)
  align(center + horizon, body)
  v(1fr)
}
#let big(body) = text(size: 48pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular", body)
#let big-img(body) = text(size: 36pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular", body)  // 画像ページ用(元のサイズ)
#let sub-img(body) = text(size: 24pt, fill: rgb("#555"), body)
#let sub(body) = text(size: 24pt, fill: rgb("#555"), body)
#let tag(body, c: gd) = box(fill: gl, radius: 14pt, inset: (x: 12pt, y: 4pt), text(size: 21pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular", fill: c, body))

// ===== v2: 講座パート用の「中身を詰めた」スライド部品 =====
// 見出し(節番号つき)の下に、上詰めで本文を置く。主文 36pt / 本文 24〜26pt / 表・カード 22〜24pt
#let dense(title, body) = {
  pagebreak(weak: true)
  counter("sec").step()
  sec-head(title)
  v(16pt)
  pad(left: 5pt, { set par(leading: 0.55em); body })
}
#let lead(b) = text(size: 36pt, font: FB, weight: "regular", b)
#let txt(b) = text(size: 26pt, fill: rgb("#444"), b)
#let gh(b) = text(size: 26pt, font: FB, fill: gd, weight: "regular", b)   // 小見出し(濃い緑)
// 列を区切る緑の縦線つきの段組み(列の内側に余白を取り、文字に線が触れない)
#let cols(widths, ..cells) = pad(x: -18pt, grid(columns: widths, inset: (x: 18pt), align: top + left,
  ..range(1, widths.len()).map(k => grid.vline(x: k, stroke: 1pt + g)), ..cells))
// ぶら下げインデントの箇条書き
#let bl(size: 26pt, gap: 14pt, ..items) = stack(dir: ttb, spacing: gap,
  ..items.pos().map(i => grid(columns: (26pt, 1fr), align: top + left, text(size: size * 0.6, fill: g)[●], text(size: size, fill: rgb("#333"), i))))
// 番号つきの手順
#let nl(size: 26pt, gap: 16pt, ..items) = stack(dir: ttb, spacing: gap,
  ..items.pos().enumerate().map(((k, i)) => grid(columns: (50pt, 1fr), align: top + left, text(size: size, fill: g, font: FB, weight: "regular")[#(k + 1)], text(size: size, fill: rgb("#333"), i))))
// 横罫線だけの表(枠で囲わない)。見出し行は緑
#let tbl(cols, size: 24pt, ..cells) = {
  set text(size: size)
  table(columns: cols, inset: (x: 10pt, y: 12pt), align: left + horizon,
    stroke: (x: none, y: 0.8pt + rgb("#d9d9d9")), ..cells)
}
#let th(b) = text(fill: gd, font: FB, weight: "regular", b)

// 章扉
#let chapter(n, title) = {
  pagebreak(weak: true)
  [#metadata((n: n, title: title)) <chap>]
  counter("ch").update(n)
  counter("sec").update(0)
  // 数字・スラッシュ・タイトルの文字を下揃え(ベースライン)にする。2行タイトルは最終行にそろう
  align(horizon, grid(columns: (auto, auto, 1fr), column-gutter: 24pt, align: bottom,
    text(size: 144pt, bottom-edge: "baseline", font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular", fill: g)[#n],
    box(width: 44pt, height: 130pt, place(top + left, line(start: (6pt, 132.5pt), end: (38pt, 2.5pt), stroke: 8pt + g))),
    text(size: 64pt, bottom-edge: "baseline", font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[#title.split("\n").join(linebreak())]))
}

// ハンズオン手順
#let step(n, title, desc, detail: none) = slide([STEP #n], [
  #big(title)
  #v(20pt)
  #sub(desc)
  #if detail != none [
    #v(30pt)
    #block(fill: gl, radius: 14pt, inset: 24pt, width: 85%)[
      #set text(size: 21pt)
      #align(left, detail)]
  ]
])

// ===== 表紙 =====
#page(footer: none, margin: (x: 80pt, y: 16pt))[#set par(leading: 0.3em)
  #align(horizon)[
    #text(size: 21pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), fill: gd)[ウエルアップ様 AIハンズオンセミナー 2026 ／ 第2回]
    #v(10pt)
    #text(size: 54pt, font: ("Mamelon 5 Hi", "Hiragino Sans"))[自分が欲しいものを、欲しい時に作るには？]
    #v(10pt)
    #line(length: 100%, stroke: 4pt + g)
    #v(22pt)
    #text(size: 36pt)[*2026.12.18 (金)* #h(10pt) #text(fill: gd)[14:00 – 16:00]]
    #v(18pt)
    #text(size: 24pt, fill: rgb("#555"))[講師:フリーランスエンジニア 増井崇]
  ]
]

#slide([今日のゴール])[
  #sub-img[今日持ち帰ること]\
  #big-img[欲しいアプリ・機能は、AIに頼んで#text(fill: gd)[作れる]]
  #v(10pt)
  #sub-img[練習のお題：手元のデータを「見える形」にして、他の人に説明する]
  #v(20pt)
  #image("image/flow.svg", width: 62%)
  #v(-14pt)
  // 図の3つの箱の中心(260:380:260)に、短い説明をそろえる
  #block(width: 62%, grid(columns: (260fr, 380fr, 260fr), align: center,
    text(size: 22pt, fill: rgb("#555"))[表のデータ], [],
    text(size: 22pt, fill: rgb("#555"))[数字をまとめた画面]))
]

#slide([最初の準備])[
  #let pic(img) = box(stroke: 1pt + rgb("#ccc"), image(img, width: 100%))
  #pad(left: 4pt)[#align(left)[
    #grid(columns: (1.25fr, 0.75fr), column-gutter: 40pt, row-gutter: 20pt, align: top + left,
      bl(size: 30pt, [Googleドライブの画面を\ 開いておくこと]),
      bl(size: 30pt, [お使いのAIの画面を\ 開いておくこと]),
      pic("image/prep_drive.png"), pic("image/prep_ai.png"))
  ]]
]

// ===== 目次(章扉の題をそのまま集める) =====
#slide([目次])[
  #pad(left: 4pt, align(left, context grid(
    columns: (auto, 1fr), column-gutter: 32pt, row-gutter: 32pt, align: bottom,
    ..query(<chap>).map(m => (
      text(size: 48pt, font: FB, fill: g, bottom-edge: "baseline")[#m.value.n],
      text(size: 36pt, font: FB, bottom-edge: "baseline")[#m.value.title.replace("\n", "")],
    )).flatten())))
]

// ===== 第1章 =====
#chapter(1, "前回の振り返り")
#slide([前回の復習1])[
  #big[物事を#text(fill: gd)[仕組み]と捉える]
  #v(10pt)
  #sub[どこでAIを使うかを考える = 「AI利用の最初の一歩」\ AIは#text(fill: gd, font: ("Mamelon 5 Hi", "Hiragino Sans"))[部下]のように考えると納得できるかも]
]
#slide([前回の復習2])[
  #grid(columns: (1.05fr, 0.95fr), column-gutter: 10pt, align: horizon,
    [#image("image/human.svg", width: 100%) #sub-img[人]],
    [#image("image/machine.svg", width: 100%) #sub-img[機械]])
]
// ===== 第2章 =====
#chapter(2, "今日作れるようになるもの")
#slide([今日の講座のあとで])[
  #big[この講座のあとで、 \ こういうものが#text(fill: gd)[作れる]ようになります]
  #v(20pt)
  #sub[勉強用の問題集　・　会議の議事録の置き場　・　営業所の売上まとめ \ どれも、AIに一言頼んで作った実物]
]

// 完成画面の見本。左の写真は、右の一言を頼んで出てきたもの(中身は直していない)。
// 実物は 見本/ の HTML。議事録の写真は、出てきた画面に3件を書き足し、1件の本文に1行足した状態(note で断る)
#let sample(title, img, point, ask, note: none) = dense(title, {
  v(4pt)
  grid(columns: (750pt, 1fr), column-gutter: 30pt, align: top + left,
    box(stroke: 1pt + rgb("#ccc"), image(img, width: 100%)),
    {
      text(size: 28pt, font: FB, fill: gd, point)
      v(18pt)
      text(size: 21pt, font: FB)[頼んだ一言]
      v(6pt)
      text(size: 21pt, fill: rgb("#333"), ask)
      v(14pt)
      text(size: 16pt, fill: rgb("#666"))[作ったAI：Claude Haiku 5.5 \ この一言を頼んだだけ。直していない]
      if note != none {
        v(6pt)
        text(size: 16pt, fill: rgb("#666"), note)
      }
    })
})
#sample([勉強用の問題集], "image/sample_quiz.png",
  [みんなで1問、\ 答えてみる],
  [情報の扱いを勉強する \ 4択の練習問題を5問作って。 \ 選ぶとすぐ正解と理由が出て、 \ 最後に点数が出るようにして。 \ インターネットのページのように \ 開ける、1つのファイルでお願い])
#sample([会議の議事録を溜めておく場所], "image/sample_minutes.png",
  [日付と会議名で探せる \ その場で書き足せる],
  [会議の議事録を \ 溜めておく画面を作って。 \ 日付と会議名で探せて、 \ 新しい議事録をその場で \ 書き足せるようにして。 \ インターネットのページのように \ 開ける、1つのファイルでお願い],
  note: [画面の中身は、あとから \ 書き足した例（開いた直後は1件）])
#sample([営業所の売上まとめ], "image/sample_sales.png",
  [数字はすべて\ 作りもの],
  [架空の営業所3つの \ 1か月分の売上を作って、 \ 営業所ごとの合計と、 \ 一番売れた営業所が \ ひと目で分かる画面にして。 \ インターネットのページのように \ 開ける、1つのファイルでお願い])

#slide([自分の仕事なら？])[
  #big[自分の仕事にも、 \ こんな画面があったら？]
  #v(22pt)
  #sub[溜めておきたい記録　・　毎月まとめたい数字　・　覚えるための練習問題]
  #v(26pt)
  #text(size: 32pt, font: FB, fill: gd)[頼めば、作れる。今日のゴールは、それを知ること]
  #v(20pt)
  #sub[思いついたら、ワークシートのPART 1に書く]
]

#dense([これがHTMLです])[
  #lead[さっきの3つは、全部 #text(fill: gd)[HTML]]
  #v(4pt)
  #txt[HTML ＝ 開くと、色や表やボタンのある画面になるファイル]
  #v(12pt)
  #grid(columns: (1.15fr, 80pt, 0.85fr), align: horizon + center,
    block(width: 100%, height: 212pt, clip: true, inset: 12pt, stroke: 1pt + rgb("#ddd"), {
      set align(top + left)
      set par(leading: 0.5em)
      show raw: set text(font: ("Menlo", "Hiragino Sans"), size: 13pt, fill: rgb("#999"))
      raw(block: true, read("image/sample_code.txt"))
    }),
    text(size: 48pt, fill: g)[→],
    box(stroke: 1pt + rgb("#ccc"), image("image/sample_html.png", width: 100%)))
  #v(14pt)
  #grid(columns: (1fr, auto), align: horizon,
    txt[記号は読まなくてよい。書くのはAI、開くのはブラウザ],
    text(size: 32pt, font: FB, fill: gd)[覚える言葉は、まずこれ1つ])
]

// ===== 第3章(新): なぜ、見やすいものを作らないといけないのか =====
// 長い文章は構造化する → 見せ方はたくさんあり、中身に合わせて選ぶ → それは文字で書ける → AIも作れる
// → その中でHTMLは「入力を受け取って反映できる」ので、アプリのように自由に作れる → 頼み方の型
#chapter(3, "なぜ、見やすいものを作らないといけないのか")
// 第3章の論法: AIの出力は長い(=情報が多い) → 見やすくするには構造化 → 構造化の方法は色々 → でもAIが作れなければ手間が増える
// → AIが作れるものは何か → AIはプログラミングが得意(三段論法) → さっきのファイルも文字で表せる → 同じ論法でAIが触れる
// (HTMLの強み=入力を受け取って反映できる、は後回し。この章には入れない)
#slide([AIの出力は、長い])[
  #big[AIの出力は、#text(fill: gd)[長くて]読みにくい]
  #v(22pt)
  #sub[長い ＝ 情報がたくさんある]
]
#dense([見やすくするには])[
  #lead[情報を見やすくするには、#text(fill: gd)[構造化]する]
  #v(14pt)
  #cols((1fr, 1fr),
    [
      #gh[文章のまま]
      #v(10pt)
      #text(size: 24pt, fill: rgb("#333"))[北町営業所は#box[5,936万円]、南川営業所は#box[5,019万円]、東浜営業所は#box[4,032万円]で、一番売れたのは北町、次が南川、東浜は#box[3番目]だった。]
    ],
    [
      #gh[並べ直して見せる]
      #v(10pt)
      #tbl((1fr, auto), size: 24pt,
        th[営業所], th[売上],
        [北町（1位）], [5,936万円],
        [南川], [5,019万円],
        [東浜], [4,032万円])
    ])
  #v(18pt)
  #txt[見る人が探さなくても分かるように、中身を整理して並べる]
]
#dense([見せ方の選び方])[
  #text(size: 36pt, font: FB, fill: rgb("#222"))[見せたいものに合わせた方法を選ぶことが大切]
  #v(26pt)
  #align(center)[
    // 表ではなく、「伝えたいこと → 方法」の1行ずつ。伝えたいことから方法を選ぶ
    #grid(columns: (auto, 80pt, auto), row-gutter: 22pt, align: horizon + left,
      ..(
        ("たくさんの数字", "表形式で"),
        ("短いまとめ", "文章で"),
        ("長いまとめ", "スライドで"),
        ("複雑な機能", "アプリっぽく"),
      ).map(((k, v)) => (
        text(size: 28pt)[#k],
        align(center, text(size: 28pt, fill: g)[→]),
        text(size: 28pt, font: FB, fill: gd)[#v],
      )).flatten())
  ]
]
// 各サービスのアイコン(傾きは make_icons.py で付与済み。見出しと副題の下に置く)
#place(top + left, dx: 70.0pt, dy: 210.0pt, image("image/icon_excel.png", width: 120.0pt))
#place(top + left, dx: 50.0pt, dy: 330.0pt, image("image/icon_markdown.png", width: 120.0pt))
#place(top + left, dx: 30.0pt, dy: 455.0pt, image("image/icon_pptx.png", width: 120.0pt))
#place(top + left, dx: 960.0pt, dy: 225.0pt, image("image/icon_pdf.png", width: 105.0pt))
#place(top + left, dx: 1020.0pt, dy: 400.0pt, image("image/icon_html.png", width: 120.0pt))
#slide([でも、AIが作れなければ？])[
  #big[でも、それを#text(fill: gd)[AI]が作れなかったら、 \ 手間が増えるだけ……]
  #v(22pt)
  #sub[そう思っていますよね？ \ ならば、AIが作れるものは何かを考える]
]
#slide([AIが出せるもの])[
  #big[AIが出せるのは、画像・動画……でも一番は#text(fill: gd)[文字]]
  #v(10pt)
  #sub[Excelの表も、Markdownも、HTMLも、中身は文字 \ 「文字で表せるものなら何でも」作れる]
]
// この章だけで使う部品(共通定義は触らず、この章の中だけで使う)
// 矢印でつなぐフローチャート(枠なし)。文字は中央そろえ、間に緑の下向き矢印を置く
#let darrow = box(width: 28pt, height: 36pt, {
  place(top + left, dx: 12.5pt, line(start: (0pt, 0pt), end: (0pt, 24pt), stroke: 3pt + g))
  place(top + left, polygon(fill: g, (0pt, 22pt), (28pt, 22pt), (14pt, 36pt)))
})
#let flow(..nodes) = {
  let items = ()
  for (k, n) in nodes.pos().enumerate() {
    if k > 0 { items.push(darrow) }
    items.push(text(size: 26pt, fill: rgb("#333"), n))
  }
  grid(columns: (1fr,), row-gutter: 11pt, align: center, ..items)
}

#dense([プログラミングが得意と言われるが……])[
  #align(center)[
    #lead[プログラムも作れる]
    #v(24pt)
    #gh[作れる理由]
    #v(16pt)
    #flow(
      [プログラミングで作る成果物は\ 文字でできている],
      [文字の連なりを出力するのは\ AIの得意分野],
      [実体も計測もいらない\ 文字を書くだけで仕事が成る])
  ]
]


#dense([さっきのファイルも])[
  #align(center)[
    #lead[さっきのファイルも、#text(fill: gd)[文字]でできている]
    #v(10pt)
    #txt[Excel ・ Markdown ・ PDF ・ PowerPoint ・ HTML]
    #v(18pt)
    #gh[同じ理由で、AIが作れる]
    #v(14pt)
    #flow(
      [ファイルの中身は\ 決まった書き方の文字の連なりで表せる],
      [文字の連なりを出力するのは\ AIの得意分野],
      [だから、AIがそれらのファイルを作れる・触れる])
  ]
]

// アプリは「どこで動かすか」が難しい → 型がない → 答えの一つがHTML(持ち帰ってほしいこと)
#dense([アプリは、どこで動かす？])[
  #lead[ExcelやPowerPointは、AIが難なく作れる。#text(fill: gd)[アプリ]も同じ]
  #v(16pt)
  #align(center)[
    #grid(columns: (auto, 80pt, auto), row-gutter: 22pt, align: horizon + left,
      ..(
        ("表を作りたい", "Excel"),
        ("スライドを作りたい", "PowerPoint"),
        ("アプリを作りたい", "？"),
      ).map(((k, v)) => (
        text(size: 28pt)[#k],
        align(center, text(size: 28pt, fill: g)[→]),
        text(size: 28pt, font: FB, fill: gd)[#v],
      )).flatten())
  ]
  #v(20pt)
  #txt[でも、アプリには比較的むずかしいところがある]
  #v(6pt)
  #text(size: 30pt, font: FB, fill: gd)[どこで動かすの？ という問題]
  #v(6pt)
  #txt[表ならExcel、スライドならPowerPoint、のような決まった型がない]
]
#dense([持ち帰ってほしい答え])[
  #lead[その答えの一つとして、#text(fill: gd)[HTML]を持って帰ってほしい]
  #v(8pt)
  #txt[ブラウザで開くだけで動く ・ 1つのファイルで済む]
  #v(28pt)
  #gh[AI時代のアプリ制作]
  #v(14pt)
  #bl(size: 28pt, gap: 18pt,
    [「使い捨てでもいいから作ってみよう」 \ というレベルになった],
    [長く使い続けるアプリ制作は、やはり難しいまま \ でも、使い捨てで作れるのは、これまでなかったこと])
]

// 頼み方の型(見本3つの一言を、3つに分けて見せる)。第3章の最後に置く
// 「アプリが使えるまで」の4段の図(矢印でつなぐ。図+2行までの説明)。頼み方の型のページは無くした
#let fig-w = 66pt
#let fig-h = 44pt
#let step-arrow = box(width: 16pt, height: 14pt, {
  place(top + left, dx: 6.5pt, line(start: (0pt, 0pt), end: (0pt, 7pt), stroke: 3pt + g))
  place(top + left, polygon(fill: g, (0pt, 6pt), (16pt, 6pt), (8pt, 14pt)))
})
// 画面(ブラウザ)を簡単に描いた図。中身は呼び出し側で渡す
#let win(inner) = box(width: fig-w, height: fig-h, stroke: 1.3pt + g, radius: 4pt, clip: true, {
  place(top + left, rect(width: 100%, height: 11pt, fill: rgb("#e3f1e8"), stroke: none))
  for k in range(3) { place(top + left, dx: 5pt + k * 6pt, dy: 4pt, circle(radius: 1.6pt, fill: g)) }
  place(top + left, dx: 0pt, dy: 11pt, inner)
})
#let fig-chat = box(width: fig-w, height: fig-h, {
  place(top + left, rect(width: 100%, height: 34pt, radius: 7pt, stroke: 1.3pt + g, fill: white))
  for k in range(3) { place(top + left, dx: 8pt, dy: 8pt + k * 8pt, line(length: if k == 2 { 26pt } else { 48pt }, stroke: 2pt + rgb("#bbb"))) }
  place(top + left, dx: 14pt, dy: 32pt, polygon(fill: white, stroke: 1.3pt + g, (0pt, 0pt), (10pt, 0pt), (3pt, 9pt)))
})
#let fig-file = box(width: fig-w, height: fig-h, align(center + horizon, image("image/icon_html.png", height: 42pt)))
#let fig-browser = win({
  place(top + left, dx: 6pt, dy: 4pt, rect(width: 52pt, height: 7pt, radius: 3pt, fill: rgb("#eee"), stroke: none))
})
#let fig-app = win({
  place(top + left, dx: 5pt, dy: 4pt, rect(width: 25pt, height: 14pt, radius: 3pt, fill: g, stroke: none))
  place(top + left, dx: 34pt, dy: 4pt, rect(width: 25pt, height: 14pt, radius: 3pt, fill: rgb("#cfe8d7"), stroke: none))
  place(top + left, dx: 5pt, dy: 22pt, line(length: 54pt, stroke: 2pt + rgb("#bbb")))
})
#let step(fig, cap1, cap2) = grid(columns: (fig-w * 1.5, 520pt), column-gutter: 20pt, align: horizon + left,
  scale(150%, reflow: true, fig),
  [#text(size: 28pt, font: FB, fill: rgb("#222"))[#cap1] \ #text(size: 21pt, fill: rgb("#555"))[#cap2]])
#let step-gap = grid(columns: (fig-w * 1.5, 520pt), column-gutter: 20pt, align(center, scale(150%, reflow: true, step-arrow)), [])

#dense([アプリが使えるまで])[
  #v(14pt)
  #align(center)[
    #stack(dir: ttb, spacing: 14pt,
      step(fig-chat, [AIに頼む], [「こんな機能のアプリをHTMLで作って」]),
      step-gap,
      step(fig-file, [HTMLファイルをクリック], [AIが作ったファイルを選ぶ]),
      step-gap,
      step(fig-browser, [#text(fill: gd)[ブラウザ（Chromeなど）]で開く], [開き方は配った紙「ことばと困ったとき」]),
      step-gap,
      step(fig-app, [アプリが使える], [違ったら、見えたとおりに伝えて直してもらう]))
  ]
]

// ===== 第3章 =====
#chapter(4, "AIを使う上で大切なこと")
#slide([AI活用 3箇条])[
  #set text(size: 36pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")
  #pad(left: 4pt)[#align(left)[
    #set par(leading: 0.6em)
    #grid(columns: (auto, 1fr), row-gutter: 24pt, column-gutter: 20pt, align: top + left,
      text(fill: g, size: 48pt, top-edge: "bounds")[1], text(top-edge: "bounds")[個人情報をマスキングする \ #text(size: 24pt, fill: rgb("#555"))[個人を特定できない形に加工してから渡す]],
      text(fill: g, size: 48pt, top-edge: "bounds")[2], text(top-edge: "bounds")[持ち出してよいデータか確認する \ #text(size: 24pt, fill: rgb("#555"))[• AIに入力してよいか \ • 印刷してよいか \ • 撮影してよいか \ • 生データ（元のままのデータ）をそのまま使ってよいか]],
      text(fill: g, size: 48pt, top-edge: "bounds")[3], text(top-edge: "bounds")[「入力を学習に使う」をOFFにする \ #text(size: 24pt, fill: rgb("#555"))[使う前にAIの設定画面で確認 \ OFFでも、AIの会社には送られる]])]]
]


#dense([AIに学習されるとは？])[
  #lead[入力した内容が、学習データに入れられる]
  #v(80pt)
  // 三段論法(前提 → 前提 → 結論)を、四角と矢印で順に追えるようにする。結論の四角だけ色を敷く
  #let card(body, last: false) = block(width: 100%, height: 170pt, radius: 14pt, inset: 14pt,
    fill: if last { gl } else { white }, stroke: 2.5pt + g,
    align(center + horizon, text(size: 28pt, font: FB, weight: "regular", body)))
  #let arrow = box(width: 40pt, height: 28pt, {
    place(top + left, dy: 14pt, line(length: 26pt, stroke: 4pt + g))
    place(top + left, polygon(fill: g, (22pt, 0pt), (40pt, 14pt), (22pt, 28pt)))
  })
  #grid(columns: (1fr, auto, 1fr, auto, 1fr), column-gutter: 14pt, align: horizon,
    card[AIは、学習済みの\ データから\ 出力を組む], arrow,
    card[学習データに\ #text(fill: gd)[機密情報]が入る], arrow,
    card(last: true)[AIは#text(fill: gd)[機密情報]を\ 出力として組む])
  #v(70pt)
  #align(center, text(size: 36pt, font: FB, weight: "regular")[これを#text(fill: gd)[学習データの漏洩]と呼ぶ])
]
#pagebreak(weak: true)
#counter("sec").step()
#sec-head([設定方法])
#v(36pt)
#let H = ("Mamelon 5 Hi", "Hiragino Sans")
#let nm(name) = text(size: 36pt, font: H, fill: gd)[#name]
#let pic(img, w) = box(stroke: 1pt + rgb("#ccc"), image(img, width: w))
#let cap(what, url) = [#text(size: 19pt)[#what] \ #text(size: 16pt, fill: rgb("#666"))[#url]]
#pad(left: 5pt)[
  #set par(leading: 0.4em, spacing: 6pt)
  #text(size: 24pt, fill: rgb("#555"))[会話履歴を学習に使わせないためには、各サービスで次の設定をOFFにする]
]
// 3サービスの紹介ブロックは、共通の行の下から線までの残りの高さの中央に置く
#block(width: 100%, height: 1fr, inset: (left: 5pt))[
  #set par(leading: 0.4em, spacing: 6pt)
  #align(horizon, pad(x: -18pt, grid(columns: (1fr, 1fr, 1fr), inset: (x: 18pt), row-gutter: 8pt, align: top + left,
    grid.vline(x: 1, stroke: 1pt + g), grid.vline(x: 2, stroke: 1pt + g),
    nm([Gemini]), nm([ChatGPT]), nm([Claude]),
    pic("image/setting_gemini.png", 250pt), pic("image/setting_chatgpt.png", 100%), pic("image/setting_claude.png", 100%),
    cap([図の2つの四角を空にする], raw("myactivity.google.com/product/gemini")),
    cap([「モデル改善に協力する」をOFFに], raw("chatgpt.com/settings/data-controls")),
    cap([「Help improve our AI models」\ （モデルの改善に協力する）をOFFに], raw("claude.ai/new#settings/data-privacy-controls")))))
]


// ===== 第4章 =====
#chapter(5, "データ分析ダッシュボードを、AIを使って作ってみよう")
#slide([今回のお題])[
  #big[データ分析をAIツールを使って行って、 \ #text(fill: gd)[見やすいダッシュボードアプリ]を作ってみよう]
  #v(16pt)
  #sub[他の人に報告するには、他の人にも伝わる見せ方にすることが重要 \ だから、別のデータを扱った人にも、見て分かるダッシュボードにする]
  #v(14pt)
  #grid(columns: 2, column-gutter: 40pt,
    sub[データ：グループごとに別のデータ],
    sub[分析の制限時間 70分（発表は別）])
]
#slide([グループごとのデータ])[
  #set text(size: 32pt)
  #table(columns: (auto, auto), inset: 18pt, stroke: 1pt + g, align: left,
    table.header([*グループ*], [*使うデータ*]),
    [グループ1], [感染者発生状況の統計データ],
    [グループ2], [不動産取引価格の統計データ],
    [グループ3], [消費者物価指数の統計データ])
  #v(20pt)
  #sub[データは、最初に送ったメールの中のGoogleドライブにあります]
]

// Tips用の節。節番号を使わず、カウンタも進めない(番号の位置に「Tips」を置く)
#let tips-dense(title, body) = {
  pagebreak(weak: true)
  text(size: 64pt, font: FB, weight: "regular", fill: g)[Tips]
  h(14pt)
  box(width: 26pt, height: 64pt, place(top + left, line(start: (4pt, 65pt), end: (22pt, 1pt), stroke: 4pt + g)))
  h(14pt)
  text(size: 48pt, font: FB, weight: "regular")[#title]
  v(16pt)
  pad(left: 5pt, { set par(leading: 0.55em); body })
}
#tips-dense([グループごとのデータの見方])[
  #tbl((250pt, 220pt, 200pt, 1fr), size: 22pt,
    th[グループ], th[1行は何か], th[時間の単位], th[注意],
    [1　感染者発生状況], [1日分の新規\ 感染者数（人）\ ALL = 全国合計], [日\ （2020/1/16〜\ 2023/5/8）], [月曜は火〜金の約半分／連休中も少ない\ 2020・2023年は途中の年\ 人口で割っていない／0は「報告が0」],
    [2　不動産取引価格], [取引1件], [四半期（3か月）\ （例：2023年\ 第1四半期）], [そのままでは時期ごとの変化が分からない\ → 3か月ごとの件数と平均にまとめる\ 価格は上から2けたの目安\ いろいろな種類が混ざる],
    [3　消費者物価指数], [品目×月の比べる数\ （2025年の値段を\ 100とする）], [月], [年・年度の行が混ざる → 月だけ選ぶ\ 番号が0で始まる行はまとめの数\ → 一つ一つの品目と分ける])
]
#slide([ハンズオンの手順])[
  #set text(size: 36pt)
  #pad(left: 7pt)[#align(left)[
    #grid(columns: (auto, auto, 1fr), row-gutter: 20pt, column-gutter: 16pt, align: horizon,
      ..(
        ([CSVを準備する], [元データはコピー。個人情報はマスキング]),
        ([中身をAIに説明させる], [データの全体像を確認]),
        ([何を知りたいか決める], [分析の「狙い」を一言で]),
        ([ダッシュボードを依頼する], [狙いと、一番大きく出すものを伝える]),
        ([ブラウザで開く], [保存してダブルクリック（方法は配った紙）]),
        ([数字を照らし合わせる], [AIの出力を元データと照らして確かめる]),
        ([直してもらう], [どこを・どうしたいか、見えたとおりに伝える]),
        ([分かったことを短くまとめる], [報告に使うメモにする]),
      ).enumerate().map(((k, it)) => (
        text(fill: g, size: 36pt, font: ("Mamelon 5 Hi", "Hiragino Sans"))[#(k + 1)],
        text(font: ("Mamelon 5 Hi", "Hiragino Sans"))[#it.at(0)],
        text(fill: rgb("#555"), size: 24pt)[#it.at(1)],
      )).flatten())
    #v(22pt)
    #text(size: 24pt, font: FB, fill: gd)[STEP 3〜7は、さっきの「アプリが使えるまで」の練習]
  ]]
]


// STEP 1・2: 左右の同じ項目を横に並べる。1つの表にして行を共有し、行の高さは長い方に揃える
#let step-pair(a, b) = {
  let lbl(t) = text(size: 20pt, font: FB, fill: g)[#t]
  let ctt(t) = text(size: 22pt, fill: rgb("#333"))[#t]
  let ttl(s) = [#text(size: 26pt, font: FB, fill: gd)[STEP #s.at(0)]#h(12pt)#text(size: 30pt, font: FB)[#s.at(1)]]
  let head = (x: 0pt, top: 0pt, bottom: 4pt)
  let cells = (grid.cell(colspan: 2, inset: head, ttl(a)), [], [], grid.cell(colspan: 2, inset: head, ttl(b)))
  for i in range(a.at(2).len()) {
    let ra = a.at(2).at(i)
    let rb = b.at(2).at(i)
    cells += (lbl(ra.at(0)), ctt(ra.at(1)), [], [], lbl(rb.at(0)), ctt(rb.at(1)))
  }
  // 列: 左の見出し・本文 / 緑の縦線をはさむ余白2つ / 右の見出し・本文。行の上下14ptずつ = 項目の間28pt
  grid(columns: (168pt, 1fr, 18pt, 18pt, 168pt, 1fr), inset: (x: 0pt, y: 14pt), align: top + left,
    grid.vline(x: 3, stroke: 1pt + g), ..cells)
}
#dense([STEP 1・2 用意して、説明させる])[
  #step-pair(
    (1, [CSVを準備する], (
      ([やること], [Googleドライブから\ データをダウンロードする\ コピーを作業用にする]),
      ([確認すること], [Excelで開いて見る（保存しない）\ 文字化け、行数、列名\ 個人情報の列がないか]),
      ([ありがちな失敗], [元データを\ そのまま書き換える]))),
    (2, [中身をAIに説明させる], (
      ([依頼例], [「添付のCSVを読んで、\ ①1行が何か、期間、行数\ ②各列の意味と単位\ ③数字のはずなのに文字扱いの列、\ 　空欄（0とは区別して）\ 分からないことは\ 『分からない』と書いて」]),
      ([確認すること], [1行の単位・時間の単位が\ 自分の理解と合うか\ 合ったら、ワークシート2-1へ]),
      ([ありがちな失敗], [説明を読まずに進めて\ あとで数字が合わなくなる]))))
  #text(size: 22pt, font: FB, fill: gd)[依頼例の文は、Googleドライブの「貼る文\_vol2.txt」の STEP 2 の部分をコピー（■の行は貼らない）]
]
#dense([STEP 3以降は、AIと対話して進める])[
  #grid(columns: (auto, 1fr), column-gutter: 28pt, align: bottom,
    lead[STEP 2 のあと、次の文を貼る],
    text(size: 22pt, font: FB, fill: gd)[ドライブの「貼る文\_vol2.txt」の STEP 3以降をコピー])
  #v(14pt)
  #block(fill: gl, radius: 14pt, inset: (x: 20pt, y: 14pt), width: 100%)[
    #set text(size: 21pt, fill: rgb("#333"))
    #set par(leading: 0.5em)
    #align(left)[
      ここから、次の順で分析を進めたい。1回に1つだけ案内して。\
      狙いを決める → ダッシュボードを作る → HTMLを開く →\
      数字を確かめる → 直す → 分かったことをまとめる\
      私が「できた」と言うまで、次へ進まないで。作るものは、あなたが作って。\
      最初に、私のPCがMacかWindowsかを聞いて。\
      専門用語は使わないで。使うときは、ひとことで説明して。\
      ダッシュボードを作る前に、一番大きく出すものを私に聞いて。\
      ダッシュボードは、インターネットのページのように開ける、1つのファイルで作って。\
      インターネットにつながなくても開けるようにして。\
      画面の上に、確かめ用の数字（合計・最大など）を出して。直しても、数字は変えないで。
    ]
  ]
  #v(10pt)
  #grid(columns: (0.93fr, 1.07fr), column-gutter: 24pt, align: top + left,
    text(size: 20pt, fill: rgb("#444"))[進めながら、ワークシートの2-1〜2-5を埋める \ 保存のしかたは、配った紙「ことばと困ったとき」 \ AIに聞かれたら、例：「月ごとの合計を一番上に」],
    text(size: 20pt, fill: rgb("#444"))[早く終わったら、欲しいアプリ・機能を1つ頼んでみる。 \ 最後に「インターネットのページのように開ける、 \ 1つのファイルでお願い」を付ける（ひな形は貼る文の最後）])
]
#slide([報告の3点])[
  #set text(size: 36pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")
  #pad(left: 4pt)[#align(left)[
    #grid(columns: (auto, 1fr), row-gutter: 28pt, column-gutter: 20pt,
      text(fill: g, size: 48pt)[1], [何を狙って分析したか],
      text(fill: g, size: 48pt)[2], [どう頼んで、何を一番大きく出したか],
      text(fill: g, size: 48pt)[3], [何が分かったか])]]
]
#slide([報告して、聞き合う])[
  #big[別のデータを扱った人にも#text(fill: gd)[伝わる]か]
  #v(34pt)
  // 報告は2段: 班の中 → 全体
  #grid(columns: 3, column-gutter: 28pt, align: horizon,
    text(size: 36pt, font: FB, weight: "regular")[① 班で順番に報告],
    text(size: 36pt, fill: g)[→],
    text(size: 36pt, font: FB, weight: "regular")[② 代表1人が全体で発表])
  #v(12pt)
  #sub[班 ＝ 一緒に座る人]
  #v(34pt)
  #sub[データの中身から説明する\ 聞く人は「狙いと工夫」を一つ見つける（ワークシート2-6）]
]

// ===== 第5章 =====
#chapter(6, "まとめ")
#slide([今日のまとめ])[
  #pad(left: 5pt)[#align(left)[
    #text(size: 30pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[欲しいアプリ・機能は → #text(fill: gd)[AIに頼んで作れる]]
    #v(8pt)
    #pad(left: 40pt, sub[何の画面か / 一番大きく出すもの / 1つのファイルで])
    #v(26pt)
    #text(size: 30pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[大きな頼みは → #text(fill: gd)[分けて、1つずつ頼もう]]
    #v(26pt)
    #text(size: 30pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[AIを使うなら#text(fill: gd)[「自分以外が見てもわかる」]という基準を置こう！]
    #v(26pt)
    #text(size: 30pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[データを入れるなら → #text(fill: gd)[3箇条]を守ろう]
    #v(8pt)
    #pad(left: 40pt, sub[個人情報のマスキング / 持ち出し可否の確認 / 学習利用のOFF])
  ]]
]
#slide([次のアクション])[
  #big[できそうなことを「次のアクション」に書く]
  #v(10pt)
  #sub[ワークシートのPART 3に、自分の仕事でまず試すことを、次の3つで書く]
  #align(center, box(align(left, sub[• いつ \ • 何を使って（データ、問題、議事録など） \ • 何を見える化するか])))
  #v(14pt)
  #sub[PART 4（感想）は、最後の1枚で書く]
]
#dense([次のフェーズ])[
  #lead[今日のゴールは、#text(fill: gd)[作れる]と知ること]
  #v(10pt)
  #txt[この先は、次のフェーズ]
  #v(6pt)
  #bl(size: 26pt, gap: 10pt, [誰かと共有したい], [どこでも使えるようにしたい], [誰かのために作りたい])
  #v(14pt)
  #text(size: 22pt, fill: rgb("#444"))[調べる手がかり（順番は目安）：Google Apps Script（GAS） / Vercel / Cloudflare / Firebase / Amplify]
  #v(4pt)
  #text(size: 22pt, fill: rgb("#444"))[公開する前に、会社のルールを確認する]
  #v(14pt)
  #text(size: 26pt, font: FB)[最後に、ワークシートのPART 4に感想を書いて終わり]
]
