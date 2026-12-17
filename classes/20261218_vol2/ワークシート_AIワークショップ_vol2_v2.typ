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

// 最後のPART 4の予告(手を動かしながら探してもらう)
#text(size: 9pt, font: FB, fill: gd)[最後に「使う人のことを考えたツール」を設計します。手を動かしながら「こんな画面があったら」を探しておこう]
#v(12pt)

// PART 1(欄の順は、スライド 4.6「報告の3点」の話す順番に合わせる)
#part(1, [グループごとのデータ分析])
#v(10pt)
#label([1-1 データの中身], hint: "1行は何か・いつのデータか")
#v(10pt)
#box-w(36pt, 1)
#v(10pt)
#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  [#label([1-2 何を狙って分析したか], hint: "一言で") #v(10pt) #box-w(60pt, 2)],
  [#label([1-3 どう頼んで、何を一番大きく出したか], hint: "頼み方のくふう") #v(10pt) #box-w(60pt, 2)])
#v(10pt)
#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  [#label([1-4 分かったこと], hint: "3行で。根拠の数字も") #v(10pt) #box-w(84pt, 3)],
  [#label([1-5 追加で調べたい項目]) #v(10pt) #box-w(84pt, 3)])
#v(18pt)

// PART 2(スライド 5.2「次のアクション」で書く)
#part(2, [次のアクション])
#v(10pt)
#grid(columns: (auto, 1fr), column-gutter: 8pt, row-gutter: 10pt, align: bottom,
  text(size: 9pt)[いつ], underline(),
  text(size: 9pt)[何を使って（データ、問題、議事録など）], underline(),
  text(size: 9pt)[何を見える化するか], underline())
#v(18pt)

// PART 3(感想。スライド 6.3 の最後で書く。紙の上では PART 4 の前に置いてある)
#part(3, [感想・メモ])
#v(10pt)
#label([今日やってみて、どうだったか？ ほかにメモがあれば], hint: "最後に書く")
#v(10pt)
#box-w(38pt, 1)
#v(18pt)

// PART 4(スライド 6.2「ワーク:使う人のことを考えたツール設計」。8分 = 例を見る1分 + 書く4分 + 隣と読み合う3分)
#part(4, [使う人のことを考えたツール設計])
#v(10pt)
#label([「誰かが使う前提で、こんな画面があったら」を手書きで書く。会社名や人の名前は書かない], hint: "短くてよい")
#v(10pt)
// 上の四角 = ツールと使う人、下の3つ = 使う人が見たいもの(上の四角から下の3つに分ける形)
#let tree = 1.2pt + rgb("#999")
#let field(t) = grid(columns: (auto, 1fr), column-gutter: 6pt, align: bottom,
  text(size: 9pt)[#t], underline())
#block(width: 100%, stroke: 0.7pt + rgb("#888"), radius: 5pt, inset: (x: 10pt, y: 10pt))[
  #align(center, block(width: 80%, fill: rgb("#EAF5ED"), stroke: 1.2pt + g, radius: 5pt, inset: (x: 10pt, top: 4pt, bottom: 9pt),
    align(left, [#field[ツールの名前] #v(6pt) #field[使う人は誰？] #v(6pt) #field[いつ使う？ 何に困っている？]])))
  #block(width: 100%, height: 16pt, {
    place(top + left, dx: 50%, line(angle: 90deg, length: 8pt, stroke: tree))
    place(top + left, dx: 100% / 6, dy: 8pt, line(length: 100% * 2 / 3, stroke: tree))
    for x in (100% / 6, 50%, 500% / 6) { place(top + left, dx: x, dy: 8pt, line(angle: 90deg, length: 8pt, stroke: tree)) }
  })
  #grid(columns: (1fr, 1fr, 1fr), inset: (x: 5pt),
    ..(("①", "一番大きく出すもの"), ("②", "次に見たいもの"), ("③", "その次に見たいもの")).map(((n, t)) => block(width: 100%, height: 56pt, stroke: 1.2pt + g, radius: 5pt, inset: 6pt,
      align(top + left, text(size: 8pt, fill: gray)[#n #t]))))
]
#v(8pt)
#text(size: 8.5pt)[コツ：「見やすく」ではなく、使う人が一番見たいものを「一番上に大きく」のように書く]
#v(5pt)
#text(size: 8.5pt)[思いつかない人は1つ選び、自分の仕事に合わせて直す：会議の議事録を溜めておく場所 ・ 営業所の売上まとめ ・ 勉強用の問題集]
#v(5pt)
#text(size: 8.5pt)[隣の人に、使う人の立場で読んでもらう　　□ 使う人が助かると思った]
