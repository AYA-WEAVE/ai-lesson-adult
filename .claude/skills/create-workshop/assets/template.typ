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
