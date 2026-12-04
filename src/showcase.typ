// A catalog of every element the notes can use, with the code that makes it.
// Copy from here when writing a chapter. CI compiles this file too, so it
// also checks that all helpers in lib.typ still work.
//
//   typst compile --ignore-system-fonts src/showcase.typ showcase.pdf

#import "template.typ": book
#import "lib.typ": *

#set document(title: "ARFV notes: showcase")
#show: book

= Showcase

#chapter-opening(
  quote: [An opening quotation, in italics, aligned to the right.],
  author: [Its author],
)

== Text, notes, and references

Paragraphs are separated by a blank line. The first paragraph after a heading
is not indented; the following ones are. Use *bold*, _emphasis_, and `code`.
A footnote goes at the bottom of the page.#footnote[Like this one.]

A margin note sits next to the line where it is written.#margin-note[A short
remark in the margin.] A term is added to the index where it is discussed, as
for Showcase#index("Showcase") here.

Citations use the keys of `bibliography.bib`, for example @rseba. Labeled
elements are referenced the same way: @sec-equations, @fig-bst, @tab-truth.

== Equations <sec-equations>

Inline math: $x + 0 = x$. A display equation gets a number only if it has a
label, so that numbers appear where the text uses them:

$ a^2 + b^2 = c^2 $ <eq-pythagoras>

$ (a + b)^2 = a^2 + 2 a b + b^2 $

By @eq-pythagoras, the squared lengths satisfy the stated relation.

== Algorithms

The recursive outline in @alg-dpll checks for a satisfied formula or a
conflict, propagates unit clauses, and then branches on a variable.

#algorithm-figure(
  [A basic DPLL procedure.],
  {
    import algorithmic: *
    Function("DPLL", ("F",), {
      If($F = emptyset$, { Return[true] })
      If($emptyset in F$, { Return[false] })
      If([a unit literal $l$ occurs in $F$], {
        Return[$"DPLL"(F |_(l = 1))$]
      })
      Line[Choose a variable $x$ occurring in $F$.]
      Return[$"DPLL"(F |_(x = 1)) or "DPLL"(F |_(x = 0))$]
    })
  },
) <alg-dpll>

== Automata

An automaton is described by its transition table. In this deterministic
example, the two states record whether the number of $1$s read so far is even
or odd (@fig-parity-dfa, in the margin).

#let parity-dfa = finite.create-automaton(
  (
    even: (even: "0", odd: "1"),
    odd: (odd: "0", even: "1"),
  ),
  initial: "even",
  final: ("even",),
  labels: (even: $E$, odd: $O$),
)

#margin-figure(
  automaton(parity-dfa, style: (state: (radius: 0.4))),
  caption: [A DFA accepting words with an even number of ones.],
  alt: "Two-state deterministic automaton for the parity of 1s",
  id: <fig-parity-dfa>,
)

The same notation permits several transitions with the same input. This
nondeterministic automaton recognizes words ending in `ab`
(@fig-suffix-nfa).

#let suffix-nfa = finite.create-automaton(
  (
    start: (start: ("a", "b"), seen-a: "a"),
    seen-a: (accept: "b"),
    accept: (),
  ),
  initial: "start",
  final: ("accept",),
)

#body-figure(
  automaton(
    suffix-nfa,
    layout: finite.layout.linear.with(spacing: 1.1),
    style: (state: (radius: 0.4), accept: (radius: 0.46)),
  ),
  caption: [An NFA for words ending in `ab`.],
  alt: "Three-state nondeterministic automaton with a branch on a",
) <fig-suffix-nfa>

== Trees and graphs

A binary search tree follows from the order in which keys are inserted
(@fig-bst).

#body-figure(
  bst(8, 4, 12, 2, 6, 10, 14).diagram,
  caption: [A binary search tree built by inserting seven keys.],
  alt: "Binary search tree with root 8 and seven nodes",
) <fig-bst>

A graph uses an adjacency dictionary: each key names a vertex and its value
lists the outgoing neighbors (@fig-dag).

#body-figure(
  graph(
    ("S": ("A", "B"), "A": ("T",), "B": ("T",), "T": ()),
    layout: "layered",
  ).diagram,
  caption: [A directed graph with two routes from `S` to `T`.],
  alt: "Directed diamond graph with vertices S, A, B, and T",
) <fig-dag>

Fletcher draws nodes and arrows, such as flowcharts (@fig-flow).

#body-figure(
  fletcher-diagram(
    fletcher.node((0, 0), [Input]),
    fletcher.node((1, 0), [Process]),
    fletcher.node((2, 0), [Output]),
    fletcher.edge((0, 0), (1, 0), "->"),
    fletcher.edge((1, 0), (2, 0), "->"),
  ),
  caption: [A three-step flow.],
  alt: "Three boxes connected left to right by arrows",
) <fig-flow>

== Geometry and plots

CeTZ draws geometry; CeTZ-Plot draws function plots. Several panels form one
figure with letters (@fig-pair), and each panel can be referenced
(@fig-vector, @fig-curve).

#let vector = diagram-canvas({
  import cetz.draw: *
  line((0, 0), (2, 1), mark: (end: ">"))
  content((2, 1.3), $bold(w)$)
})

#let curve = diagram-canvas({
  plot.plot(size: (3, 2), x-tick-step: 1, y-tick-step: 0.5, {
    plot.add(domain: (-1, 1), x => x * x)
  })
})

#body-subfigures(
  figure(vector, kind: image, caption: [A vector.]), <fig-vector>,
  figure(curve, kind: image, caption: [A quadratic function.]), <fig-curve>,
  caption: [Two mathematical illustrations.],
  alt: "A vector beside a plot of x squared",
  id: <fig-pair>,
)

== Tables and images

Tables have their own numbering, with the caption on top (@tab-truth).

#body-table(
  table(
    columns: 3,
    stroke: none,
    table.hline(stroke: rule-thickness),
    table.header[$p$][$q$][$p and q$],
    table.hline(stroke: rule-thickness),
    [0], [0], [0],
    [0], [1], [0],
    [1], [0], [0],
    [1], [1], [1],
    table.hline(stroke: rule-thickness),
  ),
  caption: [Truth table of conjunction.],
) <tab-truth>

#margin-table(
  table(columns: 2, stroke: none, [$p$], [$not p$], [0], [1], [1], [0]),
  caption: [Negation, in the margin.],
  id: <tab-negation>,
)

Images are passed with `image(...)`, with a path relative to the file that
calls it (@fig-image).

#body-figure(
  image("images/cc-by-sa.svg", width: 30%),
  caption: [An image file in the text column.],
  alt: "Creative Commons BY-SA badge",
) <fig-image>

#[
  #set heading(numbering: none)
  = References
  #bibliography("bibliography.bib", title: none)
]
