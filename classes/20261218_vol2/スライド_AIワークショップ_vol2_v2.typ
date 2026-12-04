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

// 引用文献:通し番号つき。本文では #cite("key") で [1] のように呼び出し、
// そのページの下(フッター線の真上)に #refnote("key") で 9pt の出典を書く
#let refs = (
  wbs: [株式会社システムインテグレータ「WBSとは？目的やメリット、作成方法について解説【プロジェクトマネジメント講座 第7章】」, 2026/11/27 閲覧, https://products.sint.co.jp/blog/serial-umeda07],
)
#let order = ("wbs",)  // 通し番号の順(上から [1], [2], ...)
#let cite(k) = "[" + str(order.position(x => x == k) + 1) + "]"
#let refnote(..keys) = place(bottom + left, dy: 18pt,
  text(size: 9pt, fill: rgb("#666"))[#for k in keys.pos() [#cite(k) #refs.at(k) \ ]])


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
    #text(size: 54pt, font: ("Mamelon 5 Hi", "Hiragino Sans"))[仕組みを考えて、AIでデータを見える化する]
    #v(10pt)
    #line(length: 100%, stroke: 4pt + g)
    #v(22pt)
    #text(size: 36pt)[*2026.12.18 (金)* #h(10pt) #text(fill: gd)[14:00 – 16:00]]
    #v(18pt)
    #text(size: 24pt, fill: rgb("#555"))[講師:フリーランスエンジニア 増井崇]
  ]
]

#slide([今日のゴール])[
  #sub-img[手元の業務データを、AIと一緒に]\
  #big-img[「#text(fill: gd)[見える形]」にして、#text(fill: gd)[他の人に説明]できる]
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
#chapter(2, "欲しい画面は、\nAIに頼んで作れる")

// 完成画面の見本。左の写真は、右の一言を頼んで出てきたもの(中身は直していない)。
// 実物は 見本/ の HTML。チェックシートの写真は、2つチェックを入れた状態
#let sample(title, img, point, ask) = dense(title, {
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
      text(size: 16pt, fill: rgb("#666"))[作ったAI：Claude Haiku 5.5 \ この一言を頼んで、直していない]
    })
})
#sample([資格の勉強用の問題集], "image/sample_quiz.png",
  [みんなで1問、\ 答えてみる],
  [情報の扱いを勉強する \ 4択の練習問題を5問作って。 \ 選ぶとすぐ正解と理由が出て、 \ 最後に点数が出るようにして。 \ インターネットのページのように \ 開ける、1つのファイルでお願い])
#sample([会議の準備チェックシート], "image/sample_check.png",
  [チェックすると、\ 残りの数が変わる],
  [会議の準備の \ チェックシートを作って。 \ チェックを入れると、 \ 残りがいくつか \ 大きく分かるようにして。 \ インターネットのページのように \ 開ける、1つのファイルでお願い])
#sample([パン屋の売上まとめ], "image/sample_bakery.png",
  [数字はすべて\ 作りもの],
  [架空のパン屋の \ 1か月分の売上を作って、 \ 今月の合計と一番売れたパンが \ ひと目で分かる画面にして。 \ インターネットのページのように \ 開ける、1つのファイルでお願い])

#dense([これがHTMLです])[
  #lead[さっきの3つは、全部 #text(fill: gd)[HTML]]
  #v(4pt)
  #txt[HTML ＝ 開くと、色や表やボタンのある画面になるファイル]
  #v(12pt)
  #grid(columns: (1.15fr, 80pt, 0.85fr), align: horizon + center,
    block(width: 100%, height: 200pt, clip: true, inset: 12pt, stroke: 1pt + rgb("#ddd"), {
      set align(top + left)
      set par(leading: 0.5em)
      show raw: set text(font: ("Menlo", "Hiragino Sans"), size: 13pt, fill: rgb("#999"))
      raw(block: true, read("image/sample_code.txt"))
    }),
    text(size: 48pt, fill: g)[→],
    box(stroke: 1pt + rgb("#ccc"), image("image/sample_html.png", width: 100%)))
  #v(14pt)
  #grid(columns: (1fr, auto), align: horizon,
    txt[中の記号は読まなくてよい。書くのはAI],
    text(size: 32pt, font: FB, fill: gd)[今日覚える言葉は、これ1つ])
]

#slide([AIが出せるもの])[
  #big[AIが出せるのは、画像・動画……でも一番は#text(fill: gd)[文字]]
  #v(10pt)
  #sub[「文字で表せるものなら何でも」作れる]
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

#dense([「文字」が出せるということは])[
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

