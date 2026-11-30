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

// 章扉
#let chapter(n, title) = {
  pagebreak(weak: true)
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
]

// ===== 第1章 =====
#chapter(1, "前回の振り返り")
#slide([前回の復習])[
  #grid(columns: (1.05fr, 0.95fr), column-gutter: 10pt, align: horizon,
    [#image("image/human.svg", width: 100%) #sub-img[人]],
    [#image("image/machine.svg", width: 100%) #sub-img[機械]])
]
#slide([仕組みと捉える])[
  #big[物事を#text(fill: gd)[仕組み]と捉える]
  #v(10pt)
  #sub[どこでAIを使うかを考える = 「AI利用の最初の一歩」\ AIは#text(fill: gd, font: ("Mamelon 5 Hi", "Hiragino Sans"))[部下]のように考えると納得できるかも]
]
// ===== 第2章 =====
#chapter(2, "「WBS」という手法とは？")
#slide([WBSとは])[
  #big[Work Breakdown Structure]
  #v(10pt)
  #sub-img[= 構造的に分割された仕事#cite("wbs")\ 誰がやっても同じ具体的な作業まで細分化する\ ITパスポートやSPIで出てくるかも]
]
#refnote("wbs")
#slide([WBSの図(例)])[
  #image("image/wbs_curry.svg", width: 1024pt)
  #v(6pt)
  #text(size: 24pt, fill: rgb("#777"))[出典:#cite("wbs")]
]
#refnote("wbs")
#slide([WBSには2種類ある])[
  #align(left)[
    #big[プロセスWBS] \
    #sub[大まかに全体の流れを明らかにする]
    #v(90pt)
    #big[成果物WBS] \
    #sub[作りたいものから逆算する]
  ]
]
#slide([カレーのWBS])[
  #big[成果物「カレー」の#text(fill: gd)[小規模WBS]]
  #v(10pt)
  #sub[ワークシートで葉(ワークパッケージ)まで分ける\ → 他の人のを見て「本当にカレーが作れるか」改善を考える]
]
#slide([WBSの長所と短所])[
  #align(left)[
    #text(size: 36pt, fill: gd, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[良い点] \
    #sub[作業の進み具合を管理しやすい]
    #v(40pt)
    #text(size: 60pt, fill: rgb("#8A6100"), font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[悪い点] \
    #text(size: 36pt, fill: rgb("#555"))[何を同時にやるか・何を待つか、時系列がわからない]
  ]
]
#slide([ガントチャート])[
  #image("image/gantt.svg", width: 1024pt)
  #sub-img[同時・順次を決めて、並べる]
]

