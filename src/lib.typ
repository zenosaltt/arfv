// Everything a chapter needs while writing: packages and helpers.
//
// Every chapter starts with
//   #import "../lib.typ": *
//
// Package versions are pinned here, and only here.

#import "@preview/algorithmic:1.0.7" as algorithmic
#import "@preview/cetz:0.5.2" as cetz
#import "@preview/cetz-plot:0.1.4": plot
#import "@preview/finite:0.5.1" as finite
#import "@preview/fletcher:0.5.8" as fletcher
#import "@preview/in-dexter:0.7.2": index
#import "@preview/marginalia:0.3.1" as marginalia
#import "@preview/subpar:0.2.2" as subpar
#import "@preview/typed-dsa:0.6.0" as typed-dsa

#import "template.typ": caption-size, ink, rule-thickness, text-size

// ---------------------------------------------------------------------------
// Chapter opening

// Override a long section title in the chapter's margin contents.
// Place it right after the section heading.
#let short-title(title) = [#metadata(title) <short-title>]

// The short title of a section, if it has one, otherwise its full title.
#let section-title(section) = {
  let next = query(selector(heading).after(section.location(), inclusive: false))
    .first(default: none)
  let short = selector(<short-title>).after(section.location())
  if next != none { short = short.before(next.location()) }
  let found = query(short).first(default: none)
  if found != none { found.value } else { section.body }
}

// Short quotation aligned to the right.
#let epigraph(words, author) = align(right, block(width: 48%, {
  set par(justify: false)
  set align(left)
  text(size: 7.5pt, style: "italic", words)
  v(0.12cm)
  line(length: 100%, stroke: rule-thickness)
  v(0.1cm)
  text(size: 7pt, fill: black, author)
}))

// Place right after the chapter heading: lists the chapter's sections in the
// margin and adds an optional opening quotation.
#let chapter-opening(quote: none, author: none) = {
  marginalia.note(
    numbering: none,
    side: "right",
    alignment: "top",
    shift: true,
    keep-order: true,
    text-style: (size: text-size),
    par-style: (first-line-indent: 0pt, justify: false, leading: 0.5em),
    context {
      // Sections between this chapter heading and the next level-1 heading.
      let next = query(heading.where(level: 1).after(here()))
        .first(default: none)
      let sections = heading.where(level: 2).after(here())
      if next != none { sections = sections.before(next.location()) }
      show outline.entry: it => link(it.element.location(), grid(
        columns: (0.7cm, 1fr),
        text(weight: "bold", it.prefix()), section-title(it.element),
      ))
      set outline.entry(fill: none)
      outline(title: none, target: sections)
    },
  )
  if quote != none {
    v(1cm)
    epigraph(quote, author)
  }
  v(1.2cm)
}

// ---------------------------------------------------------------------------
// Figures and tables
//
// body-*   in the text column; append a <label> to reference it.
// margin-* in the right margin; pass id: <label> to reference it.
// `body` is any content: image("../images/photo.jpg"), a diagram, a table.

#let body-figure(body, caption: none, alt: none) = figure(
  body,
  kind: image,
  caption: caption,
  alt: alt,
)

#let body-table(body, caption: none) = figure(
  body,
  kind: table,
  caption: caption,
)

#let margin-caption(number, caption) = {
  set text(size: caption-size, fill: black)
  set par(justify: true)
  [*#caption.supplement #context caption.counter.display(caption.numbering):*
    #caption.body]
}

#let margin-figure(body, caption: none, alt: none, id: none) = [
  #marginalia.notefigure(
    align(center, body),
    kind: image,
    caption: caption,
    alt: alt,
    side: "right",
    alignment: "top",
    shift: true,
    keep-order: true,
    show-caption: margin-caption,
    text-style: (size: text-size),
  )
  #id
]

