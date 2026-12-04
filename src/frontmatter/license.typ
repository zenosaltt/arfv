#let cover-credit = [
  Cover photograph: _The Broad_, by Zeno Saletti. Los Angeles, CA, May 2026.
]

#page(
  paper: "a4",
  margin: 0pt,
  header: none,
  footer: none,
  numbering: none,
)[
  #set par(justify: false, first-line-indent: 0pt)
  #align(center + horizon)[
    #text(size: 9pt)[Last build: #datetime.today().display()]
    #v(1.2cm)
    #text(size: 9pt)[© 2026 Zeno Saletti]
    #v(0.35cm)
    #text(size: 9pt)[#cover-credit]
    #v(0.35cm)
    #text(size: 9pt)[
      Original text, illustrations, and cover photograph licensed under \
      Creative Commons Attribution-ShareAlike 4.0 International
    ]
    #v(0.2cm)
    #text(size: 8pt)[
      #link("https://creativecommons.org/licenses/by-sa/4.0/")[
        creativecommons.org/licenses/by-sa/4.0/
      ]
    ]
    #v(0.45cm)
    #link("https://creativecommons.org/licenses/by-sa/4.0/")[
      #image("../images/cc-by-sa.svg", width: 88pt)
    ]
    #v(0.7cm)
    #text(size: 7.5pt)[
      Third-party content retains its respective license.
    ]
  ]
]