// ===== 第3章 =====
#chapter(3, "AIを使う上で大切なこと")
#slide([守る3つ])[
  #set text(size: 36pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")
  #pad(left: 4pt)[#align(left)[
    #grid(columns: (auto, 1fr), row-gutter: 44pt, column-gutter: 20pt, align: top + left,
      text(fill: g, size: 48pt, top-edge: "bounds")[1], text(top-edge: "bounds")[個人情報をマスキングする \ #text(size: 24pt, fill: rgb("#555"))[個人を特定できない形に加工してから渡す]],
      text(fill: g, size: 48pt, top-edge: "bounds")[2], text(top-edge: "bounds")[持ち出してよいデータか確認する \ #text(size: 24pt, fill: rgb("#555"))[• 印刷してよいか \ • 撮影してよいか \ • 生データをそのまま使ってよいか]],
      text(fill: g, size: 48pt, top-edge: "bounds")[3], text(top-edge: "bounds")[「入力を学習に使う」をOFFにする \ #text(size: 24pt, fill: rgb("#555"))[使う前にAIの設定画面で確認]])]]
]

#pagebreak(weak: true)
#counter("sec").step()
#sec-head([学習に使わせない設定])
#v(36pt)
#let H = ("Mamelon 5 Hi", "Hiragino Sans")
#let nm(name) = text(size: 36pt, font: H, fill: gd)[#name]
#let pic(img, w) = box(stroke: 1pt + rgb("#ccc"), image(img, width: w))
#let cap(what, url) = [#text(size: 19pt)[#what] \ #text(size: 16pt, fill: rgb("#666"))[#url]]
#pad(left: 5pt)[
  #set par(leading: 0.4em, spacing: 6pt)
  #text(size: 36pt, font: H)[共通:#text(fill: gd)[一時モード]（ゴーストモード・プライバシーモード）を使う] \
  #text(size: 24pt, fill: rgb("#555"))[会話履歴を学習に使わせないためには、各サービスで次の設定をOFFにする]
]
// 3サービスの紹介ブロックは、共通の行の下から線までの残りの高さの中央に置く
#block(width: 100%, height: 1fr, inset: (left: 5pt))[
  #set par(leading: 0.4em, spacing: 6pt)
  #align(horizon, pad(x: -18pt, grid(columns: (1fr, 1fr, 1fr), inset: (x: 18pt), row-gutter: 8pt, align: top + left,
    grid.vline(x: 1, stroke: 1pt + g), grid.vline(x: 2, stroke: 1pt + g),
    nm([Gemini]), nm([ChatGPT]), nm([Claude]),
    pic("image/setting_gemini.png", 250pt), pic("image/setting_chatgpt.png", 100%), pic("image/setting_claude.png", 100%),
    cap([画像のチェックをすべてOFFに], raw("myactivity.google.com/product/gemini")),
    cap([「モデルの改善に協力する」をOFFに], raw("chatgpt.com/settings/data-controls")),
    cap([「モデルの改善に協力する」をOFFに], raw("claude.ai/new#settings/data-privacy-controls")))))
]

// ===== 第4章 =====
#chapter(4, "AIを使ってデータ分析")
#slide([データの扱い方])[
  #big[AIが出せるのは、画像・動画……でも一番は#text(fill: gd)[文字]]
  #v(10pt)
  #sub[「文字で表せるものなら何でも」作れる]
]
#slide([文字で作れるものの例])[
  // 左半分に文章、右半分に Agent Loop の図
  #grid(columns: (1.05fr, 0.95fr), column-gutter: 20pt, align: horizon,
    align(left)[
      #big-img[プログラム・別のAIへの指示]
      #v(24pt)
      #sub-img[プログラムは文字 \ → 画像や動画も作れる]
      #v(16pt)
      #sub-img[AIに渡す文字をAIが作る \ = AIエージェントの原理]
      #v(16pt)
      #sub-img[AIエージェントの例: \ Muse・Dots・Duet など]
    ],
    image("image/agent_loop.svg", height: 440pt))
]
#chapter(5, "AIの出力を\n見えやすくするには")
#slide([なぜ見にくい?])[
  #big[AIが返した文字を、#text(fill: gd)[そのまま]見ているから]
  #v(10pt)
  #sub[長さではなく、構造化されて整っているかの問題]
]
#slide([表示方法の選び方])[
  #align(center)[
    #set text(size: 24pt)
    #table(columns: (auto, auto), inset: 12pt, stroke: 1pt + g, align: left,
      table.header([*扱うデータ*], [*表示方法*]),
      [巨大な数値列], [Excel],
      [端的な要約], [Markdown],
      [大きめの要約], [PDF・PPTX],
      [グラフィカルな表示], [HTML])
    #v(10pt)
    #sub-img[文字を出力 → Markdown・HTML → きれいな見た目で見る]
  ]
]
// 各サービスのアイコン(傾きは make_icons.py で付与済み、各150pt四方以内)
#place(top + left, dx: 55.0pt, dy: 95.0pt, image("image/icon_excel.png", width: 150.0pt))
#place(top + left, dx: 30.0pt, dy: 250.0pt, image("image/icon_markdown.png", width: 150.0pt))
#place(top + left, dx: 5.0pt, dy: 430.0pt, image("image/icon_pptx.png", width: 150.0pt))
#place(top + left, dx: 846.5pt, dy: 90.0pt, image("image/icon_pdf.png", width: 127.0pt))
#place(top + left, dx: 960.0pt, dy: 290.0pt, image("image/icon_html.png", width: 150.0pt))
#chapter(6, "AIを使ってデータ分析")
#slide([今回のお題])[
  #big[AIでデータ分析 → 他の人に報告]
  #v(10pt)
  #sub[どんな知見を、どんな出力から得たか\ 自分だけでなく、他のチームの人にも見られる形に]
  #v(14pt)
  #grid(columns: 2, column-gutter: 40pt,
    sub[データ:グループごとに別のデータ],
    sub[制限時間 20分])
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
#slide([ハンズオンの手順])[
  #set text(size: 36pt)
  #pad(left: 7pt)[#align(left)[
    #grid(columns: (auto, auto, 1fr), row-gutter: 20pt, column-gutter: 16pt, align: horizon,
      ..(
        ([CSVを準備する], [元データはコピー。個人情報はマスキング]),
        ([中身をAIに説明させる], [データの全体像を確認]),
        ([何を知りたいか決める], [分析の「狙い」を一言で]),
        ([ダッシュボードを依頼する], [狙いと一緒にAIへ伝える]),
        ([ブラウザで開く], [HTMLを保存してダブルクリック]),
        ([数字を照らし合わせる], [AIの出力を元データと照らして確かめる]),
        ([見やすく直す], [他の人が見ても分かるように調整]),
        ([Markdownにまとめる], [分かったことをレポートに]),
      ).enumerate().map(((k, it)) => (
        text(fill: g, size: 36pt, font: ("Mamelon 5 Hi", "Hiragino Sans"))[#(k + 1)],
        text(font: ("Mamelon 5 Hi", "Hiragino Sans"))[#it.at(0)],
        text(fill: rgb("#555"), size: 24pt)[#it.at(1)],
      )).flatten())
  ]]
]