#let margin-table(body, caption: none, id: none) = [
  #marginalia.notefigure(
    align(center, body),
    kind: table,
    caption: caption,
    side: "right",
    alignment: "top",
    shift: true,
    keep-order: true,
    show-caption: margin-caption,
    text-style: (size: text-size),
  )
  #id
]

// A short note in the right margin.
#let margin-note(body) = marginalia.note(
  numbering: none,
  side: "right",
  alignment: "top",
  shift: true,
  keep-order: true,
  text-style: (size: caption-size),
  par-style: (first-line-indent: 0pt),
  body,
)

// A figure made of several panels (a), (b), ...: pass figure(...), <label>
// pairs, as in subpar.grid. The group is referenced with id: <label>.
#let body-subfigures(
  ..panels,
  caption: none,
  alt: none,
  id: none,
  columns: (1fr, 1fr),
  gutter: 0.5cm,
) = context {
  let chapter = counter(heading).get().first()
  set figure(alt: alt)
  subpar.grid(
    ..panels.pos(),
    columns: columns,
    gutter: gutter,
    caption: caption,
    label: id,
    numbering: n => numbering("1.1", chapter, n),
    numbering-sub-ref: (n, panel) => numbering("1.1a", chapter, n, panel),
    supplement: [Fig.],
    show-sub-caption: (number, it) => {
      set text(size: caption-size, fill: black)
      set par(justify: false)
      align(center)[#strong(number) #it.body]
    },
  )
}

#let margin-subfigures(..panels, caption: none, alt: none, id: none) = (
  marginalia.note(
    numbering: none,
    side: "right",
    alignment: "top",
    shift: true,
    keep-order: true,
    text-style: (size: text-size),
    par-style: (first-line-indent: 0pt),
    body-subfigures(
      ..panels.pos(),
      caption: caption,
      alt: alt,
      id: id,
      columns: (1fr,),
      gutter: 0.3cm,
    ),
  )
)

// ---------------------------------------------------------------------------
// Drawings, styled with the book's line width and text size

#let algorithm-figure = algorithmic.algorithm-figure.with(
  line-numbers-format: number => grid.cell(align: right)[#number],
)

// A CeTZ canvas for geometry and plots.
#let diagram-canvas(body, ..options) = cetz.canvas(..options, {
  cetz.draw.set-style(
    stroke: rule-thickness,
    mark: (stroke: rule-thickness),
    axes: (
      tick: (stroke: rule-thickness, minor-stroke: rule-thickness),
      grid: (stroke: (thickness: rule-thickness)),
      minor-grid: (stroke: (thickness: rule-thickness)),
    ),
  )
  body
})

// Nodes and arrows (flowcharts, commutative diagrams).
#let fletcher-diagram = fletcher.diagram.with(
  node-stroke: rule-thickness,
  edge-stroke: rule-thickness,
  label-size: text-size,
)

// State machines, from finite.create-automaton(...).
#let automaton(spec, style: (:), ..options) = {
  let defaults = (
    stroke: rule-thickness,
    mark: (stroke: rule-thickness),
    state: (
      stroke: rule-thickness,
      label: (size: text-size),
      initial: (stroke: rule-thickness, label: (size: text-size)),
    ),
    transition: (stroke: rule-thickness, label: (size: text-size)),
  )
  finite.automaton(spec, style: cetz.styles.merge(defaults, style), ..options)
}

// Binary search trees and graphs.
#let data-structure-style = (
  node-stroke: rule-thickness + rgb("#333333"),
  edge-stroke: rule-thickness + rgb("#333333"),
  box-stroke: rule-thickness + rgb("#333333"),
  node-text: (size: text-size),
  index-text: (size: text-size),
  operation-text: (size: text-size),
  algorithm-label-text: (size: text-size),
)

#let bst(style: (:), ..options) = typed-dsa.bst(
  style: cetz.styles.merge(data-structure-style, style),
  ..options,
)

#let graph(adjacency, style: (:), ..options) = typed-dsa.graph(
  adjacency,
  style: cetz.styles.merge(data-structure-style, style),
  ..options,
)
