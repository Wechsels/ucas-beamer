# UCAS Beamer

中国科学院大学非官方演示模板。宣传、科研、课程小组汇报各有中英文两版，均提供可编辑的 PowerPoint 和 LaTeX Beamer 文件。

[English](README_EN.md) · [下载 Overleaf 工程](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/assets/ucas-beamer-overleaf.zip) · [PowerPoint 目录](powerpoint/) · [CC BY-NC-ND 4.0](LICENSE.md)

## 选择模板

| 场景 | 语言 | PowerPoint | LaTeX 源码 | PDF |
| --- | --- | --- | --- | --- |
| 国科大宣传 | 中文 | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/powerpoint/campus-zh.pptx) | [campus-zh.tex](campus-zh.tex) | [6 页](assets/previews/campus-zh.pdf) |
| 国科大宣传 | 英文 | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/powerpoint/campus-en.pptx) | [campus-en.tex](campus-en.tex) | [6 页](assets/previews/campus-en.pdf) |
| 科研汇报 | 中文 | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/powerpoint/research-zh.pptx) | [research-zh.tex](research-zh.tex) | [7 页](assets/previews/research-zh.pdf) |
| 科研汇报 | 英文 | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/powerpoint/research-en.pptx) | [research-en.tex](research-en.tex) | [7 页](assets/previews/research-en.pdf) |
| 课程小组汇报 | 中文 | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/powerpoint/course-zh.pptx) | [course-zh.tex](course-zh.tex) | [8 页](assets/previews/course-zh.pdf) |
| 课程小组汇报 | 英文 | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/powerpoint/course-en.pptx) | [course-en.tex](course-en.tex) | [8 页](assets/previews/course-en.pdf) |

![三列依次为国科大宣传、科研汇报、课程小组汇报的实际 PowerPoint 页面](assets/previews/overview-zh.jpg)

- **国科大宣传**用校园摄影介绍校史与科教融合。封面大字与科学与艺术大楼的屋顶轮廓相接。
- **科研汇报**保留手绘封面。正文采用白底蓝标题，留出固定的校标、图注、来源和页码位置。示例用布拉格定律计算峰位变化。
- **课程小组汇报**以测量楼高为例，包含分工、图文观察、数据表、几何示意、误差讨论和解答。照片中的建筑与假设数据无关。

照片、数据与图表来源见[素材说明](NOTICE.md)。各版还包含不占放映页数的备用空白版式。

## PowerPoint

打开 PPTX 后另存一份。用 **开始 → 新建幻灯片** 选择对应版式，或直接复制需要的示例页。

- **空白 · 仅校标** 只留右上角小院徽。**空白 · 纯白** 和 **空白 · 纯主题色** 不带任何图文和页码。
- 用 **视图 → 幻灯片母版** 改动固定图形与页眉。课程版拱形照片可通过 **更改图片** 替换，必要时用裁剪调整取景。
- 科研图表可右键 **编辑数据**。工作簿随文件保存，蓝色单元格控制算例参数。改动后请同步校对页内文字与独立表格。公式用 Office 公式编辑器修改。
- 西文字体以 Calibri 为主，中文正文采用微软雅黑，部分封面与宣传标题使用思源宋体 Heavy。缺字时可在 **替换字体** 中选择本机字体。跨设备放映可导出 PDF。

## LaTeX 与 Overleaf

上传[完整工程](assets/ucas-beamer-overleaf.zip)，编译器选 **XeLaTeX**。默认入口 `main.tex` 加载 `research-zh.tex`。只需把 `\input{...}` 中的文件名换成表中的任一个，也可以直接把该文件设为主文档。

本地使用 TeX Live 2025 完整版，在仓库根目录运行

```sh
latexmk -norc -xelatex -outdir=build/decks research-zh.tex
```

六个新入口使用 `ucasdeck.sty`，复用经典主题 `ucas.sty`。正文可以直接写标准的 `frame` 和 `columns`。加上 `portable` 选项可固定使用 TeX Live 随附字体，例如 `\usepackage[research,zh,portable]{ucasdeck}`。

每份源码末尾都有注释掉的备用页。将 `marked` 替换为 `white` 或 `dark` 即可切换背景。

```latex
\begin{frame}[plain,noframenumbering]
  \UCASblank[marked]
  % 在这里加入自定义内容
\end{frame}
```

[经典主题手册](docs/classic-zh.md) · [原中文指南](pre-zh.tex) · [原英文指南](pre.tex) · [构建与检查](docs/build.md) · [更新记录](CHANGELOG.md)

## 许可

Wechsels 对 v2 原创部分采用 [CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/deed.zh-hans)。允许按条款署名并非商业性分享原作。许可本身不授权公开分享构成演绎的修改版。旧版授权、上游代码、校名院徽和第三方照片的权利分别保留，详见 [NOTICE.md](NOTICE.md) 和 [许可全文](LICENSE.md)。
