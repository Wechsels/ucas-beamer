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

每种风格放在 `templates/<id>/`，包含 `style.json` 和 `<id>-{zh,en}.{tex,pptx,pdf}`。PPT 与 TeX 独立编辑。

| 路径 | 用途 |
| --- | --- |
| `ucas.sty` | 四种风格共用的唯一宏包，按选项加载。 |
| `src/images/` | 校标、背景、照片和原图。Overleaf 只打包实际使用的图片。 |
| `src/figures/` | 图表源码和计算数据。 |
| `docs/images/` | 网站、README 和指南使用的预览图。 |
| `docs/classic/` | [中文指南](classic/guide-zh.md)、[English guide](classic/guide-en.md) 和完整示例。 |
| `assets/` | 网站与 README 共用的 Overleaf 下载包。 |
| `build/`、`dist/` | 本地编译缓存和发行包，不提交。 |

## 从 v2 升级 / Migrating from v2

默认版的 `\usepackage[zh]{ucas}` 保持有效。其他三种风格沿用原选项，把包名从 `ucasdeck` 改为 `ucas`。曾省略风格时请显式指定 `research`。使用 XeLaTeX 从项目根目录编译。

Keep the classic import unchanged. Replace `ucasdeck` with `ucas` in imports and option forwarding. Specify `research` if you previously relied on the implicit research layout. Update custom image paths from `src/UCAS/`, `src/gallery/` or `src/originals/` to `src/images/`.

```tex
% Pick one
\usepackage[research,zh]{ucas}
% \usepackage[campus,en]{ucas}
% \usepackage[course,zh]{ucas}
```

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
