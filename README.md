# TIE Present — TUHH Institute of Entrepreneurship Reveal.js Template

A branded [Quarto](https://quarto.org) Reveal.js presentation template for the TUHH Institute of Entrepreneurship, aligned with the [TIE website](https://www.startupengineer.io/) design system.

## Installation

```bash
quarto use template christophihl/tie_present
```

This installs the extension and creates a starter `template.qmd`.

## Quick Start

1. Edit `template.qmd` — update the YAML front matter with your title, authors, and affiliations.
2. Render:
   ```bash
   quarto render template.qmd
   ```
3. Open `template.html` in your browser.

## Format Options

All standard [Reveal.js options](https://quarto.org/docs/presentations/revealjs/) are supported. Key YAML keys:

```yaml
format:
  tie_present-revealjs:
    width: 1600          # Slide width (default: 1600)
    height: 900          # Slide height (default: 900)
    footer: "Your footer text"
    slide-number: true   # Show slide numbers
```

## Multiple Authors

Use Quarto's structured author format:

```yaml
author:
  - name: "First Author"
    affiliations:
      - name: "Hamburg University of Technology"
        department: "Institute of Entrepreneurship"
    orcid: "0000-0002-1234-5678"
  - name: "Second Author"
    affiliations:
      - name: "Another University"
```

## Citations & Bibliography

Citations are enabled by default (`citeproc: true`). Add a `.bib` file:

```yaml
bibliography: references.bib
```

Cite in text with `[@key]` or `@key`. Add a references slide:

```markdown
## References

::: {#refs}
:::
```

## Code Execution (R + Python)

### R Setup

Source the helper in your first code chunk:

```r
#| include: false
source("_tie_setup.R")
```

This registers the TIE ggplot2 theme and color palettes. All plots automatically use TIE branding.

### Python

Python code blocks work as standard Quarto executable blocks:

````markdown
```{python}
import matplotlib.pyplot as plt
# ...
```
````

## Closing Slide

The closing slide is auto-generated from YAML metadata:

```yaml
closing-slide:
  enabled: true
  message: "Thank you for your attention!"
  photo: author_pic.jpg
  links:
    website: "https://www.your-website.com"
    linkedin: "your-linkedin"
    github: "your-github"
    twitter: "your-twitter"
```

Set `enabled: false` or remove the block to skip the closing slide. Alternatively, you can use the manual include approach:

```markdown
{{< include _extensions/christophihl/tie_present/about.qmd >}}
```

## PDF Export

### Quick (browser)

1. Open `template.html?print-pdf` in Chrome
2. Print → Save as PDF

### Better (Decktape)

```bash
npx decktape reveal template.html template.pdf --size 1600x900
```

Requires Node.js. One-time install: `npm install -g decktape`.

### Makefile

A convenience `Makefile` is included:

```bash
make render   # Render slides
make pdf      # Render + export PDF via decktape
make clean    # Remove generated files
```

## Callouts

All 5 callout types are styled with TIE brand colors — no extra SCSS needed:

```markdown
::: {.callout-note icon=false}
## Title
Content
:::
```

Available types: `note` (teal), `warning` (orange), `tip` (green), `important` (purple), `caution` (red).

## Speaker Notes

```markdown
::: {.notes}
These notes are only visible in speaker view (press S).
:::
```

## Appendix Slides

Slides after the closing slide can be marked as uncounted:

```markdown
## Appendix {visibility="uncounted"}
```

## Dark Mode

Toggle dark mode with the button in the bottom-right corner. Dark mode colors align with the TIE website dark theme.

## Color Palette Reference

| Variable | Hex | Usage |
|---|---|---|
| `$tuhh_blue` | `#00C1D4` | Links, accents |
| `$text_blue` | `#005e73` | Body text, headings |
| `$footer_blue` | `#006a81` | Footer elements |
| `$tuhh_orange` | `#FF7E15` | Warning callouts |
| `$tuhh_green` | `#5AFFC5` | Tip callouts |
| `$tuhh_purple` | `#7200FE` | Important callouts |
| `$tuhh_darkblue` | `#143BFF` | Accent |
| `$tuhh_brown` | `#A8968C` | Accent |
| `$tuhh_yellow` | `#FFDE36` | Accent |
| `$tuhh_red` | `#FF4F4F` | Caution callouts |
| `$tuhh_pink` | `#FFAEA2` | Accent |
| `$tuhh_grey` | `#D0D0CE` | Accent |

## Plugins

- **SimpleMenu** — Top navigation bar populated by `# Section {data-stack-name="Name"}` headers
- **FullscreenButton** — Fullscreen toggle
- **ToggleDarkMode** — Dark/light mode toggle

Hide the menubar on specific slides with `{data-state="hide-menubar"}`.
