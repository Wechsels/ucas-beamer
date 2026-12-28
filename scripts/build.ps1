#requires -Version 7.0
<#
.SYNOPSIS
Build the UCAS Beamer examples and option matrix locally.

.EXAMPLE
pwsh -NoProfile -File scripts/build.ps1 -Target all
pwsh -NoProfile -File scripts/build.ps1 -Target matrix
#>
[CmdletBinding()]
param(
    [ValidateSet('all', 'en', 'zh', 'pdf', 'lua', 'options', 'matrix', 'overleaf', 'decks', 'blank')]
    [string]$Target = 'all'
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot

function Invoke-Latexmk {
    param(
        [string]$Label,
        [string[]]$Arguments
    )
    if (-not (Get-Command latexmk -ErrorAction SilentlyContinue)) {
        throw "latexmk was not found in PATH; it is required for '$Label'."
    }
    Write-Host "==> $Label" -ForegroundColor Cyan
    & latexmk @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "Build failed: $Label (exit $LASTEXITCODE)"
    }
}

function Invoke-XeLaTeX {
    param(
        [string]$Label,
        [string]$TexFile,
        [string]$OutDir
    )
    if (-not (Get-Command xelatex -ErrorAction SilentlyContinue)) {
        throw "xelatex was not found in PATH; it is required for '$Label'."
    }
    New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
    Write-Host "==> $Label" -ForegroundColor Cyan
    # Two passes resolve the table of contents and page counters.
    for ($pass = 1; $pass -le 2; $pass++) {
        & xelatex -interaction=nonstopmode -halt-on-error "-output-directory=$OutDir" $TexFile
        if ($LASTEXITCODE -ne 0) {
            throw "Build failed: $Label (pass $pass, exit $LASTEXITCODE)"
        }
    }
}

function Get-PageCount {
    param([string]$PdfPath)
    if (-not (Get-Command pdfinfo -ErrorAction SilentlyContinue)) {
        return $null
    }
    $line = & pdfinfo $PdfPath 2>$null | Select-String '^Pages:'
    if (-not $line) {
        return $null
    }
    return [int]($line.Line -replace '[^0-9]', '')
}

