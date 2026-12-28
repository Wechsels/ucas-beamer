# Classic Beamer guide

[Back to downloads](../../README_EN.md) · [English example](./pre.tex) · [English PDF](pre.pdf) · [Chinese PDF](pre-zh.pdf)

The classic `ucas.sty` package retains the following options. For the new decks, select campus, research or course with XeLaTeX.

## Cover options

Use `cover=...` to switch cover styles quickly without editing the theme file.

| Option | Preview | Use case |
|---|---|---|
| `cover=sketch` (default) | ![Hand-drawn cover](../images/ucas-beamer-template-preview.png) | Course presentations, group meetings, academic talks |
| `cover=minimal` | ![Minimal cover](../images/cover-minimal-preview.png) | Formal reviews, online defenses, clean reports |
| `cover=photo` | ![Photo cover](../images/cover-photo-preview.png) | Campus introductions, admissions, events |

```latex
\usepackage[cover=minimal]{ucas} % Minimal cover
\usepackage[cover=photo]{ucas}   % Photo cover
```

## Other option previews

### 4:3 and page numbers

The default is 16:9 without page numbers. Add `43` and `pagenumbers` to switch to 4:3 and show page numbers on content slides.

![4:3 and page-number preview](../images/option-43-preview.png)

```latex
\usepackage[43,pagenumbers]{ucas}
```

### Chinese layout

The `zh` mode automatically selects Songti SC, SimSun, Noto Serif CJK SC or the Fandol fonts shipped with TeX Live, and configures Chinese sans-serif and monospace fonts. Compact Chinese mode keeps 「目录」 instead of mixing in the English word Outline.

![Chinese page preview](../images/zh-preview.png)

```latex
\usepackage[zh,compact,pagenumbers]{ucas}
```

Use `cjkfont=fandol` to force a font (also accepts `auto`, `songti`, `simsun` and `noto`). Fandol ships with TeX Live and ActualText is enabled, so PDF text remains searchable; its shapes differ slightly from Songti and it covers fewer rare characters than Noto Serif CJK SC.

See [pre-zh.tex](./pre-zh.tex) for the complete Chinese example.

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
