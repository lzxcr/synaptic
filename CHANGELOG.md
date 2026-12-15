# Changelog

## [Unreleased]

## [6.1.0] — 2026-12-15

### Changed

- Softened semantic card outlines so the tinted surface and west rail carry
  the role while the hairline remains a quiet boundary. Reduced the light and
  dark border mixes, keeping the same design tokens and geometry.
- Added the derived `syn-summary` colour role and used it for the closing
  summary cards in lecture, notes, and Beamer modes. Summary titles and west
  rails now share one accent-derived hue instead of mixing a primary title
  with an accent rail.
- Coloured the shared title kicker with `syn-primary`, giving notes mastheads,
  book covers, front matter, and Beamer dividers a coherent accent.
- Recomposed Beamer frames: content is top-aligned by default (pass the frame
  option `c` to centre an individual frame), the signal-rail gap is regular,
  section titles are larger, and plain agenda entries use a more legible
  13pt size. The progress rule now sits above the compact footer labels with
  breathing room below it instead of touching the bottom edge of the slide.
- Removed the duplicated e-mail line from the journal example's title block;
  correspondence remains visible once.

### Fixed

- Unified summary-card colour roles so the title and rail can no longer
  diverge between lecture and notes/Beamer templates.
- Prevented the Beamer progress bar from being clipped at the canvas edge.

### Documentation

- Documented the summary role, top-aligned Beamer content, restructured footer
  progress rule, and release version 6.1.0 across the README, both user
  manuals, the technical references, the colour guide, and the documented
  source.

## [6.0.1] — 2026-09-19

### Fixed

- Preserve the normal paragraph indentation after numbered and starred
  chapter/section headings in Chinese print modes, including front-matter
  chapters and lower section levels. Separate KOMA's indentation setting from
  the heading skips, preserving their natural spacing and stretch/shrink.
  English and Beamer paragraph conventions are unchanged.

### Changed

- Consolidated the fourteen implementation modules, documentation driver,
  and DocStrip installer in one `source/` directory. Standard l3build
  commands continue to run from the repository root.
- Separated final PDFs and staged release documentation in `build/doc/`
  from typesetting inputs, logs, and intermediate files in `build/typeset/`.
  Documentation builds copy their inputs from `docs/` and `examples/`
  without writing generated files into the source directories.
- Added `scripts/clean` to remove all build output and the two generated
  release archives. Updated the manuals, repository map, installation
  checks, and README links for the revised layout and distribution archives.

## [6.0.0] — 2026-09-18

### Changed

- Split the documented implementation into fourteen `modules/*.dtx` files.
  The root driver assembles the documentation; extraction works in both the
  source tree and l3build's staging directory.
- Replaced the fixed Libertinus stack and symbol-range patches with explicit
  font profiles, per-role overrides, and per-role features. Pagella is the
  default; Termes and Latin Modern profiles are available. The normal and bold
  mathematics versions are selected together and tested with script sizes.
  Text-based math alphabets are registered after both versions are created,
  using real text faces; this prevents version registration from dropping
  upright, italic, bold, sans, or monospaced math letters.
- Added Source Han and Fandol CJK profiles. Chinese emphasis uses upright
  family weights by default; a separate emphasis font is optional.
- Added the jade palette, `syn-paper` canvas, and separate problem, solution,
  and remark colour roles. Cards use soft surfaces, thin enclosing borders,
  and restrained semantic rails, including on dark and monochrome canvases.
- Folded the former two-symbol regression into the complete font-profile
  suite, which also asserts actual glyph families, weights, and restoration.
- Added locally scoped `\SynapticStatementTitle` for a complete custom heading
  while retaining the statement's counter and hyperlink behavior.
- Normalised border weights to `0pt`–`3pt` before resolving card rails;
  running-head separators now use the same effective rule weight. Centralised
  the 5pt gap used by presentation cards.
- Aligned lecture and notes title groups to the left, unified muted subtitle
  ink, and placed notes-card headings and bodies on one continuous surface.
  Refreshed the notes example with the jade palette and mathematical content.