#slide([見せ方の選び方])[
  #align(center)[
    #set text(size: 24pt)
    #table(columns: (auto, auto), inset: 12pt, stroke: 1pt + g, align: left,
      table.header([*伝えたい中身*], [*見せ方*]),
      [たくさんの数字], [Excel],
      [短いまとめ], [Markdown],
      [長めのまとめ], [PDF・PowerPoint],
      [色やグラフで見せたい], [HTML])
    #v(14pt)
    #sub-img[Markdown ＝ 記号で見出しや箇条書きを作る書き方]
    #v(4pt)
    #sub-img[AIが文字を書く → 開くと、きれいな見た目になる]
  ]
]
// 各サービスのアイコン(傾きは make_icons.py で付与済み、各150pt四方以内)
#place(top + left, dx: 55.0pt, dy: 95.0pt, image("image/icon_excel.png", width: 150.0pt))
#place(top + left, dx: 30.0pt, dy: 250.0pt, image("image/icon_markdown.png", width: 150.0pt))
#place(top + left, dx: 5.0pt, dy: 430.0pt, image("image/icon_pptx.png", width: 150.0pt))
#place(top + left, dx: 846.5pt, dy: 90.0pt, image("image/icon_pdf.png", width: 127.0pt))
#place(top + left, dx: 960.0pt, dy: 290.0pt, image("image/icon_html.png", width: 150.0pt))
// ===== 第3章 =====
#chapter(3, "「WBS」という手法とは？")
#dense([WBSとは])[
  #lead[WBS ＝ 大きな仕事を、小さな作業に分けて書き出した図]
  #v(4pt)
  #txt[Work Breakdown Structure：誰がやっても同じ具体的な作業まで細分化する#cite("wbs")]
  #v(12pt)
  #align(center)[
    #image("image/wbs_curry_plain.svg", width: 920pt)
    #v(6pt)
    #text(size: 24pt, fill: rgb("#777"))[出典:#cite("wbs")]
  ]
]
#refnote("wbs")

#dense([「切る」の曖昧さ])[
  #lead[図の「買う」「切る」＝ 内容が人によって違う作業]
  #v(30pt)
  #cols((1.6fr, 1fr),
    tbl((auto, 1fr),
      th[粗い作業], th[誰がやっても同じ結果になる書き方（例）],
      [買う], [玉ねぎ2個・にんじん1本を買う],
      [切る], [玉ねぎは皮をむいて、くし切りにする],
      [炒める], [玉ねぎがしんなりするまで、中火で炒める]),
    [
      #gh[分け終わりの目安#cite("wbs")]
      #v(14pt)
      #bl(size: 24pt, [誰がやっても同じ結果になる], [1人か少人数で実行できる], [終わったか確かめられる])
    ])
  #v(36pt)
  #text(size: 30pt, font: FB, fill: gd)[AIへの頼み方も同じ]
  #v(10pt)
  #txt[「見やすく」より「残りの数を一番上に大きく」]
]
#refnote("wbs")
#dense([ワーク：欲しいのに、世の中にない道具])[
  #lead[「こんな画面があったら助かる」で十分]
  #v(4pt)
  #txt[ワークシートPART 1（手書き）　会社名や人の名前は書かない]
  #v(10pt)
  #cols((2fr, 1fr),
    [
      #nl(size: 24pt, gap: 12pt,
        [一番上に、欲しい道具の名前を書く],
        [いつ使うか、何に困っているかを書く],
        [下の3つの四角に、\ 画面に出してほしいものを書く],
        [隣の人に読んでもらい、\ 同じ画面が思い浮かぶか確かめる])
      #v(20pt)
      #text(size: 22pt, font: FB, fill: gd)[例：会議の抜けもれチェック]
      #v(8pt)
      #text(size: 22pt, fill: rgb("#333"))[困っていること：直前に忘れ物に気づく \ ① 残りの数を大きく　② やることの一覧　③ 終わった印]
    ],
    [
      // この列は行が多いので、段落の自動の間を詰めて、v() で間を決める
      #set block(spacing: 6pt)
      #set par(spacing: 6pt)
      #gh[時間：全体で10分]
      #v(10pt)
      #bl(size: 24pt, gap: 12pt, [例を見る：1分], [書く：5分], [隣と読み合う：4分])
      #v(22pt)
      #text(size: 24pt, font: FB, fill: gd)[思いつかない人は1つ選び、\ 自分の仕事に合わせて直す]
      #v(10pt)
      #bl(size: 24pt, gap: 12pt, [勉強用の問題集], [抜けもれチェック], [当番の一覧])
    ])
]
// ===== 第4章 =====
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


