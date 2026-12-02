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
#slide([前回の復習1])[
  #grid(columns: (1.05fr, 0.95fr), column-gutter: 10pt, align: horizon,
    [#image("image/human.svg", width: 100%) #sub-img[人]],
    [#image("image/machine.svg", width: 100%) #sub-img[機械]])
]
#slide([前回の復習2])[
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
  #sub-img[WBSという行為の最終形は]\
  #big-img[ある作業を、この図のように分割して表示することです]
  #v(16pt)
  #image("image/wbs_curry_plain.svg", width: 1024pt)
  #v(6pt)
  #text(size: 24pt, fill: rgb("#777"))[出典:#cite("wbs")]
]
#refnote("wbs")

#dense([「切る」は人で答えが変わる])[
  #lead[「買う」「切る」は、まだ完成形ではない]
  #v(10pt)
  #txt[「何を買う？」「何を切る？」皆さんも、全く同じ答えになりますか？]
  #v(18pt)
  #cols((1.6fr, 1fr),
    tbl((auto, 1fr),
      th[粗い作業], th[誰がやっても同じ結果になる書き方（例）],
      [買う], [玉ねぎ2個・にんじん1本を買う],
      [切る], [玉ねぎは皮をむいて、くし切りにする],
      [炒める], [玉ねぎがしんなりするまで、中火で炒める]),
    [
      #gh[ワークパッケージの条件#cite("wbs")]
      #v(14pt)
      #bl(size: 24pt, [誰がやっても同じ結果になる], [1人か1チームで実行できる], [終わったか確かめられる])
    ])
  #v(20pt)
  #txt[そうならないために、] \
  #text(size: 30pt, font: FB, fill: gd)[WBSでは必ず「ワークパッケージ」という単位まで、作業を分割する]
]
#refnote("wbs")
#slide([WBSには2種類ある])[
  #pad(left: 4pt)[#align(left)[
    #big[プロセスWBS] \
    #sub[大まかに全体の流れを明らかにする]
    #v(90pt)
    #big[成果物WBS] \
    #sub[作りたいものから逆算する]
  ]]
]

#dense([WBSの2種類を比べる])[
  #lead[2種類のWBSは、使う場面が違う]
  #v(24pt)
  #tbl((auto, 1fr, 1fr),
    th[比べる点], th[プロセス型], th[成果物型],
    [目的], [大まかな全体の流れを明らかにする], [作りたいものから逆算する],
    [使う場面], [全体の流れをつかむとき], [もう少し小規模なところ],
    [分け方], [工程（段階）ごとに分ける], [完成品を、必要な作業まで分ける],
    [例], [企画 → 設計 → 開発 → 試験], [カレー → 材料／調理／ごはん])
  #v(26pt)
  #txt[今日のカレーのWBSは、#text(fill: gd, font: FB)[成果物型]。一番下の四角（葉）を「ワークパッケージ」と呼ぶ。]
]
#slide([カレーのWBS])[
  #big[成果物「カレー」の#text(fill: gd)[小規模WBS]]
  #v(10pt)
  #sub[ワークシートで「食材を用意」を、葉(ワークパッケージ)まで分ける\ → 他の人のを見て「本当に食材がそろうか」改善を考える]
]
#slide([WBSの長所と短所])[
  #pad(left: 4pt)[#align(left)[
    #text(size: 36pt, fill: gd, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[良い点] \
    #sub[作業の進み具合を管理しやすい]
    #v(40pt)
    #text(size: 60pt, fill: rgb("#8A6100"), font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")[悪い点] \
    #text(size: 36pt, fill: rgb("#555"))[何を同時にやるか・何を待つか、時系列がわからない]
  ]]
]

