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

#let cri(it) = text(crimson, it) //   시작 · 정의역 · dom
#let roy(it) = text(royal, it) //     끝 · 공역 · cod
#let eme(it) = text(emerald, it) //   사상 · 간선 · 화살표
#let mag(it) = text(magenta, it) //   대상 · 정점
#let sla(it) = text(slate, it) //     항등
#let bur(it) = text(burnt-orange, it) // 합성
#let ame(it) = text(amethyst, it) //  범주
#let och(it) = text(ochre, it) //     기타 강조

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

  세상 모든 것은 #eme[화살표]로 이루어져 있어요!

  #v(8pt)

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsMixbMCwwLCJcImRvbVwiIl0sWzIsMCwiXCJjb2RcIiJdLFswLDEsImYiXV0=
    #diagram({
      node((-1, 0), [#cri[$"dom"$]])
      node((1, 0), [#roy[$"cod"$]])
      edge((-1, 0), (1, 0), [#eme[$f$]], label-side: left)
    })
  ]

  #v(8pt)

  #eme[화살표]가 #cri[시작]하는 곳을 #cri[#term("domain")[정의역]], #roy[끝]나는 곳을 #roy[#term("codomain")[공역]]이라고 해요.

  #cri[정의역]과 #roy[공역]은 각 #eme[화살표]에 대해 #term("uniquely exists")[유일하게 존재]해요.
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

위 화살표들이 가환한다는 건 #cri[빨간색] 다음 #roy[파란색]을 #term("compose")[합성]했을 때, #eme[초록색] 다음 #och[노란색]을 합성한 것과 같다는 말이네요!

== 가환하는 다이어그램의 예시

함수 $#eme[$f$] : #cri[$G$] -> #roy[$H$]$가 #term("group")[군] #cri[$(G, dot_G)$]에서 #roy[$(H, dot_H)$]로 가는 #term("group homomorphism")[군 준동형 사상]이라는 말은 아래 다이어그램이 가환한다는 말이겠네요!

#box(width: 100%)[
  #place(left + horizon)[
    #text(0.8em)[
      $forall x, y in G #linebreak() #eme[$f$] (x #cri[$dot_G$] y) = #eme[$f$] (x) #roy[$dot_H$] #eme[$f$] (y)$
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

각 #eme[화살표]는 #eme[간선]이 되고, 각 화살표의 #cri[정의역]과 #roy[공역]은 각각 #cri[출발 정점 할당 함수 $s$]와 #roy[도착 정점 할당 함수 $t$]로 나타낼 수 있겠네요!

== Quiver와 화살표

왜 #cri[$s$]와 #roy[$t$]가 간선에 정점을 대응시키는 함수인지 알아볼까요?

#box(width: 100%)[
  #place(left + horizon)[
    #메롱
  ]

  #align(center)[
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

== Quiver 준동형 사상

#wrap-content(
  image("./img/quiver-morph-ppap.png", width: 10cm),
  [
    quiver는 화살표 덩어리지만, quiver들 간 화살표도 생각해 볼 수 있지요!

    두 quiver들 간 #term("preserves structure")[구조를 보존]하는 화살표를 #term("quiver homomorphism")[quiver 준동형 사상]이라고 불러요.

    quiver 준동형 사상 $f$는 #mag[정점]의 대응 #mag[$f_V$]와 #eme[간선]의 대응 #eme[$f_E$]로 이루어져요.
  ],
  align: right,
)

== 다이어그램으로 보는 quiver 준동형 사상

quiver $Q = (V, E, s, t)$와 $Q' = (V', E', s', t')$에 대해 정점의 함수 #mag[$f_V : V -> V'$], 간선의 함수 #eme[$f_E : E -> E'$]를 생각했을 때, $(#mag[$f_V$], #eme[$f_E$]) : Q -> Q'$가 quiver 준동형 사상이라는 것은 아래 다이어그램이 가환한다는 뜻이에요!

#box(width: 100%)[
  #place(right + horizon)[
    #리얼이가
  ]

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsNixbMCwwLCJWIl0sWzEsMCwiRSJdLFswLDEsIlYnIl0sWzEsMSwiRSciXSxbMiwwLCJWIl0sWzIsMSwiViciXSxbMSw0LCJ0Il0sWzEsMCwicyIsMl0sWzEsMywiZl9FIl0sWzMsMiwicyciXSxbMyw1LCJ0JyIsMl0sWzQsNSwiZl9WIl0sWzAsMiwiZl9WIiwyXV0=
    #diagram({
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
]

== quiver 준동형 사상이 보존하는 정보

#box(width: 100%)[
  #place(left + horizon)[
    #진짜에요
  ]

  quiver 준동형 사상은 #eme[간선]의 #cri[시작]과 #roy[끝]을 보존해요!

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJBIl0sWzEsMCwiQiJdLFswLDEsImZfViAoQSkiXSxbMSwxLCJmX1YgKEIpIl0sWzAsMSwiZSJdLFsyLDMsImZfRSAoZSkiLDJdLFswLDIsIiIsMix7InN0eWxlIjp7ImJvZHkiOnsibmFtZSI6ImRhc2hlZCJ9fX1dLFsxLDMsIiIsMCx7InN0eWxlIjp7ImJvZHkiOnsibmFtZSI6ImRhc2hlZCJ9fX1dXQ==
    #diagram({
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
  ]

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
  좋은비유네요,
  [
    두 quiver 준동형 사상 $(#mag[$f_V$], #eme[$f_E$])$, $(#mag[$f'_V$], #eme[$f'_E$])$의 #term("composition")[합성]은 각 함수끼리 합성한 $(#mag[$f'_V compose f_V$], #eme[$f'_E compose f_E$])$로 정의돼요.

    안쪽의 사각형이 가환하니 바깥 사각형도 가환해요. 즉, 두 quiver 준동형 사상의 합성은 또다시 quiver 준동형 사상이네요!
  ],
)

