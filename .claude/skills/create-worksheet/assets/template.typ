// ワークシート(A4 1枚)。レイアウトは 20261106 のワークシートに合わせ、差し色を今回の緑に置き換えた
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

// PART 1
#part(1, [カレーのWBSを書く])
#v(10pt)
#label([葉(1人・1チームでできる作業)まで、手書きで分けてください], hint: "足りなくなったら裏側を使ってもよい")
#v(10pt)
#box-w(185pt, 0)
#v(18pt)

// PART 2
#part(2, [グループごとのデータ分析])
#v(10pt)
#label([2-1 出力形式は何を使うか], hint: "あてはまるものに○をつける")
#v(10pt)
#pad(left: 6pt, text(size: 11pt)[Excel #h(8pt)・#h(8pt) Markdown #h(8pt)・#h(8pt) HTML #h(8pt)・#h(8pt) PDF #h(8pt)・#h(8pt) PPTX #h(8pt)・#h(8pt) その他])
#v(10pt)
#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  [#label([2-2 何を狙いに行くか]) #v(10pt) #box-w(110pt, 3)],
  [#label([2-3 追加で調査したい項目はなにか]) #v(10pt) #box-w(110pt, 3)])
#v(18pt)

// PART 3
#part(3, [感想])
#v(10pt)
#label([今日やってみて、どうだったか？])
#v(10pt)
#box-w(80pt, 2)
#v(18pt)

// PART 4
#part(4, [メモ])
#v(10pt)
#box-w(120pt, 3)