#dense([良い点を、数字で見る])[
  #lead[細かく分かれていれば、進み具合が分かる]
  #v(70pt)
  #stack(dir: ltr, spacing: 10pt, ..range(10).map(k => box(width: 60pt, height: 60pt, radius: 6pt, fill: if k < 5 { g } else { white }, stroke: 2pt + g)))
  #v(18pt)
  #text(size: 28pt, font: FB, fill: gd)[全10作業のうち、5つ完了 → あと半分]
  #v(110pt)
  #text(size: 28pt, font: FB, fill: rgb("#8A6100"))[ただし]#txt[　何を同時にやるか・何を待つかは、図だけでは分からない → ガントチャートへ]
]
#slide([ガントチャート])[
  #image("image/gantt.svg", width: 1024pt)
  #sub-img[同時・順次を決めて、並べる]
]


#dense([ガントチャートの読み方])[
  #lead[WBSの葉を縦に並べ、時間を横に置く]
  #v(26pt)
  #nl(gap: 20pt,
    [縦は、ワークパッケージ（WBSの一番下の作業）。横は、一定の単位の時間],
    [#text(font: FB)[順番がある作業] \ #text(size: 24pt)[「炒める」は「洗って切る」の後。切った野菜がないと、炒めても意味がない]],
    [#text(font: FB)[並行できる作業] \ #text(size: 24pt)[「米を研ぐ・炊く」は時間がかかるが、後に続くのは盛り付けだけ。同時に進めてよい]])
  #v(34pt)
  #text(size: 30pt, font: FB, fill: gd)[WBS = 何をやるか　／　ガントチャート = いつ、どの順で]
  #v(8pt)
  #txt[この2つで、物事を遂行するための「作業分割の考え方」になる]
]
#dense([ワーク：「食材を用意」のWBSを書く])[
  #lead[ワークシートPART 1に、手書きで書く]
  #v(24pt)
  #cols((2fr, 1fr),
    nl(size: 24pt, gap: 18pt,
      [一番上の「食材を用意」は、ワークシートに印刷してある],
      [その下に、ワークパッケージを並べて書く],
      [「誰がやっても同じ結果になる」ところまで細かくする],
      [1つ1つが、1人でできる作業か確かめる],
      [隣の人のと見比べて\ 「本当に食材がそろうか」を確かめて足す]),
    [
      #gh[時間：全体で10分]
      #v(10pt)
      #bl(size: 24pt, [作る：4分], [見比べて足す：6分])
      #v(26pt)
      #gh[メモ]
      #v(10pt)
      #text(size: 24pt, fill: rgb("#333"))[足りなくなったら、\ 裏側を使ってもよい]
    ])
]
// ===== 第3章 =====
#chapter(3, "AIを使う上で大切なこと")
#slide([AI活用 3箇条])[
  #set text(size: 36pt, font: ("Mamelon 5 Hi", "Hiragino Sans"), weight: "regular")
  #pad(left: 4pt)[#align(left)[
    #grid(columns: (auto, 1fr), row-gutter: 44pt, column-gutter: 20pt, align: top + left,
      text(fill: g, size: 48pt, top-edge: "bounds")[1], text(top-edge: "bounds")[個人情報をマスキングする \ #text(size: 24pt, fill: rgb("#555"))[個人を特定できない形に加工してから渡す]],
      text(fill: g, size: 48pt, top-edge: "bounds")[2], text(top-edge: "bounds")[持ち出してよいデータか確認する \ #text(size: 24pt, fill: rgb("#555"))[• 印刷してよいか \ • 撮影してよいか \ • 生データをそのまま使ってよいか]],
      text(fill: g, size: 48pt, top-edge: "bounds")[3], text(top-edge: "bounds")[「入力を学習に使う」をOFFにする \ #text(size: 24pt, fill: rgb("#555"))[使う前にAIの設定画面で確認]])]]
]


#dense([3箇条の具体例])[
  #lead[社内データをAIに入れる前に、3つ確認する]
  #v(20pt)
  #tbl((330pt, 1.3fr, 1fr),
    th[ルール], th[やること], th[例],
    [① 個人情報をマスキング], [個人を特定できない形に加工してから\ データを入れる], [氏名はID\ 住所・電話番号は削除],
    [② 持ち出してよいか確認], [印刷してよいか\ 撮影してよいか\ 生データをそのまま使ってよいか], [取引先のデータは\ 契約・社内ルールで確認],
    [③ 学習に使うをOFF], [使う前に\ AIの設定画面で確認する], [AIを提供する会社に\ データを渡さない])
]
#dense([AIに学習されるとは？])[
  #lead[学習に使わせない方法は、2つある]
  #v(22pt)
  #tbl((200pt, 1fr, 1fr),
    th[比べる点], th[一時モード], th[設定をOFF],
    [履歴], [残らない], [残る],
    [学習], [使われない], [使われない],
    [向いている場面], [一度きりの確認\ 機密に近い相談], [履歴を残しつつ\ 学習には使わせたくないとき],
    [使い方], [各サービスの一時モードを選ぶ], [次のページの設定画面から])
  #v(24pt)
  #txt[一時モード = ブラウザのプライバシーモードのようなもの \ （名前は、ゴースト・プライバシーなど）]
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
    cap([画像のチェックをすべてOFFに], raw("myactivity.google.com/product/gemini")),
    cap([「モデルの改善に協力する」をOFFに], raw("chatgpt.com/settings/data-controls")),
    cap([「モデルの改善に協力する」をOFFに], raw("claude.ai/new#settings/data-privacy-controls")))))
]

