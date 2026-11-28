# Tenzir document templates

Typst templates for documents in the [Tenzir design system][design-system]
style: branded reports, benchmarks, and technical write-ups that render to PDF.

The templates are a faithful *realization* of the design system. The design
system owns the **values** (colors, typography, spacing) and **decisions**; this
repository is one tool-specific implementation of them, which the design system
deliberately keeps out of scope.

[design-system]: https://github.com/tenzir/skills/tree/main/skills/tenzir-design-system

## Layout

```
src/tenzir-report.typ    The report template and its branded helpers
assets/logos/            Official Tenzir logos (SVG)
fonts/                   Inter and JetBrains Mono (the brand families)
examples/benchmark.typ   A complete report built with the template
```

## Requirements

- [Typst](https://github.com/typst/typst) 0.15 or newer.
- The brand fonts in [`fonts/`](fonts/). Typst does not load fonts bundled in a
  package automatically, so point it at the directory with `--font-path`.

## Usage

Import the template and apply it with a `#show` rule:

```typ
#import "src/tenzir-report.typ": tenzir-report, kicker, callout, gradient-text, stat

#show: tenzir-report.with(
  title: "Benchmarking operator parallelism",
  subtitle: "Measuring the cost and payoff of operator parallelism",
  kicker-text: "Performance report",
  authors: ("Tenzir Engineering",),
  date: datetime.today().display(),
)

= Introduction

Your content here …
```

Compile with the bundled fonts. The examples import the template from the
parent directory, so set the project root to the repository root:

```sh
typst compile --root . --font-path fonts examples/benchmark.typ examples/benchmark.pdf
```

Watch while editing:

```sh
typst watch --root . --font-path fonts examples/benchmark.typ
```

Or use the bundled recipes:

```sh
just build     # compile every example to PDF
just watch examples/benchmark.typ
```

## Template API

`tenzir-report(..)` accepts:

| Parameter     | Purpose                                                   |
| ------------- | --------------------------------------------------------- |
| `title`       | Report title (cover, document metadata).                  |
| `subtitle`    | Optional subtitle under the title.                        |
| `kicker-text` | Monospaced eyebrow above the title. `none` to omit.       |
| `authors`     | Array of author names.                                    |
| `date`        | Free-form date or version string.                         |
| `theme`       | `"light"` (default) or `"dark"`. Both are first-class modes that share the palette and remap the semantic roles. |
| `logo`        | Path to the cover logo. Defaults to the theme's wordmark (dark artwork on light, light artwork on dark). |

Branded helpers exported alongside the template:

- `kicker(body)` — the section eyebrow (monospaced, uppercase, letter-spaced).
- `gradient-text(body)` — the blue→green brand gradient as display text.
- `callout(body, role: "info", title: none)` — status callouts (`info`,
  `success`, `warning`, `danger`, `note`).
- `stat(figure, label)` — a key figure with a gradient number and muted label.
- `tz` — the token dictionary (colors, sizes, spacing) for bespoke styling.

Design-system values are defined in the tokens' native pixels and converted to
print points once, at the unit boundary (`1px = 0.75pt`), so the template stays
faithful to the source tokens while printing at the correct size.

## Fonts

[`fonts/`](fonts/) bundles the two brand families, both under the SIL Open Font
License 1.1. See [`fonts/README.md`](fonts/README.md).

## License

The templates and assets are licensed under the [Apache License, Version
2.0](LICENSE) (see also [NOTICE](NOTICE)). The bundled fonts in
[`fonts/`](fonts/) remain under the SIL Open Font License 1.1
([`fonts/OFL.txt`](fonts/OFL.txt)).
