#import "@preview/touying:0.7.4": *
#import themes.simple: *
// #import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import "@preview/rubby:0.10.2": get-ruby
#import "@preview/mannot:0.3.3": annot, mark, markul
#import "@preview/wrap-it:0.1.1": wrap-content, wrap-top-bottom
#import "@local/fletcher:0.5.9" as fletcher: diagram, edge, node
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
#let plum = rgb("#4a154b")
#let olive = rgb("#556b2f")
#let chocolate = rgb("#5c3a21")

// edge는 거의 항상 화살표(->)를 그리므로 이를 기본값으로 둔다.
// 다른 화살촉(=, ~>, => 등)이나 화살촉 없는 선이 필요하면 원본 fletcher.edge를 쓴다.
#let edge = edge.with(marks: "->")

// 합성 화살표를 두 색으로 반씩 나눠 칠하기 (앞쪽 절반 a, 뒤쪽 절반 b)
// 그라데이션은 화살촉이 부분의 색을 따로 샘플링해 끝색이 어긋나므로,
// 중간점에서 두 개의 단색 화살표로 쪼개서 그린다. (화살촉은 뒤쪽 색 b)
#let split-edge(p, q, a, b, label, thickness: 0.8pt, ..opts) = {
  let m = p.zip(q).map(((x, y)) => (x + y) / 2)
  fletcher.edge(p, m, stroke: a + thickness)
  edge(m, q, label, stroke: b + thickness, label-pos: 0, ..opts)
}

// --- Helper function to showcase the colors ---
#let color-box(name, clr) = [
  #box(fill: clr, width: 20pt, height: 20pt, radius: 4pt, baseline: 4pt)
  #strong(name)
]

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
)

#let term(en, content) = [#content#text(0.8em, font: "Liberation Serif", style: "italic")[#en]]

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

  세상 모든 것은 #text(emerald)[화살표]로 이루어져 있어요!

  #v(8pt)

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsMixbMCwwLCJcImRvbVwiIl0sWzIsMCwiXCJjb2RcIiJdLFswLDEsImYiXV0=
    #diagram({
      node((-1, 0), [#text(crimson)[$"dom"$]])
      node((1, 0), [#text(royal)[$"cod"$]])
      edge((-1, 0), (1, 0), [#text(emerald)[$f$]], label-side: left)
    })
  ]

  #v(8pt)

  #text(emerald)[화살표]가 #text(crimson)[시작]하는 곳을 #text(crimson)[#term("domain")[정의역]], #text(royal)[끝]나는 곳을 #text(royal)[#term("codomain")[공역]]이라고 해요.

  #text(crimson)[정의역]과 #text(royal)[공역]은 각 #text(emerald)[화살표]에 대해 #term("uniquely exists")[유일하게 존재]해요.
]

== 가환하는 화살표

같은 목적지에 가는 서로 다른 길을 갔을 때, 그 결과가 같다면 화살표가 #term("commute")[가환]한다고 말해요.

#box(width: 100%)[
  #place(right + horizon)[
    #그런가
  ]

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJidWxsZXQiXSxbMSwwLCJidWxsZXQiXSxbMCwxLCJidWxsZXQiXSxbMSwxLCJidWxsZXQiXSxbMCwxLCIiLDAseyJjb2xvdXIiOlswLDYwLDYwXX1dLFsxLDMsIiIsMCx7ImNvbG91ciI6WzI0MCw2MCw2MF19XSxbMCwyLCIiLDIseyJjb2xvdXIiOlsxMjAsNjAsNjBdfV0sWzIsMywiIiwyLHsiY29sb3VyIjpbNjAsNjAsNjBdfV1d
    #diagram({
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
]

위 화살표들이 가환한다는 건 #text(crimson)[빨간색] 다음 #text(royal)[파란색]을 #term("compose")[합성]했을 때, #text(emerald)[초록색] 다음 #text(ochre)[노란색]을 합성한 것과 같다는 말이네요!

== 가환하는 다이어그램의 예시

