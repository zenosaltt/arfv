// The book: reading order of all components.
// Chapters start on an odd page by themselves; a blank page is added
// when needed.
#import "template.typ": book, part

#set document(
  title: "Automated Reasoning and Formal Verification",
  author: "Zeno Saletti",
)
#show: book

// Front matter: unnumbered pages, left out of the table of contents.
#[
  #set heading(numbering: none, outlined: false, bookmarked: true)
  #include "frontmatter/cover.typ"
  #include "frontmatter/license.typ"
  #include "frontmatter/disclaimer.typ"
  #include "frontmatter/acknowledgments.typ"
  #include "frontmatter/preface.typ"
  #include "frontmatter/contents.typ"
]

#part[Automated Reasoning]
#include "chapters/sat.typ"
#include "chapters/smt.typ"

#part[Formal Verification]
#include "chapters/ctl-model-checking.typ"

// Back matter: unnumbered, listed in the table of contents.
#[
  #set heading(numbering: none)
  #include "backmatter/references.typ"
  #include "backmatter/index.typ"
]
