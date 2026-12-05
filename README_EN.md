# UCAS Beamer

**A LaTeX Beamer theme prepared for UCAS students.**

Many UCAS students start from scratch or use generic templates for course presentations, group meetings and thesis defenses. They often run into inconsistent school branding, unstable Chinese fonts and mismatched cover or section pages. UCAS Beamer aims to provide a **ready-to-use, stable Chinese-English template that follows UCAS visual conventions**, so users can spend their time on content instead of formatting.

[中文说明](README.md) · [Full PDF preview](assets/ucas-beamer-template.pdf) · [Chinese example](pre-zh.tex)

## Preview

### Default hand-drawn cover

The cover uses a hand-drawn graphite sketch of the Science and Art Building with the official horizontal UCAS lockup.

![Default hand-drawn cover](assets/ucas-beamer-template-preview.png)

### Content and navigation pages

Content slides use a white background, UCAS blue titles and a small seal in the top-right corner. `\section` automatically generates an overview page, while `\subsection` generates a divider page.

![Content, navigation, divider and Q&A preview](assets/ucas-beamer-pages-preview.png)

## Cover options

Use `cover=...` to switch cover styles quickly without editing the theme file.

| Option | Preview | Use case |
|---|---|---|
| `cover=sketch` (default) | ![Hand-drawn cover](assets/ucas-beamer-template-preview.png) | Course presentations, group meetings, academic talks |
| `cover=minimal` | ![Minimal cover](assets/cover-minimal-preview.png) | Formal reviews, online defenses, clean reports |
| `cover=photo` | ![Photo cover](assets/cover-photo-preview.png) | Campus introductions, admissions, events |

```latex
\usepackage[cover=minimal]{ucas} % Minimal cover
\usepackage[cover=photo]{ucas}   % Photo cover
```

## Other option previews

### 4:3 and page numbers

The default is 16:9 without page numbers. Add `43` and `pagenumbers` to switch to 4:3 and show page numbers on content slides.

![4:3 and page-number preview](assets/option-43-preview.png)

```latex
\usepackage[43,pagenumbers]{ucas}
```

### Chinese layout

The `zh` mode automatically selects Songti SC, SimSun, Noto Serif CJK SC or the Fandol fonts shipped with TeX Live, and configures Chinese sans-serif and monospace fonts. Compact Chinese mode keeps 「目录」 instead of mixing in the English word Outline.

![Chinese page preview](assets/zh-preview.png)

```latex
\usepackage[zh,compact,pagenumbers]{ucas}
```

Use `cjkfont=fandol` to force a font (also accepts `auto`, `songti`, `simsun` and `noto`). Fandol ships with TeX Live and ActualText is enabled, so PDF text remains searchable; its shapes differ slightly from Songti and it covers fewer rare characters than Noto Serif CJK SC.

See [pre-zh.tex](pre-zh.tex) for the complete Chinese example.

## Features

- **Ready to use:** upload the theme, artwork and example, then compile.
- **Stable Chinese and English:** automatic Chinese font fallback; Chinese requires XeLaTeX, while English supports XeLaTeX, LuaLaTeX and PDFLaTeX.
- **Official visuals:** UCAS standard blue, official seal and complete horizontal wordmark.
- **Automatic navigation:** section overviews, subsection dividers, appendix and bibliography styles.
- **Common layouts:** equations, three-line tables, figures, columns, code, color blocks, statement pages, Q&A and motto pages.
- **Flexible options:** 16:9/4:3, page numbers, compact layout and three cover presets; disable automatic navigation pages, hide the content-page seal and force a Chinese font.

## Quick start

### Overleaf

Run `pwsh -NoProfile -File scripts/package-overleaf.ps1` (Windows / PowerShell 7+) to create `dist/ucas-beamer-overleaf.zip`, which already contains the required files. Upload the zip to a new Overleaf project, or upload these files manually on other platforms:

- `pre.tex` or `pre-zh.tex`
- `ucas.sty`
- `src/UCAS/`
- `gallery/img.jpg`

Select **XeLaTeX** as the compiler. `sources/` contains optional source artwork and does not need to be uploaded.

### Local

TeX Live 2024 or newer (verified with TeX Live 2025) with Beamer, Libertinus and xeCJK is required. Chinese also needs at least one of Songti SC, SimSun, Noto Serif CJK SC or the `fandol` package in TeX Live. The build scripts require PowerShell 7+. Run from the repository root:

```sh
pwsh -NoProfile -File scripts/build.ps1 -Target all   # all examples + option matrix
pwsh -NoProfile -File scripts/build.ps1 -Target en    # English example only
pwsh -NoProfile -File scripts/build.ps1 -Target zh    # Chinese example only
```

Other targets: `pdf`, `lua`, `options`, `matrix`, `overleaf`. The matrix PDF assertions use poppler (`pdfinfo`, `pdffonts`, `pdfimages`); they are skipped with a warning if it is missing.

You can also call latexmk directly:

```sh
latexmk -norc -xelatex -outdir=build/en pre.tex
latexmk -norc -xelatex -outdir=build/zh pre-zh.tex
latexmk -norc -pdf -outdir=build/pdf pre.tex
latexmk -norc -xelatex -outdir=build/options tests/options.tex
```

## Theme options

