# UCAS Beamer

**一套为国科大学生准备的 LaTeX Beamer 模板。**

很多国科同学在做课程汇报、组会和答辩时，要么从零调整 Beamer，要么套用通用模板，经常遇到学校标识不规范、中文字体不稳定、封面和目录风格不统一等问题。UCAS Beamer 的目标很简单：提供一个**开箱即用、中英文稳定、符合国科大视觉习惯**的 Beamer 模板，让大家把时间留在内容上，而不是排版上。

[English README](README_EN.md) · [完整 PDF 预览](assets/ucas-beamer-template.pdf) · [中文示例](pre-zh.tex)

## 效果预览

### 默认手绘封面

封面使用科学与艺术大楼手绘石墨素描，搭配官方横式院徽与校名。素描保留真实笔触、排线和明暗，不是简单的单色照片滤镜。

![默认手绘封面](assets/ucas-beamer-template-preview.png)

### 正文与导航

正文采用白底、国科大蓝标题和右上角院徽；`\section` 自动生成目录，`\subsection` 自动生成分隔页。

![正文、目录、分隔页和 Q&A 预览](assets/ucas-beamer-pages-preview.png)

## 封面选项

通过 `cover=...` 可以快速切换封面风格，不需要修改主题文件。

| 选项 | 预览 | 适用场景 |
|---|---|---|
| `cover=sketch`（默认） | ![手绘封面](assets/ucas-beamer-template-preview.png) | 课程汇报、组会、学术交流 |
| `cover=minimal` | ![极简封面](assets/cover-minimal-preview.png) | 正式评审、线上答辩、简洁报告 |
| `cover=photo` | ![照片封面](assets/cover-photo-preview.png) | 校园介绍、招生宣传、活动展示 |

```latex
\usepackage[cover=minimal]{ucas} % 极简封面
\usepackage[cover=photo]{ucas}   % 照片封面
```

## 其他选项预览

### 4:3 与页码

默认是 16:9、无页码；加入 `43` 和 `pagenumbers` 后即可切换为 4:3 并显示正文页码。

![4:3 与页码预览](assets/option-43-preview.png)

```latex
\usepackage[43,pagenumbers]{ucas}
```

### 中文排版

`zh` 模式会自动选择 Songti SC、SimSun 或 Noto Serif CJK SC，并同步设置中文无衬线和等宽字体。中文紧凑模式仍显示「目录」，不会混入英文 Outline。

![中文页面预览](assets/zh-preview.png)

```latex
\usepackage[zh,compact,pagenumbers]{ucas}
```

完整中文示例见 [pre-zh.tex](pre-zh.tex)。

## 特性

- **开箱即用**：上传主题、素材和示例即可编译。
- **中英文稳定**：自动处理中文字体回退，支持 XeLaTeX、LuaLaTeX 和英文 PDFLaTeX。
- **官方视觉**：使用国科大标准蓝、官方院徽和完整横式校名。
- **自动导航**：节目录、小节分隔页、附录和参考文献样式。
- **常用页面**：公式、三线表、分栏、代码、色块、声明页、Q&A 和校训页。
- **灵活选项**：16:9/4:3、页码、紧凑排版、三种封面。
- **自动测试**：GitHub Actions 覆盖中英文和主要编译路径。

## 快速开始

### Overleaf

新建项目，上传：

- `pre.tex` 或 `pre-zh.tex`
- `ucas.sty`
- `src/UCAS/`
- `gallery/img.jpg`

编译器选择 **XeLaTeX**。`sources/` 是可选源素材，不需要上传。

### 本地

需要 TeX Live（含 Beamer、Libertinus、xeCJK）。在仓库根目录运行：

```sh
latexmk -norc -xelatex -outdir=build/en pre.tex
latexmk -norc -xelatex -outdir=build/zh pre-zh.tex
latexmk -norc -pdf -outdir=build/pdf pre.tex
latexmk -norc -xelatex -outdir=build/options tests/options.tex
```

## 主题选项

