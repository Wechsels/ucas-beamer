"""Offline integrity checks for the distributed decks. Python 3.10+, no dependencies."""
from __future__ import annotations

import csv
import json
import io
import math
import posixpath
import re
import zipfile
from pathlib import Path
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
STYLES = {p.parent.name: json.loads(p.read_text("utf8")) for p in (ROOT / "templates").glob("*/style.json")}
if not {"default", "research", "course", "campus"} <= STYLES.keys():
    raise ValueError("Missing built-in style")
PAGES = {k: v["pages"] for k, v in STYLES.items()}
BLANKS = {
    "zh": ("空白 · 仅校标", "空白 · 纯白", "空白 · 纯主题色"),
    "en": ("Blank · Seal only", "Blank · White", "Blank · Theme colour"),
}
ACCENT = {k: v["accent"] for k, v in STYLES.items()}


def require(test, reason):
    if not test:
        raise ValueError(reason)


def targets(z):
    """An editable presentation must be self-contained apart from web links."""
    names = set(z.namelist())
    require(z.testzip() is None and len(names) == len(z.infolist()), "Invalid ZIP")
    for part in names:
        if not part.endswith(".rels"):
            continue
        base = posixpath.dirname(posixpath.dirname(part))
        for rel in ET.fromstring(z.read(part)):
            path = rel.attrib["Target"]
            if rel.get("TargetMode") == "External":
                require(rel.get("Type", "").endswith("/hyperlink") and path.startswith("https://"),
                        f"{part} contains an unexpected external object")
            else:
                name = posixpath.normpath(posixpath.join(base, path)).lstrip("/")
                require(name in names, f"Missing part {name}")


def inspect_pptx(code, kind, lang):
    with zipfile.ZipFile(ROOT / "templates" / kind / (code + ".pptx")) as z:
        targets(z)
        names = z.namelist()
        root = ET.fromstring(z.read("ppt/presentation.xml"))
        size = root.find("{*}sldSz")
        require(int(size.get("cx")) * 9 == int(size.get("cy")) * 16, f"{code} size")
        require(len(root.find("{*}sldIdLst")) == PAGES[kind], f"{code} slide count")
        layouts = {}
        master_links = {
            posixpath.basename(r.get("Target"))
            for name in names if re.fullmatch(r"ppt/slideMasters/_rels/slideMaster\d+\.xml\.rels", name)
            for r in ET.fromstring(z.read(name)) if r.get("Type").endswith("/slideLayout")
        }
        used = {
            posixpath.basename(r.get("Target"))
            for name in names if re.fullmatch(r"ppt/slides/_rels/slide\d+\.xml\.rels", name)
            for r in ET.fromstring(z.read(name)) if r.get("Type").endswith("/slideLayout")
        }
        for n in names:
            if re.fullmatch(r"ppt/slideLayouts/slideLayout\d+\.xml", n):
                r = ET.fromstring(z.read(n))
                layouts[r.find("{*}cSld").get("name")] = (posixpath.basename(n), r)
        for i, name in enumerate(BLANKS[lang]):
            part, layout = layouts[name]
            require(part in master_links and part not in used and layout.get("preserve") == "1",
                    f"{code} {name} is missing, visible or unpreserved")
            tree = layout.find("./{*}cSld/{*}spTree")
            items = [el for el in tree if el.tag.rsplit("}", 1)[-1] not in ("nvGrpSpPr", "grpSpPr")]
            require((not i and len(items) == 1 and items[0].tag.endswith("}pic")) or (i and not items),
                    f"{code} {name} contains unexpected objects")
            bg = layout.find("./{*}cSld/{*}bg/{*}bgPr/{*}solidFill/{*}srgbClr").get("val")
            expected = ("F8F6F0" if kind == "course" else "FFFFFF", "FFFFFF", ACCENT[kind])
            require(bg == expected[i], f"{code} {name} fill {bg}")
        charts, tables, equations = 0, 0, 0
        for p in range(1, PAGES[kind] + 1):
            slide = ET.fromstring(z.read(f"ppt/slides/slide{p}.xml"))
            notes = ET.fromstring(z.read(f"ppt/notesSlides/notesSlide{p}.xml"))
            require(not re.search(r"/main/(gallery|figures|sources|src/(gallery|originals|UCAS))(/|\s|$)", "".join(notes.itertext())),
                    f"{code} stale source link in notes {p}")
            require(len(notes.findall(".//{*}t")) >= 2, f"{code} missing notes {p}")
            require(slide.findall(".//{*}t"), f"{code} no editable text on {p}")
            charts += len(slide.findall(".//{*}chart"))
            tables += len(slide.findall(".//{*}tbl"))
            equations += len(slide.findall(".//{*}oMath"))
        require((charts, tables, equations) == tuple(STYLES[kind][key] for key in ("charts", "tables", "equations")), f"{code} native objects {(charts, tables, equations)}")
        books = [n for n in names if n.endswith(".xlsx")]
        require(len(books) == charts, f"{code} workbook count")
        for n in books:
            with zipfile.ZipFile(io.BytesIO(z.read(n))) as x:
                targets(x)
                sheet = ET.fromstring(x.read("xl/worksheets/sheet1.xml"))
                require(sheet.findall(".//{*}f"), f"{code} {n} missing live formula")
        print(f"{code}   {PAGES[kind]} slides   {len(layouts)} layouts   {charts} charts")


