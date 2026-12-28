#requires -Version 7.0
<#
.SYNOPSIS
Build a self-contained bilingual project with six slide decks and both classic guides.
#>
[CmdletBinding()]
param([string]$OutputPath = 'dist/ucas-beamer-overleaf.zip')

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$outFile = [IO.Path]::GetFullPath($OutputPath, $root)
if ([IO.Path]::GetExtension($outFile) -ne '.zip') { throw 'Choose a .zip output file.' }

$items = @(
    'campus-zh.tex', 'campus-en.tex', 'research-zh.tex', 'research-en.tex',
    'course-zh.tex', 'course-en.tex', 'ucas.sty', 'ucasdeck.sty',
    'pre.tex', 'pre-zh.tex', 'LICENSE.md', 'NOTICE.md',
    'figures/diffraction.tex', 'figures/peaks.csv', 'figures/shadows.tex',
    'gallery/brick.jpg', 'gallery/clock.jpg', 'gallery/science-art.jpg', 'gallery/yanqihu.jpg',
    'src/UCAS/background.png', 'src/UCAS/photo-background.png',
    'src/UCAS/color-logo.png', 'src/UCAS/trans-logo.png',
    'src/UCAS/ucas-logo-blue.png', 'src/UCAS/ucas-logo-white.png'
)
$main = @'
%! TeX program = xelatex
% 请使用 XeLaTeX。替换下面文件名即可选择版本。
% Compile with XeLaTeX. Keep exactly one input line.
%   campus-zh.tex      campus-en.tex
%   research-zh.tex    research-en.tex
%   course-zh.tex      course-en.tex
\input{research-zh.tex}
'@
$guide = @'
UCAS Beamer 2.0
https://github.com/Wechsels/ucas-beamer

使用 XeLaTeX 编译 main.tex。把 input 中的文件名改为下面任意一个。
Compile main.tex with XeLaTeX. Select one of the following in the input line.

  国科大宣传    Campus        campus-zh.tex      campus-en.tex
  科研汇报      Research      research-zh.tex    research-en.tex
  课程小组汇报  Coursework    course-zh.tex      course-en.tex

空白页示例位于每个文件末尾，默认注释。经典指南为 pre-zh.tex 和 pre.tex。
Each source ends with a commented example of a blank slide.
The classic guides are pre-zh.tex and pre.tex.

Wechsels · CC BY-NC-ND 4.0 for original v2 contributions.
See LICENSE.md and NOTICE.md. Third-party rights and earlier grants remain in force.
'@
$utf8 = [Text.UTF8Encoding]::new($false)
$contents = [ordered]@{ 'main.tex' = $utf8.GetBytes($main); 'README.txt' = $utf8.GetBytes($guide) }
foreach ($name in $items) {
    $path = Join-Path $root $name
    if ($name -match '\.(tex|sty|md|csv)$') {
        $contents[$name] = $utf8.GetBytes([IO.File]::ReadAllText($path).Replace("`r`n", "`n"))
    } else {
        $contents[$name] = [IO.File]::ReadAllBytes($path)
    }
}
# Use forward slashes, a fixed timestamp and an in-memory archive. A missing
# file or failed validation leaves the previous package untouched.
$stream = [IO.MemoryStream]::new()
try {
    $zip = [IO.Compression.ZipArchive]::new($stream, 'Create', $true)
    try {
        foreach ($entry in $contents.GetEnumerator()) {
            $part = $zip.CreateEntry($entry.Key, 'Optimal')
            $part.LastWriteTime = [DateTimeOffset]::new(2026, 12, 28, 0, 0, 0, [TimeSpan]::Zero)
            $dest = $part.Open()
            try { $dest.Write($entry.Value, 0, $entry.Value.Length) }
            finally { $dest.Dispose() }
        }
    } finally { $zip.Dispose() }
    $stream.Position = 0
    $zip = [IO.Compression.ZipArchive]::new($stream, 'Read', $true)
    try {
        foreach ($name in $contents.Keys) {
            if ($zip.GetEntry($name).Length -ne $contents[$name].Length) {
                throw "Missing or incomplete archive member $name."
            }
        }
    } finally { $zip.Dispose() }
    [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($outFile)) | Out-Null
    [IO.File]::WriteAllBytes($outFile, $stream.ToArray())
    Write-Host "Created $outFile ($($contents.Count) files)"
} finally { $stream.Dispose() }
