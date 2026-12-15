<p align="center">
  <a href="https://www.latex-project.org/"><img src="https://img.shields.io/badge/LaTeX-3-008080?style=flat-square&logo=latex" alt="LaTeX3"></a>
  <a href="https://www.luatex.org/"><img src="https://img.shields.io/badge/engine-LuaLaTeX-2c5aa0?style=flat-square" alt="LuaLaTeX"></a>
  <a href="https://www.latex-project.org/lppl/"><img src="https://img.shields.io/badge/license-LPPL%201.3c-lightgrey?style=flat-square" alt="LPPL 1.3c"></a>
</p>

<h1 align="center">synaptic</h1>

<p align="center">A modular LaTeX3 design system for academic articles, books, lectures, notes, and presentations.</p>

`synaptic` provides mode-aware layouts, Unicode mathematics, bilingual labels,
semantic colour tokens, and a fully namespaced public API. It requires
LuaLaTeX and LaTeX 2023-11-01 or later. Print-oriented modes use KOMA-Script;
presentation mode uses the `beamer` class.

## Quick start

Install the package into your user TeX tree from the repository root:

```bash
l3build install
kpsewhich synaptic.sty
```

The package is available to LuaLaTeX from any working directory after
installation. Re-run `l3build install` after updating the sources.
Use `l3build install --full` to include the manuals, examples, and documented
sources in the TeX tree.

Then compile a KOMA-Script document with LuaLaTeX:

```latex
\documentclass[11pt]{scrartcl}
\usepackage[mode=journal,theme=ocean]{synaptic}

\SynapticTitle{A Clear Academic Article}
\SynapticAuthor[1]{Ada Author}
\SynapticAffiliation[1]{Department of Typesetting}
\SynapticEmail{ada@example.org}
\SynapticSubject{A short article example}
\SynapticKeywords{LaTeX, typography}
\begin{synabstract}A concise abstract.\end{synabstract}

\begin{document}
\SynapticMakeTitle
\section{Introduction}
\begin{syntheorem}A readable theorem.\end{syntheorem}
\end{document}
```

