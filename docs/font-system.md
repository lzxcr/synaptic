# Font roles and profiles

Synaptic 6 selects complete font families by role. Profiles are fixed data,
role overrides are applied afterward, and missing selected fonts are errors.
There is no machine-dependent search for an alternative family and no
symbol-by-symbol mathematical font patch.

## Recommended book configuration

```latex
\documentclass{scrbook}
\usepackage[
  mode=book,lang=zh,
  font-profile=pagella,
  cjk-profile=source-han,
  cjk-emphasis=weight
]{synaptic}
```

These are the default font settings. Pagella gives the text and mathematics
a coherent design; Source Han supplies the Chinese families. Chinese emphasis
uses upright weight changes. It does not require a handwriting font.

## Profiles and dependencies

| `font-profile` | Main text | Sans serif | Monospaced text | Mathematics |
|---|---|---|---|---|
| `pagella` (default) | TeX Gyre Pagella | TeX Gyre Heros | TeX Gyre Cursor | TeX Gyre Pagella Math |
| `termes` | TeX Gyre Termes | TeX Gyre Heros | TeX Gyre Cursor | TeX Gyre Termes Math |
| `latin-modern` | Latin Modern Roman | Latin Modern Sans | Latin Modern Mono Light | Latin Modern Math |

All three Latin profiles use explicit OpenType filenames supplied by TeX
distributions. They do not require the fonts to be registered with fontconfig.
The text families have real bold and italic faces. Latin Modern Mono Light is
used because it also supplies real bold and oblique faces.

| `cjk-profile` | Main text | Sans serif and monospaced text | Optional emphasis family |
|---|---|---|---|
| `source-han` (default) | Source Han Serif CN | Source Han Sans CN | LXGW WenKai / LXGW WenKai Medium |
| `fandol` | Fandol Song | Fandol Hei | Fandol Kai |

Chinese fonts are loaded only with `lang=zh`. `source-han` requires the named
Source Han CN system families, including their Bold and Heavy faces. WenKai
is required only with `cjk-emphasis=font`. `fandol` uses explicit font files
from the TeX distribution and supports documents that need no separately
installed system fonts; its Chinese character coverage is smaller than
Source Han's. Chinese glyphs remain full width in the monospaced role.
Select `cjk-profile=fandol` explicitly when sharing a document with a standard
TeX installation that does not have Source Han installed. Chinese content
always needs `lang=zh`, even when the document's metadata is in English.

All included math profiles contain `\Subset` and `\Supset` (U+22D0/U+22D1)
in their own mathematical family, including script sizes. These profiles do
not need the two-symbol supplement used by Synaptic 5.4.

## Role overrides

Every role has two load-time keys:

```latex
font-<role> = {family name or OpenType filename},
font-<role>-features = {fontspec features}
```

The roles are `main`, `sans`, `mono`, `math`, `math-bold`, `cjk-main`,
`cjk-sans`, `cjk-mono`, `cjk-emphasis`, and `cjk-emphasis-bold`.

```latex
\usepackage[
  font-profile=pagella,
  font-main={Libertinus Serif},
  font-main-features={Numbers=OldStyle},
  font-sans={TeX Gyre Heros},
  font-math={latinmodern-math.otf}
]{synaptic}
```

Profile selection and overrides may appear in either order. Replacing a
family clears the profile's assignments of bold and italic face names for
that role, so a custom family never quietly retains another family's bold
face. Supply face assignments in `font-<role>-features` when fontspec cannot
infer them. A features-only override keeps the profile's face assignments and
appends the supplied features; ordinary fontspec precedence applies.

The main text defaults to lining proportional numbers. Sans and mono sizes
match the main text's lowercase height. Chinese size defaults to `Scale=0.95`.
These settings can all be overridden through the corresponding feature key.

Use `\SynapticFontFamily{role}` to retrieve the resolved family or filename
in a document or build manifest. Font settings are structural: specify them
in `\usepackage`, not in the runtime `\SynapticSetup` command.

An explicit font filename must be discoverable through TeX's font search path.
For custom families, confirm that the regular, bold, italic, and bold-italic
faces are installed, or supply their filenames in the role's features.

## Mathematics and bold weight