| Option | Description |
|---|---|
| `en` | English titles and labels; default |
| `zh` | Chinese; requires XeLaTeX |
| `compact` | Smaller body and nested list text; English overview title is *Outline*, Chinese remains 「目录」 |
| `43` | 4:3 canvas; default is `169` |
| `pagenumbers` | Show page numbers on content slides (including statement pages); cover, overview, automatic/custom divider, Q&A and motto pages stay clean |
| `sectiontoc=false` | Do not generate an overview page at every section; enabled by default |
| `subsectiondivider=false` | Do not generate a divider page at every subsection; enabled by default |
| `logo=none` | Hide the seal in the content-page header; cover and Q&A pages are unchanged |
| `cjkfont=fandol` | Select the Chinese serif font; also accepts auto/songti/simsun/noto; default auto follows the fallback chain; `zh` only |
| `cover=sketch` | Default hand-drawn sketch cover |
| `cover=minimal` | Minimal official-lockup cover |
| `cover=photo` | Science and Art Building photo cover |

## Common commands

| Command | Purpose |
|---|---|
| `\maketitle` | Generate the cover |
| `\section{...}` | Start a section and generate an overview page (disable with `sectiontoc=false`) |
| `\subsection{...}` | Generate a numbered divider page (disable with `subsectiondivider=false`) |
| `\titleimage{...}` / `\titleimage*{...}` | Side image / full-page background, with aspect ratio preserved |
| `\settitlewidth{0.6\paperwidth}` | Change the cover title width |
| `\divider[image][text color]{left color}{right color}{title}` | Custom gradient divider; white text by default |
| `\themecolor{white\|blue\|colorbg}` | Switch the content-page palette |
| `\centerstate{...}` | Centered content block inside a frame |
| `\QApage` | Q&A page |
| `\setmotto{...}` + `\backmatter` | Motto closing page |
| `\ucaslabel{...}`, `\ucascaption{...}` | Label and caption helpers |
| `\hrefcol{url}{text}`, `\bhref{url}{text}` | Colored links |

### Minimal example

```latex
\documentclass{beamer}
\usepackage[en,compact]{ucas}

\title{My presentation}
\author{Your Name}
\institute{University of Chinese Academy of Sciences}
\date{\today}

\begin{document}
\maketitle

\section{Background}
\begin{frame}{Title}
  \begin{itemize}
    \item First point
    \item Second point
  \end{itemize}
\end{frame}

\QApage
\end{document}
```

Slides containing `\verb` or `lstlisting` must use `\begin{frame}[fragile]`.

## File structure

```text
pre.tex                 # Complete English example
pre-zh.tex              # Complete Chinese example
ucas.sty                # Theme implementation
src/UCAS/               # Required artwork: backgrounds, seal and complete horizontal wordmark
gallery/img.jpg         # Sample side image
sources/                # Optional source photo and hand-drawn sketch
tests/options.tex       # Smoke test for 4:3, page numbers and the minimal cover
scripts/build.ps1       # Local builds and option matrix
scripts/package-overleaf.ps1 # Creates the Overleaf zip
CHANGELOG.md            # Version history
assets/                 # PDF and README preview images
dist/                   # Generated Overleaf package (not tracked)
```

## Customization

- Colors: edit `ucasblue`, `ucasdeep`, `ucaslight` and `ucasgreen` in `ucas.sty`.
- Covers: prefer `cover=...`; use `\titleimage` for custom images.
- Title width: use `\settitlewidth{...}`.
- Seal and wordmark: replace the matching files in `src/UCAS/` and keep their paths unchanged.
- New pages: copy a `frame` from `pre.tex` or `pre-zh.tex`.

## Troubleshooting

- **"Please use XeLaTeX" error in Chinese mode:** switch the compiler to XeLaTeX; Chinese does not work with PDFLaTeX.
- **No Chinese font found:** install Songti SC, SimSun or Noto Serif CJK SC, or use `cjkfont=fandol` (shipped with TeX Live; shapes and rare-character coverage are slightly weaker than Noto).
- **Which files to upload to Overleaf:** prefer `dist/ucas-beamer-overleaf.zip` from `scripts/package-overleaf.ps1`; select XeLaTeX.
- **`\verb` or code slides fail:** add `[fragile]` to the frame (`\begin{frame}[fragile]`).
- **Divider pages have no page number:** this is intentional; `pagenumbers` only numbers content slides. Cover, overview, automatic/custom divider, Q&A and motto pages stay clean.
- **How to disable automatic overview/divider pages:** use `sectiontoc=false` and `subsectiondivider=false`.

## Typography and accessibility

- The main palette targets WCAG AA contrast: `ucasgreen` and `ucasred` on white, and `ucasgold` on UCAS blue, are all at least 5:1.
- `compact` sets body text to `\small` and nested lists to `\footnotesize`; omit it for large rooms or low-quality projectors.

## Asset rights and license

- Theme code is released under [CC BY 4.0](LICENSE.md).
- UCAS seals, wordmarks and standard colors remain the property of the university and must follow its brand guidelines.
- The original Science and Art Building photograph is owned by the university and must be used in accordance with its brand guidelines.
- `sources/` keeps production source assets only; confirm permission before publicly distributing the original photograph and generated artwork.

## References

The layout and implementation were adapted from Pre-cici's [USTC-Beamer](https://github.com/Pre-cici/ustc-beamer) SINTEF-style theme, with references to:

- [SINTEF Presentation](https://www.overleaf.com/latex/templates/sintef-presentation/jhbhdffczpnx)
- [College Beamer](https://github.com/liu-qilong/college-beamer)
