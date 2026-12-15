# Colour and statement cards

Synaptic 6 keeps long mathematical text neutral and uses colour to identify its role. Every boxed statement has a low-tint hairline outline, a quiet surface, and one narrow left rail. The common padding, radius, and rule options apply across document modes. In print modes, statements can break across pages; intermediate page edges are left open by the breakable skin. Beamer content must fit its frame.

## Recommended reading palette

```tex
\documentclass{scrbook}
\usepackage[
  mode=book,
  lang=zh,
  theme=jade,
  background=syn-paper,
  theorem-style=boxed,
  card-radius=3pt,
  rail-width=2.2pt,
  rule-weight=0.4pt
]{synaptic}
```

`jade` combines deep jade (`RGB 42,101,88`), a neutral charcoal (`46,56,55`), and muted slate blue (`63,93,122`). `syn-paper` is a separate pale warm grey-green (`248,249,245`). Selecting the theme alone leaves the configured background unchanged.

The example uses the default Source Han CN fonts; add `cjk-profile=fandol` to use TeX-distributed Chinese fonts. `card-radius` is clamped to `0pt`–`6pt`; `rule-weight` to `0pt`–`3pt`; `rail-width` stays between the effective rule weight and `3pt`. The default values shown above provide the intended fine border and narrow rail.

| Statement | Ink token | Theme source |
| --- | --- | --- |
| Theorems, examples, exercises | `syn-theorem` | Primary |
| Definition family | `syn-definition` | Accent |
| Problem | `syn-problem` | Primary |
| Solution | `syn-solution` | Accent |
| Remark | `syn-remark` | Warning mixed with secondary |
| Note | `syn-note` | Secondary |
| Warning | `syn-warning` | Warning |

Each role also has `syn-ROLE-surface` and `syn-ROLE-border` tokens, for example `syn-solution-surface`. In the jade palette, problems are green, solutions blue, and remarks a subdued warm ochre. Text in the body always uses `syn-text-dark`; the name is retained for compatibility and also denotes the light body ink on a dark page.

Closing summary cards in lecture, notes, and Beamer modes use `syn-summary`, a derived alias of `syn-accent`, for both the card title and the west rail. The dedicated alias keeps the two semantic cues on the same hue across all three templates while still following runtime theme and background changes.

The existing `plain`, `definition`, and `remark` families accepted by `\SynapticNewTheorem` keep their interface. Custom statements inherit the appropriate semantic heading and card. `theorem-style=plain` removes cards while keeping the semantic heading colours.

## Screen, print, monochrome, and dark pages

- `color-mode=screen` uses a 3% role tint for light statement surfaces and coloured links.
- `color-mode=print` keeps semantic hues, reduces light statement surfaces to a 1.5% tint, and uses the body ink for links. Use `background=white` for an uncoloured paper background.
- `color-mode=mono` derives role inks from greys. With a neutral background, the whole system is monochrome. An explicitly coloured background remains a deliberate user choice.
- Dark backgrounds use lifted semantic inks, 8% surface tints, and lighter borders. Ordinary text, `\normalcolor`, and page numbers update as well as the cards.

All derived colours are rebuilt from stable theme colours on every switch. A dark-to-light round trip therefore restores the original palette.

```tex
\clearpage
\SynapticSetup{background=black!93!blue}
% A dark page.
\clearpage
\SynapticSetup{theme=jade,background=syn-paper}
```

Change a page background at a page or frame boundary, since `\pagecolor` affects the physical page at shipout. Theme and background switches are supported at runtime; colour delivery mode remains a load-time option. Background colours are converted through xcolor to RGB before the light/dark decision, including colours defined in HSB or CMYK. Weighted RGB brightness is a practical heuristic, not a contrast certification for arbitrary custom combinations.

Custom themes defined with `\SynapticDefineTheme` remain registered after the defining group ends. Their primary, secondary, and optional accent expressions are captured at definition time; activate them explicitly with `\SynapticSetup{theme=...}`.

## Optional notes and complete heading replacement

The ordinary optional argument still adds a note to the normal statement heading:

```tex
\begin{synsolution}[A convexity argument]
  ...
\end{synsolution}
```

For a collection whose problem numbers come from its sources, use a local complete heading replacement. It replaces the name, displayed number, and optional note, while retaining the heading font, semantic colour, and punctuation.

```tex
\begingroup
\SynapticStatementTitle{题 1（低年级组）}
\begin{synproblem}\label{problem:source-1}
  ...
\end{synproblem}
\endgroup

\begin{synsolution}
  ...
\end{synsolution}
```

`\SynapticStatementTitle` is a **local setting**, not a command consumed by the next environment. It applies to every Synaptic statement in its current group. End that group to restore the previous setting, or use `\SynapticStatementTitle{}` to restore the normal heading in the same group. The `\begingroup` form also avoids Beamer interpreting a brace group immediately after a frame title as its subtitle.

This changes presentation only: shared theorem counters, `\label` anchors, and numeric `\ref` values retain their original behaviour. It does not generate an outline bookmark or replace `\nameref` metadata. A book that uses source problem numbers for navigation should create its corresponding bookmark and reference metadata at the document layer. The same heading replacement works in boxed, plain, and Beamer presentation.

## Validation

`semantic-cards.lvt` checks role assignment, local title scope, custom statements, shared numbering and references, colour round trips, the summary role alias, and the default text ink. `semantic-colors-mono.lvt` checks grey role colours, dark default text ink, and unnumbered cards. `semantic-cards-beamer.lvt` checks independent titles and counters, one card per statement, and native/Synaptic nesting in both directions. `background-models.lvt` checks colour-model conversion and text ink; `theme-scope.lvt` checks that theme definitions survive their group.

Run `./scripts/verify` from the repository root to execute the regression suite and compile the manuals and five mode examples. Inspect the PDFs under `build/doc/` after changing visual tokens, especially long statements, page splits, dark backgrounds, and presentation frames.

The colour implementation lives in `source/synaptic-color.dtx`; shared card
geometry lives in `source/synaptic-layout.dtx`. Typesetting logs are kept in
`build/typeset/`. Run `./scripts/clean` to remove generated build files and
release archives after review.