`math` and `math-bold` are complete Unicode math families. Synaptic registers
the normal and bold versions once; it does not mix symbol ranges across
families. The math feature keys reject `range` and `version`, which would
break this contract. After both versions exist, `\mathrm`, `\mathit`,
`\mathbf`, `\mathsf`, and `\mathtt` are registered from the text roles,
using their real regular, italic, bold, and bold-italic faces. They do not
inherit the mathematical font's synthetic weight. `\mathcal` and `\mathbb`
remain alphabets of the selected mathematical family.
Use `\boldmath` outside math mode, for example
`{\boldmath \(A \subseteq B\)}`, to select the bold version for a formula.

The included mathematical fonts do not have a separate bold face. When
`font-math-bold` is absent, Synaptic derives it from the resolved `math`
family and applies `FakeBold=1.5` once. Selecting a custom normal math font
therefore also changes its derived bold family.

When `font-math-bold` is explicitly supplied, Synaptic treats it as a real
bold face and adds no synthetic weight. This holds even if the supplied
filename equals the normal font's filename. It makes the user's requested
font, rather than a heuristic based on its name, authoritative.

```latex
font-math={MyMath-Regular.otf},
font-math-bold={MyMath-Bold.otf}
```

Features for normal and bold mathematics are separate. To change a feature
such as `Scale`, set it for both roles. To adjust synthetic weight without
selecting another family, use `font-math-bold-features={FakeBold=1.2}`; the
last value replaces the default factor, rather than emboldening an already
emboldened font. All formulas use the same registration mechanism in normal,
bold, text, script, and scriptscript styles, and return to normal correctly
after a scoped `\boldmath`.

## Chinese emphasis

`cjk-emphasis=weight` is the default. For all three Chinese text roles, the
italic shape used by `\emph` maps to the family's real upright Bold face.
The bold-italic shape maps to Source Han Heavy or Fandol Bold. This supplies
weight emphasis without geometrically slanting Chinese characters. Latin
text continues to use its normal italic emphasis. Nested `\emph` returns to
the outer family's upright shape through the standard LaTeX mechanism.

For a custom Chinese family, the default weight mapping expects its
`<family> Bold` face. When supplying filenames or a differently named family,
provide explicit upright `ItalicFont` and `BoldItalicFont` assignments:

```latex
font-cjk-main={MyChinese-Regular.otf},
font-cjk-main-features={
  BoldFont=MyChinese-Bold.otf,
  ItalicFont=MyChinese-Bold.otf,
  BoldItalicFont=MyChinese-Heavy.otf
}
```

`cjk-emphasis=font` instead selects the profile's shared emphasis family for
main, sans, and monospaced Chinese text. The dedicated bold emphasis face is
WenKai Medium in the Source Han profile; Fandol Kai uses one synthetic weight
because it has no separate bold face. Both remain upright.

```latex
cjk-emphasis=font,
font-cjk-emphasis={MyEmphasis-Regular.otf},
font-cjk-emphasis-bold={MyEmphasis-Bold.otf}
```

Overriding only the regular emphasis family derives a synthetic bold from
that same family. Providing the bold role explicitly disables that synthetic
weight. Emphasis feature keys apply to the corresponding italic and
bold-italic slots. The shared emphasis policy takes precedence over those
slots in individual CJK family feature lists.

## Migration from 5.4

Existing document commands and non-font package options remain available.
The default typography deliberately changes from Libertinus to the coherent
Pagella profile, and Chinese emphasis changes from WenKai to upright weight.
This changes line breaks and pagination; rebuild documents completely.

To retain Libertinus text while using a complete math family, override
`font-main={Libertinus Serif}`, `font-sans={Libertinus Sans}`, and the desired
mono role, supplying unavailable text styles explicitly if needed. To retain
the former Chinese emphasis, select `cjk-emphasis=font`. There is no legacy
Libertinus Math range patch: selecting a custom math font makes its glyph
coverage the responsibility of that explicit font choice.

## Development

Font resolution and loading live in `source/synaptic-fonts.dtx`; option
definitions live in `source/synaptic-base.dtx`. Run `./scripts/verify` from
the repository root after changes to check font regressions and compile the
manuals and examples. Inspect final PDFs in `build/doc/` and typesetting
logs in `build/typeset/`. Run `./scripts/clean` to remove generated build
files and release archives after review.
