# 构建与检查 / Build and test

在仓库根目录运行。Use PowerShell 7 and TeX Live 2025 from the repository root. The validation script uses Python 3.10+ and its standard library.

| Command | 作用 / Purpose |
| --- | --- |
| `pwsh -NoProfile -File scripts/build.ps1 -Target decks` | 编译六套示例至 `build/decks` · Build all six XeLaTeX decks |
| `pwsh -NoProfile -File scripts/build.ps1 -Target blank` | 测试三类空白版式和编号 · Check blank frames and numbering |
| `pwsh -NoProfile -File scripts/build.ps1 -Target all` | 同时检查经典指南及选项矩阵 · Also run the classic guides and option matrix |
| `pwsh -NoProfile -File scripts/package-overleaf.ps1` | 打包至 `dist/ucas-beamer-overleaf.zip` · Package the Overleaf project |
| `python scripts/verify.py` | 验证已发布文件、母版、内嵌数据与许可 · Check the distribution, layouts, data and licence |

经典入口仍可选 `en`、`zh`、`lua`、`pdf`、`options`、`matrix` 和 `overleaf`。The classic targets retain their previous names. Poppler tools enable the additional PDF assertions.

## 文件关系 / File map

- `campus-*.tex`, `research-*.tex`, `course-*.tex` load `ucasdeck.sty` and `ucas.sty`. Use the matching source directly. All six examples use XeLaTeX, 16:9 and UTF-8.
- `figures/diffraction.tex` defines the Bragg diagram and plots. For an initial position $x=2\theta_0$ in degrees and a relative spacing change $e$, the exact shift in degrees is $2\arcsin(\sin(x/2)/(1+e))-x$, with trigonometric functions evaluated in degrees. `figures/peaks.csv` stores the shifts at 0.5% and 1.0% and the absolute linearisation error at 1.0%. The sign convention is final minus initial.
- `figures/shadows.tex` draws two similar triangles at different scales. The coursework example uses $H=S h/s$.
- `powerpoint/` holds the editable masters, sample slides and embedded calculations. PowerPoint and Beamer are separate authoring formats. Changes to one file do not rewrite its counterpart.
- `assets/previews/` holds PDFs from XeLaTeX and image grids from PowerPoint. Refresh them after changing content. Use `-OutputPath assets/ucas-beamer-overleaf.zip` to rebuild the tracked ZIP.

## 发布前检查 / Before publishing

1. Run the commands above and inspect both languages in a slide show. Check the cover crop, formula baseline, captions and chart axis units.
2. On a copy of each deck, insert all three blank layouts. Only the marked layout should contain a seal. Save, close and reopen the copy.
3. On a research copy, open **Edit Data** on the shift chart. Change the first strain from 0.5% to 1.0%. The two series should coincide. Restore the original value.
4. Check the photos, credit links and exclusions in [NOTICE.md](../NOTICE.md) before sharing.
