# UCAS Beamer

**一套为国科大学生准备的 LaTeX Beamer 模板。**

很多国科大同学在做课程汇报、组会和答辩时，要么从零调整 Beamer，要么套用通用模板，经常遇到学校标识不规范、中文字体不稳定、封面和目录风格不统一等问题。UCAS Beamer 的目标很简单：提供一个**开箱即用、中英文稳定、符合国科大视觉习惯**的 Beamer 模板，让大家把时间留在内容上，而不是排版上。

[English README](README_EN.md) · [完整 PDF 预览](assets/ucas-beamer-template.pdf) · [中文示例](pre-zh.tex)

## 效果预览

### 默认手绘封面

封面使用科学与艺术大楼手绘素描，搭配官方横式院徽与校名。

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

`zh` 模式会自动选择 Songti SC、SimSun、Noto Serif CJK SC 或 TeX Live 自带的 Fandol，并同步设置中文无衬线和等宽字体。中文紧凑模式仍显示「目录」，不会混入英文 Outline。

![中文页面预览](assets/zh-preview.png)

```latex
\usepackage[zh,compact,pagenumbers]{ucas}
```

需要固定字体时使用 `cjkfont=fandol`（也可选 `auto`、`songti`、`simsun`、`noto`）。Fandol 随 TeX Live 提供，并已启用 ActualText，PDF 文字仍可搜索/复制；它的字形与宋体略有差异，生僻字覆盖不如 Noto Serif CJK SC。

完整中文示例见 [pre-zh.tex](pre-zh.tex)。

## 特性

- **开箱即用**：上传主题、素材和示例即可编译。
- **中英文稳定**：自动处理中文字体回退；中文使用 XeLaTeX，英文支持 XeLaTeX、LuaLaTeX 和 PDFLaTeX。
- **官方视觉**：使用国科大标准蓝、官方院徽和完整横式校名。
- **自动导航**：章节目录、小节分隔页、附录和参考文献样式。
- **常用页面**：公式、三线表、分栏、代码、色块、声明页、Q&A 和校训页。
- **灵活选项**：16:9/4:3、页码、紧凑排版、三种封面；可关闭自动目录/分隔页、隐藏正文页院徽、强制中文字体。

## 快速开始

### Overleaf

运行 `pwsh -NoProfile -File scripts/package-overleaf.ps1`（Windows / PowerShell 7+）会在 `dist/` 生成 `ucas-beamer-overleaf.zip`，其中已包含所需文件。把压缩包上传到新的 Overleaf 项目即可；其他平台也可以手动上传：

- `pre.tex` 或 `pre-zh.tex`
- `ucas.sty`
- `src/UCAS/`
- `gallery/img.jpg`

编译器选择 **XeLaTeX**。`sources/` 是可选源素材，不需要上传。

### 本地

需要 TeX Live 2024 或更新版本（在 TeX Live 2025 上验证），包含 Beamer、Libertinus、xeCJK；中文回退至少需要下列字体之一：Songti SC、SimSun、Noto Serif CJK SC，或 TeX Live 的 `fandol` 包。构建脚本需要 PowerShell 7+。在仓库根目录运行：

```sh
pwsh -NoProfile -File scripts/build.ps1 -Target all   # 全部示例 + 选项矩阵
pwsh -NoProfile -File scripts/build.ps1 -Target en    # 只编译英文示例
pwsh -NoProfile -File scripts/build.ps1 -Target zh    # 只编译中文示例
```

其他目标：`pdf`、`lua`、`options`、`matrix`、`overleaf`。矩阵的 PDF 断言需要 poppler（`pdfinfo`、`pdffonts`、`pdfimages`）；缺少时会跳过并给出警告。

也可以直接使用 latexmk：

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
| `zh` | 中文，需使用 XeLaTeX |
| `compact` | 缩小正文和嵌套列表字号；英文目录为 *Outline*，中文仍为「目录」 |
| `43` | 4:3 画布，默认 `169` |
| `pagenumbers` | 正文页（包括 statement 页）显示页码；封面、目录、自动/自定义分隔页、Q&A 和校训页不显示 |
| `sectiontoc=false` | 不自动生成每节目录页，默认生成 |
| `subsectiondivider=false` | 不自动生成小节分隔页，默认生成 |
| `logo=none` | 隐藏正文页右上角院徽；封面和 Q&A 页保持不变 |
| `cjkfont=fandol` | 选择中文衬线字体；可改为 auto/songti/simsun/noto，默认 auto 按回退链选择，仅 `zh` 模式有效 |
| `cover=sketch` | 默认手绘素描封面 |
| `cover=minimal` | 极简官方标识封面 |
| `cover=photo` | 科学与艺术大楼照片封面 |