// ===== 第5章 =====
#slide([報告の型])[
  #set text(size: 36pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")
  #pad(left: 4pt)[#align(left)[
    #grid(columns: (auto, 1fr), row-gutter: 28pt, column-gutter: 20pt,
      text(fill: g, size: 48pt)[1], [何を狙って分析したか],
      text(fill: g, size: 48pt)[2], [どんな出力から、どんな知見を得たか],
      text(fill: g, size: 48pt)[3], [どこを見やすくしたか])]]
]
#slide([班とチームで説明])[
  #big[別のデータを扱った人にも#text(fill: gd)[伝わる]か]
  #v(10pt)
  #sub[まず班の中で順番に報告 → データの中身から説明する\ 聞く人は「狙いと工夫」を一つ見つける]
]

// ===== 第6章 =====
#chapter(7, "まとめ")
#slide([今日のまとめ])[
  #pad(left: 5pt)[#align(left)[
    #text(size: 30pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[作業はWBSを使って#text(fill: gd)[「誰がやっても同じ結果になる」]単位まで分割しよう]
    #v(50pt)
    #text(size: 30pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[AIを使うなら#text(fill: gd)[「自分以外が見てもわかる」]という基準を置こう！]
    #v(50pt)
    #text(size: 30pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[見えやすくするには → #text(fill: gd)[HTMLやPPTXなど]の適切な手段を選択しよう]
    #v(50pt)
    #text(size: 30pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[データを入れるなら → #text(fill: gd)[次の3つ]を守ろう]
    #v(25pt)
    #pad(left: 40pt, sub[個人情報のマスキング / 持ち出し可否の確認 / 学習利用のOFF])
  ]]
]
#slide([次のアクション])[
  #big[できそうなことをワークシートの下に書く]
  #v(10pt)
  #sub[次の3つを書く]
  #align(center, box(align(left, sub[• いつ \ • 何のデータで \ • 何を見える化するか])))
]