- Updated the English and Chinese manuals, font and colour guides, and README
  with consistent option ranges, working Chinese examples, installation
  instructions, and the current module and verification workflows.

### Fixed

- Convert every xcolor background model to RGB before testing brightness, so
  dark HSB backgrounds select light text correctly and CMYK uses xcolor's
  actual conversion.
- Retain custom theme base colours beyond the defining TeX group, matching
  the persistent theme registry.
- Scope Beamer card state to each statement environment, so native and
  Synaptic statements can nest without closing the wrong card.
- Removed duplicated spacing before journal authors, closed the abstract
  boundary when keywords are absent, and corrected Chinese lecture-number
  labels on Beamer frames.
- Require all ten expected documentation and example PDFs and logs to exist
  and be nonempty during verification. Font and PDF backend warnings now fail the
  diagnostic scan, and scanner failures cannot silently pass.

This release intentionally changes the default type design. Font settings
are load-time options; documents requiring another design should select it
explicitly. The default math face includes `\Subset` and `\Supset`, preserving
coverage from the earlier two-symbol fix without a separate fallback font.

## [5.4.0] — 2026-09-14

### Added

- A design-token layer in `synaptic-layout`. Corner radius, rail width,
  hairline weight, card padding, the inter-card gap, the motif geometry, and
  the title vertical rhythm are now declared exactly once and read by name in
  every mode. Three of them are public load-time keys: `card-radius`
  (default `2pt`, clamped to `0pt`–`6pt`), `rail-width` (default `2.2pt`,
  clamped between `rule-weight` and `3pt`), and `rule-weight`
  (default `0.4pt`).
- `synaptic/card-railed`, the semantic variant of the shared card primitive.
  It closes a card with a west rail instead of a north hairline, so a card
  carries exactly one edge that means something.

### Changed

- Consolidated every card in the bundle onto two styles. The theorem
  environments, the lecture teaching cards, the notes cards, and the Beamer
  cards previously restated their own corner radius, stroke weights, and
  padding — rails alone appeared at 2.0pt, 2.2pt, 2.4pt, 2.6pt, and 3.0pt, and
  padding at four different scales. They now all derive from
  `synaptic/card-base` and `synaptic/card-railed`, so one value reaches all
  five modes.
- Unified every semantic card onto one surface token. Alert and example bodies
  no longer mix a further 5% of their own hue into the page colour, which had
  produced three near-duplicate off-whites on a single slide.
- Replaced the detached accent square with a single full-measure two-tone rule
  in the title motif, the chapter opening, and the contents header. At 2.6pt
  the square read as a stray dot beside a long rule, and in the title motif it
  sat visibly below the rule's baseline. The node now survives only in the
  running-head and footer marks, where the rule is short enough for a node to
  read as a node and it is optically centred on the rule it terminates.
- Removed the accent square from section numbering, where it competed with the
  chapter and title vocabulary for no navigational gain.
- Recomposed title matter around a three-step vertical rhythm
  (`tight`/`step`/`loose`), tightening the display group so the title, subtitle,
  and divider read as one composed block.
- Reduced the abstract group from three rules inside 70pt to a single boundary
  above and below the abstract-and-keywords block.
- Reduced the Beamer title from `\huge` to `\LARGE`. A long course title
  previously wrapped to three lines and pushed the metadata band out of a 16:9
  frame.
- Pinned the Beamer content-frame kicker to the full measure. A frame's body is
  a vbox sized by its widest item, so a bare kicker paragraph took the natural
  width of the course line and collapsed the rail beneath it to roughly a
  quarter of the slide.
- Tightened the Beamer frame-title rail and the footer progress indicator, and
  aligned them with the shared stroke tokens.

### Fixed

- Corrected the `midnight` theme accent from `RGB(158,111,18)` to
  `RGB(149,104,17)`. Card titles set in a semantic colour measure 4.16:1
  against the card surface, just under the 4.5:1 that WCAG AA requires at
  card-title size, and `midnight` was the only one of the thirty theme-role
  combinations that failed. The corrected colour is the same amber at 6% lower
  value, measures 4.62:1, and leaves the lowest contrast anywhere in the
  palette at 4.62:1.