function Invoke-Matrix {
    $matrixDir = Join-Path $repoRoot 'build/matrix'
    New-Item -ItemType Directory -Force -Path $matrixDir | Out-Null

    $cases = @(
        @{ Name = 'en-default';       Options = 'en';                                           Text = 'English default' },
        @{ Name = 'en-compact-43';    Options = 'en,compact,43,pagenumbers';                    Text = 'English compact 4:3' },
        @{ Name = 'en-cover-minimal'; Options = 'en,cover=minimal';                              Text = 'Minimal cover' },
        @{ Name = 'en-cover-photo';   Options = 'en,cover=photo';                                Text = 'Photo cover' },
        @{ Name = 'en-sectiontoc-off'; Options = 'en,sectiontoc=false';                           Text = 'Section overview off' },
        @{ Name = 'en-subsectiondivider-off'; Options = 'en,subsectiondivider=false';             Text = 'Subsection divider off' },
        @{ Name = 'en-no-nav';        Options = 'en,sectiontoc=false,subsectiondivider=false';    Text = 'No automatic navigation' },
        @{ Name = 'en-no-logo';       Options = 'en,logo=none';                                  Text = 'No header logo' },
        @{ Name = 'zh-default';       Options = 'zh';                                            Text = '中文默认' },
        @{ Name = 'zh-compact-43';    Options = 'zh,compact,43,pagenumbers';                     Text = '中文紧凑 4:3' },
        @{ Name = 'zh-fandol';        Options = 'zh,cjkfont=fandol';                             Text = '中文 Fandol 回退' },
        @{ Name = 'zh-no-nav';        Options = 'zh,sectiontoc=false,subsectiondivider=false';    Text = '中文关闭自动导航' }
    )

    $template = @'
\documentclass{beamer}
\usepackage[__OPTIONS__]{ucas}
\title{Matrix: __NAME__}
\author{UCAS Beamer}
\date{\today}
\begin{document}
\maketitle
\section{Section}
\begin{frame}{Content}
  __TEXT__
\end{frame}
\subsection{Subsection}
\begin{frame}{Content 2}
  __TEXT__
\end{frame}
\QApage
\end{document}
'@

    foreach ($case in $cases) {
        $tex = Join-Path $matrixDir "$($case.Name).tex"
        $out = Join-Path $matrixDir "out-$($case.Name)"
        $content = $template.Replace('__OPTIONS__', $case.Options)
        $content = $content.Replace('__NAME__', $case.Name)
        $content = $content.Replace('__TEXT__', $case.Text)
        Set-Content -LiteralPath $tex -Value $content -Encoding utf8
        Invoke-XeLaTeX -Label "Matrix: $($case.Name) [$($case.Options)]" -TexFile $tex -OutDir $out
    }

    $assertions = 0
    $skipped = @()

    $pageChecks = @(
        @{ Name = 'en-default';               Expected = 6 },
        @{ Name = 'en-sectiontoc-off';        Expected = 5 },
        @{ Name = 'en-subsectiondivider-off'; Expected = 5 },
        @{ Name = 'en-no-nav';                Expected = 4 },
        @{ Name = 'zh-no-nav';                Expected = 4 }
    )
    if (Get-Command pdfinfo -ErrorAction SilentlyContinue) {
        foreach ($check in $pageChecks) {
            $pdf = Join-Path $matrixDir "out-$($check.Name)/$($check.Name).pdf"
            $pages = Get-PageCount $pdf
            if ($null -eq $pages) {
                throw "Could not read the page count for $($check.Name)."
            }
            if ($pages -ne $check.Expected) {
                throw "Unexpected page count for $($check.Name): expected $($check.Expected), got $pages."
            }
            $assertions++
        }
    }
    else {
        Write-Warning 'pdfinfo not found; skipping page-count assertions.'
        $skipped += 'page counts'
    }

    if (Get-Command pdffonts -ErrorAction SilentlyContinue) {
        $fandolPdf = Join-Path $matrixDir 'out-zh-fandol/zh-fandol.pdf'
        $fonts = & pdffonts $fandolPdf 2>$null
        if ($LASTEXITCODE -ne 0) {
            throw "pdffonts failed for $fandolPdf."
        }
        if (-not ($fonts -match 'Fandol')) {
            throw 'cjkfont=fandol did not select a Fandol font.'
        }
        $defaultFonts = & pdffonts (Join-Path $matrixDir 'out-zh-default/zh-default.pdf') 2>$null
        if ($LASTEXITCODE -ne 0) {
            throw 'pdffonts failed for the default Chinese build.'
        }
        if ($defaultFonts -match 'Fandol') {
            Write-Warning 'auto already resolves to Fandol on this host; the explicit cjkfont=fandol check cannot distinguish it from auto.'
        }
        $assertions++
    }
    else {
        Write-Warning 'pdffonts not found; skipping the Fandol assertion.'
        $skipped += 'Fandol check'
    }

    if (Get-Command pdfimages -ErrorAction SilentlyContinue) {
        $defaultPdf = Join-Path $matrixDir 'out-en-default/en-default.pdf'
        $defaultImages = & pdfimages -list -f 3 -l 3 $defaultPdf 2>$null
        if ($LASTEXITCODE -ne 0) {
            throw "pdfimages failed for $defaultPdf."
        }
        if (-not ($defaultImages | Select-String '^\s*3\s+\d+\s+')) {
            throw 'The default content page is missing the header logo image.'
        }

        $noLogoPdf = Join-Path $matrixDir 'out-en-no-logo/en-no-logo.pdf'
        $noLogoImages = & pdfimages -list -f 3 -l 3 $noLogoPdf 2>$null
        if ($LASTEXITCODE -ne 0) {
            throw "pdfimages failed for $noLogoPdf."
        }
        if ($noLogoImages | Select-String '^\s*3\s+\d+\s+') {
            throw 'logo=none still produced an image on the content page.'
        }
        $assertions += 2
    }
    else {
        Write-Warning 'pdfimages not found; skipping the logo assertions.'
        $skipped += 'logo check'
    }

    if ($assertions -eq 0) {
        Write-Warning 'Matrix compiled, but all PDF assertions were skipped. Install poppler (pdfinfo, pdffonts, pdfimages) to enable them.'
    }
    else {
        Write-Host "Matrix passed ($assertions PDF assertions)." -ForegroundColor Green
    }
    if ($skipped.Count -gt 0) {
        Write-Host "Skipped assertions: $($skipped -join ', ')" -ForegroundColor Yellow
    }
}

