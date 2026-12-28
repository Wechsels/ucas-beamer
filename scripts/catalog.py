"""Refresh bilingual download pages and cover thumbnails. Requires PyMuPDF."""
from pathlib import Path
from html import escape
import json
import pymupdf

root = Path(__file__).resolve().parents[1]
repo = "https://github.com/Wechsels/ucas-beamer"
raw = "https://raw.githubusercontent.com/Wechsels/ucas-beamer/main"
site = "https://wechsels.github.io/ucas-beamer/"
images = root / "docs/images"
images.mkdir(exist_ok=True)
styles = sorted((root / "templates").glob("*/style.json"),
                key=lambda p: json.loads(p.read_text("utf8"))["order"])

for lang in ("zh", "en"):
    zh = lang == "zh"
    def tr(cn, en):
        return cn if zh else en

    switch = tr("English", "中文")
    other = tr("en.html", "index.html")
    title = tr("中国科学院大学演示模板", "Presentation templates for UCAS")
    intro = tr("非官方模板，支持中英文 PowerPoint 和 LaTeX Beamer。", "Unofficial bilingual PowerPoint and LaTeX Beamer templates.")
    bundle = raw + "/assets/ucas-beamer-overleaf.zip"
    cards, rows = [], []
    for path in styles:
        k = path.parent.name
        meta = json.loads(path.read_text("utf8"))
        name = escape(meta[lang])
        base = f"templates/{k}/{k}-{lang}"
        cover = f"images/{k}-{lang}.jpg"
        with pymupdf.open(root / (base + ".pdf")) as pdf:
            assert len(pdf) == meta["pages"]
            assert all("@" + str(i) not in page.get_text() for page in pdf for i in range(18))
            pdf[0].get_pixmap(matrix=pymupdf.Matrix(2.4, 2.4)).save(root / "docs" / cover, jpg_quality=89)
        def links(l):
            b = f"templates/{k}/{k}-{l}"
            return f"[PPTX]({raw}/{b}.pptx) · [TeX]({b}.tex) · [PDF]({b}.pdf)"
        rows.append(f"| [{name}](templates/{k}/) | {links('zh')} | {links('en')} |")
        cards.append(f"""<article>
<a href="{raw}/{base}.pdf"><img src="{cover}" alt="{name}" width="960" height="540"></a>
<div><h2>{name}</h2><a href="{raw}/{base}.pptx">PPTX</a>
<a href="{repo}/blob/main/{base}.tex">TeX</a><a href="{raw}/{base}.pdf">PDF</a></div></article>""")

    md = f"""# UCAS Beamer

{title} · {intro}

[{switch}]({tr('README_EN.md','README.md')}) · [{tr('模板预览','Gallery')}]({site}{tr('','en.html')}) · [Overleaf ZIP]({bundle}) · [Releases]({repo}/releases/latest)

| {tr('风格','Style')} | 中文 | English |
| --- | --- | --- |
""" + "\n".join(rows) + "\n\n"
    for i in range(0, len(styles), 2):
        md += " ".join(f'<a href="templates/{p.parent.name}/"><img width="49%" alt="{json.loads(p.read_text("utf8"))[lang]}" src="docs/images/{p.parent.name}-{lang}.jpg"></a>' for p in styles[i:i+2]) + "\n\n"
    md += tr(r"""## 使用

v3 统一使用 `ucas.sty`。旧稿升级请看[迁移说明](docs/build.md#从-v2-升级--migrating-from-v2)。

- **PowerPoint** 打开后另存副本。在「开始 → 新建幻灯片」中可选仅校标、纯白或纯主题色空白页。
- **LaTeX** 将完整 ZIP 上传到 Overleaf，用 XeLaTeX 编译。在 `main.tex` 中切换路径，例如 `templates/research/research-zh.tex`。各示例末尾附有注释掉的空白页。
- [经典主题指南](docs/classic/guide-zh.md) · [构建与新增风格](docs/build.md)

v2 原创部分采用 [CC BY-NC-ND 4.0](LICENSE.md)，许可不授权公开分享演绎作品。校标、照片、上游代码及旧版授权见 [NOTICE](NOTICE.md)。
""", r"""## Getting started

All v3 styles use `ucas.sty`. See the [migration guide](docs/build.md) for older projects.

- **PowerPoint** Save a copy. Under Home → New Slide, choose a seal-only, white or solid theme-colour layout.
- **LaTeX** Upload the ZIP to Overleaf and use XeLaTeX. Set the path in `main.tex` to e.g. `templates/research/research-en.tex`. Uncomment the last frame for a blank slide.
- [Classic theme guide](docs/classic/guide-en.md) · [Build and add styles](docs/build.md)

Original v2 contributions use [CC BY-NC-ND 4.0](LICENSE.md). The licence does not permit public sharing of adaptations. See [NOTICE](NOTICE.md) for marks, photos, upstream code and earlier grants.
""")
    (root / tr("README.md", "README_EN.md")).write_bytes(md.encode())
    html = f"""<!doctype html>
<html lang="{tr('zh-CN','en')}"><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>UCAS Beamer · {title}</title>
<style>
body{{max-width:1120px;margin:auto;padding:4vw;color:#132d50;background:#f5f7fa;font:16px/1.6 system-ui,sans-serif}}
a{{color:#164b9c;text-underline-offset:4px}}nav,div,footer{{display:flex;align-items:center;gap:1em;flex-wrap:wrap}}
nav strong,h2{{margin-right:auto}}main{{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,400px),1fr));gap:28px}}
h1{{font-size:clamp(28px,4vw,48px);margin:1em 0 0;line-height:1.2}}p{{margin:12px 0 32px}}
article{{background:white;border:1px solid #dae1ea}}img{{width:100%;height:auto;display:block}}
div{{padding:0 18px;border-top:1px solid #edf0f5}}h2{{font-size:17px}}footer{{margin-top:36px;font-size:14px}}
</style><nav><strong>UCAS Beamer</strong><a href="{other}">{switch}</a><a href="{repo}">GitHub</a>
<a href="{bundle}">Overleaf ZIP</a></nav>
<h1>{title}</h1><p>{intro}</p><main>
""" + "\n".join(cards) + f"""
</main><footer><a href="{repo}/releases/latest">Release</a>
<a href="{repo}/blob/main/NOTICE.md">Wechsels · CC BY-NC-ND 4.0 · {tr('素材署名','Credits')}</a></footer></html>
"""
    (root / "docs" / tr("index.html", "en.html")).write_bytes(html.encode())
