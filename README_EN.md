# UCAS Beamer

Unofficial presentation templates for the University of Chinese Academy of Sciences. Each design comes in English and Chinese, with editable PowerPoint and LaTeX Beamer versions.

[中文](README.md) · [Download the Overleaf project](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/assets/ucas-beamer-overleaf.zip) · [PowerPoint files](powerpoint/) · [CC BY-NC-ND 4.0](LICENSE.md)

## Choose a design

| Use | Language | PowerPoint | Beamer source | PDF |
| --- | --- | --- | --- | --- |
| Campus outreach | English | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/powerpoint/campus-en.pptx) | [campus-en.tex](campus-en.tex) | [6 pages](assets/previews/campus-en.pdf) |
| Campus outreach | Chinese | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/powerpoint/campus-zh.pptx) | [campus-zh.tex](campus-zh.tex) | [6 pages](assets/previews/campus-zh.pdf) |
| Research talk | English | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/powerpoint/research-en.pptx) | [research-en.tex](research-en.tex) | [7 pages](assets/previews/research-en.pdf) |
| Research talk | Chinese | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/powerpoint/research-zh.pptx) | [research-zh.tex](research-zh.tex) | [7 pages](assets/previews/research-zh.pdf) |
| Group coursework | English | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/powerpoint/course-en.pptx) | [course-en.tex](course-en.tex) | [8 pages](assets/previews/course-en.pdf) |
| Group coursework | Chinese | [PPTX](https://raw.githubusercontent.com/Wechsels/ucas-beamer/main/powerpoint/course-zh.pptx) | [course-zh.tex](course-zh.tex) | [8 pages](assets/previews/course-zh.pdf) |

![PowerPoint examples, from left to right, for campus outreach, research and coursework](assets/previews/overview-en.jpg)

- **Campus outreach** uses photographs, a timeline and university statistics. The roofline of the Science and Art Building crosses the UCAS lettering on the cover.
- **Research talks** open with the pencil sketch. White content pages reserve space for evidence, captions, a source line and the page number. The example calculates diffraction peak shifts from Bragg's law.
- **Group coursework** combines team roles, observations, measurements, a geometry diagram, a discussion prompt and a worked answer. The measurements are illustrative and do not describe the photographed buildings.

[Image and data credits](NOTICE.md) cover all six examples. Additional blank layouts stay out of the slide show.

## PowerPoint

Save a copy of the PPTX. Use **Home → New Slide** to insert a named layout, or duplicate an example slide.

- **Blank · Seal only** keeps a small seal at the top right. **Blank · White** and **Blank · Theme colour** have no text, graphics or slide numbers.
- Edit fixed artwork and headers under **View → Slide Master**. Use **Change Picture** on a course photograph and adjust the crop to keep the subject in frame.
- Right-click a research chart and choose **Edit Data**. The embedded workbooks include input parameters in blue cells. After editing, check the surrounding text and separate tables. Use the Office equation editor for the equations.
- The decks use Calibri and Microsoft YaHei. Some display headings use Cambria or Source Han Serif SC Heavy. Use **Replace Fonts** if necessary or export a PDF for projection on another device.

## LaTeX and Overleaf

Upload the [complete archive](assets/ucas-beamer-overleaf.zip) and select **XeLaTeX**. The default `main.tex` loads `research-zh.tex`. Change the input line to `\input{research-en.tex}` or select any of the six files above as the main document.

For a local build with a full TeX Live 2025 installation, run this command at the repository root.

```sh
latexmk -norc -xelatex -outdir=build/decks research-en.tex
```

The six examples load `ucasdeck.sty`, which builds on `ucas.sty`. Standard Beamer frames and columns work as usual. Select `\usepackage[research,en,portable]{ucasdeck}` to use fonts bundled with TeX Live.

A commented blank slide appears at the end of every example. Use `marked` for the seal, `white` for a white background or `dark` for the theme colour.

```latex
\begin{frame}[plain,noframenumbering]
  \UCASblank[marked]
  % Add custom content here.
\end{frame}
```

[Classic theme manual](docs/classic-en.md) · [Classic English guide](pre.tex) · [Classic Chinese guide](pre-zh.tex) · [Build and test](docs/build.md) · [Changelog](CHANGELOG.md)

## Licence

Wechsels licenses original v2 contributions under [CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/). You can share the original noncommercially with attribution under the licence terms. The licence does not permit public sharing of adaptations. Earlier grants, third-party code, institutional marks and photographs retain their own terms. See [NOTICE.md](NOTICE.md) and the [legal code](LICENSE.md).
