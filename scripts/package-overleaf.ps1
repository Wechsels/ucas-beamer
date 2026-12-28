#requires -Version 7.0
<#
.SYNOPSIS
Build a self-contained bilingual project with all slide decks and both classic guides.
#>
[CmdletBinding()]
param([string]$OutputPath = 'dist/ucas-beamer-overleaf.zip')

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$outFile = [IO.Path]::GetFullPath($OutputPath, $root)
if ([IO.Path]::GetExtension($outFile) -ne '.zip') { throw 'Choose a .zip output file.' }

$items = @(
    'ucas.sty', 'ucasdeck.sty',
    'docs/pre.tex', 'docs/pre-zh.tex', 'LICENSE.md', 'NOTICE.md',
    'src/figures/diffraction.tex', 'src/figures/peaks.csv', 'src/figures/shadows.tex',
    'src/gallery/brick.jpg', 'src/gallery/clock.jpg', 'src/gallery/science-art.jpg', 'src/gallery/yanqihu.jpg',
    'src/UCAS/background.png', 'src/UCAS/photo-background.png',
    'src/UCAS/color-logo.png', 'src/UCAS/trans-logo.png',
    'src/UCAS/ucas-logo-blue.png', 'src/UCAS/ucas-logo-white.png'
)
$entries = foreach ($style in Get-ChildItem "$root/templates/*/style.json") {
    $id = $style.Directory.Name
    foreach ($lang in 'zh','en') { "templates/$id/$id-$lang.tex" }
}
$items += $entries
$main = "% XeLaTeX / See README.txt for all paths" + [Environment]::NewLine + "\input{templates/default/default-zh.tex}"
$guide = "UCAS Beamer 2.1 · Wechsels · See NOTICE.md and LICENSE.md
使用 XeLaTeX 编译 main.tex。替换 input 中的路径来切换模板。
Compile main.tex with XeLaTeX. Replace the input path to switch templates.
Classic guides / 经典指南  docs/pre-zh.tex  docs/pre.tex
" + ($entries -join [Environment]::NewLine)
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