function Invoke-DeckBuild {
    param([Parameter(Mandatory)][string]$Name)
    $folder = 'build/decks'
    New-Item -ItemType Directory -Force -Path $folder | Out-Null
    Invoke-Latexmk $Name @(
        '-norc', '-xelatex', '-file-line-error', '-interaction=nonstopmode',
        '-halt-on-error', "-outdir=$folder", "templates/$($Name -replace '-(zh|en)$','')/$Name.tex")
    $problems = Select-String -LiteralPath "$folder/$Name.log" -Pattern 'Missing character:|Overfull \\[hv]box'
    if ($problems) {
        $problems | ForEach-Object { Write-Warning $_.Line }
        throw "Check typesetting in $Name."
    }
}

function Invoke-Decks {
    foreach ($type in (Get-ChildItem templates/*/style.json | ForEach-Object { $_.Directory.Name })) {
        foreach ($language in 'zh', 'en') {
            Invoke-DeckBuild "$type-$language"
        }
    }
}

function Invoke-BlankTests {
    $folder = 'build/blank'
    New-Item -ItemType Directory -Force -Path $folder | Out-Null
    foreach ($type in 'campus', 'research', 'course') {
        $name = "blank-$type"
        $tex = "$folder/$name.tex"
        Set-Content -LiteralPath $tex -Encoding utf8 -Value "\def\TestLayout{$type}\input{tests/blank.tex}"
        Invoke-XeLaTeX "Blank layouts ($type)" $tex $folder
        if (Get-Command pdfinfo -ErrorAction SilentlyContinue) {
            $pages = Get-PageCount "$folder/$name.pdf"
            if ($pages -ne 5) { throw "Unexpected page count in $name." }
        }
    }
}

Push-Location $repoRoot
try {
    switch ($Target) {
        'decks' { Invoke-Decks }
        'blank' { Invoke-BlankTests }
        'en' {
            Invoke-Latexmk 'English example (XeLaTeX)' @(
                '-norc', '-xelatex', '-interaction=nonstopmode', '-halt-on-error',
                '-outdir=build/en', 'docs/pre.tex')
        }
        'zh' {
            Invoke-Latexmk 'Chinese example (XeLaTeX)' @(
                '-norc', '-xelatex', '-interaction=nonstopmode', '-halt-on-error',
                '-outdir=build/zh', 'docs/pre-zh.tex')
        }
        'pdf' {
            Invoke-Latexmk 'English example (PDFLaTeX)' @(
                '-norc', '-pdf', '-interaction=nonstopmode', '-halt-on-error',
                '-outdir=build/pdf', 'docs/pre.tex')
        }
        'lua' {
            Invoke-Latexmk 'English example (LuaLaTeX)' @(
                '-norc', '-lualatex', '-interaction=nonstopmode', '-halt-on-error',
                '-outdir=build/lua', 'docs/pre.tex')
        }
        'options' {
            Invoke-Latexmk 'Option smoke test (XeLaTeX)' @(
                '-norc', '-xelatex', '-interaction=nonstopmode', '-halt-on-error',
                '-outdir=build/options', 'tests/options.tex')
        }
        'matrix' {
            Invoke-Matrix
        }
        'overleaf' {
            & (Join-Path $PSScriptRoot 'package-overleaf.ps1')
        }
        'all' {
            Invoke-Decks
            Invoke-BlankTests
            Invoke-Latexmk 'English example (XeLaTeX)' @(
                '-norc', '-xelatex', '-interaction=nonstopmode', '-halt-on-error',
                '-outdir=build/en', 'docs/pre.tex')
            Invoke-Latexmk 'Chinese example (XeLaTeX)' @(
                '-norc', '-xelatex', '-interaction=nonstopmode', '-halt-on-error',
                '-outdir=build/zh', 'docs/pre-zh.tex')
            Invoke-Latexmk 'English example (PDFLaTeX)' @(
                '-norc', '-pdf', '-interaction=nonstopmode', '-halt-on-error',
                '-outdir=build/pdf', 'docs/pre.tex')
            Invoke-Latexmk 'English example (LuaLaTeX)' @(
                '-norc', '-lualatex', '-interaction=nonstopmode', '-halt-on-error',
                '-outdir=build/lua', 'docs/pre.tex')
            Invoke-Latexmk 'Option smoke test (XeLaTeX)' @(
                '-norc', '-xelatex', '-interaction=nonstopmode', '-halt-on-error',
                '-outdir=build/options', 'tests/options.tex')
            Invoke-Matrix
        }
    }
    Write-Host "Done: $Target" -ForegroundColor Green
}
finally {
    Pop-Location
}
