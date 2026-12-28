#requires -Version 7.0
# Build local release assets from the verified distribution. No upload.
$ErrorActionPreference = 'Stop'
Push-Location (Split-Path -Parent $PSScriptRoot)
try {
    python scripts/verify.py
    if ($LASTEXITCODE) { throw 'Distribution checks failed.' }
    $out = 'dist/release'
    New-Item -ItemType Directory -Force -Path $out | Out-Null
    Copy-Item -LiteralPath assets/ucas-beamer-overleaf.zip -Destination $out -Force
    $styles = Get-ChildItem templates/*/style.json | Sort-Object FullName
    foreach ($ext in 'pptx', 'pdf') {
        $files = foreach ($style in $styles) {
            $id = $style.Directory.Name
            foreach ($lang in 'zh','en') { "templates/$id/$id-$lang.$ext" }
        }
        $files += 'NOTICE.md', 'LICENSE.md'
        $name = if ($ext -eq 'pptx') { 'powerpoint' } else { 'previews' }
        $path = "$out/ucas-$name.zip"
        Compress-Archive -LiteralPath $files -DestinationPath $path -Force
        $zip = [IO.Compression.ZipFile]::OpenRead((Resolve-Path $path).Path)
        try {
            $expected = $files | ForEach-Object { Split-Path -Leaf $_ }
            if (Compare-Object $expected $zip.Entries.FullName) { throw "Unexpected contents in $path" }
        } finally { $zip.Dispose() }
    }
    Get-FileHash "$out/ucas-*.zip"
} finally { Pop-Location }
