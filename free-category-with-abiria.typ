#import "@preview/touying:0.7.4": *
#import themes.simple: *
// #import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import "@preview/rubby:0.10.2": get-ruby
#import "@preview/mannot:0.3.3": annot, mark, markhl, markrect, markul
#import "@preview/wrap-it:0.1.1": wrap-content, wrap-top-bottom
#import "@local/fletcher:0.5.9" as fletcher: diagram, edge, node
#import "@preview/cetz:0.5.1"
#import "@preview/pinit:0.2.2": *
#import "./con.typ": *

#show: simple-theme.with(aspect-ratio: "16-9")

#let ruby = get-ruby(
  size: 0.5em, // Ruby font size
  dy: 0pt, // Vertical offset of the ruby
  pos: top, // Ruby position (top or bottom)
  alignment: "center", // Ruby alignment ("center", "start", "between", "around")
  delimiter: "|", // The delimiter between words
  auto-spacing: true, // Automatically add necessary space around words
)

#set text(font: ("Roboto", "Pretendard"))
// --- 16 Color Palette Definitions ---
#let charcoal = rgb("#2b2b2b")
#let navy = rgb("#0a2540")
#let maroon = rgb("#6b1414")
#let forest = rgb("#1b4d3e")

#let crimson = rgb("#d91438")
#let royal = rgb("#004aad")
#let emerald = rgb("#00875a")
#let amethyst = rgb("#6a1b9a")

#let burnt-orange = rgb("#c25100")
#let teal = rgb("#007a78")
#let magenta = rgb("#b8006d")
#let ochre = rgb("#b37d14")

#let slate = rgb("#62748e")
#let plum = rgb("#751584")
#let olive = rgb("#556b2f")
#let chocolate = rgb("#5c3a21")

#let vivid-red = rgb("#ff1b1c")
#let vivid-orange = rgb("#ff7700")
#let vivid-yellow = rgb("#ffe033")
#let vivid-green = rgb("#52c41a")
#let cyan = rgb("#11afaf")
#let vivid-blue = rgb("#1890ff")
#let purple = rgb("#6a00ff")
#let vivid-magenta = rgb("#eb2f96")

#let cri(it) = text(crimson, it) //      정의역, 시작
#let roy(it) = text(royal, it) //        공역, 끝
#let mag(it) = text(magenta, it) //      대상, 정점
#let eme(it) = text(emerald, it) //      사상, 간선, 화살표
#let sla(it) = text(slate, it) //        항등
#let bur(it) = text(burnt-orange, it) // 합성
#let ame(it) = text(amethyst, it) //     quiver, (비가환 포함) 다이어그램
#let pur(it) = text(purple, it) //       범주, "가환"
#let cya(it) = text(cyan, it) //          dual, opposite, contravariant
#let och(it) = text(ochre, it) //        기타 강조

// Set the default arrow style.
// Use the original fletcher.edge for custom arrow marks such as =, ~>, =>, etc.
#let edge = edge.with(marks: "->")

// 합성 화살표를 두 색으로 반씩 나눠 칠하기 (앞쪽 절반 a, 뒤쪽 절반 b)
// 그라데이션은 화살촉이 부분의 색을 따로 샘플링해 끝색이 어긋나므로,
// 중간점에서 두 개의 단색 화살표로 쪼개서 그린다. (화살촉은 뒤쪽 색 b)
#let split-edge(p, q, a, b, label, thickness: 0.8pt, ..opts) = {
  let m = p.zip(q).map(((x, y)) => (x + y) / 2)
  fletcher.edge(p, m, stroke: a + thickness)
  edge(m, q, label, stroke: b + thickness, label-pos: 0, ..opts)
}

// Create a custom wrapper for CeTZ-like centering
#let anc(name, pos: center + horizon, body) = box[
  #body
  // This drops the pin perfectly in the middle of the box's bounding area
  #place(pos, pin(name))
]

// --- Helper function to showcase the colors ---
#let color-box(name, clr) = [
  #box(fill: clr, width: 20pt, height: 20pt, radius: 4pt, baseline: 4pt)
  #strong(name)
]

#let cnt(content) = align(center, content)
#let cnt-diagram(..args) = cnt(diagram(..args))

== Palette Preview

#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  row-gutter: 15pt,
  color-box("charcoal", charcoal), color-box("navy", navy), color-box("maroon", maroon), color-box("forest", forest),

  color-box("crimson", crimson),
  color-box("royal", royal),
  color-box("emerald", emerald),
  color-box("amethyst", amethyst),

  color-box("burnt-orange", burnt-orange),
  color-box("teal", teal),
  color-box("magenta", magenta),
  color-box("ochre", ochre),

  color-box("slate", slate), color-box("plum", plum), color-box("olive", olive), color-box("chocolate", chocolate),

  color-box("vivid-red", vivid-red),
  color-box("vivid-orange", vivid-orange),
  color-box("vivid-yellow", vivid-yellow),
  color-box("vivid-green", vivid-green),

  color-box("cyan", cyan),
  color-box("vivid-blue", vivid-blue),
  color-box("purple", purple),
  color-box("vivid-magenta", vivid-magenta),
)

// 용어: 한국어 뒤에 영어 원어를 작게 이탤릭으로. #term[정의역][domain] 처럼 쓴다.
#let term(ko, en) = [#ko#text(0.8em, font: "Liberation Serif", style: "italic")[#en]]

== CeTZ

#cetz.canvas({
  import cetz.draw: *

  circle((0, 0))
  line((0, 0), (1, 1))
})

#centered-slide()[
  #text(1.3em, weight: "semibold")[
    #ruby[diagram][그림]으로 배우는 #ruby[free category][자유 범주]와 #ruby[adjunction][수반쌍] 이야기
  ]

  \~ Abiria와 함께 배워요 \~

  #와정말요
]

== 화살표 화살표 화살표 화살표