- Removed the duplicate `tcolorbox` requirement and the duplicated card
  declarations from `synaptic-theorem`, which now extends the primitive that
  `synaptic-layout` owns.

## [5.3.0] — 2026-09-04

### Changed

- Refined all five built-in palettes around calmer, contrast-safe primary,
  secondary, and accent colours. Theme values are now retained as stable base
  colours and re-derived reversibly whenever the page background changes.
- Dark backgrounds now adapt the public brand and status roles as well as body
  ink: primary, secondary, accent, danger, warning, and success colours lift
  for legibility, while neutral text, rules, and a three-step surface ladder
  derive directly from the canvas.
- Consolidated theorem, title-metadata, lecture, notes, and Beamer cards on one
  shared skin, aligning corner radius, hairline weight, background behaviour,
  and semantic side rails across document modes.
- Reworked Beamer's visual hierarchy: frame headings use a full-measure signal
  rail, numbered contents entries have stable alignment, section dividers are
  quieter, and the footer progress indicator now combines a faint track with a
  clamped active segment inside the text margins.
- Replaced saturated native-block title strips with single-layer, lightly
  tinted cards whose title and west rail carry the semantic colour. Regular,
  example, alert, and native theorem blocks now match namespaced statement and
  teaching cards.
- Rebalanced the Beamer title frame with a shared metadata card, safer empty
  metadata handling, a larger dedicated agenda composition, and cleaner tag /
  title-graphic alignment.

### Fixed

- Removed print-oriented `\Needspace` reservations from statements inside
  Beamer frames.
- Repaired the dark-background Beamer regression fixture, which placed expl3
  control sequences directly inside a collected frame body and therefore
  tokenized underscores before `\ExplSyntaxOn` could take effect.

## [5.2.0] — 2026-09-02

### Added

- Added the `background` key (any xcolor expression, default `white`) for the
  page background. It is accepted both in `\usepackage` options and at runtime
  through `\SynapticSetup`.

### Changed

- Derived colour roles now blend against the literal page background instead
  of a hard-coded white, so light-tinted documents stay coherent without
  touching the theme.
- Added a relative-luminance switch in the colour system: dark backgrounds
  automatically flip body and muted text to light inks and lighten decorative
  rules and borders. Beamer frames follow the same background through the
  frame background canvas.
- Bumped the documented bundle and extracted modules to version 5.2.0.

### Fixed

- Beamer title kicker now separates the mode word or course code from the
  course name with a bullet even when `\SynapticCourseCode` is not set;
  previously `\SynapticCourse{...}` alone printed e.g. “演示文稿课程名”
  with no separator.
- Beamer section dividers now typeset the section number in the section-title
  voice: the muted index and the dark title read as one two-line heading pair
  instead of a stray small numeral floating above the oversized title.
- Beamer native blocks (`block`, `alertblock`, `exampleblock`) no longer
  overflow the text margins.  Beamer's default block template pads its
  contents with `colsep` skips inside a box whose natural width then exceeds
  \textwidth, and the fallback box lets that overhang protrude into the outer
  margins (measured ~3pt on each side). The `synaptic` block template wraps
  the block in a single tcolorbox card exactly `\linewidth` wide and shares
  the card geometry with semantic statement cards.
- Beamer statement environments no longer produce a double card. Semantic
  statements are wrapped in a tcolorbox by `synaptic-theorem`, but Beamer's
  default theorem template opened a second native block inside that box,
  reproducing the card chrome, adding a full title strip, extra height, and
  frame overflow. The `synaptic` theorem template detects the surrounding
  semantic card through the styles and typesets only the amsthm-style head
  line inside it, so every semantic statement renders as one card. Native
  `theorem`, `definition`, and `example` environments retain standard block
  semantics through Synaptic's native-block template.

### Added

- The Beamer title frame now supports the standard `\titlegraphic` command:
  the graphic is typeset right-aligned in the bottom row of the title frame,
  next to (or instead of) the tag line. Previously the only way to place a
  graphic there was to smuggle it into `\SynapticTags` with `\hfill`.