def inspect_links():
    """Check relative documentation and gallery links, including image paths."""
    pages = [*ROOT.glob("README*.md"), ROOT / "NOTICE.md",
             *ROOT.glob("docs/**/*.md"), *ROOT.glob("docs/*.html")]
    for page in pages:
        content = page.read_text("utf8")
        for link in re.findall(r'(?:\]\(|(?:src|href)=")([^)"#\s]+)', content):
            if "://" in link:
                continue
            dest = (page.parent / link).resolve()
            require(dest.is_relative_to(ROOT) and dest.exists(), f"{page.name}: missing {link}")


def inspect_archive():
    with zipfile.ZipFile(ROOT / "assets/ucas-beamer-overleaf.zip") as z:
        require(z.testzip() is None, "Damaged Overleaf archive")
        shared = json.loads((ROOT / "scripts/overleaf.json").read_text("utf8"))
        require(len(set(shared)) == len(shared), "Duplicate Overleaf entry")
        expected = set(shared) | {"main.tex", "README.txt"}
        expected |= {f"templates/{kind}/{kind}-{lang}.tex" for kind in PAGES for lang in BLANKS}
        require(set(z.namelist()) == expected, "Overleaf files missing or unexpected")
        for name in expected - {"main.tex", "README.txt"}:
            original = (ROOT / name).read_bytes()
            if name.endswith((".tex", ".sty", ".md", ".csv")):
                original = original.replace(b"\r\n", b"\n")
            require(z.read(name) == original, f"Stale Overleaf member {name}")


def inspect_examples():
    for kind, count in PAGES.items():
        for lang in BLANKS:
            code = f"{kind}-{lang}"
            inspect_pptx(code, kind, lang)
            tex = (ROOT / "templates" / kind / (code + ".tex")).read_text(encoding="utf-8")
            require(tex.count(r"\begin{frame}") - tex.count(r"% \begin{frame}") + tex.count(r"\maketitle") == count,
                    f"{code} TeX frame count")
            require(r"%   \UCASblank[marked]" in tex, f"{code} blank example")
            pdf = ROOT / "templates" / kind / (code + ".pdf")
            require(pdf.read_bytes().startswith(b"%PDF-"), str(pdf))
    with (ROOT / "src/figures/peaks.csv").open(encoding="utf-8", newline="") as f:
        rows = list(csv.DictReader(f))
    require([int(row["angle"]) for row in rows] == list(range(20, 101, 5)), "Peak positions")
    for row in rows:
        theta = math.radians(float(row["angle"]) / 2)
        for field, strain in (("shift05", 0.005), ("shift10", 0.01)):
            shift = 2 * math.degrees(math.asin(math.sin(theta) / (1 + strain)) - theta)
            require(abs(shift - float(row[field])) < 1e-8, f"{field} at {row['angle']}")
        error = abs(shift + 2 * math.degrees(0.01 * math.tan(theta)))
        require(abs(error - float(row["err10"])) < 1e-8, f"Error at {row['angle']}")


if __name__ == "__main__":
    licence = (ROOT / "LICENSE.md").read_text(encoding="utf-8")
    require(licence.startswith("Attribution-NonCommercial-NoDerivatives 4.0 International")
            and "produce and reproduce, but not Share, Adapted Material" in licence
            and "Section 8 -- Interpretation." in licence, "CC BY-NC-ND 4.0 licence")
    inspect_links()
    inspect_archive()
    inspect_examples()
    print("Verified all examples and the Overleaf archive.")