| 选项 | 说明 |
|---|---|
| `en` | 英文标题与提示文字，默认 |
| `zh` | 中文，需使用 XeLaTeX 或 LuaLaTeX |
| `compact` | 缩小正文和嵌套列表字号；英文目录为 *Outline*，中文仍为「目录」 |
| `43` | 4:3 画布，默认 `169` |
| `pagenumbers` | 正文页显示页码，封面和分隔页不显示 |
| `cover=sketch` | 默认手绘素描封面 |
| `cover=minimal` | 极简官方标识封面 |
| `cover=photo` | 科学与艺术大楼照片封面 |

## 常用命令

| 命令 | 作用 |
|---|---|
| `\maketitle` | 生成封面 |
| `\section{...}` | 开始一节，并自动生成目录页 |
| `\subsection{...}` | 自动生成编号分隔页 |
| `\titleimage{...}` / `\titleimage*{...}` | 封面右侧插图 / 整页背景，自动保持比例 |
| `\settitlewidth{0.6\paperwidth}` | 调整封面标题区宽度 |
| `\divider[图片][文字颜色]{左色}{右色}{标题}` | 自定义渐变分隔页，默认白字 |
| `\themecolor{white\|blue\|colorbg}` | 切换正文配色 |
| `\centerstate{...}` | 居中声明页 |
| `\QApage` | Q&A 页 |
| `\setmotto{...}` + `\backmatter` | 校训页 |
| `\ucaslabel{...}`、`\ucascaption{...}` | 标签与说明文字 |
| `\hrefcol{url}{文字}`、`\bhref{url}{文字}` | 彩色链接 |

### 最小示例

```latex
\documentclass{beamer}
\usepackage[zh,compact]{ucas}

\title{我的汇报}
\author{姓名}
\institute{中国科学院大学}
\date{\today}

\begin{document}
\maketitle

\section{研究背景}
\begin{frame}{标题}
  \begin{itemize}
    \item 第一条要点
    \item 第二条要点
  \end{itemize}
\end{frame}

\QApage
\end{document}
```

含 `\verb` 或 `lstlisting` 的页面需写成 `\begin{frame}[fragile]`。

## 文件结构

```text
pre.tex                 # 英文完整示例
pre-zh.tex              # 中文完整示例
ucas.sty                # 主题实现
src/UCAS/               # 编译必需素材：背景、照片封面、院徽、完整横式校名
gallery/img.jpg         # 右侧插图示例
sources/                # 可选源素材：原照片与手绘素描
tests/options.tex       # 4:3、页码、极简封面冒烟测试
.github/workflows/      # 自动编译测试
assets/                 # PDF 和 README 预览图
```

## 自定义

- 颜色：修改 `ucas.sty` 中的 `ucasblue`、`ucasdeep`、`ucaslight`、`ucasgreen`。
- 封面：优先使用 `cover=...`；自定义图片使用 `\titleimage`。
- 标题宽度：使用 `\settitlewidth{...}`。
- 校徽与校名：替换 `src/UCAS/` 中的同名文件，保持路径不变。
- 新增页面：复制 `pre.tex` 或 `pre-zh.tex` 中的 `frame`。

## 素材权利与许可

- 主题代码采用 [CC BY 4.0](LICENSE.md)。
- 中国科学院大学院徽、校名和标准色归学校所有，使用时请遵守学校品牌规范。
- 科学与艺术大楼原照片由用户提供；手绘素描和封面合成为模板配图，并非学校官方发布图。
- `sources/` 仅保留制作源素材，公开发布前请确认原照片和生成素材的使用权限。

## 参考

模板版式和实现基于 Pre-cici 的 [USTC-Beamer](https://github.com/Pre-cici/ustc-beamer) SINTEF 风格版本改写，并参考：

- [SINTEF Presentation](https://www.overleaf.com/latex/templates/sintef-presentation/jhbhdffczpnx)
- [College Beamer](https://github.com/liu-qilong/college-beamer)

国科大院徽、横式校名和标准蓝来自用户提供的「中国科学院大学官方标识」素材。
