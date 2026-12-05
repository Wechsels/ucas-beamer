#requires -Version 7.0
<#
.SYNOPSIS
Create a self-contained zip that can be uploaded to Overleaf.

.EXAMPLE
pwsh -NoProfile -File scripts/package-overleaf.ps1
#>
[CmdletBinding()]
param(
    [string]$OutputPath
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot

if (-not $OutputPath) {
    $OutputPath = Join-Path $repoRoot 'dist/ucas-beamer-overleaf.zip'
}
elseif (-not [System.IO.Path]::IsPathRooted($OutputPath)) {
    $OutputPath = Join-Path $repoRoot $OutputPath
}

$staging = Join-Path $repoRoot 'dist/overleaf-package'
if (Test-Path $staging) {
    Remove-Item -Recurse -Force $staging
}
New-Item -ItemType Directory -Force -Path (Join-Path $staging 'src/UCAS') | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $staging 'gallery') | Out-Null

Copy-Item (Join-Path $repoRoot 'pre.tex') $staging
Copy-Item (Join-Path $repoRoot 'pre-zh.tex') $staging
Copy-Item (Join-Path $repoRoot 'ucas.sty') $staging
Copy-Item (Join-Path $repoRoot 'LICENSE.md') $staging
Copy-Item (Join-Path $repoRoot 'src/UCAS/*.png') (Join-Path $staging 'src/UCAS')
Copy-Item (Join-Path $repoRoot 'gallery/img.jpg') (Join-Path $staging 'gallery')

$readme = @'
UCAS Beamer - Overleaf package

1. Create a new Overleaf project and upload this zip.
2. Set the compiler to XeLaTeX.
3. Choose pre.tex (English) or pre-zh.tex (Chinese) as the main file.

Required files in this package:
  ucas.sty
  src/UCAS/*.png
  gallery/img.jpg

Theme code: CC BY 4.0 (see LICENSE.md).

sources/ is optional and is not needed for compilation.
'@
Set-Content -LiteralPath (Join-Path $staging 'README.txt') -Value $readme -Encoding utf8

$outputDir = Split-Path -Parent $OutputPath
New-Item -ItemType Directory -Force -Path $outputDir | Out-Null
if (Test-Path $OutputPath) {
    Remove-Item -Force $OutputPath
}

try {
    Write-Host "==> Packaging Overleaf zip" -ForegroundColor Cyan
    Compress-Archive -Path (Join-Path $staging '*') -DestinationPath $OutputPath -Force

    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $archive = [System.IO.Compression.ZipFile]::OpenRead($OutputPath)
    try {
        $entries = @($archive.Entries | ForEach-Object FullName)
        $required = @(
            'pre.tex',
            'pre-zh.tex',
            'ucas.sty',
            'LICENSE.md',
            'README.txt',
            'gallery/img.jpg',
            'src/UCAS/background.png',
            'src/UCAS/photo-background.png',
            'src/UCAS/color-logo.png',
            'src/UCAS/trans-logo.png',
            'src/UCAS/ucas-logo-blue.png',
            'src/UCAS/ucas-logo-white.png'
        )
        foreach ($item in $required) {
            if ($entries -notcontains $item) {
                throw "Overleaf package is missing: $item"
            }
        }
    }
    finally {
        $archive.Dispose()
    }
}
catch {
    if (Test-Path $OutputPath) {
        Remove-Item -Force $OutputPath
    }
    throw
}
finally {
    if (Test-Path $staging) {
        Remove-Item -Recurse -Force $staging
    }
}

$size = [math]::Round((Get-Item $OutputPath).Length / 1MB, 1)
Write-Host "Created $OutputPath ($size MB)" -ForegroundColor Green
