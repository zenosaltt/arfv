#let release-tag = sys.inputs.at("release-tag", default: "")

#page(
  paper: "a4",
  margin: 0pt,
  header: none,
  footer: none,
  numbering: none,
)[
  #place(top + left)[
    #image(
      "../images/broadperspective.jpeg",
      width: 210mm,
      height: 297mm,
      fit: "cover",
    )
  ]
  #place(bottom + left, dx: 12mm, dy: -18mm)[
    #rect(
      width: 186mm,
      height: 79mm,
      fill: rgb(17, 17, 17, 78%),
      radius: 2mm,
      inset: (left: 11mm, right: 11mm, top: 9mm, bottom: 9mm),
    )[
      #set par(justify: false, first-line-indent: 0pt)
      #text(size: 12pt, weight: "bold", fill: white)[Zeno Saletti]
      #v(5mm)
      #text(size: 24pt, weight: "bold", fill: white)[
        Automated Reasoning \
        and Formal Verification
      ]
      #v(6mm)
      #text(size: 10pt, fill: white)[
        #if release-tag != "" {
          [VERSION #release-tag]
        } else {
          [DRAFT #datetime.today().display()]
        }
      ]
    ]
  ]
]
