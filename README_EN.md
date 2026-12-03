# UCAS Beamer

**A LaTeX Beamer theme built for UCAS students.**

UCAS students often spend too much time fixing fonts, school logos, cover layouts and section pages before they can start a course presentation, group meeting or thesis defense. UCAS Beamer provides a ready-to-use, Chinese-friendly template with a consistent UCAS visual identity, so users can focus on content instead of formatting.

[中文说明](README.md) · [Full PDF preview](assets/ucas-beamer-template.pdf) · [Chinese example](pre-zh.tex)

## Preview

### Default hand-drawn cover

The cover uses a hand-drawn graphite sketch of the Science and Art Building with the official horizontal UCAS lockup.

![Default sketch cover](assets/ucas-beamer-template-preview.png)

### Content and navigation pages

Content slides use a white background, UCAS blue titles and a small seal. Sections and subsections generate overview and divider pages automatically.

![Content, navigation, divider and Q&A preview](assets/ucas-beamer-pages-preview.png)

## Cover options

| Option | Preview | Use case |
|---|---|---|
| `cover=sketch` (default) | ![Sketch cover](assets/ucas-beamer-template-preview.png) | Lectures, group meetings, academic talks |
| `cover=minimal` | ![Minimal cover](assets/cover-minimal-preview.png) | Formal reviews, online defenses, clean reports |
| `cover=photo` | ![Photo cover](assets/cover-photo-preview.png) | Campus introductions, admissions, events |

```latex
\usepackage[cover=minimal]{ucas}
\usepackage[cover=photo]{ucas}
```

## Other option previews

### 4:3 and page numbers

The default is 16:9 without page numbers. Add `43` and `pagenumbers` to switch both.

![4:3 and page-number preview](assets/option-43-preview.png)

```latex
\usepackage[43,pagenumbers]{ucas}
```

### Chinese layout

The `zh` option selects Songti SC, SimSun or Noto Serif CJK SC and configures Chinese sans and mono fonts. Compact Chinese mode keeps 「目录」 instead of switching to English Outline.

![Chinese page preview](assets/zh-preview.png)

```latex
\usepackage[zh,compact,pagenumbers]{ucas}
```

See [pre-zh.tex](pre-zh.tex) for the complete Chinese example.

## Features

- Ready-to-use English and Chinese examples
- Stable Chinese font fallback
- XeLaTeX and LuaLaTeX support; PDFLaTeX for English
- Official UCAS blue, seal and horizontal wordmark
- Automatic section overview and subsection dividers
- Equations, tables, bibliography, columns, code, blocks, statements, Q&A and motto pages
- Optional 16:9/4:3 canvas, page numbers and compact layout
- Three cover presets
- GitHub Actions smoke tests

## Quick start

For Overleaf, upload `pre.tex` or `pre-zh.tex`, `ucas.sty`, `src/UCAS/` and `gallery/img.jpg`. Select **XeLaTeX**. The optional `sources/` folder is not needed for compilation.

Locally, run from the repository root:

```sh
latexmk -norc -xelatex -outdir=build/en pre.tex
latexmk -norc -xelatex -outdir=build/zh pre-zh.tex
latexmk -norc -pdf -outdir=build/pdf pre.tex
latexmk -norc -xelatex -outdir=build/options tests/options.tex
```

## Options

| Option | Description |
|---|---|
| `en` | English labels, default |
| `zh` | Chinese labels; use XeLaTeX or LuaLaTeX |
| `compact` | Smaller body and nested list text; Chinese keeps 「目录」, English uses *Outline* |
| `43` | 4:3 canvas; default is `169` |
| `pagenumbers` | Show page numbers on content slides |
| `cover=sketch` | Default hand-drawn sketch cover |
| `cover=minimal` | Minimal official-logo cover |
| `cover=photo` | Science and Art Building photo cover |

## Commands

| Command | Purpose |
|---|---|
| `\maketitle` | Title page |
| `\section{...}` | Section with automatic overview |
| `\subsection{...}` | Numbered subsection divider |
| `\titleimage{...}` / `\titleimage*{...}` | Side image / full-page background |
| `\settitlewidth{0.6\paperwidth}` | Change title width on the cover |
| `\divider[image][text colour]{left}{right}{title}` | Custom gradient divider |
| `\themecolor{white\|blue\|colorbg}` | Switch content-page palette |
| `\centerstate{...}` | Centred statement |
| `\QApage` | Q&A page |
| `\setmotto{...}` + `\backmatter` | Motto closing page |
| `\ucaslabel{...}`, `\ucascaption{...}` | Label and caption helpers |
| `\hrefcol{url}{text}`, `\bhref{url}{text}` | Coloured links |

## Minimal example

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

Use `\begin{frame}[fragile]` for slides containing `\verb` or `lstlisting`.

## Structure

```text
pre.tex                 English example
pre-zh.tex              Chinese example
ucas.sty                Theme implementation
src/UCAS/               Compile-time artwork and logos
gallery/img.jpg         Sample side image
sources/                Optional source photo and sketch
tests/options.tex       4:3, page-number and minimal-cover smoke test
.github/workflows/      CI builds
assets/                 Bundled PDF and README previews
```

## Asset rights

- Theme code: [CC BY 4.0](LICENSE.md).
- UCAS logos and wordmarks remain the property of the university and must follow its brand guidelines.
- The building photo was provided by the user. The pencil sketch and cover composites are template artwork, not official university publications.
- Confirm permission before redistributing the source photo or generated artwork.

## Credits

The layout and implementation were adapted from Pre-cici's [USTC-Beamer](https://github.com/Pre-cici/ustc-beamer) SINTEF-style theme, with references to:

- [SINTEF Presentation](https://www.overleaf.com/latex/templates/sintef-presentation/jhbhdffczpnx)
- [College Beamer](https://github.com/liu-qilong/college-beamer)

Official UCAS seals, horizontal wordmarks and the primary blue were taken from the user-provided official asset folder.