## [5.1.0] — 2026-09-02

### Added

- Added `mode=beamer` for native `beamer` documents, including a responsive
  title frame, three agenda compositions, explicit section-divider frames,
  semantic frame and block styling, and quiet frame-count progress navigation.
- Added `\SynapticAgendaFrame` and `\SynapticSectionFrame`, plus slide-safe
  `synlearninggoals` and `synlecturesummary` cards shared with the lecture
  vocabulary.
- Added a complete 16:9 presentation example and English/Chinese Beamer
  regression coverage.

### Changed

- Class validation is now mode-aware: print modes require KOMA-Script while
  Beamer mode explicitly requires the `beamer` class.
- Shared layout, metadata, contents, density, and measure systems now dispatch
  cleanly between paged documents and presentation frames. Beamer PDF metadata
  is synchronized through the class-native interfaces to avoid late hyperref
  mutations.
- Bumped the documented bundle and extracted modules to version 5.1.0.

### Fixed

- Clamped presentation progress widths during the first compilation pass, when
  Beamer may not yet know the final frame total.

## [5.0.0] — 2026-08-31

### Removed

- Removed the `fontset` option and the XCharter, STIX Two, and Latin Modern
  selection and fallback branches.
- Removed Noto CJK and Fandol font probing. Chinese typography no longer
  changes according to whichever TeX font bundle happens to be installed.

### Changed

- Standardized Latin text and mathematics on Libertinus Serif, Sans, Mono,
  and Math installed as system fonts.
- Defined bold mathematics as a deterministic synthetic weight of Libertinus
  Math, whose upstream family does not ship a separate bold face.
- Standardized Simplified Chinese on Source Han Serif/Sans CN, with LXGW
  WenKai for emphasized Chinese text.
- Missing fonts are now explicit configuration errors instead of triggering a
  visually different fallback.

## [4.0.0] — 2026-08-28

### Removed

- Removed all generic public environments. Synaptic no longer owns or
  redefines `abstract`, `proof`, or any unprefixed statement name.
- Removed `extra-math` and `fine-breaking`; Unicode mathematics is part of the
  core font system and a moderate paragraph-breaking policy is always active.
- Removed `\SynapticUseTheme`, the package-internal documentation commands,
  and the unnecessary `seqsplit` dependency. Runtime theme changes now have
  one entry point: `\SynapticSetup`.
- Stopped tracking extracted `.sty`/`.def` files, compiled manuals, and release
  archives. They are reproducible build artifacts, not parallel sources.

### Changed

- Namespaced every public environment under `syn`: `synabstract`, `synproof`,
  the complete `syn…` statement family, and custom statement names beginning
  with `syn`. Existing generic environments remain untouched.
- Adopted expl3's private double-underscore convention across all internal
  functions, variables, constants, and accessors. Global and local scope now
  describe lifetime; the module namespace describes ownership.
- Made theme definitions immutable and separated definition from activation.
  Theme names are validated lowercase slugs and activation uses
  `\SynapticSetup{theme=...}`.
- Unknown package options are errors. `numbering=chapter` without a chapter
  counter is also an error instead of silently falling back to sections.
- Moved manual sources from `srcs/` to `docs/` and made `synaptic.dtx` the only
  implementation source.

### Tooling

- Added a single `scripts/verify` entry point for regression tests, manuals,
  examples, and diagnostic scanning.
- Simplified `l3build` manifests around source files and generated artifacts.
- Updated CI with concurrency control, bounded execution, a current TeX Live
  image, and the shared verification script.

## [3.0.0] — 2026-08-28

### Removed

- Dropped every backward-compatibility shim. The `\pkg`, `\cmd`, and
  `\acknowledgments` aliases and the lowercase `\synapticfrontmatter`,
  `\synapticmainmatter`, and `\synapticbackmatter` aliases are gone; use the
  `\Synaptic…` forms. The import of standard `\title`, `\author`, and `\date`
  metadata is gone: declare metadata with `\SynapticTitle` and friends.
