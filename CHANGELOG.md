# Changelog

All notable changes to UCAS Beamer are documented here.

## v1.0.0 — 2026-12-05

### Added

- `sectiontoc=false` and `subsectiondivider=false` options to skip automatic navigation pages.
- `cjkfont=auto|songti|simsun|noto|fandol` to select or force the Chinese font.
- `logo=none` to hide the seal in the content-page header.
- Fandol fallback for systems without Songti SC, SimSun or Noto Serif CJK SC.
- `\XeTeXgenerateactualtext=1` in `zh` mode so CJK text remains searchable and copyable.
- Expanded `pre-zh.tex` covering color blocks, theme switching, statement pages, cover variants, appendix and bibliography.
- `scripts/build.ps1` for local builds and the option matrix, including a LuaLaTeX target.
- `scripts/package-overleaf.ps1` to generate `dist/ucas-beamer-overleaf.zip` (including `LICENSE.md`).
- README troubleshooting, requirements and accessibility notes.
- `.gitattributes` for consistent line endings.

### Fixed

- Content-page titles are no longer clipped when `logo=none` is used.
- `logo=none` derives its reserved height from the actual logo image, so replaced artwork keeps the same layout as the default header.
- A forced `cjkfont` that is missing now falls back to the automatic font chain instead of producing a PDF with missing glyphs.
- Custom `\divider` pages now respect `pagenumbers`.
- Unknown `\themecolor` and cover values now raise clear package errors.
- Corrected stale notes in `pre.tex` about compact mode, the `43` option and light divider gradients.
- Chinese search and copy work with Fandol fallback fonts.

### Changed

- Added version metadata to `ucas.sty` (`v1.0.0`).
- Documented the `assets/` whitelist in `.gitignore`.
- Ignored the generated `dist/` Overleaf package in `.gitignore`.
