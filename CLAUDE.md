# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is **TIE_present**, a Quarto Reveal.js extension that provides branded presentation templates for the TUHH Institute of Entrepreneurship, aligned with the [TIE website](https://www.startupengineer.io/) design system. Users install it via `quarto use template christophihl/tie_present`.

## Build Command

```bash
quarto render template.qmd
```

For PDF export: `make pdf` (requires Node.js + decktape).

There are no tests or linting tools configured for this project.

## Architecture

The extension lives entirely in `_extensions/tie_present/` and is configured by `_extension.yml`, which registers the `tie_present-revealjs` format. Presentations use this format in their YAML front matter (`format: tie_present-revealjs`).

### Styling layers

- **`custom.scss`** — Main theme with named SCSS color variables (`$tuhh_blue`, `$text_blue`, `$tuhh_orange`, etc.), heading sizes, title slide layout, footer/slide-number styling, SimpleMenu hide/show transitions, callout styles for all 5 types (note, warning, tip, important, caution), references slide styling, footnote styling, print-PDF media query, and utility classes (`.center-x`, `.center-xy`, `.picture`, `.source`)
- **`tie-logo.scss`** — Defines `$tie-logo` as an inline SVG data URI used in `custom.scss` via `url($tie-logo)` for the title slide and menubar backgrounds
- **`fonts.css`** — `@font-face` declarations for PublicaSans (body/monospace), SangBleuSans (display), and Poppins (ggplot2, weights 300/400/700 normal only), referencing files in `fonts/`
- **`tie_code.theme`** — JSON syntax highlighting theme for code blocks

### R integration

- **`setup-ggplot2-tie.R`** — Custom ggplot2 theme (`theme_tie`) and TIE color palettes. Sets `theme_tie` as the default ggplot2 theme and registers `scale_colour_tie_d/c` and `scale_fill_tie_d/c` as default color scales. Note: ggplot text uses `#333333` (not `#005e73`) deliberately for readability.
- **`_tie_setup.R`** (template root) — Path-agnostic R helper that auto-discovers the extension path, registers Poppins font, and sources `setup-ggplot2-tie.R`. Presentations just `source("_tie_setup.R")`.

### Lua filters

- **`closing-slide.lua`** — Reads `closing-slide` YAML metadata to auto-generate a branded closing slide with author photo, TIE logo, and social links. Enabled via `closing-slide.enabled: true` in front matter. Replaces the need for manual `{{< include about.qmd >}}`.

### Reveal.js plugins (in `_extensions/tie/`)

- **FullscreenButton** — Adds a fullscreen toggle button
- **ToggleDarkMode** — Adds a dark mode toggle with styled callouts and code blocks in dark mode
- **SimpleMenu** — Adds a top navigation menu bar using `data-stack-name` attributes on `h1` section headers

### Local assets (in `assets/`)

- **`icon.svg`** — TIE favicon (referenced in `include-in-header`)
- **`logo.svg`** — TIE logo (used by closing-slide.lua and about.qmd)

### Closing slide

Two approaches available:
1. **Recommended:** Lua filter auto-generates from `closing-slide` YAML metadata
2. **Fallback:** `about.qmd` can be included via `{{< include _extensions/christophihl/tie_present/about.qmd >}}`

### Template reference path

In `template.qmd`, the extension is referenced as `_extensions/christophihl/tie_present/` (with the GitHub username as a namespace directory). When installed via `quarto use template`, this path is created automatically.

## Key conventions

- Slide dimensions: 1600x900
- Body text color: `#005e73` (matches TIE website)
- Section headings (`# Title {data-stack-name="X"}`) populate the SimpleMenu navigation bar
- `{data-state="hide-menubar"}` on a slide hides the menubar/footer/slide-number for that slide
- MathJax 3 is used for equations (configured in `_extension.yml`)
- Citations enabled by default (`citeproc: true`)
- All 5 callout types are pre-styled in `custom.scss` — no inline SCSS needed in presentations
- The `format-resources` field in `_extension.yml` lists files that must be copied alongside the rendered output (e.g., `author_pic.jpg`, `assets/icon.svg`, `assets/logo.svg`)

## Color palette

| Variable | Hex | Purpose |
|---|---|---|
| `$tuhh_blue` | `#00C1D4` | Links, accents |
| `$text_blue` | `#005e73` | Body text, headings |
| `$tuhh_orange` | `#FF7E15` | Warning callouts |
| `$tuhh_green` | `#5AFFC5` | Tip callouts |
| `$tuhh_purple` | `#7200FE` | Important callouts |
| `$tuhh_red` | `#FF4F4F` | Caution callouts |