// ===== 第4章 =====
#chapter(4, "AIが出せるもの / 出せないもの")

#slide([AIが出せるもの])[
  #big[AIが出せるのは、画像・動画……でも一番は#text(fill: gd)[文字]]
  #v(10pt)
  #sub[「文字で表せるものなら何でも」作れる]
]
// 4章用の部品(共通定義は触らず、この章の中だけで使う)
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

#dense([「文字」が出せるということは])[
  #cols((1fr, 1fr),
    [
      #align(center)[#lead[プログラム]]
      #v(10pt)
      #align(center)[#gh[作れる理由]]
      #v(12pt)
      #flow(
        [プログラミングで作る成果物は\ 文字でできている],
        [文字の連なりを出力するのは\ AIの得意分野],
        [実体も計測もいらない\ 文字を書くだけで仕事が成る])
    ],
    [
      #align(center)[#lead[別のAIへの指示]]
      #v(10pt)
      #align(center)[#gh[作れる理由]]
      #v(12pt)
      #flow(
        [AIに指示を出すとき\ 手入力の文字を渡している],
        [文字を出せるAIなら\ 別のAIにも指示を出せる],
        [自分で回り続けるループになる],
        text(font: FB, weight: "regular", fill: gd)[AIエージェントの原理])
    ])
]
#tips-dense([AIエージェントの動き方])[
  #grid(columns: (1.15fr, 0.85fr), column-gutter: 10pt, align: horizon,
    nl(size: 24pt, gap: 14pt,
      [入力：人が外から与えるきっかけ],
      [処理：AIが入力を処理する],
      [ツール呼び出し：処理結果を見て\ 必要なツールを呼ぶ \ #text(size: 20pt, fill: rgb("#555"))[例）Googleドライブにつなぐ \ 　　ToDoをまとめる \ 　　Figmaにつなぐ]],
      [検査：ツールの結果と処理内容を見て\ AIが確認する],
      [終了：検査に通れば、文字が手元に届く\ 通らなければ、入力に戻してもう一度]),
    image("image/agent_loop.svg", height: 430pt))
]
#chapter(5, "AIの出力を\n見えやすくするには")
#slide([AIの出力を読むのがしんどい理由は？])[
  #big[AIが返した文字を、#text(fill: gd)[そのまま]見ているから]
  #v(10pt)
  #sub[長さではなく、構造化されて整っているかの問題]
]

