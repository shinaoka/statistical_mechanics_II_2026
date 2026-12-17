#import "@preview/cetz:0.4.2"
#import "im-figures.typ": spin-arrow, c-blue, c-red, c-orange, c-gray, c-light

#set page(width: auto, height: auto, margin: 4pt)
#set text(font: "Hiragino Sans", lang: "ja", fill: rgb("#0f172a"))
#show math.equation: set text(font: "New Computer Modern Math")

// 磁壁が何個も入った1次元の鎖と, 各ドメインを1つの大きな矢印 (スーパースピン) で表した図.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let d = 0.56
  // (開始インデックス, 長さ, 向き) の6ドメイン (合計20スピン: 上10, 下10)
  let domains = (
    (0, 4, 1),
    (4, 3, -1),
    (7, 2, 1),
    (9, 5, -1),
    (14, 4, 1),
    (18, 2, -1),
  )
  let n = 20
  let y-top = 1.75
  let y-bot = 0.0

  // 左側のラベル
  content((-0.65, y-top), anchor: "east", text(size: 10.5pt)[磁壁が何個も入る])
  content((-0.65, y-bot + 0.16), anchor: "east", text(size: 10.5pt)[ドメインごとの向き])
  content((-0.65, y-bot - 0.24), anchor: "east", text(size: 9pt, fill: c-gray)[(スーパースピン)])

  // 各ドメインの背景ボックスとスーパースピン
  for (start, len, s) in domains {
    let x1 = start * d - 0.23
    let x2 = (start + len - 1) * d + 0.23
    let xc = (x1 + x2) / 2
    let bg = if s > 0 { rgb("#eff6ff") } else { rgb("#fef2f2") }
    let bd = if s > 0 { rgb("#bfdbfe") } else { rgb("#fecaca") }
    let col = if s > 0 { c-blue } else { c-red }

    // 上段ドメイン枠
    rect((x1, y-top - 0.42), (x2, y-top + 0.42), fill: bg, stroke: 0.8pt + bd, radius: 0.1)

    // 下段へつなぐ薄いガイド矢印
    line((xc, y-top - 0.48), (xc, y-bot + 0.52),
      mark: (end: "stealth", fill: c-gray, scale: 0.45), stroke: 0.7pt + c-gray)

    // 下段のスーパースピン (太くて大きな矢印 + 淡い円背景)
    circle((xc, y-bot), radius: 0.42, fill: bg, stroke: 1.0pt + bd)
    spin-arrow((xc, y-bot), s, color: col, len: 0.62, width: 2.6pt)
  }

  // 上段の鎖の線と個々のスピン
  line((0, y-top), ((n - 1) * d, y-top), stroke: 0.6pt + c-light)
  for (start, len, s) in domains {
    let col = if s > 0 { c-blue } else { c-red }
    for k in range(len) {
      let i = start + k
      spin-arrow((i * d, y-top), s, color: col, len: 0.46, width: 1.3pt)
    }
  }

  // 磁壁 (オレンジの破線)
  let walls = (3.5, 6.5, 8.5, 13.5, 17.5)
  for w in walls {
    let xw = w * d
    line((xw, y-top - 0.56), (xw, y-top + 0.56),
      stroke: (paint: c-orange, thickness: 1.5pt, dash: "dashed"))
  }
  // 磁壁ラベル (左端の1本に表示)
  content((3.5 * d, y-top + 0.68), anchor: "south", text(size: 9.5pt, fill: c-orange)[磁壁])

  // 下部まとめテキスト
  content(((n - 1) * d / 2, y-bot - 0.78), anchor: "north",
    text(size: 10pt, fill: rgb("#334155"))[ドメインごとに向きが入れ替わり, 全体では打ち消し合って磁化がほぼ $0$ になる])
})
