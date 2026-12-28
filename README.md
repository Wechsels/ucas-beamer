# UCAS Beamer

中国科学院大学演示模板 · 非官方模板，支持中英文 PowerPoint 和 LaTeX Beamer。

[English](README_EN.md) · [模板预览](https://wechsels.github.io/ucas-beamer/) · [Overleaf ZIP](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/assets/ucas-beamer-overleaf.zip) · [Releases](https://github.com/Wechsels/ucas-beamer/releases/latest)

| 风格 | 中文 | English |
| --- | --- | --- |
| [默认 · 通用演示](templates/default/) | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/templates/default/default-zh.pptx) · [TeX](templates/default/default-zh.tex) · [PDF](templates/default/default-zh.pdf) | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/templates/default/default-en.pptx) · [TeX](templates/default/default-en.tex) · [PDF](templates/default/default-en.pdf) |
| [科研汇报](templates/research/) | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/templates/research/research-zh.pptx) · [TeX](templates/research/research-zh.tex) · [PDF](templates/research/research-zh.pdf) | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/templates/research/research-en.pptx) · [TeX](templates/research/research-en.tex) · [PDF](templates/research/research-en.pdf) |
| [国科大宣传](templates/campus/) | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/templates/campus/campus-zh.pptx) · [TeX](templates/campus/campus-zh.tex) · [PDF](templates/campus/campus-zh.pdf) | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/templates/campus/campus-en.pptx) · [TeX](templates/campus/campus-en.tex) · [PDF](templates/campus/campus-en.pdf) |
| [课程小组汇报](templates/course/) | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/templates/course/course-zh.pptx) · [TeX](templates/course/course-zh.tex) · [PDF](templates/course/course-zh.pdf) | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/templates/course/course-en.pptx) · [TeX](templates/course/course-en.tex) · [PDF](templates/course/course-en.pdf) |

<a href="templates/default/"><img width="49%" alt="默认 · 通用演示" src="docs/images/default-zh.jpg"></a> <a href="templates/research/"><img width="49%" alt="科研汇报" src="docs/images/research-zh.jpg"></a>

<a href="templates/campus/"><img width="49%" alt="国科大宣传" src="docs/images/campus-zh.jpg"></a> <a href="templates/course/"><img width="49%" alt="课程小组汇报" src="docs/images/course-zh.jpg"></a>

## 使用

v3 统一使用 `ucas.sty`。旧稿升级请看[迁移说明](docs/build.md#从-v2-升级--migrating-from-v2)。

- **PowerPoint** 打开后另存副本。在「开始 → 新建幻灯片」中可选仅校标、纯白或纯主题色空白页。
- **LaTeX** 将完整 ZIP 上传到 Overleaf，用 XeLaTeX 编译。在 `main.tex` 中切换路径，例如 `templates/research/research-zh.tex`。各示例末尾附有注释掉的空白页。
- [经典主题指南](docs/classic/guide-zh.md) · [构建与新增风格](docs/build.md)

v2 原创部分采用 [CC BY-NC-ND 4.0](LICENSE.md)，许可不授权公开分享演绎作品。校标、照片、上游代码及旧版授权见 [NOTICE](NOTICE.md)。