- Removed the obsolete `style` and `color` option-error traps and the
  `box-numbering` option. Statements now have one numbering model.
- Removed the `synaptic-boxes` module and its `synexample`, `synremark`,
  `synwarning`, `synexercise`, and `synbox` environments. Their functionality
  is provided by the theorem family (see below) and by `synlearninggoals`,
  `synlecturesummary`, and the notes cards.

### Changed

- Unified the statement environments onto the shared theorem counter. `example`
  and `exercise` are now plain-style statements, and `warning` is a
  remark-style statement, in every mode and in book/chapter or
  section numbering alike. Collision protection for *foreign* environment
  names remains, but `\SynapticNewTheorem` on an already-declared environment
  is now a hard error instead of a warning.
- Renamed `title-layout=cover` to `title-layout=sequence` after the book title
  sequence it actually produces.
- `\SynapticSetup` now errors on structural keys instead of warning and
  silently ignoring them; only `theme`, `toc`, and `toc-layout` are mutable
  after loading.

### Fixed

- Stopped the pdf backend from reporting duplicate destinations for numbered
  theorem environments. `thmtools`' `numberwithin` registers the structural
  parent for the displayed number and the counter reset, but not in
  hyperref's `cl@<counter>` list, so every environment sharing the `theorem`
  counter produced the same `\theH` anchor. Two theorems in different sections
  therefore collided (e.g. `theorem.1`), yielding the `duplicate destination`
  warning and link targets that could jump to the wrong statement. Synaptic now
  rebuilds `\theH<theorem>` and every sibling environment's anchor against the
  real parent (`section` or `chapter`), so anchors stay unique and links land
  correctly. Applies to the built-in environments and to anything declared via
  `\SynapticNewTheorem`.

## [2.6.1] — 2026-08-28

### Fixed

- Stopped the pdf backend from reporting duplicate destinations for numbered
  theorem environments (brought forward into 3.0.0).

## [2.6.0] — 2026-08-28

### Added

- Completed the heading hierarchy. The run-in `\paragraph` and `\subparagraph`
  levels now inherit the same sans heading voice as the numbered levels instead
  of falling back to the document default. Each deeper level sits in a
  monotonically lighter colour, so a heading used without its intermediate
  level no longer reads with more weight than the level above it.
- Added table-of-contents entries for `\paragraph` and `\subparagraph` with a
  matching muted gradient and deeper indentation, so deep hierarchies stay
  legible when a document opts into that `tocdepth`.

### Changed

- Unified the deeper heading sizes (`subsubsection`, `paragraph`, and
  `subparagraph`) on the same small size, with colour depth carrying the
  remaining distinction, so block and run-in headings scale predictably.

## [2.5.0] — 2026-08-28

### Added

- Introduced a shared “synaptic rail” motif—an asymmetric rule, accent node,
  and quiet continuation line—across title matter, chapter openings, running
  navigation, and intentionally blank book versos. This turns large areas of
  white space into deliberate structure without adding illustrative clutter.
- Added mode-aware title kickers and richer full-page compositions for book
  and notes documents. Book half-title and copyright versos now carry a quiet
  colophon treatment; notes title pages use a stronger editorial hierarchy and
  anchored metadata panel.
- Added bilingual contents and list names to the language layer.

### Changed

- Rebalanced the default page profiles to make better use of A4 and Letter
  paper, especially in book and lecture mode, while preserving readable line
  lengths and the existing `measure` overrides.
- Refined section numbering, folios, chapter/part rules, theorem surfaces,
  teaching cards, and notes cards around one coherent visual vocabulary.
- Reworked the four bundled examples so compiled samples exercise realistic
  hierarchy and page composition instead of looking like sparse smoke tests.
- Made `\SynapticNewTheorem` idempotent for already-defined environments so
  documents written against older built-in theorem sets continue to compile.

## [2.4.0] — 2026-08-27

### Added

- Gave the core theorem environments (`theorem`, `lemma`, `proposition`,
  `definition`) a refined boxed presentation in every mode: a subtle
  theme-tinted background, a west accent bar, and square corners that match
  the existing teaching and notes card language. Proofs remain clean and
  unboxed, and a short statement stays away from the foot of a page through
  `\Needspace` guards.
