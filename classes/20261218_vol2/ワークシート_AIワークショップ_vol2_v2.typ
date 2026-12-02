// ワークシート v2(A4 1枚)。スライド v2(スライド_AIワークショップ_vol2_v2.typ)の内容に合わせた
// レイアウトは 20261106 のワークシートに合わせ、差し色を今回の緑に置き換えた
// 余白: 見出し → キャプション → 記入枠は 10pt、PART どうしは 18pt。高さが足りないときは記入枠を縮める
#let g = rgb("#6CB67F")
#let gd = rgb("#2F7A48")
#let gray = rgb("#777")
#let line-c = rgb("#d9d9d9")
#let F = ("Mamelon 4 Hi", "Hiragino Sans")
#let FB = ("Mamelon 5 Hi", "Hiragino Sans")

#set page(paper: "a4", margin: (x: 40pt, top: 34pt, bottom: 44pt),
  footer: align(right, text(size: 7pt, fill: gray)[©2026 AYA WEAVE All Rights Reserved]))
#set text(font: F, lang: "ja", size: 9pt, fill: rgb("#222"))
#set par(leading: 0.5em, spacing: 0pt)

// 罫線入りの記入枠(h: 高さ, n: 罫線の本数)
#let box-w(h, n) = block(width: 100%, height: h, stroke: 0.7pt + rgb("#888"), radius: 5pt, clip: true)[
  #for i in range(1, n + 1) {
    place(top + left, dy: h * i / (n + 1), line(length: 100%, stroke: 0.8pt + line-c))
  }
]
#let part(n, title) = [
  #text(size: 11pt, font: FB, weight: "regular", fill: gd)[PART #n #h(8pt) #title]
]
#let label(body, hint: "自由に書いてください") = [
  #text(size: 9pt)[#body] #h(4pt) #text(size: 7pt, fill: gray)[#hint]
]
#let underline(w: 100%, h: 14pt) = box(width: w, height: h, stroke: (bottom: 0.7pt + rgb("#888")))

// ヘッダー
#text(size: 7.5pt, fill: gray)[ウエルアップ様 AIハンズオンセミナー 2026 ／ 12月18日]
#v(4pt)
#grid(columns: (1fr, auto, auto), column-gutter: 14pt, align: bottom,
  text(size: 14pt, font: FB, weight: "regular")[ワークシート],
  [グループ #box(width: 40pt, stroke: (bottom: 0.7pt + rgb("#222")), inset: (bottom: 1pt))[#h(1fr)]],
  [名前 #box(width: 120pt, stroke: (bottom: 0.7pt + rgb("#222")), inset: (bottom: 1pt))[#h(1fr)]])
#v(3pt)
#line(length: 100%, stroke: 1.2pt + gd)
#v(12pt)

// PART 1(スライド 2.4「ワーク:「食材を用意」のWBSを書く」。10分 = 作る4分 + 見比べる6分)
#part(1, [「食材を用意」のWBSを書く])
#v(10pt)
#label([「食材を用意」の下に、ワークパッケージ(誰がやっても同じ結果になる作業)を手書きで並べる], hint: "足りなければ裏側も使ってよい")
#v(10pt)
// 頂点の「食材を用意」は印刷済み。その下は自由に書く
#block(width: 100%, height: 172pt, stroke: 0.7pt + rgb("#888"), radius: 5pt, clip: true)[
  #align(top + center)[
    #v(10pt)
    #box(fill: rgb("#EAF5ED"), stroke: 1.2pt + g, radius: 5pt, inset: (x: 16pt, y: 6pt),
      text(size: 11pt, font: FB, weight: "regular")[食材を用意])
    #v(0pt)
    #line(angle: 90deg, length: 12pt, stroke: 1.2pt + rgb("#999"))
  ]
]
#v(18pt)

// PART 2(欄の番号と順は、スライド 6.8「発表のやり方」の話す順番に合わせる)
#part(2, [グループごとのデータ分析])
#v(10pt)
#label([2-1 データの中身], hint: "1行は何か・いつのデータか")
#v(10pt)
#box-w(36pt, 1)
#v(10pt)
#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  [#label([2-2 何を狙って分析したか], hint: "一言で") #v(10pt) #box-w(60pt, 2)],
  [#label([2-3 どの出力形式で、どこを見やすくしたか], hint: "出力形式に○") #v(10pt)
    #block(width: 100%, height: 60pt, stroke: 0.7pt + rgb("#888"), radius: 5pt, inset: (x: 8pt, y: 6pt), align(left, [
      #text(size: 10pt)[Excel #h(5pt)・#h(5pt) Markdown #h(5pt)・#h(5pt) HTML \ PDF #h(5pt)・#h(5pt) PPTX #h(5pt)・#h(5pt) その他]
      #v(1fr)
      #grid(columns: (auto, 1fr), column-gutter: 4pt, align: bottom,
        text(size: 8pt, fill: gray)[見やすくした点], box(width: 100%, height: 11pt, stroke: (bottom: 0.7pt + rgb("#888"))))]))])
#v(10pt)
#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  [#label([2-4 分かったこと], hint: "3行で。根拠の数字も") #v(10pt) #box-w(84pt, 3)],
  [#label([2-5 追加で調べたい項目]) #v(10pt) #box-w(84pt, 3)])
#v(18pt)

// PART 3(最後のスライド「次のアクション」で書く)
#part(3, [次のアクション])
#v(10pt)
#grid(columns: (auto, 1fr), column-gutter: 8pt, row-gutter: 10pt, align: bottom,
  text(size: 9pt)[いつ], underline(),
  text(size: 9pt)[何のデータで], underline(),
  text(size: 9pt)[何を見える化するか], underline())
#v(18pt)

// PART 4
#part(4, [感想・メモ])
#v(10pt)
#label([今日やってみて、どうだったか？ ほかにメモがあれば])
#v(10pt)
#box-w(78pt, 2)