#box(width: 100%)[
  #place(right)[
    #아그거
  ]

  세상 모든 것은 #eme[화살표]로 이루어져 있어요!

  #v(8pt)

  // https://q.uiver.app/#r=typst&q=WzAsMixbMCwwLCJcImRvbVwiIl0sWzIsMCwiXCJjb2RcIiJdLFswLDEsImYiXV0=
  #cnt-diagram({
    node((-1, 0), [#cri[$"dom"$]])
    node((1, 0), [#roy[$"cod"$]])
    edge((-1, 0), (1, 0), [#eme[$f$]], label-side: left)
  })

  #v(8pt)

  #eme[화살표]가 #cri[시작]하는 곳을 #cri[#term[정의역][domain]], #roy[끝]나는 곳을 #roy[#term[공역][codomain]]이라고 해요.

  #cri[정의역]과 #roy[공역]은 각 #eme[화살표]에 대해 #term[유일하게 존재][uniquely exists]해요.

  #cri[시작]과 #roy[끝]은 세상의 기초를 이루는 가장 중요한 개념이네요. 이 둘이 뒤집히면 #cya[#term[쌍대][dual]] 세상이 만들어져요.
]

== 가환하는 화살표

같은 목적지에 가는 서로 다른 길을 갔을 때, 그 결과가 같다면 화살표가 #pur[#term[가환][commute]]한다고 말해요.

#box(width: 100%)[
  #place(right + horizon)[
    #그런가
  ]

  // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJidWxsZXQiXSxbMSwwLCJidWxsZXQiXSxbMCwxLCJidWxsZXQiXSxbMSwxLCJidWxsZXQiXSxbMCwxLCIiLDAseyJjb2xvdXIiOlswLDYwLDYwXX1dLFsxLDMsIiIsMCx7ImNvbG91ciI6WzI0MCw2MCw2MF19XSxbMCwyLCIiLDIseyJjb2xvdXIiOlsxMjAsNjAsNjBdfV0sWzIsMywiIiwyLHsiY29sb3VyIjpbNjAsNjAsNjBdfV1d
  #cnt-diagram({
    node((0, -1), [$bullet$])
    node((1, -1), [$bullet$])
    node((0, 0), [$bullet$])
    node((1, 0), [$bullet$])
    edge((0, -1), (1, -1), stroke: crimson + 1.6pt)
    edge((1, -1), (1, 0), stroke: royal + 1.6pt)
    edge((0, -1), (0, 0), stroke: emerald + 1.6pt)
    edge((0, 0), (1, 0), stroke: ochre + 1.6pt)
  })
]

위 화살표들이 #pur[가환]한다는 건 #cri[빨간색] 다음 #roy[파란색]을 #term[합성][compose]했을 때, #eme[초록색] 다음 #och[노란색]을 합성한 것과 같다는 말이네요!

== 가환하는 다이어그램의 예시

함수 $#eme[$f$] : #cri[$G$] -> #roy[$H$]$가 #term[군][group] #cri[$(G, dot_G)$]에서 #roy[$(H, dot_H)$]로 가는 #eme[#term[군 준동형 사상][group homomorphism]]이라는 말은 아래 #ame[다이어그램]이 #pur[가환]한다는 말이겠네요!

