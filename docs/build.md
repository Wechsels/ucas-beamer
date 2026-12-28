# 构建与检查 / Build and test

在仓库根目录运行。Use PowerShell 7 and TeX Live 2025 from the repository root. The validation script uses Python 3.10+ and its standard library.

| Command | 作用 / Purpose |
| --- | --- |
| `pwsh -NoProfile -File scripts/build.ps1 -Target decks` | 编译全部示例至 `build/decks` · Build all XeLaTeX decks |
| `pwsh -NoProfile -File scripts/build.ps1 -Target blank` | 测试三类空白版式和编号 · Check blank frames and numbering |
| `pwsh -NoProfile -File scripts/build.ps1 -Target all` | 同时检查经典指南及选项矩阵 · Also run the classic guides and option matrix |
| `pwsh -NoProfile -File scripts/package-overleaf.ps1` | 打包至 `dist/ucas-beamer-overleaf.zip` · Package the Overleaf project |
| `python scripts/verify.py` | 验证已发布文件、母版、内嵌数据与许可 · Check the distribution, layouts, data and licence |

经典入口仍可选 `en`、`zh`、`lua`、`pdf`、`options`、`matrix` 和 `overleaf`。The classic targets retain their previous names. Poppler tools enable the additional PDF assertions.

## 文件关系 / File map

每种风格独占 `templates/<id>/`，放置 `style.json` 和 `<id>-{zh,en}.{tex,pptx,pdf}`。默认版直接加载 `ucas.sty`，其他三版通过 `ucasdeck.sty` 加载它。共享图表、照片与校标分别在 `src/figures/`、`src/gallery/`、`src/UCAS/`。PPT 与 TeX 独立编辑。

| 路径 | 维护内容 |
| --- | --- |
| `src/themes/` | 主题实现。保留根目录的两个同名 .sty 入口，编译时须同时保留 src。 |
| `src/originals/` | 建筑原图和素描。模板使用处理后的素材，原图不进入 Overleaf 包。 |
| `docs/classic/` | [中文指南](classic/guide-zh.md)、[English guide](classic/guide-en.md)、示例与配图。 |
| `docs/covers/`、`docs/overview/` | 在线封面与历史三套模板的 PowerPoint 总览。 |
| `assets/` | 供 README 和网站直接下载的 Overleaf 包。 |
| `build/`、`dist/` | 本地编译缓存与发布文件，不提交。 |

## 新增风格 / Adding a style

1. Copy `templates/default/` to a new lowercase ID, rename all six files and edit both languages. Set the display names, order, page count, theme colour and native object counts in `style.json`. Keep the three blank layouts. Use shared assets or register new dependencies in [scripts/overleaf.json](../scripts/overleaf.json).
2. Run the decks target from the root. Copy the new PDFs from `build/decks/` into the style directory. Example: `latexmk -norc -xelatex -outdir=build/decks templates/default/default-en.tex`.
3. Run `python scripts/catalog.py` (PyMuPDF) to regenerate both READMEs, cover images and the bilingual Pages gallery. Run `pwsh -File scripts/package-overleaf.ps1 -OutputPath assets/ucas-beamer-overleaf.zip` and `python scripts/verify.py`. The scripts discover styles by manifest.

运行 `pwsh -File scripts/package-release.ps1` 校验仓库并生成三个 ZIP 到 `dist/release/`。This command only prepares local archives.

## 发布前检查 / Before publishing

1. Run the commands above and inspect both languages in a slide show. Check the cover crop, formula baseline, captions and chart axis units.
2. On a copy of each deck, insert all three blank layouts. Only the marked layout should contain a seal. Save, close and reopen the copy.
3. On a research copy, open **Edit Data** on the shift chart. Change the first strain from 0.5% to 1.0%. The two series should coincide. Restore the original value.
4. Check the photos, credit links and exclusions in [NOTICE.md](../NOTICE.md) before sharing.