#dense([見にくい理由は「ただ長いから」ではない])[
  #let bar(w, c: rgb("#c9c9c9"), h: 8pt) = rect(width: w, height: h, fill: c, radius: 2pt)
  #cols((1fr, 1fr),
    [
      #gh[そのまま出力]
      #v(12pt)
      #stack(dir: ttb, spacing: 10pt, ..(100%, 96%, 100%, 90%, 100%, 98%, 100%, 72%, 100%, 94%, 100%, 60%).map(w => bar(w)))
    ],
    [
      #gh[構造化された出力]
      #v(12pt)
      #bar(60%, c: g, h: 18pt)
      #v(14pt)
      #stack(dir: ttb, spacing: 10pt, ..(80%, 70%, 76%).map(w => grid(columns: (22pt, 1fr), text(size: 14pt, fill: g)[●], bar(w))))
      #v(16pt)
      #grid(columns: (1fr, 1fr, 1fr), column-gutter: 6pt, row-gutter: 6pt, ..range(9).map(k => rect(width: 100%, height: 16pt, fill: if k < 3 { gl } else { rgb("#f1f1f1") }, radius: 2pt)))
    ])
  #v(26pt)
  #bl(size: 24pt, [本は長くても読める。章・見出し・目次で構造化され、何人もの校正を通っているから], [AIの出力は、せいぜい数百行・数千文字。読めないはずがない], [分かりにくい理由は、構造化されていないから])
]
#slide([構造化されたデータとは])[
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