## 常用命令

| 命令 | 作用 |
|---|---|
| `\maketitle` | 生成封面 |
| `\section{...}` | 开始一节，并自动生成目录页（可用 `sectiontoc=false` 关闭） |
| `\subsection{...}` | 自动生成编号分隔页（可用 `subsectiondivider=false` 关闭） |
| `\titleimage{...}` / `\titleimage*{...}` | 封面右侧插图 / 整页背景，自动保持比例 |
| `\settitlewidth{0.6\paperwidth}` | 调整封面标题区宽度 |
| `\divider[图片][文字颜色]{左色}{右色}{标题}` | 自定义渐变分隔页，默认白字 |
| `\themecolor{white\|blue\|colorbg}` | 切换正文配色 |
| `\centerstate{...}` | 在 frame 内居中一段内容 |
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
scripts/build.ps1       # 本地构建与选项矩阵
scripts/package-overleaf.ps1 # 生成 Overleaf 压缩包
CHANGELOG.md            # 版本变更记录
assets/                 # PDF 和 README 预览图
dist/                   # 生成的 Overleaf 包（不纳入版本控制）
```

## 自定义

- 颜色：修改 `ucas.sty` 中的 `ucasblue`、`ucasdeep`、`ucaslight`、`ucasgreen`。
- 封面：优先使用 `cover=...`；自定义图片使用 `\titleimage`。
- 标题宽度：使用 `\settitlewidth{...}`。
- 校徽与校名：替换 `src/UCAS/` 中的同名文件，保持路径不变。
- 新增页面：复制 `pre.tex` 或 `pre-zh.tex` 中的 `frame`。

## 常见问题

- **中文编译报错「请使用 XeLaTeX」**：把编译器切换到 XeLaTeX；中文模式不支持 PDFLaTeX。
- **找不到中文字体**：安装 Songti SC、SimSun 或 Noto Serif CJK SC；也可以使用 `cjkfont=fandol`（随 TeX Live 提供，字形和生僻字覆盖略逊于 Noto）。
- **Overleaf 上传哪些文件**：优先使用 `scripts/package-overleaf.ps1` 生成的 `dist/ucas-beamer-overleaf.zip`；编译器选 XeLaTeX。
- **含 `\verb` 或代码的页面报错**：把 frame 写成 `\begin{frame}[fragile]`。
- **分隔页没有页码**：这是预期行为；`pagenumbers` 只给正文页编号，封面、目录、自动/自定义分隔页、Q&A 和校训页不显示页码。
- **如何关闭自动目录/分隔页**：使用 `sectiontoc=false`、`subsectiondivider=false`。

## 排版与可访问性

- 主配色按 WCAG AA 对比度选取：`ucasgreen`、`ucasred` 在白底和 `ucasgold` 在蓝底上的对比度均不低于 5:1。
- `compact` 会把正文降到 `\small`、嵌套列表降到 `\footnotesize`；大教室或投影效果较差时建议去掉 `compact`。

## 素材权利与许可

- 主题代码采用 [CC BY 4.0](LICENSE.md)。
- 中国科学院大学院徽、校名和标准色归学校所有，使用时请遵守学校品牌规范。
- 科学与艺术大楼原照片归学校所有，使用时请遵守学校品牌规范。
- `sources/` 仅保留制作源素材，公开发布前请确认原照片和生成素材的使用权限。

## 参考

模板版式和实现基于 Pre-cici 的 [USTC-Beamer](https://github.com/Pre-cici/ustc-beamer) SINTEF 风格版本改写，并参考：

- [SINTEF Presentation](https://www.overleaf.com/latex/templates/sintef-presentation/jhbhdffczpnx)
- [College Beamer](https://github.com/liu-qilong/college-beamer)
