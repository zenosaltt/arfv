# Contributing

Install Git and Typst, then follow the
[build instructions](README.md#build-the-pdf-on-your-own). Run commands from
the repository root. Keep the notes in English.

## Table of contents


### Summary of useful links and references
| Name | Source |
| - | - |
| Sebastiani's slides | |
| Typst quick reference | |

## Where things are

```text
src/
├── main.typ            # Reading order: front matter, parts, chapters, back matter
├── template.typ        # Page layout and typography (applied once, in main.typ)
├── lib.typ             # Packages and helpers for writing chapters
├── showcase.typ        # Every element the notes can use, with its code
├── chapters/           # One file per chapter
├── frontmatter/        # Cover, license, preface, contents, ...
├── backmatter/         # References and index
├── images/             # Image files
└── bibliography.bib    # Bibliography sources
```

To write, open a chapter and run `typst watch --ignore-system-fonts
src/main.typ arfv.pdf`, or use the live preview of your editor on
`src/main.typ`. Always compile `main.typ`, not a single chapter: numbering
and references need the whole book.

Content goes in the chapters; layout goes in `template.typ`. When you need an
element you have not used before, look for it in
[`src/showcase.typ`](src/showcase.typ) and copy it. To see the result, compile
the showcase: `typst compile --ignore-system-fonts src/showcase.typ`.

## Writing text

Separate paragraphs with a blank line; a single newline continues the same
paragraph. Writing one sentence per line keeps changes easy to review.
Use `*bold*`, `_emphasis_`, and backticks for inline code; `-` starts a
bullet and `+` starts a numbered list.

The first paragraph after a heading, figure, or list is not indented; the
following ones are. You never need to indent by hand.

## Chapters, sections, and parts

| Level | Syntax | Numbering |
| --- | --- | --- |
| Part | `#part[Title]`, in `main.typ` | Roman numeral |
| Chapter | `= Title` | 1, 2, ... (continuous across parts) |
| Section | `== Title` | 1.1, 1.2, ... |
| Subsection | `=== Title` | unnumbered |

Chapters and parts always start on an odd page; when needed, a page marked
"intentionally left blank" is added automatically.

To add a chapter, create a file in `src/chapters/` with a descriptive name,
for example `bdd.typ`:

```typst
#import "../lib.typ": *

= Binary Decision Diagrams <chap-bdd>

#chapter-opening(
  quote: [An opening quotation.],
  author: [Its author],
)

== A section with a long descriptive title <sec-bdd-intro>
#short-title[Short title]

The section text starts here.
```

Then add `#include "chapters/bdd.typ"` to `src/main.typ`, at the position
where the chapter belongs. The order in `main.typ` decides the chapter
numbers.

`chapter-opening` goes right after the chapter title: it lists the chapter's
sections in the margin and shows the optional quotation. `short-title` is
optional: it changes a section's title only in that margin list.

## Equations and cross-references

Use `$...$` for inline math and `$ ... $` (with spaces inside) for a display.
A display gets a number only if it has a label:

```typst
$ a^2 + b^2 = c^2 $ <eq-pythagoras>

By @eq-pythagoras, the squared lengths satisfy the stated relation.
```

Reference any labeled element with `@label`; Typst writes its number and a
link. Use prefixes such as `chap-`, `sec-`, `eq-`, `fig-`, `tab-`, and
`alg-`. Never type numbers by hand.

## Figures, tables, and drawings

Each chapter imports everything with `#import "../lib.typ": *`.

| Helper | Places |
| --- | --- |
| `body-figure(content, caption: [...], alt: "...")` | an image or drawing in the text column |
| `margin-figure(content, caption: [...], alt: "...", id: <label>)` | an image or drawing in the margin |
| `body-table(table(...), caption: [...])` | a table in the text column |
| `margin-table(table(...), caption: [...], id: <label>)` | a table in the margin |
| `body-subfigures(...)`, `margin-subfigures(...)` | a figure with panels (a), (b), ... |
| `margin-note[...]` | a short note in the margin |
| `algorithm-figure([caption], {...})` | pseudocode |

`content` is an image, `image("../images/photo.jpg")` (paths are relative to
the chapter file), or a drawing made with one of these:

| Drawing | Tools |
| --- | --- |
| Geometry, vectors | `diagram-canvas` with `cetz.draw` |
| Function plots, charts | `diagram-canvas` with `plot` |
| Nodes and arrows, flowcharts | `fletcher-diagram` with `fletcher.node`, `fletcher.edge` |
| Automata | `finite.create-automaton` and `automaton` |
| Trees and graphs | `bst(...).diagram`, `graph(...).diagram` |

Body figures are labeled by appending `<label>` after the call; margin
figures take `id: <label>`. Figures, tables, and algorithms are numbered per
chapter (Fig. 2.3). Always give drawings an `alt` text, and check the PDF for
crowded margins.

Package versions are pinned in `src/lib.typ`, and only there.

## Index and bibliography

Mark a term where it is explained: `#index("Automaton")`, or
`#index("SAT", "solving techniques")` for a nested entry. The marker prints
nothing in the text. Keep spelling and capitalization consistent.

Add sources to `src/bibliography.bib` with a unique key and cite them with
`@key`, optionally with a page: `#cite(<key>, supplement: [p. 10])`. For
online sources, include `url` and `urldate`. Only cited sources appear in the
references; use `#cite(<key>, form: none)` to list one without citing it in
the text.

## Before a pull request

Compile the PDF and look at what you changed: page breaks, captions,
references, index entries, and margins. A PDF can compile and still look
wrong.

Each push and pull request runs the [PDF workflow](.github/workflows/pdf.yml):
it checks spelling with [typos](https://github.com/crate-ci/typos), compiles
the notes and the showcase, and attaches both PDFs to the run as the
`arfv-pdf` artifact. To check spelling locally, install typos and run `typos`.
If it flags a correct word, add it to `_typos.toml`.

## Releases

Create a version tag on the latest `main` commit and push it:

```sh
git switch main
git pull --ff-only origin main
git tag vX.Y.Z
git push origin vX.Y.Z
```

The workflow then builds the PDF with `VERSION vX.Y.Z` on the cover and
publishes it as `ARFV-Notes_vX.Y.Z_ddmmyy.pdf` in a GitHub Release. Without a
tag, the cover shows `DRAFT` and the date.

The date on the cover and on the second page is the date of the last commit,
so building the same commit always gives the same PDF. To set the version on
a local build, pass `--input release-tag=vX.Y.Z` to `typst compile`.