#dense([それぞれの特徴])[
  #lead[データの種類で、見せ方を選ぶ]
  #v(20pt)
  #tbl((auto, auto, 1fr, 1fr), size: 22pt,
    th[扱うデータ], th[表示方法], th[例], th[向く理由],
    [巨大な数値列], [Excel], [前回のマイツール検証で使った\ 膨大な数値データ・取引データ], [並べ替えや集計ができる],
    [端的な要約], [Markdown], [3行の要約、メモ], [軽くて、見出しと\ 箇条書きが作れる],
    [大きめの要約], [PDF・PPTX], [スライド形式のまとめ], [ページで区切って渡せる],
    [グラフィカルな表示], [HTML], [ダッシュボード], [知りたい情報を\ 知りたい形で見せられる])
]
#dense([Tips: 各データの中身は文字だった！])[
  #show raw: set text(font: ("Menlo", "Hiragino Sans"), size: 21pt)
  #lead[文字を出力できるAIは、これらを作れる]
  #v(24pt)
  #cols((1fr, 1fr, 1fr),
    [#gh[Markdown] #v(10pt) #raw(block: true, "# 売上のまとめ\n- 3月が最大\n- 前年比 +5%") #v(10pt) #text(size: 22pt, fill: rgb("#555"))[見出しと箇条書き]],
    [#gh[HTML] #v(10pt) #raw(block: true, "<h1>売上のまとめ</h1>\n<ul>\n  <li>3月が最大</li>\n</ul>") #v(10pt) #text(size: 22pt, fill: rgb("#555"))[ブラウザで開くと\ 見た目になる]],
    [#gh[CSV] #v(10pt) #raw(block: true, "月,売上\n1,120\n2,150\n3,180") #v(10pt) #text(size: 22pt, fill: rgb("#555"))[Excelで開くと\ 表になる]])
]
#chapter(6, "AIを使ってデータ分析")
#slide([今回のお題])[
  #big[AIでデータ分析 → 他の人に報告]
  #v(10pt)
  #sub[どんな知見を、どんな出力から得たか\ 自分だけでなく、他のチームの人にも見られる形に]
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

#dense([グループごとのデータの見方])[
  #tbl((250pt, 220pt, 200pt, 1fr), size: 22pt,
    th[グループ], th[1行は何か], th[時間の単位], th[注意],
    [1　感染者発生状況], [1日分の新規\ 感染者数（人）\ ALL = 全国合計], [日\ （2020/1/16〜\ 2023/5/8）], [月曜は火〜金の約半分／連休中も少ない\ 2020・2023年は途中の年\ 人口で割っていない／0は「報告が0」],
    [2　不動産取引価格], [取引1件], [四半期\ （例：2023年\ 第1四半期）], [そのままでは時系列にならない\ → 四半期ごとに件数・平均を集計\ 価格は有効数字2桁／種類が混在],
    [3　消費者物価指数], [品目×月の指数], [月\ （2025年＝100）], [年・年度の行が混ざる → 月だけ選ぶ\ コードが0で始まる行は集計行\ → 個別品目と分ける])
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


#dense([分析70分の進め方])[
  #lead[8つの手順を、4つのまとまりで進める]
  #v(14pt)
  #tbl((auto, auto, auto, 1fr),
    th[手順], th[時間（仮）], th[開始から], th[終わったときの状態（合格の目安）],
    [STEP 1・2], [15分], [15分まで], [データの中身を、自分の言葉でワークシート2-1に書けた],
    [STEP 3・4], [20分], [35分まで], [狙いに合ったHTMLダッシュボードができている],
    [STEP 5・6], [20分], [55分まで], [ブラウザで開けて、数字がCSVと合っている],
    [STEP 7・8], [15分], [70分まで], [他の人が見て分かる\ Markdownにまとめて、ワークシートに書けた])
  #v(14pt)
  #txt[時間の区切りは目安。詰まったら、手を挙げる。隣の人と相談してもよい]
  #v(4pt)
  #txt[早く終わったら：別の数字を1つ、CSVと照らす／隣の人に画面を見せる]
]
#let card(n, title, rows) = [
  #text(size: 26pt, font: FB, fill: gd)[STEP #n]#h(12pt)#text(size: 30pt, font: FB)[#title]
  #v(14pt)
  #grid(columns: (160pt, 1fr), row-gutter: 18pt, column-gutter: 8pt, align: top + left,
    ..rows.map(r => (text(size: 20pt, font: FB, fill: g)[#r.at(0)], text(size: 22pt, fill: rgb("#333"))[#r.at(1)])).flatten())
]
#dense([STEP 1・2 用意して、説明させる])[
  #cols((1fr, 1fr),
    card(1, [CSVを準備する], (
      ([やること], [Googleドライブから\ データを落とす\ コピーを作業用にする]),
      ([確認すること], [文字化けしないか\ 行数と列名\ 個人情報の列がないか]),
      ([ありがちな失敗], [元データを\ そのまま書き換える]))),
    card(2, [中身をAIに説明させる], (
      ([依頼例], [「添付のCSVを読んで、\ ①1行が何か、期間、行数\ ②各列の意味と単位\ ③文字で読まれた列、空欄\ （0とは区別して）\ 分からないことは\ 『分からない』と書いて」]),
      ([確認すること], [1行の単位・時間の単位が\ 自分の理解と合うか\ 合ったら、ワークシート2-1へ]),
      ([ありがちな失敗], [説明を読まずに進めて\ あとで数字が合わなくなる]))))
]
#dense([STEP 3・4 狙いを決めて、依頼する])[
  #cols((1fr, 1fr),
    card(3, [何を知りたいか決める], (
      ([やること], [分析の「狙い」を\ 一言で書く\ （ワークシート2-2）]),
      ([確認すること], [狙いが1つに絞れているか]),
      ([ありがちな失敗], [「全部分析して」と頼むと\ 読み取れる情報を\ 網羅的に出そうとして\ 画面が散らかる]))),
    card(4, [ダッシュボードを依頼する], (
      ([依頼例], [「このCSVから、（狙い）が\ 分かるHTMLダッシュボードを\ 1ファイルで作って。\ グラフは2〜3個、各グラフに\ 一言の解説。画面の上に、\ 確かめ用の数字\ （合計・最大など）を\ 出して。集計はコードで」]),
      ([確認すること], [狙いと関係ないグラフが\ 増えていないか\ 確かめ用の数字が出ているか]),
      ([ありがちな失敗], [凝った画面を求めて\ 何を見ればいいか\ 分からなくなる]))))
]
#dense([STEP 5・6 開いて、数字を確かめる])[
  #cols((1fr, 1fr),
    card(5, [ブラウザで開く], (
      ([やること], [HTMLを「.html」で保存して\ ダブルクリックで開く\ （保存の手順は次のページ）]),
      ([開けないとき], [「開いても表示されません。\ 原因を直して、全体をもう一度\ 出して。外部ライブラリは\ 使わないで」]),
      ([ありがちな失敗], [コードの一部だけを\ 保存してしまう]))),
    card(6, [数字を照らし合わせる], (
      ([やること], [ダッシュボードの数字を\ CSV（Excel）の値と見比べる]),
      ([確認すること], [合計・件数・最大／最小のうち\ 3か所が一致するか\ 単位と基準\ （前に見た表の「注意」も）]),
      ([ありがちな失敗], [AIの出力を信じて\ そのまま報告してしまう]))))
]
#dense([STEP 5 HTMLの保存と開き方])[
  #lead[コードを「.html」のファイルにして、開く]
  #v(12pt)
  #txt[まず「ダウンロードできる.htmlファイルで」と頼む → できたら、ダブルクリック]
  #v(4pt)
  #txt[できなければ、コードをコピーして、自分でファイルにする]
  #v(16pt)
  #cols((1fr, 1fr),
    [
      #gh[Mac：テキストエディット]
      #v(10pt)
      #nl(size: 22pt, gap: 14pt,
        [新規書類で「フォーマット」→\ 「標準テキストにする」\ （しないと正しく表示されない）],
        [コードをすべて貼り付ける],
        [保存の名前を dashboard.html にする],
        [「.html」のままか、確認する])
    ],
    [
      #gh[Windows：メモ帳]
      #v(10pt)
      #nl(size: 22pt, gap: 14pt,
        [コードをすべて貼り付ける],
        [「ファイル」→「名前を付けて保存」],
        [「ファイルの種類」を\ 「すべてのファイル」にして、\ 名前を dashboard.html にする],
        [dashboard.html.txt に\ なっていないか、確認する])
    ])
]
#dense([STEP 7・8 整えて、まとめる])[
  #cols((1fr, 1fr),
    card(7, [見やすく直す], (
      ([依頼例], [「タイトルに狙いを入れて。\ 軸に単位を付けて。\ 最大値を目立たせて。\ 色は3色まで。\ データの数字は変えないで」]),
      ([確認すること], [初めて見る人に\ 1分で説明できるか\ 直した後も数字が合うか\ 見やすくした点は、2-3へ]),
      ([ありがちな失敗], [自分だけが分かる\ 略語や表示のまま]))),
    card(8, [Markdownにまとめる], (
      ([依頼例], [「分かったことを3行で\ （各行に根拠の数字を付けて）、\ 追加で調べたい項目を\ 箇条書きで、Markdownで。\ 冒頭に「狙い」「データ」も\ 1行ずつ」]),
      ([確認すること], [ワークシートの2-1〜2-5が\ 書けているか\ （手書きなので \# や \*\* は写さない）]),
      ([ありがちな失敗], [結果だけ書いて\ 狙いを書き忘れる]))))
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


#dense([発表のやり方])[
  #cols((1.5fr, 1fr),
    [
      #gh[話す順番（1人2分・仮）]
      #v(18pt)
      #nl(size: 24pt, gap: 16pt,
        [データの中身（1行は何か、いつのデータか）→ 2-1],
        [何を狙って分析したか → 2-2],
        [どの出力形式で、どこを見やすくしたか → 2-3],
        [分かったこと → 2-4],
        [追加で調べたい項目 → 2-5])
    ],
    [
      #gh[聞く人は]
      #v(18pt)
      #bl(size: 24pt, [「狙い」と「工夫」を\ 1つ見つける], [分からなかった所を\ 質問する], [別のデータでも\ 同じ手順で作れそうか考える])
    ])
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
  #big[できそうなことを「次のアクション」に書く]
  #v(10pt)
  #sub[ワークシートのPART 3に、次の3つを書く]
  #align(center, box(align(left, sub[• いつ \ • 何のデータで \ • 何を見える化するか])))
]
