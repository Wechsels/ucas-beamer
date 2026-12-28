# 经典 Beamer 主题

[返回下载页](../../README.md) · [中文示例](./pre-zh.tex) · [中文 PDF](pre-zh.pdf) · [英文 PDF](pre.pdf)

以下选项适用于经典 `ucas.sty`。新模板请在同一宏包中指定 campus、research 或 course，使用 XeLaTeX 编译。

## 封面选项

通过 `cover=...` 可以快速切换封面风格，不需要修改主题文件。

| 选项 | 预览 | 适用场景 |
|---|---|---|
| `cover=sketch`（默认） | ![手绘封面](../images/ucas-beamer-template-preview.png) | 课程汇报、组会、学术交流 |
| `cover=minimal` | ![极简封面](../images/cover-minimal-preview.png) | 正式评审、线上答辩、简洁报告 |
| `cover=photo` | ![照片封面](../images/cover-photo-preview.png) | 校园介绍、招生宣传、活动展示 |

```latex
\usepackage[cover=minimal]{ucas} % 极简封面
\usepackage[cover=photo]{ucas}   % 照片封面
```

## 其他选项预览

### 4:3 与页码

默认是 16:9、无页码；加入 `43` 和 `pagenumbers` 后即可切换为 4:3 并显示正文页码。

![4:3 与页码预览](../images/option-43-preview.png)

```latex
\usepackage[43,pagenumbers]{ucas}
```

### 中文排版

`zh` 模式会自动选择 Songti SC、SimSun、Noto Serif CJK SC 或 TeX Live 自带的 Fandol，并同步设置中文无衬线和等宽字体。中文紧凑模式仍显示「目录」，不会混入英文 Outline。

![中文页面预览](../images/zh-preview.png)

```latex
\usepackage[zh,compact,pagenumbers]{ucas}
```

需要固定字体时使用 `cjkfont=fandol`（也可选 `auto`、`songti`、`simsun`、`noto`）。Fandol 随 TeX Live 提供，并已启用 ActualText，PDF 文字仍可搜索/复制；它的字形与宋体略有差异，生僻字覆盖不如 Noto Serif CJK SC。

完整中文示例见 [pre-zh.tex](./pre-zh.tex)。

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
