param(
    [string]$Name,
    [switch]$All,
    [switch]$Fold
)

$ErrorActionPreference = "Stop"
$OutputDir  = Join-Path $PSScriptRoot "zines"
$ZinePrefix = '0'   # keep in sync with prep-zines.ps1

function Build-Zine($baseName) {
    $prefix   = if ($baseName -match '^0') { '0' } else { '' }
    $coreName = $baseName -replace '^0', ''
    if (-not $coreName) { $coreName = $baseName; $prefix = '' }

    $md   = "$baseName.md"
    $tex  = "$coreName.tex"
    $pdf  = "$coreName.pdf"
    $btex = "$coreName-booklet.tex"

    if (-not (Test-Path $md)) {
        Write-Host "Skipping $baseName (no $md)" -ForegroundColor Yellow
        return
    }

    $displayName = $coreName -replace 'Zine$', ''
    $jobName     = "$displayName-Zine"

    Write-Host "`n=== $baseName ===" -ForegroundColor Cyan

    Remove-Item "$coreName.aux","$coreName.log","$coreName.out" -ErrorAction SilentlyContinue
    Remove-Item "$coreName-booklet.aux","$coreName-booklet.log" -ErrorAction SilentlyContinue
    Remove-Item "$jobName.aux","$jobName.log","$jobName.out" -ErrorAction SilentlyContinue

    Write-Host "  [1/4] pandoc: $md -> $tex"
    pandoc $md --template=dndbook.latex --lua-filter=zine.lua -s -o $tex

    Write-Host "  [2/4] pdflatex pass 1"
    pdflatex -interaction=nonstopmode $tex | Out-Null

    Write-Host "  [3/4] pdflatex pass 2"
    pdflatex -interaction=nonstopmode $tex | Out-Null

    if ((Get-Content "$coreName.log" -Raw -ErrorAction SilentlyContinue) -match 'Output written on[\s\S]+?\((\d+)\s+pages') {
        $n = [int]$Matches[1]
        $color = if ($n % 4) { 'Yellow' } else { 'Green' }
        Write-Host ("  pages: {0}  (mod 4: {1}, mod 8: {2})" -f $n, ($n % 4), ($n % 8)) -ForegroundColor $color
    }

    if (-not (Test-Path $pdf)) {
        Write-Host "  ERROR: $pdf not generated. Check $coreName.log" -ForegroundColor Red
        return
    }

    $foldBlock = if ($Fold) {
@"
\usepackage{eso-pic}
\usepackage{tikz}
\AddToShipoutPictureBG{%
  \begin{tikzpicture}[remember picture, overlay]
    \draw[dashed, gray!40, line width=0.5pt]
      ([yshift=0.5\paperheight]current page.south west) --
      ([yshift=0.5\paperheight]current page.south east);
  \end{tikzpicture}%
}
"@
} else { "" }

    $bookletTex = @"
\documentclass{scrartcl}
\usepackage{pdfpages}
$foldBlock
\pagestyle{empty}

\begin{document}
\includepdf[pages=-,booklet,turn=false,landscape]{$pdf}
\end{document}
"@
    $bookletTex | Out-File $btex -Encoding ASCII

    Write-Host "  [4/4] booklet imposition"
    pdflatex -jobname="$jobName" -interaction=nonstopmode $btex | Out-Null
    pdflatex -jobname="$jobName" -interaction=nonstopmode $btex | Out-Null

    $finalMainPdf = "$prefix$coreName.pdf"
    if (($finalMainPdf -ne $pdf) -and (Test-Path $pdf)) {
        Move-Item $pdf $finalMainPdf -Force
    }

    $rootPdf  = "$jobName.pdf"
    $finalPdf = Join-Path $OutputDir "$prefix$jobName.pdf"
    if (Test-Path $rootPdf) {
        Move-Item $rootPdf $finalPdf -Force
        if (Test-Path "$jobName.log") {
            Move-Item "$jobName.log" (Join-Path $OutputDir "$($prefix)$jobName.log") -Force
        }
        if (Test-Path "$jobName.aux") {
            Remove-Item "$jobName.aux" -ErrorAction SilentlyContinue
        }
        Write-Host "  -> $finalPdf" -ForegroundColor Green
    } else {
        Write-Host "  ERROR: $rootPdf not generated. Check $jobName.log" -ForegroundColor Red
    }
}

New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null

if ($All) {
    Get-ChildItem -Filter "*Zine.md" | ForEach-Object {
        Build-Zine ([System.IO.Path]::GetFileNameWithoutExtension($_.Name))
    }
} else {
    if (-not $Name) { $Name = Read-Host "Class name (leading 0 optional)" }
    if (-not (Test-Path "$Name.md")) {
        $alt = "$ZinePrefix$Name"
        if (Test-Path "$alt.md") { $Name = $alt }
    }
    Build-Zine $Name
}

Write-Host "`nAll done." -ForegroundColor Green