Ready-to-compile documents for every mode live in
[`examples/`](https://github.com/lzxcr/synaptic/tree/main/examples).
Compile twice to resolve contents, cross-references, and presentation progress.
For Chinese text, add `lang=zh`; `cjk-profile=fandol` uses fonts included with TeX.

## Requirements

- LuaLaTeX; pdfLaTeX and XeLaTeX are rejected.
- A KOMA-Script class for `journal`, `book`, `lecture`, and `notes`. Use
  `scrbook` for `mode=book`; the shorter print modes normally use `scrartcl`
  or `scrreprt`.
- The `beamer` class for `mode=beamer`; `aspectratio=169` is recommended.
- TeX Gyre and Latin Modern fonts, supplied by standard TeX distributions.
- A recent TeX distribution containing `expl3`, `fontspec`, `unicode-math`,
  `geometry`, `microtype`, `thmtools`, `tcolorbox`, and PGF.
- For `lang=zh`: `ctex` and Source Han Serif/Sans CN, or `cjk-profile=fandol`
  for distribution-supplied Chinese fonts.

The package respects the paper size selected by the class and never forces A4.

## Configuration

| Key | Default | Values | Runtime? |
|---|---:|---|:---:|
| `mode` | `journal` | `journal`, `book`, `lecture`, `notes`, `beamer` | No |
| `theme` | `ocean` | `ocean`, `jade`, `graphite`, `forest`, `midnight`, `paper` | Yes |
| `background` | `white` | Any xcolor expression | Yes |
| `font-profile` | `pagella` | `pagella`, `termes`, `latin-modern` | No |
| `cjk-profile` | `source-han` | `source-han`, `fandol` | No |
| `cjk-emphasis` | `weight` | `weight`, `font` | No |
| `lang` | `en` | `en`, `zh` | No |
| `toc` | `false` | Boolean | Yes |
| `toc-layout` | `top` | `top`, `inline`, `page` | Yes |
| `title-layout` | `auto` | `auto`, `inline`, `compact`, `page`, `sequence` | No |
| `numbering` | `auto` | `auto`, `section`, `chapter`, `continuous`, `none` | No |
| `color-mode` | `screen` | `screen`, `print`, `mono` | No |
| `density` | `balanced` | `compact`, `balanced`, `airy` | No |
| `measure` | `auto` | `auto`, `narrow`, `standard`, `wide` | No |
| `theorem-style` | `boxed` | `boxed`, `plain` | No |
| `card-radius` | `3pt` | Any dimension, clamped to `0pt`–`6pt` | No |
| `rail-width` | `2.2pt` | Clamped between the effective `rule-weight` and `3pt` | No |
| `rule-weight` | `0.4pt` | Any dimension, clamped to `0pt`–`3pt` | No |
| `binding-offset` | `0pt` | Any dimension | No |

Only `theme`, `background`, `toc`, and `toc-layout` change after loading:

```latex
\SynapticSetup{theme=paper,background=blue!10,toc=false,toc-layout=page}
```

`card-radius`, `rail-width`, and `rule-weight` write to the design-token layer.
Corner radius, rail width, hairline weight, card padding, and the title vertical
rhythm are declared once in `synaptic-layout` and read by name in all five modes,
so one value reaches every card. Every card derives from one of two styles:
`synaptic/card-base` (a softly tinted surface with a hairline enclosing border) or
`synaptic/card-railed` (the same surface with a semantic west rail). Problems,
solutions, and remarks have distinct, coordinated ink, surface, and border
roles. Closing summary cards use the derived `syn-summary` role for both title
and rail. The `jade` theme and `background=syn-paper` provide a warm, lightly tinted
reading surface. See [the colour guide](https://github.com/lzxcr/synaptic/blob/main/docs/color-system.md).

`background` accepts any xcolor expression and re-derives every semantic
colour role against the selected page colour. Surfaces, borders, and hairlines
blend with the background; on dark canvases, neutral ink and the theme's brand,
accent, and status colours all lift automatically. Switching back to a light
background restores the registered palette exactly. In Beamer mode the
per-frame background canvas follows the same setting.
Apply background changes at page or frame boundaries; use `\clearpage` before
changing a print document's page colour. `color-mode=mono` produces neutral
greys with a neutral background; an explicitly coloured canvas retains its hue.

Unknown package options and attempts to mutate load-time settings are errors;
configuration mistakes are never silently ignored.

### Modes

| Mode | Recommended class | Main behaviour |
|---|---|---|
| `journal` | `scrartcl` | Inline article title, publication metadata, running heads |
| `book` | `scrbook` | Book title sequence, mirrored navigation, matter helpers |
| `lecture` | `scrartcl` / `scrreprt` | Course masthead and teaching cards |
| `notes` | `scrartcl` | Compact masthead and knowledge cards |
| `beamer` | `beamer` | Projection-first frames, agenda and section slides, progress navigation |

Beamer mode uses the same metadata, themes, mathematics, and namespaced
statements as the print modes:

```latex
\documentclass[aspectratio=169]{beamer}
\usepackage[mode=beamer,theme=midnight,numbering=none]{synaptic}
\SynapticTitle{A Clear Presentation}
\SynapticInstructor{Ada Lecturer}
\begin{document}
\SynapticMakeTitle
\section{First idea}
\SynapticSectionFrame
\begin{frame}{One claim}
  \begin{syntheorem}A focused result.\end{syntheorem}
\end{frame}
\end{document}
```

`\SynapticAgendaFrame` and `\SynapticSectionFrame` provide explicit slide
navigation. With `toc=true`, `toc-layout=inline`, `top`, and `page` select an
agenda on the title frame, a regular agenda frame, or a plain agenda frame.
Content frames align to the top by default; pass the Beamer frame option `c`
to centre an individual frame vertically.
The standard `\titlegraphic{...}` command is typeset right-aligned in the
bottom row of the title frame (next to or instead of the `\SynapticTags`
line). Numbered agenda entries, aligned frame headings, and a progress footer
whose rule sits above its labels keep navigation consistent. Namespaced statements render as single semantic
cards; native blocks and native `theorem`, `definition`, and `example`
environments use the same surfaces and side rails.

### Typography

Fonts resolve through a profile, role overrides, and role-specific fontspec
features. Resolution is deterministic; a missing selected font is an error.

| Role | Default (`font-profile=pagella`) |
|---|---|
| Latin text / mathematics | TeX Gyre Pagella / TeX Gyre Pagella Math |
| Sans / mono | TeX Gyre Heros / TeX Gyre Cursor |
| Chinese (`cjk-profile=source-han`) | Source Han Serif / Sans CN |
| Chinese emphasis | Upright weight from the current family |

`font-profile=termes` and `font-profile=latin-modern` offer complete alternative
profiles. `font-main`, `font-sans`, `font-mono`, `font-math` and the CJK role
keys override individual families; matching `font-...-features` keys control
OpenType features. Explicit overrides take precedence regardless of key order.
A named `font-math-bold` uses a real bold mathematics face; otherwise one
synthetic bold version of the chosen math font is registered. The default
math font includes the double-subset symbols without range patches.

`cjk-profile=fandol` works with TeX-distributed Chinese fonts.
`cjk-emphasis=font` selects a separate emphasis family; the default weight
policy has no WenKai dependency and never synthesizes Chinese slant.
See [the font system guide](https://github.com/lzxcr/synaptic/blob/main/docs/font-system.md) for every role and examples.


## Public API

Every Synaptic-owned command and environment is namespaced. The package does
not redefine `abstract`, `proof`, or generic theorem environments supplied by
the document class or another package.

### Metadata and titles

| Command or environment | Purpose |
|---|---|
| `\SynapticTitle{...}` | Required title |
| `\SynapticSubtitle{...}` / `\SynapticShortTitle{...}` | Display and running titles |
| `\SynapticDate{...}` | Explicit document or lecture date |
| `\SynapticAuthor[mark]{...}` | Repeatable author and affiliation mark |
| `\SynapticAffiliation[mark]{...}` | Repeatable affiliation |
| `\SynapticEmail{...}` | Repeatable email |
| `\SynapticSubject{...}` / `\SynapticKeywords{...}` | PDF and printed metadata |
| `synabstract` | Captured abstract rendered by the mode title |
| `\SynapticMakeTitle` | Validate metadata and render the title |

Journal mode also provides `\SynapticCorrespondence`,
`\SynapticPublicationInfo`, repeatable `\SynapticAuthorNote`, and
`\SynapticStatement`. Book, lecture, notes, and Beamer metadata are demonstrated in
the bundled examples and manuals.

### Statements and proofs

The statement family is `syntheorem`, `synlemma`, `synproposition`,
`syncorollary`, `synaxiom`, `synconjecture`, `synclaim`, `synproperty`,
`synexample`, `synexercise`, `syndefinition`, `syncriterion`, `synconvention`,
`synproblem`, `synsolution`, `synremark`, `synnote`, and `synwarning`.
`synproof` provides the matching proof presentation without changing the
standard `proof` environment.

Numbered statements share one counter. Books use chapter scope by default; shorter
modes use section scope. Hyperlink anchors include the structural parent, so
the same displayed counter value in different sections never collides.
`numbering=none` removes statement numbers while retaining the selected card
style. `numbering=chapter` requires a class with chapters.

A local `\SynapticStatementTitle{...}` replaces the visible heading without
changing its counter or hyperlink behavior:

```latex
\begingroup
\SynapticStatementTitle{Problem 1}
\begin{synproblem}A statement.\end{synproblem}
\endgroup
```

Declare a custom statement with a namespaced environment name:

```latex
\SynapticNewTheorem[remark]{synobservation}{Observation}
```

Declare custom statements in the preamble. The style is `plain`, `definition`,
or `remark`; `theorem-style` controls whether they receive a card. Custom names
must begin with `syn` followed by a lowercase letter; remaining characters
may be lowercase letters or digits. Duplicate names are errors.

### Themes

Define an immutable custom theme, then activate it through the one runtime
configuration interface:

```latex
\SynapticDefineTheme{brand}{blue!70!black}{gray!80!black}[orange!80!black]
\SynapticSetup{theme=brand}
```

Theme identifiers are lowercase slugs and cannot replace existing themes.
Extensions can consume `syn-primary`, `syn-secondary`, `syn-accent`,
`syn-summary`,
`syn-danger`, `syn-warning`, `syn-success`, the `syn-surface-soft` /
`syn-surface` / `syn-surface-strong` ladder, `syn-border`, and the inverse-ink
roles `syn-on-primary` and `syn-on-danger`.

## Development and release

The repository separates package sources, documentation, examples, and tests:

```text
source/      fourteen modules, documentation driver, DocStrip installer
docs/        bilingual manuals and font/colour guides
examples/    complete documents for all five modes
testfiles/   regression inputs and expected output
scripts/     verification and cleanup commands
build.lua    l3build configuration
build/       generated files only; ignored by Git
```

```bash
./scripts/verify  # regression suite, manuals, examples, diagnostic scan
l3build unpack    # extract installable modules into build/unpacked
l3build doc       # compile documentation and examples into build/doc
l3build ctan      # build tested TDS and CTAN archives
l3build install   # install into the user TeX tree
./scripts/clean   # remove build/ and generated release archives
```

[`source/`](https://github.com/lzxcr/synaptic/tree/main/source) contains the
fourteen implementation modules, the `synaptic.dtx` documentation driver,
and the `synaptic.ins` extractor in one directory. Edit the matching `.dtx`
file and run `l3build check` / `l3build install` from the repository root.

Extracted `.sty`/`.def` files live in `build/unpacked/`, typesetting inputs,
logs, and intermediate files in `build/typeset/`, and final PDFs and staged
release documentation in `build/doc/`. Builds never write generated files
into the source directories. The `ctan` target also creates
`synaptic-ctan.zip` and `synaptic.tds.zip` at the repository root.
All generated files are untracked. `./scripts/clean` removes these build
outputs without affecting the installed package in your TeX tree.

To compile directly from a checkout without installing:

```bash
l3build unpack
TEXINPUTS="$PWD/build/unpacked//:" lualatex document.tex
```

## Documentation

- [English user manual source](https://github.com/lzxcr/synaptic/blob/main/docs/synaptic-user-en.tex)
- [中文用户手册源码](https://github.com/lzxcr/synaptic/blob/main/docs/synaptic-user-zh.tex)
- [English technical reference source](https://github.com/lzxcr/synaptic/blob/main/docs/synaptic-tech-en.tex)
- [中文技术参考源码](https://github.com/lzxcr/synaptic/blob/main/docs/synaptic-tech-zh.tex)
- [Font roles, profiles, and migration](https://github.com/lzxcr/synaptic/blob/main/docs/font-system.md)
- [Colour roles, backgrounds, and statement titles](https://github.com/lzxcr/synaptic/blob/main/docs/color-system.md)
- [Documented implementation](https://github.com/lzxcr/synaptic/tree/main/source) and [documentation driver](https://github.com/lzxcr/synaptic/blob/main/source/synaptic.dtx)

Run `l3build doc`; all PDFs are written under `build/doc/` and included in
release archives.

## License

LPPL 1.3c or later. See [LICENSE](https://github.com/lzxcr/synaptic/blob/main/LICENSE).