- Added a broad set of theorem environments with bilingual labels:
  `corollary`, `axiom`, `conjecture`, `claim`, `property`, `criterion`,
  `convention`, `problem`, `solution`, `example`, `remark`, and `note`.
  These share the theorem counter and honour every `numbering` profile.
- Introduced the `theorem-style` package option (`boxed` for the default
  refined presentation, `plain` for the classic unboxed look). It is a
  structural key and is frozen after package loading.
- Wrapped any theorem declared through `\SynapticNewTheorem` in the matching
  boxed style, so custom environments stay visually consistent.
- Refined the table of contents in every mode: top-level (chapter/section)
  entries echo the on-page heading colour in bold, deeper entries stay dark,
  and the number alignment and vertical rhythm are tightened through KOMA's
  `\DeclareTOCStyleEntry`.
- Unified the section-heading family so all numbered levels use the sans
  heading face; `subsubsection` is now set slightly smaller and muted to keep
  the depth hierarchy clear.
- Refined the book mode: chapter headings now set the number and title inline
  with a short primary rule beneath (echoing the title-page bar), and chapter
  table-of-contents entries repeat the primary heading colour in bold so the
  contents echo the on-page structure.

### Changed

- Coloured figure and table caption labels with the secondary theme token so
  the caption language ties into the rest of the design.
- The lecture module now reuses the shared theorem-box styling from
  `synaptic-theorem` instead of redeclaring its own; the visual result is
  unchanged.
- `\SynapticNewTheorem` now accepts the same `plain`, `definition`, and
  `remark` styles and applies the corresponding box treatment.

## [2.3.0] — 2026-08-23

### Added

- Added a hairline separator beneath running heads in every mode
  (`headsepline`, coloured through the dedicated KOMA font), giving the
  journal, book, lecture, and notes navigation a precise editorial finish.
- Added an editorial double rule (strong bar over hairline) beneath journal
  titles.
- Expanded the regression suite from nine to eighteen groups: theme cycling
  and custom themes, print colour delivery, book layout profiles
  (density/measure/binding offset), TOC layouts, standalone title pages, the
  complete book workflow, continuous+separate numbering, extra mathematics
  alphabets, and a Chinese journal test.

### Changed

- Removed the superseded monolithic `\SynapticMakeTitle` implementation from
  `synaptic-title`; the mode-aware title renderers are now the single source
  of truth.
- Unified all teaching and notes card corner radii to square, matching the
  theorem boxes for a consistent card language.

## [2.2.0] — 2026-08-13

### Added

- Added dedicated `synaptic-journal` and `synaptic-notes` modules so all four
  modes now have an explicit design and navigation layer.
- Added mode-aware title renderers: inline journal headings, a book half-title
  and formal title/verso sequence, a course masthead, and a compact notes
  masthead. Standard `\title`, `\author`, and `\date` metadata can be imported.
- Added subtitle, short-title, publication, correspondence, book-production,
  course, lecture, semester, tag, and author-note metadata.
- Added `title-layout`, `numbering`, `box-numbering`, `color-mode`, `density`,
  `measure`, and `binding-offset` configuration keys.
- Added book contents/list/appendix helpers, chapter subtitles, and epigraphs;
  teaching learning-goal/summary cards; and notes key-idea, question, to-do,
  and summary cards.
- Added notes, structural-option, Chinese book, and Chinese lecture regression
  files, expanding the suite to nine test groups.

### Changed

- Automatic tables of contents are now opt-in. This avoids inappropriate TOCs
  in articles and leaves book front-matter ordering under author control.
- Journal titles are inline by default and no longer reset page numbering or
  force a title-page break.
- Book theorem/equation numbering defaults to chapter scope, while shorter
  modes retain section scope. Lecture examples and exercises share the theorem
  counter by default; warnings and remarks are unnumbered.
- Reworked book title matter, part pages, chapter subtitles, front/back matter,
  outer running heads, chapter folios, blank pages, and binding correction.
