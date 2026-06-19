#import "@preview/touying:0.7.4": *
#import themes.simple: *
#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import "@preview/rubby:0.10.2": get-ruby
#import "@preview/mannot:0.3.3": annot, mark, markul
#import "@preview/wrap-it:0.1.1": wrap-content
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

#let slate = rgb("#4a5568")
#let plum = rgb("#4a154b")
#let olive = rgb("#556b2f")
#let chocolate = rgb("#5c3a21")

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

#let term(en: "", content) = [#content#text(0.8em, style: "italic")[#en]]

#centered-slide()[
  #text(1.3em, weight: "semibold")[
    #ruby[diagram][그림]으로 배우는 #ruby[free category][자유 범주]와 #ruby[adjunction][수반쌍] 이야기
  ]

  \~ Abiria와 함께 배워요 \~

  #와정말요
]

== 화살표 화살표 화살표 화살표

세상 모든 것은 #text(emerald)[화살표]로 이루어져 있어요!

#v(8pt)

#align(center)[
  // https://q.uiver.app/#r=typst&q=WzAsMixbMCwwLCJcImRvbVwiIl0sWzIsMCwiXCJjb2RcIiJdLFswLDEsImYiXV0=
  #diagram({
    node((-1, 0), [#text(crimson)[$"dom"$]])
    node((1, 0), [#text(royal)[$"cod"$]])
    edge((-1, 0), (1, 0), [#text(emerald)[$f$]], label-side: left, "->")
  })
]

#v(8pt)

#text(emerald)[화살표]가 #text(crimson)[시작]하는 곳을 #text(crimson)[#term(en: "domain")[정의역]], #text(royal)[끝]나는 곳을 #text(royal)[#term(en: "codomain")[공역]]이라고 해요.

#아그거

== 가환하는 화살표

같은 목적지에 가는 서로 다른 길을 갔을 때, 그 결과가 같다면 화살표가 #term(en: "commute")[가환]한다고 말해요!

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
      edge((0, -1), (1, -1), "->", stroke: crimson + 1.6pt)
      edge((1, -1), (1, 0), "->", stroke: royal + 1.6pt)
      edge((0, -1), (0, 0), "->", stroke: emerald + 1.6pt)
      edge((0, 0), (1, 0), "->", stroke: ochre + 1.6pt)
    })
  ]
]

위 화살표들이 가환한다는 건 #text(crimson)[빨간색] 다음 #text(royal)[파란색]을 #term(en: "compose")[합성]했을 때, #text(emerald)[초록색] 다음 #text(ochre)[노란색]을 합성한 것과 같다는 말이네요!

== 가환하는 다이어그램의 예시

함수 $#text(emerald)[$f$] : #text(crimson)[$G$] -> #text(royal)[$H$]$가 #term(en: "group")[군] #text(crimson)[$(G, dot_G)$]에서 #text(royal)[$(H, dot_H)$]로 가는 #term(en: "group homomorphism")[군 준동형 사상]이라는 말은 아래 다이어그램이 가환한다는 말이겠네요!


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
          edge((-1, -1), (1, -1), [#text(emerald)[$f times f$]], label-side: left, stroke: emerald, "->")
          edge((-1, -1), (-1, 1), [#text(crimson)[$dot_G$]], label-side: right, stroke: crimson, "->")
          edge((1, -1), (1, 1), [#text(royal)[$dot_H$]], label-side: left, stroke: royal, "->")
          edge((-1, 1), (1, 1), [#text(emerald)[$f$]], label-side: right, stroke: emerald, "->")
        },
      )
    ]
  ]
]

화살표 덩어리를 앞으로 다이어그램이라고 해요!

== Quiver

화살표 덩어리들은 #term(en: "directed graph")[유향 그래프]의 일종으로 볼 수 있어요. 이를 quiver라고 불러요.

#v(12pt)

$
  mark(Q, tag: #<Q>, color: amethyst) = (mark(V, tag: #<V>, color: magenta), mark(E, tag: #<E>, color: emerald), mark(s, tag: #<s>, color: crimson), mark(t, tag: #<t>, color: royal))
  #annot(<Q>, pos: top)[quiver]
  #annot(<V>, dx: -10em, dy: 1em, leader-connect: "elbow")[#term(en: "vertex")[정점]의 집합]
  #annot(<E>, dx: -4em, dy: 3em, leader-connect: "elbow")[#term(en: "edge")[간선]의 집합]
  #annot(<s>, dx: 4em, dy: 3em, leader-connect: "elbow")[출발 정점 함수 $s : E -> V$]
  #annot(<t>, dx: 8em, dy: 1em, leader-connect: "elbow")[도착 정점 함수 $t : E -> V$]
$

#v(100pt)

각 #text(emerald)[화살표]는 #text(emerald)[간선]이 되고, 각 화살표의 #text(crimson)[정의역]과 #text(royal)[공역]은 각각 #text(crimson)[출발 정점 함수 $s$]와 #text(royal)[도착 정점 함수 $t$]로 나타낼 수 있겠네요!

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
      edge((-1, 0), (1, 0), [#text(emerald)[$f$]], label-side: left, "->")
    })

    #annot(<dom>, pos: bottom + left)[#box(width: 10em)[화살표 $f$의 시작]]
    #annot(<cod>, pos: bottom + right)[#box(width: 10em)[화살표 $f$의 끝]]

    // https://q.uiver.app/#r=typst&q=WzAsMixbMCwwLCJcImRvbVwiIl0sWzIsMCwiXCJjb2RcIiJdLFswLDEsImYiXV0=
    #diagram({
      node((-1, 0), [$mark(s(f), tag: #<s>, color: crimson)$])
      node((1, 0), [$mark(t(f), tag: #<t>, color: royal)$])
      edge((-1, 0), (1, 0), [$mark(f, tag: #<f>, color: emerald)$], label-side: left, "->")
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

    두 quiver들 간 #term(en: "preserves structure")[구조를 보존]하는 화살표를 #term(en: "quiver homomorphism")[quiver 준동형 사상]이라고 불러요.

    quiver 준동형 사상 $f$는 정점의 대응 $f_V$와 간선의 대응 $f_E$로 이루어져요.
  ],
  align: right,
)
