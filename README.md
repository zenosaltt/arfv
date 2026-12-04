![banner]()

# Automated Reasoning and Formal Verification

Welcome to the repository of students' notes of the _Automated Reasoning & Formal Verification (aka ARFV)_ course, powered by [Typst](https://typst.app/docs/) and based on [Prof. Sebastiani's lectures](https://disi.unitn.it/rseba/DIDATTICA/arfv2026/SLIDES/) held at the University of Trento in 2027.

Don't know where to start? Have a look at the table of contents below:
- About PDFs
  - [Download PDFs](#download-pdfs-and-browse-versions)
  - [Build PDFs on your own](#build-the-pdf-on-your-own)
- [Contributing](#contributing)
- [License](#license)


## Download PDFs and browse versions

The [GitHub _Releases_ page](https://github.com/zenosaltt/arfv/releases) stores
the latest PDF of the lecture notes, along with older versions. On that page,
find the asset list and download the `.pdf` file.

Each PDF release shows its version tag (`vx.y.z`) on the cover. The first white
page shows the date when the PDF was built.

> Note: releases are less frequent than commits, so a PDF release may not
> include the latest updates.

## Build the PDF on your own

Since releases are less frequent than commits, you may want to build the PDF
yourself. One of the main goals of this repository is to minimize garbage and
friction and take advantage of existing tools. All you need is:

- _Git_ to clone this repository and maintain a local copy.
- _[Typst](https://github.com/typst/typst#installation) 0.15.1_, a single
  program with no other dependencies. For example, `brew install typst` on
  macOS, `winget install --id Typst.Typst` on Windows, or download it from the
  [releases page](https://github.com/typst/typst/releases/tag/v0.15.1).

Then clone the repository and, from its root, run:

```sh
typst compile --ignore-system-fonts src/main.typ arfv.pdf
```

You will get `arfv.pdf` in the repository root. The first run downloads the
Typst packages used by the notes; their versions are pinned in
[`src/lib.typ`](src/lib.typ), and `--ignore-system-fonts` makes Typst use only
its bundled fonts, so everyone gets the same PDF.

While writing, use `typst watch` instead of `typst compile`: it rebuilds the
PDF after each save. Editors with Typst support, such as VS Code with the
[Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist)
extension, also show a live preview of `src/main.typ`.

## Contributing
Would you like to contribute, such as adding new content to the next PDF release? Did you stumble upon something that doesn't look right? Well, these notes are... notes! They are inherently incomplete, sometimes ugly and unclear. This is the right place to fulfill your needs and solve problems.

GitHub serves as a centralized platform to collect contributions, spot issues, and track progress. We assume you understand how GitHub works--at least we guess so, since you somehow reached this page! See the [CONTRIBUTING.md](CONTRIBUTING.md) file for further details.

## License

© 2026 Zeno Saletti. The original text, illustrations, and cover photograph
(`src/images/broadperspective.jpg`) are by Zeno Saletti and licensed,
along with their Typst sources and generated PDF, under
[Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)](https://creativecommons.org/licenses/by-sa/4.0/).
See [LICENSE](LICENSE) for the legal text.

<div align="center">
  <a target="_blank" href="https://creativecommons.org/licenses/by-sa/4.0/" style="background:none">
    <img src="https://mirrors.creativecommons.org/presskit/buttons/88x31/svg/by-sa.svg" alt="https://creativecommons.org/licenses/by-sa/4.0/">
  </a>
</div>

Third-party course materials and other third-party content are not covered by
the CC BY-SA license unless explicitly stated otherwise.
