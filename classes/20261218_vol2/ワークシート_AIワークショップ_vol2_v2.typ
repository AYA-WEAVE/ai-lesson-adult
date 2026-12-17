// ワークシート v2(A4 1枚)。スライド v2(スライド_AIワークショップ_vol2_v2.typ)の進み方に合わせた
// PART の順 = 教室で書く順: 1 欲しいアプリ・機能のメモ(2.5) → 2 データ分析のハンズオン〜報告(5章) → 3 次のアクション(6.2) → 4 感想(一番最後、6.3のあと)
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
#let part(n, title, when: none) = [
  #text(size: 11pt, font: FB, weight: "regular", fill: gd)[PART #n #h(8pt) #title]
  #if when != none [#h(8pt) #text(size: 7pt, fill: gray)[#when]]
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

// 今日のゴール(スライド 2 章 〜 3 章の流れ)
#text(size: 9pt, font: FB, fill: gd)[今日のゴールは、「欲しいアプリ・機能は、AIに頼んで作れる」と知ること。共有や公開は、次のフェーズ]
#v(12pt)

// PART 1(スライド 2.5「自分の仕事なら？」で書く。型の言葉は 3.6 でこのあと出てくる)
#part(1, [こんな画面があったら], when: [「自分の仕事なら？」のスライドで書く])
#v(10pt)
#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  [#label([1-1 どんな画面があったら？], hint: "思いつくだけ") #v(10pt) #box-w(54pt, 2)],
  [#label([1-2 それで、何ができると嬉しい？], hint: "見る・探す・書き足す など") #v(10pt) #box-w(54pt, 2)])
#v(18pt)

// PART 2(欄の順は、ハンズオンの進み(スライド 5.3)と、5.6「報告の3点」の話す順番に合わせる。2-6 は 5.7 で他の班の報告を聞くとき)
#part(2, [グループごとのデータ分析], when: [ハンズオンを進めながら、上から順に書く（2-6 は報告を聞くとき）])
#v(10pt)
#label([2-1 データの中身], hint: "1行は何か・いつのデータか")
#v(10pt)
#box-w(36pt, 1)
#v(10pt)
#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  [#label([2-2 何を狙って分析したか], hint: "一言で") #v(10pt) #box-w(54pt, 2)],
  [#label([2-3 どう頼んで、何を一番大きく出したか], hint: "頼み方のくふう") #v(10pt) #box-w(54pt, 2)])
#v(10pt)
#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  [#label([2-4 分かったこと], hint: "3行で。根拠の数字も") #v(10pt) #box-w(88pt, 3)],
  [#label([2-5 追加で調べたい項目]) #v(10pt) #box-w(30.75pt, 0) #v(10pt)
   #label([2-6 聞いて見つけた「狙いと工夫」], hint: "報告から1つ。一言で") #v(10pt) #box-w(30.75pt, 0)])
#v(18pt)

// PART 3(スライド 6.2「次のアクション」で書く)
#part(3, [次のアクション], when: [「次のアクション」のスライドで書く])
#v(10pt)
#grid(columns: (auto, 1fr), column-gutter: 8pt, row-gutter: 10pt, align: bottom,
  text(size: 9pt)[いつ], underline(),
  text(size: 9pt)[何を使って（データ、問題、議事録など）], underline(),
  text(size: 9pt)[何を見える化するか], underline())
#v(18pt)

// PART 4(感想。スライド 6.3 の最後で書く。教室で書く順に、紙でも一番下に置く)
#part(4, [感想・メモ], when: [最後の1枚のあと、一番最後に書く])
#v(10pt)
#label([今日やってみて、どうだったか？ ほかにメモがあれば])
#v(10pt)
#box-w(160pt, 5)
