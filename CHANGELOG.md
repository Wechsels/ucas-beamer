# Changelog

All notable changes to UCAS Beamer are documented here.

## v3.0.0

- Unified all themes in ucas.sty. Existing ucasdeck imports must switch to ucas with a style option.
- Merged image directories into src/images for presentations and docs/images for previews.
- Updated all examples, guides, notes and archives. See [migration instructions](docs/build.md).

## v2.1.2

- Grouped theme implementations and original artwork under src, with stable package names.
- Collected classic documentation and previews, unified archive dependencies and added release packaging.

## v2.1.1

- Moved photos and figures under src and updated PowerPoint credits.

## v2.1.0 — 2026-12-28

- Added bilingual Default presentations and grouped editable files and previews under `templates/<style>/`.
- Moved classic guides to `docs/`. Updated paths, discovery, gallery and Overleaf packaging.
- Fixed stray newline markers in the diffraction diagram and credits.

## v2.0.0 — 2026-12-28

- Added six PowerPoint decks and six matching XeLaTeX examples for campus outreach, research talks and group coursework, in Chinese and English.
- Added three optional blank layouts per deck and the corresponding `\UCASblank` command. Sample presentations omit these pages.
- Added editable PowerPoint charts with embedded calculations, Office equations, tables and grouped diagrams. The research and coursework examples label calculated and illustrative values.
- Added a bilingual download index, PDF previews, a checked Overleaf archive and verification tools. Kept the classic guides and their existing entry points.
- Corrected the UCAS motto to 博学笃志，格物明德.
- Adopted CC BY-NC-ND 4.0 for original v2 contributions. Prior grants and third-party rights remain in force. See [NOTICE.md](NOTICE.md).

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