- Separated readable muted text from decorative pale colours and added print
  and monochrome delivery modes.
- Improved Chinese labels, punctuation, leading, and theorem typography; CJK
  theorem bodies no longer rely on simulated italics.
- Rebalanced line measure, density profiles, caption punctuation, lecture
  cards, and compact notes typography.

### Fixed

- Fixed doubled punctuation such as `Table 2.1..` in chapter-based documents.
- Prevented duplicate PDF page destinations when book main matter resets page
  numbering after unnumbered title matter.
- Prevented short lecture theorems from leaving their proof isolated at the
  top of the next page.
- Fixed unset standard LaTeX title metadata producing spurious author warnings
  when only Synaptic metadata is used.
- Made `numbering=none` safely suppress AMS equation, alignment, gather, and
  multiline numbers without capturing or corrupting alignment bodies.

## [2.1.0] — 2026-08-13

### Fixed
- Repaired the LuaLaTeX startup path: removed invalid unconditional
  `\directlua` code and replaced fragile Lua/font-file probing with complete
  `fontspec` bundle checks and deterministic fallbacks.
- Made `mode=book` work with `scrbook`, including the previously missing
  `abstract` definition, correct chapter acknowledgments, mirrored geometry,
  and stable running heads.
- Corrected lecture-mode `tcolorbox` library ordering, theorem wrapping, key
  syntax, and broken box declarations.
- Fixed custom theme declaration/activation and Unicode PDF metadata encoding.
- Stopped forcing A4 paper and removed blanket bad-box suppression.

### Changed
- Refined line length, vertical rhythm, paragraph indentation, list spacing,
  theorem styles, semantic colours, title composition, book folios, and lecture
  boxes across all four modes.
- Font bundles now use lining proportional figures; STIX Two uses dedicated
  sans and mono companions.
- `\SynapticSetup` now applies only safe runtime keys. Structural keys emit an
  explicit frozen-option warning.
- Added collision-resistant `synexample`, `synremark`, `synwarning`, and
  `synexercise` environments. Generic v2.0 aliases are installed only if free.
- Added `\SynapticSubject`, `\SynapticUseTheme`, styled custom theorems, public
  book matter commands, and starred acknowledgments.

### Tooling and documentation
- Added examples for journal, book, lecture, and notes modes.
- Added five LuaLaTeX regression tests, `l3build` documentation configuration,
  and GitHub Actions CI.
- Reworked the README and bilingual manuals for the v2.1 API; regenerated all
  committed package files and PDF manuals.

## [2.0.0] — 2026-06-05

### Major restructuring
- Complete modular refactoring: single `synaptic.sty` → 10+ modules
- Introduced `mode=` system: `journal`, `book`, `lecture`, `notes`
- Introduced `theme=` system: `ocean`, `graphite`, `forest`, `midnight`, `paper`
- Introduced `fontset=` system: `xcharter`, `libertinus`, `stix2`, `lm`, `auto`
- Introduced font-set auto selection.

### Breaking changes (v1 → v2, no compatibility layer)
- `color=ocean` → `theme=ocean`
- `style=modern/minimal` → `mode=journal/notes`
- `\title{...}` → `\SynapticTitle{...}`
- `\author{...}` → `\SynapticAuthor{...}`
- `\maketitle` → `\SynapticMakeTitle`
- New user API: `\SynapticAffiliation`, `\SynapticEmail`, `\SynapticKeywords`,
  `\SynapticArxiv`, `\SynapticSetup`, `\SynapticNewTheorem`,
  `\SynapticDefineTheme`

### Added
- Lecture mode with tcolorbox `{example}`, `{remark}`, `{warning}`, `{exercise}`,
  `{synbox}` environments
- Book mode with chapter styling, running headers, front/back matter
- Language definition files (`synaptic-lang-en.def`, `synaptic-lang-zh.def`)
- Automatic font-bundle selection

### Fixed
- No longer redefines `\title`/`\author`/`\maketitle` (avoids conflicts)
- `lang=zh` loads CJK fonts only when explicitly requested
- Module separation prevents cross-contamination of settings