#box(width: 100%)[
  #place(left + horizon)[
    #text(0.8em)[
      $forall x, y in G #linebreak() #eme[$f$] (x #cri[$dot_G$] y) = #eme[$f$] (x) #roy[$dot_H$] #eme[$f$] (y)$
    ]
  ]

  #place(center + horizon)[
    #듀
  ]

  #cnt[
    #scale(x: 80%, y: 80%, reflow: true)[
      // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJHIHRpbWVzIEciXSxbMiwwLCJIIHRpbWVzIEgiXSxbMCwyLCJHIl0sWzIsMiwiSCJdLFswLDEsImYgdGltZXMgZiJdLFsxLDMsImRvdF9IIl0sWzAsMiwiZG90X0ciLDJdLFsyLDMsImYiLDJdXQ==
      #diagram(
        spacing: 2em,
        {
          node((-1, -1), [#cri[$G times G$]])
          node((1, -1), [#roy[$H times H$]])
          node((-1, 1), [#cri[$G$]])
          node((1, 1), [#roy[$H$]])
          edge((-1, -1), (1, -1), [#eme[$f times f$]], label-side: left, stroke: emerald)
          edge((-1, -1), (-1, 1), [#cri[$dot_G$]], label-side: right, stroke: crimson)
          edge((1, -1), (1, 1), [#roy[$dot_H$]], label-side: left, stroke: royal)
          edge((-1, 1), (1, 1), [#eme[$f$]], label-side: right, stroke: emerald)
        },
      )
    ]
  ]
]

화살표 덩어리를 앞으로 #ame[#term[다이어그램][diagram]]이라고 불러요.

== Quiver

#ame[화살표 덩어리]들은 #term[유향 그래프][directed graph]의 일종으로 볼 수 있어요. 이를 #ame[quiver]라고 불러요.

#v(12pt)

$
  mark(Q, tag: #<Q>, color: amethyst) = (mark(V, tag: #<V>, color: magenta), mark(E, tag: #<E>, color: emerald), mark(s, tag: #<s>, color: crimson), mark(t, tag: #<t>, color: royal))
  #annot(<Q>, pos: top)[quiver]
  #annot(<V>, dx: -10em, dy: 1em, leader-connect: "elbow")[#term[정점][vertex]의 집합]
  #annot(<E>, dx: -4em, dy: 3em, leader-connect: "elbow")[#term[간선][edge]의 집합]
  #annot(<s>, dx: 6em, dy: 3em, leader-connect: "elbow")[출발 정점 할당 함수 $s : E -> V$]
  #annot(<t>, dx: 8em, dy: 1em, leader-connect: "elbow")[도착 정점 할당 함수 $t : E -> V$]
$

#v(100pt)

각 #eme[화살표]는 #eme[간선]이 되고, 각 #eme[화살표]의 #cri[정의역]과 #roy[공역]은 각각 #cri[출발 정점 할당 함수 $s$]와 #roy[도착 정점 할당 함수 $t$]로 나타낼 수 있겠네요!

== Quiver와 화살표

왜 #cri[$s$]와 #roy[$t$]가 #eme[간선]에 #mag[정점]을 대응시키는 함수인지 알아볼까요?

#box(width: 100%)[
  #place(left + horizon)[
    #메롱
  ]

  #cnt[
    // https://q.uiver.app/#r=typst&q=WzAsMixbMCwwLCJcImRvbVwiIl0sWzIsMCwiXCJjb2RcIiJdLFswLDEsImYiXV0=
    #diagram({
      node((-1, 0), [$mark("dom"(f), tag: #<dom>, color: crimson)$])
      node((1, 0), [$mark("cod"(f), tag: #<cod>, color: royal)$])
      edge((-1, 0), (1, 0), [#eme[$f$]], label-side: left)
    })

    #annot(<dom>, pos: bottom + left)[#box(width: 10em)[화살표 $f$의 시작]]
    #annot(<cod>, pos: bottom + right)[#box(width: 10em)[화살표 $f$의 끝]]

    // https://q.uiver.app/#r=typst&q=WzAsMixbMCwwLCJcImRvbVwiIl0sWzIsMCwiXCJjb2RcIiJdLFswLDEsImYiXV0=
    #diagram({
      node((-1, 0), [$mark(s(f), tag: #<s>, color: crimson)$])
      node((1, 0), [$mark(t(f), tag: #<t>, color: royal)$])
      edge((-1, 0), (1, 0), [$mark(f, tag: #<f>, color: emerald)$], label-side: left)
    })

    #annot(<f>, pos: top)[간선]
    #annot(<s>, pos: bottom + left)[#box(width: 10em)[간선 $f$의 출발 정점]]
    #annot(<t>, pos: bottom + right)[#box(width: 10em)[간선 $f$의 도착 정점]]
  ]
]

#v(-8pt)

아까 본 #cri[정의역], #roy[공역]이랑 똑같이 생겼네요!

== 반대 quiver

#cya[#term[반대 quiver][opposite quiver]]는 모든 #eme[간선]의 방향이 #cya[뒤집힌] quiver에요.

#grid(
  columns: (1fr, 1fr),
  align: (horizon + center, top + left),
)[
  #diagram({
    node(
      enclose: ((-1, -1), (1, -1)),
      align(left, move(dx: -2.5em, ame[$Q$])),
      extrude: 2,
      stroke: (paint: amethyst.lighten(80%), thickness: 2pt, dash: "dashed"),
    )
    node(
      enclose: ((-1, 1), (1, 1)),
      align(left, move(dx: -2.5em, cya[$Q^"op"$])),
      extrude: 2,
      stroke: (paint: cyan.lighten(80%), thickness: 2pt, dash: "dashed"),
    )

    node((-1, -1), cri[$A$])
    node((1, -1), roy[$B$])
    node((-1, 1), roy[$A$])
    node((1, 1), cri[$B$])

    edge((-1, -1), (1, -1), eme[$f$], stroke: emerald)
    edge((1, 1), (-1, 1), cya[$f^"op"$], label-side: left, stroke: cyan)

    fletcher.edge((-1, -1), (1, 1), cri[$"dom"(f)$], stroke: crimson, label-side: right, label-pos: 10%, "<..>")
    fletcher.edge((1, -1), (-1, 1), roy[$"cod"(f)$], stroke: royal, label-side: left, label-pos: 10%, "<..>")
  })
][
  quiver $Q$에서 #eme[$f$]가 #cri[$A$]에서 #cri[출발]해 #roy[$B$]에 #roy[도착]하는 간선이라면,

  #cnt(물음표)

  #cya[반대 quiver $Q^"op"$]에서는 #roy[$B$]에서 #cri[출발]해 #cri[$A$]로 #roy[끝]나는 간선 #cya[$f^"op"$]가 되어요.
]

#pagebreak()

즉, #cya[반대 quiver]에서는 각 #eme[간선]의 #cri[시작 정점]과 #roy[끝 정점]이 서로 정확하게 #cya[뒤바뀌어요].

$
  #ame[$Q$] = (
    #mag[$V$],
    #eme[$E$],
    #anc("s", pos: bottom + center, cri[$s$]),
    #anc("t", pos: bottom + center, roy[$t$])
  )
$

#v(2em)

$
  #cya[$Q^"op"$] = (
    #mag[$V$],
    #eme[$E$],
    #anc("t-op", pos: top + center, roy[$t$]),
    #anc("s-op", pos: top + center, cri[$s$])
  )
$

#pinit-fletcher-edge(
  fletcher,
  "s",
  end: "s-op",
  (0, 0),
  (1, 1),
  [#cri[시작]이 #roy[끝]으로],
  "->",
  stroke: crimson,
  label-size: 0.6em,
)

#pinit-fletcher-edge(
  fletcher,
  "t",
  end: "t-op",
  (0, 0),
  (-1, 1),
  [#roy[끝]이 #cri[시작]으로],
  "->",
  stroke: royal,
  label-size: 0.6em,
)

#ame[원래]의 #cri[시작 정점 할당 함수]를 #cya[새로운] #roy[끝 정점 할당 함수]로 쓰고, #ame[원래]의 #roy[끝 정점 할당 함수]를 #cya[새] #cri[시작 정점 할당 함수]로 쓰면 #cya[반대 quiver]가 뚝딱이네요!

== Quiver 준동형 사상

#wrap-content(
  image("./img/quiver-morph-ppap.png", width: 10cm),
  [
    #ame[quiver]는 화살표 덩어리지만, #eme[quiver들 간 화살표]도 생각해 볼 수 있지요!

    두 quiver들 간 #term[구조를 보존][preserves structure]하는 #eme[화살표]를 #eme[#term[quiver 준동형 사상][quiver homomorphism]]이라고 불러요.

    quiver 준동형 사상 $f$는 #mag[정점]의 대응 #mag[$f_V$]와 #eme[간선]의 대응 #eme[$f_E$]로 이루어져요.
  ],
  align: right,
)

== 다이어그램으로 보는 quiver 준동형 사상

#ame[quiver] $Q = (V, E, s, t)$와 $Q' = (V', E', s', t')$에 대해 #mag[정점]의 함수 #mag[$f_V : V -> V'$], #eme[간선]의 함수 #eme[$f_E : E -> E'$]를 생각했을 때, $(#mag[$f_V$], #eme[$f_E$]) : Q -> Q'$가 quiver 준동형 사상이라는 것은 아래 다이어그램이 가환한다는 뜻이에요!

#box(width: 100%)[
  #place(right + horizon)[
    #리얼이가
  ]

  // https://q.uiver.app/#r=typst&q=WzAsNixbMCwwLCJWIl0sWzEsMCwiRSJdLFswLDEsIlYnIl0sWzEsMSwiRSciXSxbMiwwLCJWIl0sWzIsMSwiViciXSxbMSw0LCJ0Il0sWzEsMCwicyIsMl0sWzEsMywiZl9FIl0sWzMsMiwicyciXSxbMyw1LCJ0JyIsMl0sWzQsNSwiZl9WIl0sWzAsMiwiZl9WIiwyXV0=
  #cnt-diagram({
    node((-1, 0), [#mag[$V$]])
    node((0, 0), [#eme[$E$]])
    node((-1, 1), [#mag[$V'$]])
    node((0, 1), [#eme[$E'$]])
    node((1, 0), [#mag[$V$]])
    node((1, 1), [#mag[$V'$]])
    edge((0, 0), (1, 0), [#roy[$t$]], label-side: left, stroke: royal)
    edge((0, 0), (-1, 0), [#cri[$s$]], label-side: right, stroke: crimson)
    edge((0, 0), (0, 1), [#eme[$f_E$]], label-side: left, stroke: emerald)
    edge((0, 1), (-1, 1), [#cri[$s'$]], label-side: left, stroke: crimson)
    edge((0, 1), (1, 1), [#roy[$t'$]], label-side: right, stroke: royal)
    edge((1, 0), (1, 1), [#mag[$f_V$]], label-side: left, stroke: magenta)
    edge((-1, 0), (-1, 1), [#mag[$f_V$]], label-side: right, stroke: magenta)
  })
]

== quiver 준동형 사상이 보존하는 정보

#box(width: 100%)[
  #place(left + horizon)[
    #진짜에요
  ]

  quiver 준동형 사상은 #eme[간선]의 #cri[시작]과 #roy[끝]을 보존해요!

  // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJBIl0sWzEsMCwiQiJdLFswLDEsImZfViAoQSkiXSxbMSwxLCJmX1YgKEIpIl0sWzAsMSwiZSJdLFsyLDMsImZfRSAoZSkiLDJdLFswLDIsIiIsMix7InN0eWxlIjp7ImJvZHkiOnsibmFtZSI6ImRhc2hlZCJ9fX1dLFsxLDMsIiIsMCx7InN0eWxlIjp7ImJvZHkiOnsibmFtZSI6ImRhc2hlZCJ9fX1dXQ==
  #cnt-diagram({
    node((-1, -1), [#cri[$A$]])
    node((0, -1), [#roy[$B$]])
    node((-1, 0), [#cri[$f_V (A)$]])
    node((0, 0), [#roy[$f_V (B)$]])
    edge((-1, -1), (0, -1), [#eme[$e$]], label-side: left, stroke: emerald, name: <e>)
    edge((-1, 0), (0, 0), [#eme[$f_E (e)$]], label-side: right, stroke: emerald, name: <ee>)
    fletcher.edge((-1, -1), (-1, 0), [#mag[$f_V$]], label-side: right, stroke: magenta, "~>")
    fletcher.edge((0, -1), (0, 0), [#mag[$f_V$]], label-side: left, stroke: magenta, "~>")
    fletcher.edge(
      (rel: (0pt, -8pt), to: <e>),
      (rel: (0pt, +8pt), to: <ee>),
      [#eme[$f_E$]],
      label-side: left,
      stroke: emerald,
      "=>",
    )
  })

  #eme[$e$]가 #mag[정점] #cri[$A$]에서 시작해 #roy[$B$]로 끝나는 #eme[간선]이라면, #eme[$f_E (e)$]의 #cri[시작]은 #cri[$f_V (A)$]이고, #roy[끝]은 #roy[$f_V (B)$]가 돼요.
]

== quiver 준동형 사상의 합성

#wrap-top-bottom(
  // https://q.uiver.app/#r=typst&q=WzAsOSxbMCwwLCJWIl0sWzEsMCwiRSJdLFsyLDAsIlYiXSxbMiwxLCJWJyJdLFsxLDEsIkUnIl0sWzAsMSwiViciXSxbMCwyLCJWJyciXSxbMSwyLCJFJyciXSxbMiwyLCJWJyciXSxbMiwzLCJmX1YiXSxbMyw4LCJmJ19WIl0sWzAsNSwiZl9WIiwyXSxbNSw2LCJmJ19WIiwyXSxbMSw0LCJmX0UiXSxbNCw3LCJmJ19FIl0sWzEsMCwicyIsMl0sWzEsMiwidCJdLFs0LDMsInQnIl0sWzQsNSwicyciLDJdLFs3LDYsInMnIl0sWzcsOCwidCciLDJdXQ==
  diagram({
    node((-1, -1), [#mag[$V$]])
    node((0, -1), [#eme[$E$]])
    node((1, -1), [#mag[$V$]])
    node((1, 0), [#mag[$V'$]])
    node((0, 0), [#eme[$E'$]])
    node((-1, 0), [#mag[$V'$]])
    node((-1, 1), [#mag[$V''$]])
    node((0, 1), [#eme[$E''$]])
    node((1, 1), [#mag[$V''$]])
    edge((1, -1), (1, 0), [#mag[$f_V$]], label-side: left, stroke: magenta)
    edge((1, 0), (1, 1), [#mag[$f'_V$]], label-side: left, stroke: magenta)
    edge((-1, -1), (-1, 0), [#mag[$f_V$]], label-side: right, stroke: magenta)
    edge((-1, 0), (-1, 1), [#mag[$f'_V$]], label-side: right, stroke: magenta)
    edge((0, -1), (0, 0), [#eme[$f_E$]], label-side: left, stroke: emerald)
    edge((0, 0), (0, 1), [#eme[$f'_E$]], label-side: left, stroke: emerald)
    edge((0, -1), (-1, -1), [#cri[$s$]], label-side: right, stroke: crimson)
    edge((0, -1), (1, -1), [#roy[$t$]], label-side: left, stroke: royal)
    edge((0, 0), (1, 0), [#roy[$t'$]], label-side: left, stroke: royal)
    edge((0, 0), (-1, 0), [#cri[$s'$]], label-side: right, stroke: crimson)
    edge((0, 1), (-1, 1), [#cri[$s'$]], label-side: left, stroke: crimson)
    edge((0, 1), (1, 1), [#roy[$t'$]], label-side: right, stroke: royal)
  }),
  box(inset: 6pt, 좋은비유네요),
  [
    두 quiver 준동형 사상 $(#mag[$f_V$], #eme[$f_E$])$, $(#mag[$f'_V$], #eme[$f'_E$])$의 #bur[#term[합성][composition]]은 각 함수끼리 #bur[합성]한 $(#mag[$f'_V compose f_V$], #eme[$f'_E compose f_E$])$로 정의돼요.

    안쪽의 사각형이 가환하니 바깥 사각형도 가환해요. 즉, 두 quiver 준동형 사상의 #bur[합성]은 또다시 quiver 준동형 사상이네요!
  ],
)

== 반변 quiver 준동형 사상

quiver 준동형 사상은 #eme[간선]의 #cri[시작]과 #roy[끝]을 보존하지요. 이 순서를 #cya[뒤집은] 경우를 #cya[#term[반변 quiver 준동형 사상][contravariant quiver homomorphism]]이라고 해요.

#grid(columns: (1fr, 1fr))[
  // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJBIl0sWzEsMCwiQiJdLFswLDEsImZfViAoQSkiXSxbMSwxLCJmX1YgKEIpIl0sWzAsMSwiZSJdLFsyLDMsImZfRSAoZSkiLDJdLFswLDIsIiIsMix7InN0eWxlIjp7ImJvZHkiOnsibmFtZSI6ImRhc2hlZCJ9fX1dLFsxLDMsIiIsMCx7InN0eWxlIjp7ImJvZHkiOnsibmFtZSI6ImRhc2hlZCJ9fX1dXQ==
  #cnt-diagram({
    node((-1, -1), [#cri[$A$]])
    node((0, -1), [#roy[$B$]])
    node((-1, 0), [#roy[$f_V (B)$]])
    node((0, 0), [#cri[$f_V (A)$]])
    edge((-1, -1), (0, -1), [#eme[$e$]], label-side: left, stroke: emerald, name: <e>)
    edge((-1, 0), (0, 0), [#eme[$f_E (e)$]], label-side: right, stroke: emerald, name: <ee>)
    fletcher.edge((-1, -1), (-1, 0), [#mag[$f_V$]], label-side: right, stroke: magenta, "~>")
    fletcher.edge((0, -1), (0, 0), [#mag[$f_V$]], label-side: left, stroke: magenta, "~>")
    fletcher.edge(
      (rel: (0pt, -8pt), to: <e>),
      (rel: (0pt, +8pt), to: <ee>),
      [#eme[$f_E$]],
      label-side: left,
      stroke: emerald,
      "=>",
    )
  })
][
  #wrap-content(align: left, box(inset: 6pt, 힝힝힝))[
    $f$가 반변일 때 #eme[$e$]가 #mag[정점] #cri[$A$]에서 시작해 #roy[$B$]로 끝나는 #eme[간선]이라면,
    \
    \
    #eme[$f_E (e)$]의 #cri[시작]은 #roy[$f_V (B)$]이고, #roy[끝]은 #cri[$f_V (A)$]가 되겠네요.
  ]
]

== 범주

#pur[#term[범주][category]]는 #eme[#term[사상][morphism]]의 #bur[#term[합성][composition]]을 갖춘 #ame[quiver]를 말해요.

#v(12pt)

$
  mark(C, tag: #<C>, color: purple) = (mark("Ob", tag: #<Ob>, color: magenta), mark("Mor", tag: #<Mor>, color: emerald), mark("dom", tag: #<dom>, color: crimson), mark("cod", tag: #<cod>, color: royal), mark(1, tag: #<1>, color: slate), mark(compose, tag: #<o>, color: #burnt-orange))
  #annot(<C>, pos: top)[#term[범주][category]]
  #annot(<Ob>, dx: -10em, dy: 1em, leader-connect: "elbow")[#term[대상][object]의 집합]
  #annot(<Mor>, dx: -10em, dy: 3em, leader-connect: "elbow")[#term[사상][morphism]의 집합]
  #annot(<dom>, dx: -10em, dy: 5em, leader-connect: "elbow")[#term[정의역][domain] 할당 함수 $"dom" : "Mor" -> "Ob"$]
  #annot(<cod>, dx: -10em, dy: 7em, leader-connect: "elbow")[#term[공역][codomain] 할당 함수 $"dom" : "Mor" -> "Ob"$]
  #annot(<1>, dx: 6em, dy: 7em, leader-connect: "elbow")[#term[항등 사상][identity morphism] #linebreak() 할당 함수 $1 : "Ob" -> "Mor"$]
  #annot(<o>, dx: 4em, dy: 3em, leader-connect: "elbow")[#term[합성][composition] 부분 함수 #linebreak() $compose : "Mor" times "Mor" -> "Mor"$]
$

== 범주도 quiver야 quiver!

#eme[#term[간선][edge]]에서 #eme[#term[사상][morphism]] 등으로 용어가 조금 바뀌었지만, 우리가 잘 아는 #ame[quiver]랑 구조가 똑같아요.

#v(32pt)

#place(bottom + right)[
  #헉
]

#cnt[
  // https://q.uiver.app/#r=typst&q=WzAsMixbMCwwLCJidWxsZXQiXSxbMiwwLCJidWxsZXQiXSxbMCwxLCJmIl1d
  #diagram({
    node((-1, 0), [$mark(mark(bullet, tag: #<dom>, color: crimson), tag: #<ob1>, color: magenta)$])
    node((1, 0), [$mark(mark(bullet, tag: #<cod>, color: royal), tag: #<ob2>, color: magenta)$])
    edge((-1, 0), (1, 0), [$mark(f, tag: #<f>, color: emerald)$], label-side: left)
  })

  #annot(<f>, pos: top, dy: -1em)[#box(width: 14em)[#term[사상][morphism] $"Mor"$ = #term[간선][edge] $E$]]

  #annot(<dom>, pos: bottom + left, dx: -2em)[#box[사상 $f$의 정의역 $"dom"(f)$] #box[\= 간선 $f$의 출발 정점 $s(f)$]]
  #annot(<cod>, pos: bottom + right, dx: 2em)[#box[사상 $f$의 공역 $"cod"(f)$] #box[\= 간선 $f$의 도착 정점 $t(f)$]]

  #annot((<ob1>, <ob2>), pos: bottom + right, dy: 3em)[#box(
    width: 12em,
  )[#term[대상][object] $"Ob"$ \= #term[정점][vertex] $V$]]

  #v(-100pt)
]

== 사상의 합성

#pur[범주]에서 #eme[#term[사상][morphism]]의 #bur[#term[합성][composition]]이란, #roy[끝]과 #cri[시작]이 겹치는 두 #eme[화살표]를 하나의 #eme[화살표]로 만들어주는 #bur[#term[대응][partial function]]이에요.

#box(width: 100%)[
  #place(bottom)[
    #몰라
  ]

  // https://q.uiver.app/#r=typst&q=WzAsNSxbMCwwLCJidWxsZXQiXSxbMSwwLCJidWxsZXQiXSxbMiwwLCJidWxsZXQiXSxbMCwxLCJidWxsZXQiXSxbMiwxLCJidWxsZXQiXSxbMCwxLCJmIl0sWzEsMiwiZyJdLFszLDQsImcgY29tcG9zZSBmIl1d
  #cnt-diagram({
    node((-1, -1), [$bullet$])
    node((0, -1), [$bullet$])
    node((1, -1), [$bullet$])
    node((-1, 0), [$bullet$])
    node((1, 0), [$bullet$])
    edge((-1, -1), (0, -1), [#cri[$f$]], label-side: left, stroke: crimson)
    edge((0, -1), (1, -1), [#roy[$g$]], label-side: left, stroke: royal)
    split-edge(
      (-1, 0),
      (1, 0),
      crimson,
      royal,
      [$#roy[$g$] #bur[$compose$] #cri[$f$]$],
      label-side: left,
    )

    fletcher.edge((-1, -1), (-1, 0), "=")
    fletcher.edge((1, -1), (1, 0), "=")
  })
]

#roy[끝]과 #cri[시작]이 겹쳐야 한다는 조건이 있어 함수는 아니네요.

== 범주 내 합성의 결합성

좋은 #pur[범주]가 되려면, #bur[#term[합성][composition]]이 정의되는 상황에서 #term[결합법칙][associativity]을 만족해야 해요.

#box(width: 100%)[
  #place(right + top)[
    #에엣
  ]

  // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJidWxsZXQiXSxbMSwwLCJidWxsZXQiXSxbMSwxLCJidWxsZXQiXSxbMiwxLCJidWxsZXQiXSxbMCwxLCJmIl0sWzEsMywiaCBjb21wb3NlIGciXSxbMCwyLCJnIGNvbXBvc2UgZiIsMl0sWzIsMywiaCIsMl0sWzEsMiwiZyIsMV1d
  #cnt-diagram({
    node((-1, 0), [$bullet$])
    node((0, 0), [$bullet$])
    node((0, 1), [$bullet$])
    node((1, 1), [$bullet$])
    edge((-1, 0), (0, 0), [#cri[$f$]], label-side: left, stroke: crimson)
    split-edge(
      (0, 0),
      (1, 1),
      royal,
      emerald,
      [$#eme[$h$] #bur[$compose$] #roy[$g$]$],
      label-side: left,
    )
    split-edge(
      (-1, 0),
      (0, 1),
      crimson,
      royal,
      [$#roy[$g$] #bur[$compose$] #cri[$f$]$],
      label-side: right,
    )
    edge((0, 1), (1, 1), [#eme[$h$]], label-side: right, stroke: emerald)
    edge((0, 0), (0, 1), [#roy[$g$]], label-side: center, stroke: royal)
  })
]

위 #ame[다이어그램]이 #pur[가환]한다는 말로 대신할 수 있겠네요!

== 항등 사상

모든 #mag[대상]은 #sla[#term[항등 사상][identity morphism]]이라는 #eme[사상]을 가져야 해요.

#box(width: 100%)[
  #place(left + horizon)[
    #허어
  ]

  // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJidWxsZXQiXSxbMiwxLCJidWxsZXQiXSxbMSwwLCJBIl0sWzEsMSwiQSJdLFsyLDMsIjFfQSIsMV0sWzAsMiwiZiJdLFswLDMsImYiLDJdLFszLDEsImciLDJdLFsyLDEsImciXV0=
  #cnt-diagram({
    node((-1, 0), [$bullet$])
    node((1, 1), [$bullet$])
    node((0, 0), [#mag[$A$]])
    node((0, 1), [#mag[$A$]])
    edge((0, 0), (0, 1), [#sla[$1_A$]], label-side: center, stroke: slate)
    edge((-1, 0), (0, 0), [#cri[$f$]], label-side: left, stroke: crimson)
    edge((-1, 0), (0, 1), [#cri[$f$]], label-side: right, stroke: crimson)
    edge((0, 1), (1, 1), [#roy[$g$]], label-side: right, stroke: royal)
    edge((0, 0), (1, 1), [#roy[$g$]], label-side: left, stroke: royal)
  })
]

#mag[대상 $A$]의 #sla[항등 사상 $1_A$]는 위 #ame[다이어그램]을 #pur[가환]하게 만드는 #eme[사상]이에요.

== 범주의 예시: 모노이드

#pur[범주]의 예시를 살펴볼까요? #term[모노이드][monoid]는 #mag[대상]이 하나뿐인 #pur[범주]에요.

#box(width: 100%)[
  #v(16pt)

  #place(horizon + right, 흡)

  // https://q.uiver.app/#r=typst&q=WzAsMSxbMCwwLCJidWxsZXQiXSxbMCwwLCJhIiwwLHsiYW5nbGUiOi05MH1dLFswLDAsImIiLDAseyJhbmdsZSI6OTB9XV0=
  #cnt-diagram({
    node((0, 0), [#mag[$bullet$]])
    edge(
      (0, 0),
      (0, 0),
      [#eme[$a$]],
      label-side: left,
      stroke: emerald,
      bend: 140deg,
      loop-angle: 180deg,
    )
    edge(
      (0, 0),
      (0, 0),
      [#eme[$b$]],
      label-side: left,
      stroke: emerald,
      bend: 140deg,
      loop-angle: 0deg,
    )
  })

  #v(16pt)
]

집합 #eme[$M$] 위 #sla[$e$]를 #sla[#term[항등원][identity]]으로 가지는 #bur[#term[이항 연산][binary operation] $dot$ ]이 부여된 모노이드는 #pur[범주] $(#mag[${ bullet }$], #eme[$M$], #cri[$0_bullet$], #roy[$0_bullet$], #sla[$e$], #bur[$dot$])$로 나타낼 수 있어요. 여기서 $0_bullet$은 모든 #eme[사상]을 #mag[$bullet$]에 대응시키는 상수함수에요.

#eme[$a$]와 #eme[$b$]의 #term[연산][operation] $#eme[$a$] #bur[$dot$] #eme[$b$]$는 #bur[#term[합성][composition]] $#eme[$b$] #bur[$compose$] #eme[$a$]$로 나타낼 수 있겠네요.

== 범주의 예시: Quiv

모든 #mag[quiver]들은 #eme[quiver 준동형 사상]과 함께 #pur[범주]를 이뤄요! 이 #pur[범주]를 #ame[$bold("Quiv")$]라고 부를게요.

#wrap-content(
  stack(
    dir: ltr,
    spacing: 1.6cm,
    뭣,
    {
      v(8pt)

      // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJRIl0sWzEsMCwiUSciXSxbMCwxLCJRIl0sWzEsMSwiUSJdLFswLDEsIihmX1YsIGZfRSkiXSxbMiwzLCIoMSwgMSkiLDJdXQ==
      diagram({
        node((-1, 0), [$mark(#text(crimson, $Q$), tag: #<q1>)$])
        node((0, 0), [$mark(#text(royal, $Q'$), tag: #<q2>)$])
        node((-1, 1), [$mark(#text(crimson, $Q$), tag: #<q3>)$])
        node((0, 1), [$mark(#text(royal, $Q$), tag: #<q4>)$])
        edge((-1, 0), (0, 0), [$mark((f_V, f_E), tag: #<f>, color: emerald)$], label-side: left, stroke: emerald)
        edge((-1, 1), (0, 1), [$mark((1, 1), tag: #<1>, color: slate)$], label-side: right, stroke: slate)
      })
      annot((<q1>, <q2>, <q3>, <q4>), dy: 1em, dx: 1.4em, leader-stroke: magenta)[#mag[#box(
        width: 6em,
      )[대상 = quiver]]]
      annot(<f>, pos: top)[#eme[사상]]
      annot(<1>)[#sla[#box(width: 4em)[항등 사상]]]
    },
  ),
  [
    #ame[$bold("Quiv")$]의 #mag[대상]은 모든 #mag[quiver]들이고, #eme[사상]은 #mag[quiver]들 간 #eme[quiver 준동형 사상]이에요.

    #sla[항등 사상]은 #sla[#term[항등함수][identity function]]로만 이루어진 #sla[$(1_V, 1_E)$]가 되겠지요!
  ],
  align: left,
)

== 함자

#wrap-content(
  image("./img/functor-ppap.png", width: 10cm),
  [
    모든 #pur[범주]는 럭키 #ame[quiver]에 지나지 않아요.

    당연히 #pur[범주]들도 #eme[quiver 준동형 사상]을 가지지요. 다만, 이중 #pur[범주]의 #eme[사상]의 #bur[합성] 구조를 #term[보존][preserves]하는 특별한 #eme[quiver 준동형 사상]을 #eme[#term[함자][functor]]라고 불러요!

    #eme[quiver 준동형 사상]이니 #eme[함자 $F$]는 #mag[대상]의 대응 #mag[$F_"Ob"$]와 #eme[사상]의 대응 #eme[$F_"Mor"$]로 이루어지겠군요.
  ],
  align: right,
)

== 함자가 보존하는 성질

#eme[함자]는 #pur[범주]의 #sla[항등 사상]을 보존해요.

#grid(
  columns: (1fr, 1fr),
  align: (center, left)
)[
  // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJcIk9iXCJfQyJdLFsxLDAsIlwiTW9yXCJfQyJdLFswLDEsIlwiT2JcIl9EIl0sWzEsMSwiXCJNb3JcIl9EIl0sWzAsMSwiMV9DIl0sWzEsMywiRl9cIk1vclwiIl0sWzIsMywiMV9EIiwyXSxbMCwyLCJGX1wiT2JcIiIsMl1d
  #diagram({
    node((0, 0), [$"Ob"_C$])
    node((1, 0), [$"Mor"_C$])
    node((0, 1), [$"Ob"_D$])
    node((1, 1), [$"Mor"_D$])
    edge((0, 0), (1, 0), [$1_C$], label-side: left)
    edge((1, 0), (1, 1), [$F_"Mor"$], label-side: left)
    edge((0, 1), (1, 1), [$1_D$], label-side: right)
    edge((0, 0), (0, 1), [$F_"Ob"$], label-side: right)
  })
][
  #wrap-content(box(inset: 6pt, 에휴쓰), align: bottom + right)[
    $F$가 범주 $C$에서 $D$로 가는 함자일 때, $C$에서 대상 $A$의 항등 사상이라면 $F$에 의해 대응된 결과도 $F_"Ob" (A)$의 항등 사상이라는 소리지요.
    \
    즉, 왼쪽 다이어그램이 가환하겠네요!
  ]
]

== Quiver의 경로

#box(width: 100%)[
  #place(horizon + right, 얼탱)

  quiver 내 #eme[#term[간선][edge]]들을 차례로 이어붙힌 #term[열][sequence]을 #eme[#term[경로][path]]라고 해요.

  #v(20pt)

  // https://q.uiver.app/#r=typst&q=WzAsNSxbMCwwLCJidWxsZXQiXSxbMSwwLCJidWxsZXQiXSxbMiwwLCJidWxsZXQiXSxbMywwLCJidWxsZXQiXSxbNCwwLCJidWxsZXQiXSxbMCwxXSxbMSwyXSxbMiwzXSxbMyw0XV0=
  #cnt-diagram({
    node((-2, 0), mag[$bullet$])
    node((-1, 0), mag[$bullet$])
    node((0, 0), mag[$bullet$])
    node((1, 0), mag[$bullet$])
    node((2, 0), mag[$bullet$])
    edge((-2, 0), (-1, 0), stroke: emerald)
    edge((-1, 0), (0, 0), stroke: emerald)
    edge((0, 0), (1, 0), stroke: emerald)
    edge((1, 0), (2, 0), stroke: emerald)
  })

  #v(20pt)

  위 경로는 길이가 $4$인 #eme[경로]에요. #eme[경로]는 #cri[시작]과 #roy[끝점]이 있지요.

  #v(20pt)

  #cnt-diagram({
    node((0, 0), mag[$bullet$])
  })

  #v(20pt)

  모든 #mag[정점]은 사실상 #sla[길이가 $0$]인 #eme[경로]에 #term[일대일][one-to-one]로 대응되겠군요.
]

== 경로의 합성 대수

#eme[#term[경로][path]] $#cri[$p$]$의 #roy[끝]과 경로 $#roy[$q$]$의 #cri[시작]이 같을 때, 둘을 차례로 이어붙여 새로운 #eme[경로] $#cri[$p$] #bur[$multimap.double$] #roy[$q$]$를 만들 수 있어요. 이를 #bur[#term[경로의 합성][path composition]]이라 불러요.

#v(12pt)

#box(width: 100%)[
  #place(horizon + left)[
    #ㄹㅇ
  ]

  #cnt-diagram(
    spacing: (1.5em, 2.6em),
    {
      let cr = text(rgb("#e7000b"), $bullet$)
      let cy = text(rgb("#efb100"), $bullet$)
      let cg = text(rgb("#00a63e"), $bullet$)
      let cb = text(rgb("#155dfc"), $bullet$)
      let cp = text(rgb("#9810fa"), $bullet$)

      // path p
      node((-1, -0.4), cri[$p$])
      node((-2, 0), cr)
      node((-1, 0), cy)
      node((0, 0), cg)
      edge((-2, 0), (-1, 0), stroke: crimson)
      edge((-1, 0), (0, 0), stroke: crimson)

      // node((0.5, 0), bur[$multimap.double$])

      // path q
      node((2, -0.4), roy[$q$])
      node((1, 0), cg)
      node((2, 0), cb)
      node((3, 0), cp)
      edge((1, 0), (2, 0), stroke: royal)
      edge((2, 0), (3, 0), stroke: royal)

      // composition p o-o q
      node((0.5, 0.6), [$#cri[$p$] #bur[$multimap.double$] #roy[$q$]$])
      node((-1.5, 1), cr)
      node((-0.5, 1), cy)
      node((0.5, 1), cg)
      node((1.5, 1), cb)
      node((2.5, 1), cp)
      edge((-1.5, 1), (-0.5, 1), stroke: crimson)
      edge((-0.5, 1), (0.5, 1), stroke: crimson)
      edge((0.5, 1), (1.5, 1), stroke: royal)
      edge((1.5, 1), (2.5, 1), stroke: royal)

      fletcher.edge((-1, 0.3), (-0.5, 0.7), "=>")
      fletcher.edge((2, 0.3), (1.5, 0.7), "=>")
    },
  )
]

#v(12pt)

#cri[시작]과 #roy[끝]이 같아야 합쳐진다니, #eme[사상]의 #bur[합성]을 너무 닮았네요!

== 자유 범주
