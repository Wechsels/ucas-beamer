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

The `zh` mode automatically selects Songti SC, SimSun or Noto Serif CJK SC, and configures Chinese sans-serif and monospace fonts. Compact Chinese mode keeps 「目录」 instead of mixing in the English word Outline.

![Chinese page preview](assets/zh-preview.png)

```latex
\usepackage[zh,compact,pagenumbers]{ucas}
```

See [pre-zh.tex](pre-zh.tex) for the complete Chinese example.

## Features

- **Ready to use:** upload the theme, artwork and example, then compile.
- **Stable Chinese and English:** automatic Chinese font fallback; XeLaTeX and LuaLaTeX support, plus PDFLaTeX for English.
- **Official visuals:** UCAS standard blue, official seal and complete horizontal wordmark.
- **Automatic navigation:** section overviews, subsection dividers, appendix and bibliography styles.
- **Common layouts:** equations, three-line tables, figures, columns, code, color blocks, statement pages, Q&A and motto pages.
- **Flexible options:** 16:9/4:3, page numbers, compact layout and three cover presets.
- **Automated tests:** GitHub Actions covers Chinese, English and the main compilation paths.

## Quick start

### Overleaf

Create a new project and upload:

- `pre.tex` or `pre-zh.tex`
- `ucas.sty`
- `src/UCAS/`
- `gallery/img.jpg`

Select **XeLaTeX** as the compiler. `sources/` contains optional source artwork and does not need to be uploaded.

### Local

TeX Live with Beamer, Libertinus and xeCJK is required. Run from the repository root:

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
| `zh` | Chinese; requires XeLaTeX or LuaLaTeX |
| `compact` | Smaller body and nested list text; English overview title is *Outline*, Chinese remains 「目录」 |
| `43` | 4:3 canvas; default is `169` |
| `pagenumbers` | Show page numbers on content slides, but not on cover or divider pages |
| `cover=sketch` | Default hand-drawn sketch cover |
| `cover=minimal` | Minimal official-lockup cover |
| `cover=photo` | Science and Art Building photo cover |

## Common commands

| Command | Purpose |
|---|---|
| `\maketitle` | Generate the cover |
| `\section{...}` | Start a section and generate an overview page |
| `\subsection{...}` | Generate a numbered divider page |
| `\titleimage{...}` / `\titleimage*{...}` | Side image / full-page background, with aspect ratio preserved |
| `\settitlewidth{0.6\paperwidth}` | Change the cover title width |
| `\divider[image][text color]{left color}{right color}{title}` | Custom gradient divider; white text by default |
| `\themecolor{white\|blue\|colorbg}` | Switch the content-page palette |
| `\centerstate{...}` | Centered statement page |
| `\QApage` | Q&A page |
| `\setmotto{...}` + `\backmatter` | Motto closing page |
| `\ucaslabel{...}`, `\ucascaption{...}` | Label and caption helpers |
| `\hrefcol{url}{text}`, `\bhref{url}{text}` | Colored links |

### Minimal example

```latex
\documentclass{beamer}
\usepackage[zh,compact]{ucas}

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
.github/workflows/      # Automated compilation tests
assets/                 # PDF and README preview images
```

## Customization

- Colors: edit `ucasblue`, `ucasdeep`, `ucaslight` and `ucasgreen` in `ucas.sty`.
- Covers: prefer `cover=...`; use `\titleimage` for custom images.
- Title width: use `\settitlewidth{...}`.
- Seal and wordmark: replace the matching files in `src/UCAS/` and keep their paths unchanged.
- New pages: copy a `frame` from `pre.tex` or `pre-zh.tex`.

## Asset rights and license

- Theme code is released under [CC BY 4.0](LICENSE.md).
- UCAS seals, wordmarks and standard colors remain the property of the university and must follow its brand guidelines.
- The original Science and Art Building photograph is owned by the university and must be used in accordance with its brand guidelines.
- `sources/` keeps production source assets only; confirm permission before publicly distributing the original photograph and generated artwork.

## References

The layout and implementation were adapted from Pre-cici's [USTC-Beamer](https://github.com/Pre-cici/ustc-beamer) SINTEF-style theme, with references to:

- [SINTEF Presentation](https://www.overleaf.com/latex/templates/sintef-presentation/jhbhdffczpnx)
- [College Beamer](https://github.com/liu-qilong/college-beamer)

Official UCAS seals, horizontal wordmarks and the standard blue were taken from the user-provided `中国科学院大学官方标识` asset folder.