함수 $#text(emerald)[$f$] : #text(crimson)[$G$] -> #text(royal)[$H$]$가 #term("group")[군] #text(crimson)[$(G, dot_G)$]에서 #text(royal)[$(H, dot_H)$]로 가는 #term("group homomorphism")[군 준동형 사상]이라는 말은 아래 다이어그램이 가환한다는 말이겠네요!

#box(width: 100%)[
  #place(left + horizon)[
    #text(0.8em)[
      $forall x, y in G #linebreak() #text(emerald)[$f$] (x #text(crimson)[$dot_G$] y) = #text(emerald)[$f$] (x) #text(royal)[$dot_H$] #text(emerald)[$f$] (y)$
    ]
  ]

  #place(center + horizon)[
    #듀
  ]

  #align(center)[
    #scale(x: 80%, y: 80%, reflow: true)[
      // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJHIHRpbWVzIEciXSxbMiwwLCJIIHRpbWVzIEgiXSxbMCwyLCJHIl0sWzIsMiwiSCJdLFswLDEsImYgdGltZXMgZiJdLFsxLDMsImRvdF9IIl0sWzAsMiwiZG90X0ciLDJdLFsyLDMsImYiLDJdXQ==
      #diagram(
        spacing: 2em,
        {
          node((-1, -1), [#text(crimson)[$G times G$]])
          node((1, -1), [#text(royal)[$H times H$]])
          node((-1, 1), [#text(crimson)[$G$]])
          node((1, 1), [#text(royal)[$H$]])
          edge((-1, -1), (1, -1), [#text(emerald)[$f times f$]], label-side: left, stroke: emerald)
          edge((-1, -1), (-1, 1), [#text(crimson)[$dot_G$]], label-side: right, stroke: crimson)
          edge((1, -1), (1, 1), [#text(royal)[$dot_H$]], label-side: left, stroke: royal)
          edge((-1, 1), (1, 1), [#text(emerald)[$f$]], label-side: right, stroke: emerald)
        },
      )
    ]
  ]
]

화살표 덩어리를 앞으로 #term("diagram")[다이어그램]이라고 불러요.

== Quiver

화살표 덩어리들은 #term("directed graph")[유향 그래프]의 일종으로 볼 수 있어요. 이를 quiver라고 불러요.

#v(12pt)

$
  mark(Q, tag: #<Q>, color: amethyst) = (mark(V, tag: #<V>, color: magenta), mark(E, tag: #<E>, color: emerald), mark(s, tag: #<s>, color: crimson), mark(t, tag: #<t>, color: royal))
  #annot(<Q>, pos: top)[quiver]
  #annot(<V>, dx: -10em, dy: 1em, leader-connect: "elbow")[#term("vertex")[정점]의 집합]
  #annot(<E>, dx: -4em, dy: 3em, leader-connect: "elbow")[#term("edge")[간선]의 집합]
  #annot(<s>, dx: 6em, dy: 3em, leader-connect: "elbow")[출발 정점 할당 함수 $s : E -> V$]
  #annot(<t>, dx: 8em, dy: 1em, leader-connect: "elbow")[도착 정점 할당 함수 $t : E -> V$]
$

#v(100pt)

각 #text(emerald)[화살표]는 #text(emerald)[간선]이 되고, 각 화살표의 #text(crimson)[정의역]과 #text(royal)[공역]은 각각 #text(crimson)[출발 정점 할당 함수 $s$]와 #text(royal)[도착 정점 할당 함수 $t$]로 나타낼 수 있겠네요!

== Quiver와 화살표

왜 #text(crimson)[$s$]와 #text(royal)[$t$]가 간선에 정점을 대응시키는 함수인지 알아볼까요?

#box(width: 100%)[
  #place(left + horizon)[
    #메롱
  ]

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsMixbMCwwLCJcImRvbVwiIl0sWzIsMCwiXCJjb2RcIiJdLFswLDEsImYiXV0=
    #diagram({
      node((-1, 0), [$mark("dom"(f), tag: #<dom>, color: crimson)$])
      node((1, 0), [$mark("cod"(f), tag: #<cod>, color: royal)$])
      edge((-1, 0), (1, 0), [#text(emerald)[$f$]], label-side: left)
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

아까 본 #text(crimson)[정의역], #text(royal)[공역]이랑 똑같이 생겼네요!

== Quiver 준동형 사상

#wrap-content(
  image("./img/quiver-morph-ppap.png", width: 10cm),
  [
    quiver는 화살표 덩어리지만, quiver들 간 화살표도 생각해 볼 수 있지요!

    두 quiver들 간 #term("preserves structure")[구조를 보존]하는 화살표를 #term("quiver homomorphism")[quiver 준동형 사상]이라고 불러요.

    quiver 준동형 사상 $f$는 #text(magenta)[정점]의 대응 #text(magenta)[$f_V$]와 #text(emerald)[간선]의 대응 #text(emerald)[$f_E$]로 이루어져요.
  ],
  align: right,
)

== 다이어그램으로 보는 quiver 준동형 사상

quiver $Q = (V, E, s, t)$와 $Q' = (V', E', s', t')$에 대해 정점의 함수 #text(magenta)[$f_V : V -> V'$], 간선의 함수 #text(emerald)[$f_E : E -> E'$]를 생각했을 때, $(#text(magenta)[$f_V$], #text(emerald)[$f_E$]) : Q -> Q'$가 quiver 준동형 사상이라는 것은 아래 다이어그램이 가환한다는 뜻이에요!

#box(width: 100%)[
  #place(right + horizon)[
    #리얼이가
  ]

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsNixbMCwwLCJWIl0sWzEsMCwiRSJdLFswLDEsIlYnIl0sWzEsMSwiRSciXSxbMiwwLCJWIl0sWzIsMSwiViciXSxbMSw0LCJ0Il0sWzEsMCwicyIsMl0sWzEsMywiZl9FIl0sWzMsMiwicyciXSxbMyw1LCJ0JyIsMl0sWzQsNSwiZl9WIl0sWzAsMiwiZl9WIiwyXV0=
    #diagram({
      node((-1, 0), [#text(magenta)[$V$]])
      node((0, 0), [#text(emerald)[$E$]])
      node((-1, 1), [#text(magenta)[$V'$]])
      node((0, 1), [#text(emerald)[$E'$]])
      node((1, 0), [#text(magenta)[$V$]])
      node((1, 1), [#text(magenta)[$V'$]])
      edge((0, 0), (1, 0), [#text(royal)[$t$]], label-side: left, stroke: royal)
      edge((0, 0), (-1, 0), [#text(crimson)[$s$]], label-side: right, stroke: crimson)
      edge((0, 0), (0, 1), [#text(emerald)[$f_E$]], label-side: left, stroke: emerald)
      edge((0, 1), (-1, 1), [#text(crimson)[$s'$]], label-side: left, stroke: crimson)
      edge((0, 1), (1, 1), [#text(royal)[$t'$]], label-side: right, stroke: royal)
      edge((1, 0), (1, 1), [#text(magenta)[$f_V$]], label-side: left, stroke: magenta)
      edge((-1, 0), (-1, 1), [#text(magenta)[$f_V$]], label-side: right, stroke: magenta)
    })
  ]
]

== quiver 준동형 사상이 보존하는 정보

#box(width: 100%)[
  #place(left + horizon)[
    #진짜에요
  ]

  quiver 준동형 사상은 #text(emerald)[간선]의 #text(crimson)[시작]과 #text(royal)[끝]을 보존해요!

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJBIl0sWzEsMCwiQiJdLFswLDEsImZfViAoQSkiXSxbMSwxLCJmX1YgKEIpIl0sWzAsMSwiZSJdLFsyLDMsImZfRSAoZSkiLDJdLFswLDIsIiIsMix7InN0eWxlIjp7ImJvZHkiOnsibmFtZSI6ImRhc2hlZCJ9fX1dLFsxLDMsIiIsMCx7InN0eWxlIjp7ImJvZHkiOnsibmFtZSI6ImRhc2hlZCJ9fX1dXQ==
    #diagram({
      node((-1, -1), [#text(crimson)[$A$]])
      node((0, -1), [#text(royal)[$B$]])
      node((-1, 0), [#text(crimson)[$f_V (A)$]])
      node((0, 0), [#text(royal)[$f_V (B)$]])
      edge((-1, -1), (0, -1), [#text(emerald)[$e$]], label-side: left, stroke: emerald, name: <e>)
      edge((-1, 0), (0, 0), [#text(emerald)[$f_E (e)$]], label-side: right, stroke: emerald, name: <ee>)
      fletcher.edge((-1, -1), (-1, 0), [#text(magenta)[$f_V$]], label-side: right, stroke: magenta, "~>")
      fletcher.edge((0, -1), (0, 0), [#text(magenta)[$f_V$]], label-side: left, stroke: magenta, "~>")
      fletcher.edge(
        (rel: (0pt, -8pt), to: <e>),
        (rel: (0pt, +8pt), to: <ee>),
        [#text(emerald)[$f_E$]],
        label-side: left,
        stroke: emerald,
        "=>",
      )
    })
  ]

  #text(emerald)[$e$]가 #text(magenta)[정점] #text(crimson)[$A$]에서 시작해 #text(royal)[$B$]로 끝나는 #text(emerald)[간선]이라면, #text(emerald)[$f_E (e)$]의 #text(crimson)[시작]은 #text(crimson)[$f_V (A)$]이고, #text(royal)[끝]은 #text(royal)[$f_V (B)$]가 돼요.
]

== quiver 준동형 사상의 합성

#wrap-top-bottom(
  // https://q.uiver.app/#r=typst&q=WzAsOSxbMCwwLCJWIl0sWzEsMCwiRSJdLFsyLDAsIlYiXSxbMiwxLCJWJyJdLFsxLDEsIkUnIl0sWzAsMSwiViciXSxbMCwyLCJWJyciXSxbMSwyLCJFJyciXSxbMiwyLCJWJyciXSxbMiwzLCJmX1YiXSxbMyw4LCJmJ19WIl0sWzAsNSwiZl9WIiwyXSxbNSw2LCJmJ19WIiwyXSxbMSw0LCJmX0UiXSxbNCw3LCJmJ19FIl0sWzEsMCwicyIsMl0sWzEsMiwidCJdLFs0LDMsInQnIl0sWzQsNSwicyciLDJdLFs3LDYsInMnIl0sWzcsOCwidCciLDJdXQ==
  diagram({
    node((-1, -1), [#text(magenta)[$V$]])
    node((0, -1), [#text(emerald)[$E$]])
    node((1, -1), [#text(magenta)[$V$]])
    node((1, 0), [#text(magenta)[$V'$]])
    node((0, 0), [#text(emerald)[$E'$]])
    node((-1, 0), [#text(magenta)[$V'$]])
    node((-1, 1), [#text(magenta)[$V''$]])
    node((0, 1), [#text(emerald)[$E''$]])
    node((1, 1), [#text(magenta)[$V''$]])
    edge((1, -1), (1, 0), [#text(magenta)[$f_V$]], label-side: left, stroke: magenta)
    edge((1, 0), (1, 1), [#text(magenta)[$f'_V$]], label-side: left, stroke: magenta)
    edge((-1, -1), (-1, 0), [#text(magenta)[$f_V$]], label-side: right, stroke: magenta)
    edge((-1, 0), (-1, 1), [#text(magenta)[$f'_V$]], label-side: right, stroke: magenta)
    edge((0, -1), (0, 0), [#text(emerald)[$f_E$]], label-side: left, stroke: emerald)
    edge((0, 0), (0, 1), [#text(emerald)[$f'_E$]], label-side: left, stroke: emerald)
    edge((0, -1), (-1, -1), [#text(crimson)[$s$]], label-side: right, stroke: crimson)
    edge((0, -1), (1, -1), [#text(royal)[$t$]], label-side: left, stroke: royal)
    edge((0, 0), (1, 0), [#text(royal)[$t'$]], label-side: left, stroke: royal)
    edge((0, 0), (-1, 0), [#text(crimson)[$s'$]], label-side: right, stroke: crimson)
    edge((0, 1), (-1, 1), [#text(crimson)[$s'$]], label-side: left, stroke: crimson)
    edge((0, 1), (1, 1), [#text(royal)[$t'$]], label-side: right, stroke: royal)
  }),
  좋은비유네요,
  [
    두 quiver 준동형 사상 $(#text(magenta)[$f_V$], #text(emerald)[$f_E$])$, $(#text(magenta)[$f'_V$], #text(emerald)[$f'_E$])$의 #term("composition")[합성]은 각 함수끼리 합성한 $(#text(magenta)[$f'_V compose f_V$], #text(emerald)[$f'_E compose f_E$])$로 정의돼요.

    안쪽의 사각형이 가환하니 바깥 사각형도 가환해요. 즉, 두 quiver 준동형 사상의 합성은 또다시 quiver 준동형 사상이네요!
  ],
)

== 범주

#text(amethyst)[#term("category")[범주]]는 #text(emerald)[#term("morphism")[사상]]의 #text(burnt-orange)[#term("composition")[합성]]을 갖춘 quiver를 말해요.

#v(12pt)

$
  mark(C, tag: #<C>, color: amethyst) = (mark("Ob", tag: #<Ob>, color: magenta), mark("Mor", tag: #<Mor>, color: emerald), mark("dom", tag: #<dom>, color: crimson), mark("cod", tag: #<cod>, color: royal), mark(1, tag: #<1>, color: slate), mark(compose, tag: #<o>, color: #burnt-orange))
  #annot(<C>, pos: top)[#term("category")[범주]]
  #annot(<Ob>, dx: -10em, dy: 1em, leader-connect: "elbow")[#term("object")[대상]의 집합]
  #annot(<Mor>, dx: -10em, dy: 3em, leader-connect: "elbow")[#term("morphism")[사상]의 집합]
  #annot(<dom>, dx: -10em, dy: 5em, leader-connect: "elbow")[#term("domain")[정의역] 할당 함수 $"dom" : "Mor" -> "Ob"$]
  #annot(<cod>, dx: -10em, dy: 7em, leader-connect: "elbow")[#term("codomain")[공역] 할당 함수 $"dom" : "Mor" -> "Ob"$]
  #annot(<1>, dx: 6em, dy: 7em, leader-connect: "elbow")[#term("identity morphism")[항등 사상] #linebreak() 할당 함수 $1 : "Ob" -> "Mor"$]
  #annot(<o>, dx: 4em, dy: 3em, leader-connect: "elbow")[#term("composition")[합성] 부분 함수 #linebreak() $compose : "Mor" times "Mor" -> "Mor"$]
$

== 범주도 quiver야 quiver!

#text(emerald)[#term("edge")[간선]]에서 #text(emerald)[#term("morphism")[사상]] 등으로 용어가 조금 바뀌었지만, 우리가 잘 아는 quiver랑 구조가 똑같아요.

#v(32pt)

#place(bottom + right)[
  #헉
]

#align(center)[
  // https://q.uiver.app/#r=typst&q=WzAsMixbMCwwLCJidWxsZXQiXSxbMiwwLCJidWxsZXQiXSxbMCwxLCJmIl1d
  #diagram({
    node((-1, 0), [$mark(mark(bullet, tag: #<dom>, color: crimson), tag: #<ob1>, color: magenta)$])
    node((1, 0), [$mark(mark(bullet, tag: #<cod>, color: royal), tag: #<ob2>, color: magenta)$])
    edge((-1, 0), (1, 0), [$mark(f, tag: #<f>, color: emerald)$], label-side: left)
  })

  #annot(<f>, pos: top, dy: -1em)[#box(width: 14em)[#term("morphism")[사상] $"Mor"$ = #term("edge")[간선] $E$]]

  #annot(<dom>, pos: bottom + left, dx: -2em)[#box[사상 $f$의 정의역 $"dom"(f)$] #box[\= 간선 $f$의 출발 정점 $s(f)$]]
  #annot(<cod>, pos: bottom + right, dx: 2em)[#box[사상 $f$의 공역 $"cod"(f)$] #box[\= 간선 $f$의 도착 정점 $t(f)$]]

  #annot((<ob1>, <ob2>), pos: bottom + right, dy: 3em)[#box(width: 12em)[#term(
      "object",
    )[대상] $"Ob"$ \= #term(
      "vertex",
    )[정점] $V$]]

  #v(-100pt)
]

== 사상의 합성

#text(amethyst)[범주]에서 #text(emerald)[#term("morphism")[사상]]의 #text(burnt-orange)[#term("composition")[합성]]이란, #text(royal)[끝]과 #text(crimson)[시작]이 겹치는 두 #text(emerald)[화살표]를 하나의 화살표로 만들어주는 #text(burnt-orange)[#term("partial function")[대응]]이에요.

#box(width: 100%)[
  #place(bottom)[
    #몰라
  ]

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsNSxbMCwwLCJidWxsZXQiXSxbMSwwLCJidWxsZXQiXSxbMiwwLCJidWxsZXQiXSxbMCwxLCJidWxsZXQiXSxbMiwxLCJidWxsZXQiXSxbMCwxLCJmIl0sWzEsMiwiZyJdLFszLDQsImcgY29tcG9zZSBmIl1d
    #diagram({
      node((-1, -1), [$bullet$])
      node((0, -1), [$bullet$])
      node((1, -1), [$bullet$])
      node((-1, 0), [$bullet$])
      node((1, 0), [$bullet$])
      edge((-1, -1), (0, -1), [#text(crimson)[$f$]], label-side: left, stroke: crimson)
      edge((0, -1), (1, -1), [#text(royal)[$g$]], label-side: left, stroke: royal)
      split-edge(
        (-1, 0),
        (1, 0),
        crimson,
        royal,
        [$#text(royal)[$g$] #text(burnt-orange)[$compose$] #text(crimson)[$f$]$],
        label-side: left,
      )

      fletcher.edge((-1, -1), (-1, 0), "=")
      fletcher.edge((1, -1), (1, 0), "=")
    })
  ]
]

#text(royal)[끝]과 #text(crimson)[시작]이 겹쳐야 한다는 조건이 있어 함수는 아니네요.

== 범주 내 합성의 결합성

좋은 범주가 되려면, #text(burnt-orange)[#term("composition")[합성]]이 정의되는 상황에서 #term("associativity")[결합법칙]을 만족해야 해요.

#box(width: 100%)[
  #place(right + top)[
    #에엣
  ]

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJidWxsZXQiXSxbMSwwLCJidWxsZXQiXSxbMSwxLCJidWxsZXQiXSxbMiwxLCJidWxsZXQiXSxbMCwxLCJmIl0sWzEsMywiaCBjb21wb3NlIGciXSxbMCwyLCJnIGNvbXBvc2UgZiIsMl0sWzIsMywiaCIsMl0sWzEsMiwiZyIsMV1d
    #diagram({
      node((-1, 0), [$bullet$])
      node((0, 0), [$bullet$])
      node((0, 1), [$bullet$])
      node((1, 1), [$bullet$])
      edge((-1, 0), (0, 0), [#text(crimson)[$f$]], label-side: left, stroke: crimson)
      split-edge(
        (0, 0),
        (1, 1),
        royal,
        emerald,
        [$#text(emerald)[$h$] #text(burnt-orange)[$compose$] #text(royal)[$g$]$],
        label-side: left,
      )
      split-edge(
        (-1, 0),
        (0, 1),
        crimson,
        royal,
        [$#text(royal)[$g$] #text(burnt-orange)[$compose$] #text(crimson)[$f$]$],
        label-side: right,
      )
      edge((0, 1), (1, 1), [#text(emerald)[$h$]], label-side: right, stroke: emerald)
      edge((0, 0), (0, 1), [#text(royal)[$g$]], label-side: center, stroke: royal)
    })
  ]
]

위 다이어그램이 가환한다는 말로 대신할 수 있겠네요!

== 항등 사상

모든 #text(magenta)[대상]은 #text(slate)[#term("identity morphism")[항등 사상]]이라는 #text(emerald)[사상]을 가져야 해요.

#box(width: 100%)[
  #place(left + horizon)[
    #허어
  ]

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJidWxsZXQiXSxbMiwxLCJidWxsZXQiXSxbMSwwLCJBIl0sWzEsMSwiQSJdLFsyLDMsIjFfQSIsMV0sWzAsMiwiZiJdLFswLDMsImYiLDJdLFszLDEsImciLDJdLFsyLDEsImciXV0=
    #diagram({
      node((-1, 0), [$bullet$])
      node((1, 1), [$bullet$])
      node((0, 0), [#text(magenta)[$A$]])
      node((0, 1), [#text(magenta)[$A$]])
      edge((0, 0), (0, 1), [#text(slate)[$1_A$]], label-side: center, stroke: slate)
      edge((-1, 0), (0, 0), [#text(crimson)[$f$]], label-side: left, stroke: crimson)
      edge((-1, 0), (0, 1), [#text(crimson)[$f$]], label-side: right, stroke: crimson)
      edge((0, 1), (1, 1), [#text(royal)[$g$]], label-side: right, stroke: royal)
      edge((0, 0), (1, 1), [#text(royal)[$g$]], label-side: left, stroke: royal)
    })
  ]
]

#text(magenta)[대상 $A$]의 #text(slate)[항등 사상 $1_A$]는 위 다이어그램을 가환하게 만드는 #text(emerald)[사상]이에요.

== 범주의 예시: 모노이드

범주의 예시를 살펴볼까요? #term("monoid")[모노이드]는 #text(magenta)[대상]이 하나뿐인 #text(amethyst)[범주]에요.

#box(width: 100%)[
  #v(16pt)

  #place(horizon + right)[
    #흡
  ]

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsMSxbMCwwLCJidWxsZXQiXSxbMCwwLCJhIiwwLHsiYW5nbGUiOi05MH1dLFswLDAsImIiLDAseyJhbmdsZSI6OTB9XV0=
    #diagram({
      node((0, 0), [#text(magenta)[$bullet$]])
      edge(
        (0, 0),
        (0, 0),
        [#text(emerald)[$a$]],
        label-side: left,
        stroke: emerald,
        bend: 140deg,
        loop-angle: 180deg,
      )
      edge(
        (0, 0),
        (0, 0),
        [#text(emerald)[$b$]],
        label-side: left,
        stroke: emerald,
        bend: 140deg,
        loop-angle: 0deg,
      )
    })
  ]

  #v(16pt)
]

집합 #text(emerald)[$M$] 위 #text(slate)[$e$]를 #text(slate)[#term("identity")[항등원]]으로 가지는 #text(burnt-orange)[#term("binary operation")[이항 연산] $dot$ ]이 부여된 모노이드는 #text(amethyst)[범주] $(#text(magenta)[${ bullet }$], #text(emerald)[$M$], #text(crimson)[$0_bullet$], #text(royal)[$0_bullet$], #text(slate)[$e$], #text(burnt-orange)[$dot$])$로 나타낼 수 있어요. 여기서 $0_bullet$은 모든 #text(emerald)[사상]을 #text(magenta)[$bullet$]에 대응시키는 상수함수에요.

#text(emerald)[$a$]와 #text(emerald)[$b$]의 #term("operation")[연산] $#text(emerald)[$a$] #text(burnt-orange)[$dot$] #text(emerald)[$b$]$는 #text(burnt-orange)[#term("composition")[합성]] $#text(emerald)[$b$] #text(burnt-orange)[$compose$] #text(emerald)[$a$]$로 나타낼 수 있겠네요.

== 범주의 예시: Quiv

모든 #text(magenta)[quiver]들은 #text(emerald)[quiver 준동형 사상]과 함께 #text(amethyst)[범주]를 이뤄요! 이 #text(amethyst)[범주]를 #text(amethyst)[$bold("Quiv")$]라고 부를게요.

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
      annot((<q1>, <q2>, <q3>, <q4>), dy: 1em, dx: 1.4em, leader-stroke: magenta)[#text(magenta)[#box(
        width: 6em,
      )[대상 = quiver]]]
      annot(<f>, pos: top)[#text(emerald)[사상]]
      annot(<1>)[#text(slate)[#box(width: 4em)[항등 사상]]]
    },
  ),
  [

    #text(amethyst)[$bold("Quiv")$]의 #text(magenta)[대상]은 모든 #text(magenta)[quiver]들이고, #text(emerald)[사상]은 #text(magenta)[quiver]들 간 #text(emerald)[quiver 준동형 사상]이에요.

    #text(slate)[항등 사상]은 #text(slate)[#term("identity function")[항등함수]]로만 이루어진 #text(slate)[$(1_V, 1_E)$]가 되겠지요!
  ],
  align: left,
)

== Quiver의 경로

quiver 내 #text(emerald)[#term("edge")[간선]]들을 차례로 이어붙힌 #term("sequence")[열]을 #text(emerald)[#term("path")[경로]]라고 해요.

// https://q.uiver.app/#r=typst&q=WzAsNSxbMCwwLCJidWxsZXQiXSxbMSwwLCJidWxsZXQiXSxbMiwwLCJidWxsZXQiXSxbMywwLCJidWxsZXQiXSxbNCwwLCJidWxsZXQiXSxbMCwxXSxbMSwyXSxbMiwzXSxbMyw0XV0=
#diagram({
  node((-2, 0), [$bullet$])
  node((-1, 0), [$bullet$])
  node((0, 0), [$bullet$])
  node((1, 0), [$bullet$])
  node((2, 0), [$bullet$])
  edge((-2, 0), (-1, 0))
  edge((-1, 0), (0, 0))
  edge((0, 0), (1, 0))
  edge((1, 0), (2, 0))
})

== 경로의 합성 대수

#term("path")[경로] $#text(emerald)[$p$]$의 #text(royal)[끝]과 경로 $#text(royal)[$q$]$의 #text(crimson)[시작]이 같을 때, 둘을 차례로 이어붙여 새로운 경로 $#text(royal)[$q$] #text(emerald)[$p$]$를 만들 수 있어요. 이게 경로의 #term("composition")[합성]이에요.

#v(10pt)

#align(center)[
  #diagram(
    spacing: (1.5em, 2.6em),
    {
      let cr = text(rgb("#e7000b"), $bullet$)
      let cy = text(rgb("#efb100"), $bullet$)
      let cg = text(rgb("#00a63e"), $bullet$)
      let cb = text(rgb("#155dfc"), $bullet$)
      let cp = text(rgb("#9810fa"), $bullet$)

      // 경로 p (초록)
      node((-3.6, 0), [$#text(emerald)[$p$] :$])
      node((-2, 0), cr)
      node((-1, 0), cy)
      node((0, 0), cg)
      edge((-2, 0), (-1, 0))
      edge((-1, 0), (0, 0))

      // 경로 q (파랑)
      node((1.4, 0), [$#text(royal)[$q$] :$])
      node((3, 0), cg)
      node((4, 0), cb)
      node((5, 0), cp)
      edge((3, 0), (4, 0))
      edge((4, 0), (5, 0))

      // 이어붙인 경로 qp
      node((-3.6, 1), [$#text(royal)[$q$] #text(emerald)[$p$] :$])
      node((-1, 1), cr)
      node((0, 1), cy)
      node((1, 1), cg)
      node((2, 1), cb)
      node((3, 1), cp)
      edge((-1, 1), (0, 1))
      edge((0, 1), (1, 1))
      edge((1, 1), (2, 1))
      edge((2, 1), (3, 1))
    },
  )

  #text(0.8em, burnt-orange)[$p$의 끝 $=$ $q$의 시작 — 이 점 하나만 맞으면 합성이 정의돼요!]
]