== 범주

#ame[#term("category")[범주]]는 #eme[#term("morphism")[사상]]의 #bur[#term("composition")[합성]]을 갖춘 quiver를 말해요.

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

#eme[#term("edge")[간선]]에서 #eme[#term("morphism")[사상]] 등으로 용어가 조금 바뀌었지만, 우리가 잘 아는 quiver랑 구조가 똑같아요.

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

#ame[범주]에서 #eme[#term("morphism")[사상]]의 #bur[#term("composition")[합성]]이란, #roy[끝]과 #cri[시작]이 겹치는 두 #eme[화살표]를 하나의 화살표로 만들어주는 #bur[#term("partial function")[대응]]이에요.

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
]

#roy[끝]과 #cri[시작]이 겹쳐야 한다는 조건이 있어 함수는 아니네요.

== 범주 내 합성의 결합성

좋은 범주가 되려면, #bur[#term("composition")[합성]]이 정의되는 상황에서 #term("associativity")[결합법칙]을 만족해야 해요.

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
]

위 다이어그램이 가환한다는 말로 대신할 수 있겠네요!

== 항등 사상

모든 #mag[대상]은 #sla[#term("identity morphism")[항등 사상]]이라는 #eme[사상]을 가져야 해요.

#box(width: 100%)[
  #place(left + horizon)[
    #허어
  ]

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJidWxsZXQiXSxbMiwxLCJidWxsZXQiXSxbMSwwLCJBIl0sWzEsMSwiQSJdLFsyLDMsIjFfQSIsMV0sWzAsMiwiZiJdLFswLDMsImYiLDJdLFszLDEsImciLDJdLFsyLDEsImciXV0=
    #diagram({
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
]

#mag[대상 $A$]의 #sla[항등 사상 $1_A$]는 위 다이어그램을 가환하게 만드는 #eme[사상]이에요.

== 범주의 예시: 모노이드

범주의 예시를 살펴볼까요? #term("monoid")[모노이드]는 #mag[대상]이 하나뿐인 #ame[범주]에요.

#box(width: 100%)[
  #v(16pt)

  #place(horizon + right)[
    #흡
  ]

  #align(center)[
    // https://q.uiver.app/#r=typst&q=WzAsMSxbMCwwLCJidWxsZXQiXSxbMCwwLCJhIiwwLHsiYW5nbGUiOi05MH1dLFswLDAsImIiLDAseyJhbmdsZSI6OTB9XV0=
    #diagram({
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
  ]

  #v(16pt)
]

집합 #eme[$M$] 위 #sla[$e$]를 #sla[#term("identity")[항등원]]으로 가지는 #bur[#term("binary operation")[이항 연산] $dot$ ]이 부여된 모노이드는 #ame[범주] $(#mag[${ bullet }$], #eme[$M$], #cri[$0_bullet$], #roy[$0_bullet$], #sla[$e$], #bur[$dot$])$로 나타낼 수 있어요. 여기서 $0_bullet$은 모든 #eme[사상]을 #mag[$bullet$]에 대응시키는 상수함수에요.

#eme[$a$]와 #eme[$b$]의 #term("operation")[연산] $#eme[$a$] #bur[$dot$] #eme[$b$]$는 #bur[#term("composition")[합성]] $#eme[$b$] #bur[$compose$] #eme[$a$]$로 나타낼 수 있겠네요.

== 범주의 예시: Quiv

모든 #mag[quiver]들은 #eme[quiver 준동형 사상]과 함께 #ame[범주]를 이뤄요! 이 #ame[범주]를 #ame[$bold("Quiv")$]라고 부를게요.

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

    #sla[항등 사상]은 #sla[#term("identity function")[항등함수]]로만 이루어진 #sla[$(1_V, 1_E)$]가 되겠지요!
  ],
  align: left,
)

== Quiver의 경로

quiver 내 #eme[#term("edge")[간선]]들을 차례로 이어붙힌 #term("sequence")[열]을 #eme[#term("path")[경로]]라고 해요.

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

#term("path")[경로] $#eme[$p$]$의 #roy[끝]과 경로 $#roy[$q$]$의 #cri[시작]이 같을 때, 둘을 차례로 이어붙여 새로운 경로 $#roy[$q$] #eme[$p$]$를 만들 수 있어요. 이게 경로의 #term("composition")[합성]이에요.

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
      node((-3.6, 0), [$#eme[$p$] :$])
      node((-2, 0), cr)
      node((-1, 0), cy)
      node((0, 0), cg)
      edge((-2, 0), (-1, 0))
      edge((-1, 0), (0, 0))

      // 경로 q (파랑)
      node((1.4, 0), [$#roy[$q$] :$])
      node((3, 0), cg)
      node((4, 0), cb)
      node((5, 0), cp)
      edge((3, 0), (4, 0))
      edge((4, 0), (5, 0))

      // 이어붙인 경로 qp
      node((-3.6, 1), [$#roy[$q$] #eme[$p$] :$])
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
