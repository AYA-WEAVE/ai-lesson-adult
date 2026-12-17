// 配布用(A4 1枚)。ハンズオン中に手元で見る紙。色とフォントはワークシートに合わせる
#let g = rgb("#6CB67F")
#let gd = rgb("#2F7A48")
#let gray = rgb("#777")
#let F = ("Mamelon 4 Hi", "Hiragino Sans")
#let FB = ("Mamelon 5 Hi", "Hiragino Sans")

#set page(paper: "a4", margin: (x: 40pt, top: 34pt, bottom: 44pt),
  footer: align(right, text(size: 7pt, fill: gray)[©2026 AYA WEAVE All Rights Reserved]))
#set text(font: F, lang: "ja", size: 10.5pt, fill: rgb("#222"))
#set par(leading: 0.6em, spacing: 0pt)

#let part(title) = text(size: 12pt, font: FB, fill: gd)[#title]
#let steps(..items) = grid(columns: (14pt, 1fr), row-gutter: 9pt, align: top + left,
  ..items.pos().enumerate().map(((k, t)) => (text(font: FB, fill: g)[#(k + 1)], t)).flatten())
#let words(..cells) = table(columns: (104pt, 1fr), inset: (x: 8pt, y: 7pt), align: left + horizon,
  stroke: (x: none, y: 0.8pt + rgb("#d9d9d9")), ..cells)
#let w(t) = text(font: FB, fill: gd)[#t]

#text(size: 7.5pt, fill: gray)[ウエルアップ様 AIハンズオンセミナー 2026 ／ 12月18日]
#v(4pt)
#text(size: 14pt, font: FB)[ことばと困ったとき]
#v(3pt)
#line(length: 100%, stroke: 1.2pt + gd)
#v(14pt)

#part[ことば]
#v(8pt)
#words(
  w[HTML], [開くと、色や表やボタンのある画面になるファイル（今日覚える言葉）],
  w[CSV], [表のデータを、カンマで区切った文字で書いたファイル。\ Excelで開くと表になる],
  w[ダッシュボード], [大事な数字やグラフを、1つの画面にまとめたもの],
  w[拡張子 \ #text(size: 8pt, font: F, fill: gray)[かくちょうし]], [ファイル名の最後の「.html」「.csv」の部分。ファイルの種類を表す],
  w[コードの枠], [AIの返事の中の、色のついた四角。中の文字を丸ごとコピーして使う],
  w[文字化け], [文字が、読めない記号に化けて表示されること],
  w[プロンプト], [AIへの頼み文],
  w[ブラウザ], [インターネットのページを見るアプリ（Chrome、Edge、Safariなど）])
#v(20pt)

#part[AIが作った画面を、保存して開く]
#v(8pt)
AIの画面に「ダウンロード」があれば、押して、保存されたファイルをダブルクリックするだけ。 \
ないときは、次の順で保存する。
#v(12pt)
#grid(columns: (1fr, 1fr), column-gutter: 20pt,
  [
    #text(font: FB)[Windows]
    #v(9pt)
    #steps(
      [コードの枠の「コピー」を押す],
      [「メモ帳」を開き、新しいタブ（または新規）に貼り付ける（Ctrl＋V）],
      [「ファイル」→「名前を付けて保存」],
      [保存先は「デスクトップ」、\ ファイル名は「dashboard.html」],
      [「ファイルの種類」を「すべてのファイル」、\ エンコードを「UTF-8」にして保存する],
      [保存したファイルをダブルクリックする])
  ],
  [
    #text(font: FB)[Mac]
    #v(9pt)
    #steps(
      [コードの枠の「コピー」を押す],
      [「テキストエディット」で新規書類を開く],
      [先に「フォーマット」→ \ 「標準テキストにする」],
      [貼り付ける（⌘＋V）],
      [「ファイル」→「保存」を押す。\ 保存先は「デスクトップ」、\ 名前は「dashboard.html」。\ 拡張子を聞かれたら「.htmlを使用」],
      [保存したファイルをダブルクリックする])
  ])
#v(10pt)
直した版は、「dashboard2.html」のように名前を変えて、同じ順で保存する。
#v(18pt)

#part[困ったとき]
#v(8pt)
#table(columns: (160pt, 1fr), inset: (x: 8pt, y: 7pt), align: left + horizon,
  stroke: (x: none, y: 0.8pt + rgb("#d9d9d9")),
  [記号（\<html\> など）が \ そのまま見える], [ファイル名の最後が「.html」か確かめる。 \ Windows は、フォルダーの「表示」で \ 「ファイル名拡張子」を出すと見える。 \ 直らないときは、保存し直す。Mac は \ 「標準テキストにする」をしてから貼り直す],
  [CSVをAIに渡したい], [入力欄の「＋」やクリップの印を押して、\ CSVファイルを選ぶ],
  [画面が真っ白、\ ボタンが動かない], [同じチャットで、見えたとおりに伝える \ 例：「開いたら真っ白でした。直して」],
  [文字化けした], [同じチャットに「文字化けしました。直して」と伝える],
  [知らない言葉が出てきた], [AIに「ひとことで説明して」と聞く])