// ===== 第5章 =====
#chapter(5, "AIを使ってデータ分析")
#slide([今回のお題])[
  #big[AIでデータ分析 → 他の人に報告]
  #v(10pt)
  #sub[どんな見せ方で、何が分かったか\ 別のデータを扱った人にも、見て分かる形に]
  #v(14pt)
  #grid(columns: 2, column-gutter: 40pt,
    sub[データ:グループごとに別のデータ],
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
        ([ダッシュボードを依頼する], [ダッシュボード＝HTMLのファイル。狙いも伝える]),
        ([ブラウザで開く], [保存してダブルクリック（方法は配った紙）]),
        ([数字を照らし合わせる], [AIの出力を元データと照らして確かめる]),
        ([見やすく直す], [他の人が見ても分かるように調整]),
        ([分かったことを短くまとめる], [報告に使うメモにする]),
      ).enumerate().map(((k, it)) => (
        text(fill: g, size: 36pt, font: ("Mamelon 5 Hi", "Hiragino Sans"))[#(k + 1)],
        text(font: ("Mamelon 5 Hi", "Hiragino Sans"))[#it.at(0)],
        text(fill: rgb("#555"), size: 24pt)[#it.at(1)],
      )).flatten())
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
  #text(size: 22pt, font: FB, fill: gd)[依頼例の文は、Googleドライブの「貼る文\_vol2.txt」からコピーできる]
]
#dense([STEP 3以降は、AIと対話して進める])[
  #grid(columns: (auto, 1fr), column-gutter: 28pt, align: bottom,
    lead[STEP 2 のあと、次の文を貼る],
    text(size: 22pt, font: FB, fill: gd)[ドライブの「貼る文\_vol2.txt」からコピー])
  #v(14pt)
  #block(fill: gl, radius: 14pt, inset: (x: 20pt, y: 14pt), width: 100%)[
    #set text(size: 21pt, fill: rgb("#333"))
    #set par(leading: 0.5em)
    #align(left)[
      ここから、次の順で分析を進めたい。1回に1つだけ案内して。\
      狙いを決める → ダッシュボードを作る → HTMLを開く →\
      数字を確かめる → 見やすく直す → 分かったことをまとめる\
      私が「できた」と言うまで、次へ進まないで。作るものは、あなたが作って。\
      最初に、私のPCがMacかWindowsかを聞いて。\
      専門用語は使わないで。使うときは、ひとことで説明して。\
      ダッシュボードは1ファイルのHTMLで、インターネットにつながなくても開けるようにして。\
      画面の上に、確かめ用の数字（合計・最大など）を出して。見やすく直しても、数字は変えないで。
    ]
  ]
  #v(10pt)
  #grid(columns: (0.93fr, 1.07fr), column-gutter: 24pt, align: top + left,
    text(size: 22pt, fill: rgb("#444"))[進めながら、ワークシートの2-1〜2-5を埋める \ 保存のしかたは、配った紙 \ 「ことばと困ったとき」],
    text(size: 22pt, fill: rgb("#444"))[早く終わった人は、PART 1の道具をAIに頼んでみる。 \ 最後に「インターネットのページのように開ける、 \ 1つのファイルでお願い」を付ける])
]
#slide([報告の型])[
  #set text(size: 36pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")
  #pad(left: 4pt)[#align(left)[
    #grid(columns: (auto, 1fr), row-gutter: 28pt, column-gutter: 20pt,
      text(fill: g, size: 48pt)[1], [何を狙って分析したか],
      text(fill: g, size: 48pt)[2], [どんな見せ方で、何が分かったか],
      text(fill: g, size: 48pt)[3], [どこを見やすくしたか])]]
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
  #sub[データの中身から説明する\ 聞く人は「狙いと工夫」を一つ見つける]
]

// ===== 第6章 =====
#chapter(6, "まとめ")
#slide([今日のまとめ])[
  #pad(left: 5pt)[#align(left)[
    #text(size: 30pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[作業はWBSを使って#text(fill: gd)[「誰がやっても同じ結果になる」]単位まで分割しよう]
    #v(24pt)
    #text(size: 30pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[AIを使うなら#text(fill: gd)[「自分以外が見てもわかる」]という基準を置こう！]
    #v(24pt)
    #text(size: 30pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[見えやすくするには → #text(fill: gd)[HTMLやPowerPointなど]の適切な手段を選択しよう]
    #v(24pt)
    #text(size: 30pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[欲しい道具がなければ → #text(fill: gd)[AIに頼んで作ってみよう]]
    #v(24pt)
    #text(size: 30pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[データを入れるなら → #text(fill: gd)[次の3つ]を守ろう]
    #v(14pt)
    #pad(left: 40pt, sub[個人情報のマスキング / 持ち出し可否の確認 / 学習利用のOFF])
  ]]
]
#slide([次のアクション])[
  #big[できそうなことを「次のアクション」に書く]
  #v(10pt)
  #sub[ワークシートのPART 3に、次の3つを書く]
  #align(center, box(align(left, sub[• いつ \ • 何を使って（データ、問題、一覧） \ • 何を見える化するか])))
  #v(14pt)
  #sub[PART 1の道具を作ることにしてもOK]
  #v(14pt)
  #sub[最後に、PART 4に感想を書く]
]
