param(
    [string[]]$Class,
    [switch]$All,
    [switch]$Force,
    [switch]$List,
    [switch]$Build,
    [switch]$Clean,
    [switch]$Fold
)

$ErrorActionPreference = "Stop"

$SourceDir = "C:\Users\carld\OneDrive\Documents\Obsidian Vault\cdb5e\The Alder Scrolls 5e\Classes"
$ZineDir   = "C:\Users\carld\OneDrive\Documents\Obsidian Vault\cdb5e\The Alder Scrolls 5e\zzPrintable Zines"

$Author = "Class Handbook"

# ASCII prefix, sorts before all letters, never needs quoting.
$ZinePrefix = '0'

# ============================================================================
# CONFIG — key is the SOURCE filename (no .md); Title is what the cover shows.
# Output zine name = $ZinePrefix + Title-without-spaces + "Zine".
#
# CheatSheetCover / CheatSheetStart / CheatSheetEnd — three independent slots:
#   CheatSheetCover  — right after the front cover, before splash/tagline
#                      (template's $if(covercheat)$ block \inputs it)
#   CheatSheetStart  — top of the body (may be after splash)
#   CheatSheetEnd    — bottom of the body, before the end page
#
# Values: "" | "OnePager" | "TwoPager" | "Other.md" (relative to ZineDir)
# ============================================================================
$Classes = [ordered]@{
    "Barbarian" = @{
        Title = "Barbarian"; Tagline = ""
        CoverArt = "barbarian.jpg"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "giantGuy.jpg"; EndArtCaption = "The primal force of the wilds flows through its warriors."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Bard" = @{
        Title = "Bard"; Tagline = ""
        CoverArt = "bard.jpg"; SplashArt = "oseBard.png"; SplashArtCaption = ""
        EndArt = "bardSD.png"; EndArtCaption = "A bard is never alone so long as they have a song in their heart."
        CheatSheetCover = "TwoPager"; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Beast Master" = @{
        Title = "Beast Master"; Tagline = ""
        CoverArt = ""; SplashArt = ""; SplashArtCaption = ""
        EndArt = ""; EndArtCaption = ""
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Dragon Knight" = @{
        Title = "Dragon Knight"; Tagline = ""
        CoverArt = "oseDragonborn.png"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "dragonSigil.jpg"; EndArtCaption = ""
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Druid, Sage" = @{
        Title = "Sage Druid"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = ""; SplashArt = ""; SplashArtCaption = ""
        EndArt = ""; EndArtCaption = ""
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Druid, Shifter" = @{
        Title = "Shifter Druid"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "lizardDruid.jpg"; SplashArt = "elk.jpg"; SplashArtCaption = "Druids are shepherds of the natural world."
        EndArt = "malfurion.jpg"; EndArtCaption = "Nature shall rise against you."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Fighter" = @{
        Title = "Fighter"; Tagline = ""
        CoverArt = "orcFighter.png"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "monsterHunter.jpg"; EndArtCaption = "A fighter stands tall against all odds."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Illusionist" = @{
        Title = "Illusionist"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "mageThief.jpg"; SplashArt = "mirror.jpg"; SplashArtCaption = "Is a reflection the truth, or just another illusion?"
        EndArt = "shadow.jpg"; EndArtCaption = "An illusionist is a master of the shadows."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Mystic, Life" = @{
        Title = "Life Mystic"; Tagline = ""
        CoverArt = "oldWoman.jpg"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "ogCleric.png"; EndArtCaption = "Legends say the magic of healing was the first learned by mortals."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Mystic, Lore" = @{
        Title = "Lore Mystic"; Tagline = ""
        CoverArt = "almalexia.jpg"; SplashArt = "mysticBook.jpg"; SplashArtCaption = "There is great knowledge hidden in the deep lore of the world."
        EndArt = "vivec.jpg"; EndArtCaption = "Some powers have been lost to time, existing only in ancient lore."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Mystic, Moon" = @{
        Title = "Moon Mystic"; Tagline = ""
        CoverArt = "moonMystic.jpg"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "azura-bw.jpg"; EndArtCaption = "Come moon and star, let us gaze upon the world."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Mystic, Storm" = @{
        Title = "Storm Mystic"; Tagline = ""
        CoverArt = "kraken.jpg"; SplashArt = "seaMonster.jpg"; SplashArtCaption = "The fiercest storms are often at sea... with a giant monster too."
        EndArt = "lightningArrow.jpg"; EndArtCaption = "Lightning is power incarnate, straight from the heavens."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Mystic, Sun" = @{
        Title = "Sun Mystic"; Tagline = ""
        CoverArt = "solar5e-bw.png"; SplashArt = "holyPaladin.jpg"; SplashArtCaption = "By the holy light!"
        EndArt = "risingSun.jpg"; EndArtCaption = "The sun is warmth and the giver of life itself."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Necromancer" = @{
        Title = "Necromancer"; Tagline = ""
        CoverArt = "necromancer.png"; SplashArt = "lich.png"; SplashArtCaption = "The ultimate goal of any necromancer is to ascend to lichdom."
        EndArt = "skull.png"; EndArtCaption = "The skull is the most ancient and feared symbol of necromancy."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Paladin" = @{
        Title = "Paladin"; Tagline = ""
        CoverArt = "crownPaladin.jpg"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "knight.jpg"; EndArtCaption = "A cornered paladin bests their foe."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Ranger" = @{
        Title = "Ranger"; Tagline = ""
        CoverArt = "orcRanger.jpg"; SplashArt = "rangerSD.png"; SplashArtCaption = "A ranger is at home in the wilds."
        EndArt = "wanderer.png"; EndArtCaption = "A ranger is a natural companion to animals."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Rogue" = @{
        Title = "Rogue"; Tagline = ""
        CoverArt = "femaleRogue.png"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "thiefSD.png"; EndArtCaption = "A rogue drops into action"
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Runesmith" = @{
        Title = "Runesmith"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "oseRunes.png"; SplashArt = "magicSword.jpg"; SplashArtCaption = "Nothing makes a hero more than reforging an ancient magic sword."
        EndArt = "dwarfSmith.jpg"; EndArtCaption = "A runesmith uses their craft to evoke ancient magic."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Sorcerer" = @{
        Title = "Sorcerer"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "magicMissile.jpg"; SplashArt = "spellRune.jpg"; SplashArtCaption = "The raw elements of magic are the building blocks of sorcery."
        EndArt = "flameAtronach.png"; EndArtCaption = "Pyromancy is the oldest form of sorcery."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Viper" = @{
        Title = "Viper"; Tagline = ""
        CoverArt = "alchemist.png"; SplashArt = "classicEdgelord.jpeg"; SplashArtCaption = "A viper is a master of death and destruction."
        EndArt = "skullPoison.jpg"; EndArtCaption = "Drink up, it looks perfectly harmless..."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Warlock" = @{
        Title = "Warlock"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "vampireOC.png"; SplashArt = "warlockDisease.jpg"; SplashArtCaption = "With unknown power comes unknown costs"
        EndArt = "werebeast.jpg"; EndArtCaption = "What is the worth of single mortal soul?"
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Witch" = @{
        Title = "Witch"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "witchy.jpg"; SplashArt = "evilWizard.png"; SplashArtCaption = "The right curse can go a long way."
        EndArt = "badassWitch.jpg"; EndArtCaption = "Now that is a badass witch."
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Wizard" = @{
        Title = "Wizard"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "classicWizard.png"; SplashArt = "spellbook.png"; SplashArtCaption = "Every wizard needs a spellbook."
        EndArt = "magicBook.jpg"; EndArtCaption = "Does the wizard make the spellbook? Or does the spellbook make the wizard?"
        CheatSheetCover = ""; CheatSheetStart = ""; CheatSheetEnd = ""
    }
}

# ============================================================================
# LOGIC
# ============================================================================

function Get-Slug([string]$title) {
    return $ZinePrefix + ($title -replace '[^a-zA-Z0-9]', '')
}

function Convert-Sentinels([string]$body) {
    $out   = New-Object System.Collections.Generic.List[string]
    $lines = $body -split "`r?`n"
    $i     = 0
    while ($i -lt $lines.Length) {
        $trim = $lines[$i].Trim()
        if ($trim -eq '<!-- pagebreak -->') {
            $out.Add('```{=latex}'); $out.Add('\clearpage'); $out.Add('```')
            $i++; continue
        }
        $m = [regex]::Match($trim, '^<!--\s*latex:\s*(.+?)\s*-->$')
        if ($m.Success) {
            $out.Add('```{=latex}'); $out.Add($m.Groups[1].Value); $out.Add('```')
            $i++; continue
        }
        if ($trim -match '^<!--\s*latex\s*:?\s*$') {
            $out.Add('```{=latex}')
            $i++
            while ($i -lt $lines.Length -and $lines[$i].Trim() -ne '-->') {
                $out.Add($lines[$i]); $i++
            }
            if ($i -lt $lines.Length) { $i++ }
            else { Write-Warning "Unterminated <!-- latex block near line $i" }
            $out.Add('```')
            continue
        }
        $out.Add($lines[$i]); $i++
    }
    return ($out -join "`n")
}

function Resolve-CheatSheet([string]$name) {
    if (-not $name) { return $null }
    $map = @{ "OnePager" = "CheatSheetOnePager.md"; "TwoPager" = "CheatSheetTwoPager.md" }
    $file = if ($map.ContainsKey($name)) { $map[$name] } else { $name }
    if ($file -notmatch '\.md$') { $file += '.md' }
    $path = Join-Path $ZineDir $file
    if (-not (Test-Path $path)) {
        Write-Warning "Cheat sheet not found: $path (skipping)"
        return $null
    }
    return $path
}

function Read-CheatSheetBody([string]$path) {
    $raw = Get-Content $path -Raw -Encoding UTF8
    if ($raw -match '(?s)^---\s*\r?\n.*?\r?\n---\s*\r?\n') {
        $raw = $raw.Substring($Matches[0].Length)
    }
    $raw = $raw.Trim("`r", "`n")
    return (Convert-Sentinels $raw)
}

# Convert a cheat-sheet .md into a .tex fragment for the template's \input{}.
# Returns the output basename (without .tex) on success, $null on failure.
function Write-CheatSheetTex {
    param(
        [string]$SheetPath,
        [string]$OutputBaseName,
        [string]$WorkDir
    )
    $outTex = Join-Path $WorkDir "$OutputBaseName.tex"
    $tmpMd  = Join-Path $WorkDir "$OutputBaseName.tmp.md"

    $body = Read-CheatSheetBody $SheetPath
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($tmpMd, $body, $utf8NoBom)

    pandoc $tmpMd -t latex -o $outTex
    if (Test-Path $tmpMd) { Remove-Item $tmpMd -Force }

    if (-not (Test-Path $outTex)) {
        Write-Warning "pandoc failed to produce $outTex"
        return $null
    }
    return $OutputBaseName
}

$__slugMap = @{}
foreach ($k in $Classes.Keys) {
    $s = Get-Slug $Classes[$k].Title
    if ($__slugMap.ContainsKey($s)) {
        throw "Slug collision: '$k' and '$($__slugMap[$s])' both produce '${s}Zine.md'. Fix a Title."
    }
    $__slugMap[$s] = $k
}

function New-ZineMd {
    param([string]$ClassName)

    $meta = $Classes[$ClassName]
    if (-not $meta) {
        Write-Host "  skip '$ClassName' (not in config)" -ForegroundColor Yellow
        return $null
    }
    $src = Join-Path $SourceDir "$ClassName.md"
    if (-not (Test-Path $src)) {
        Write-Host "  skip '$ClassName' (no source at $src)" -ForegroundColor Yellow
        return $null
    }

    $slug = Get-Slug $meta.Title
    $out  = Join-Path $ZineDir "${slug}Zine.md"
    if ((Test-Path $out) -and -not $Force) {
        Write-Host "  exists $out (-Force to overwrite)" -ForegroundColor DarkYellow
        return "${slug}Zine"
    }

    $sb = [System.Text.StringBuilder]::new()
    [void]$sb.AppendLine('---')
    [void]$sb.AppendLine("title: $($meta.Title)")
    [void]$sb.AppendLine("author: $Author")
    [void]$sb.AppendLine("tagline: $($meta.Tagline)")
    [void]$sb.AppendLine("coverart: $($meta.CoverArt)")
    [void]$sb.AppendLine("splashart: $($meta.SplashArt)")
    [void]$sb.AppendLine("splashart-caption: $($meta.SplashArtCaption)")
    [void]$sb.AppendLine("endart: $($meta.EndArt)")
    [void]$sb.AppendLine("endart-caption: $($meta.EndArtCaption)")

    # Cover cheat sheet: convert to .tex now, reference via YAML `covercheat`.
    # dndbook.latex's $if(covercheat)$ block \inputs it right after \maketitle.
    if ($meta.CheatSheetCover) {
        $csCoverPath = Resolve-CheatSheet $meta.CheatSheetCover
        if ($csCoverPath) {
            $texBase = "${slug}Zine-cheatsheet"
            $gen = Write-CheatSheetTex -SheetPath $csCoverPath -OutputBaseName $texBase -WorkDir $ZineDir
            if ($gen) {
                Write-Host "  + cover cheat sheet .tex: $gen.tex" -ForegroundColor Cyan
                [void]$sb.AppendLine("covercheat: $gen")
            }
        }
    }

    [void]$sb.AppendLine('---')
    [void]$sb.AppendLine()

    $body = Get-Content $src -Raw -Encoding UTF8
    if ($body -match '(?s)^---\s*\r?\n.*?\r?\n---\s*\r?\n') {
        $body = $body.Substring($Matches[0].Length)
    }
    $body = $body.TrimStart("`r", "`n")
    $body = Convert-Sentinels $body

    $wrap = '```{=latex}' + "`n" + '\clearpage' + "`n" + '```' + "`n"

    $csStartPath = Resolve-CheatSheet $meta.CheatSheetStart
    if ($csStartPath) {
        $csStartBody = Read-CheatSheetBody $csStartPath
        Write-Host "  + cheat sheet at body-start: $(Split-Path $csStartPath -Leaf)" -ForegroundColor Cyan
        $body = $wrap + $csStartBody + "`n" + $wrap + $body
    }
    $csEndPath = Resolve-CheatSheet $meta.CheatSheetEnd
    if ($csEndPath) {
        $csEndBody = Read-CheatSheetBody $csEndPath
        Write-Host "  + cheat sheet at body-end: $(Split-Path $csEndPath -Leaf)" -ForegroundColor Cyan
        $body = $body + "`n" + $wrap + $csEndBody + "`n" + $wrap
    }

    [void]$sb.Append($body)
    if (-not $body.EndsWith("`n")) { [void]$sb.Append("`n") }

    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($out, $sb.ToString(), $utf8NoBom)
    Write-Host "  wrote $out" -ForegroundColor Green
    return "${slug}Zine"
}

# ---- Entry point -----------------------------------------------------------

if ($List) {
    $Classes.Keys | ForEach-Object { Write-Host $_ }
    return
}

if (-not (Test-Path $ZineDir)) {
    New-Item -ItemType Directory -Force -Path $ZineDir | Out-Null
}

$prepared = @()
if ($All) {
    foreach ($k in $Classes.Keys) { $r = New-ZineMd $k; if ($r) { $prepared += $r } }
} elseif ($Class) {
    foreach ($c in $Class)        { $r = New-ZineMd $c; if ($r) { $prepared += $r } }
} else {
    $name = Read-Host "Class name (or 'all')"
    if ($name -eq 'all') {
        foreach ($k in $Classes.Keys) { $r = New-ZineMd $k; if ($r) { $prepared += $r } }
    } else {
        $r = New-ZineMd $name; if ($r) { $prepared += $r }
    }
}

$validFiles = @{}
foreach ($k in $Classes.Keys) { $validFiles["$(Get-Slug $Classes[$k].Title)Zine.md"] = $true }
$stale = @(Get-ChildItem -Path $ZineDir -Filter "*Zine.md" -ErrorAction SilentlyContinue |
           Where-Object { -not $validFiles.ContainsKey($_.Name) })
if ($stale.Count -gt 0) {
    if ($Clean) {
        foreach ($f in $stale) {
            Write-Host "  removed stale $($f.Name)" -ForegroundColor DarkRed
            Remove-Item $f.FullName -Force
        }
    } else {
        Write-Host "`nStale zines present (not in config; use -Clean to remove):" -ForegroundColor Yellow
        $stale | ForEach-Object { Write-Host "  $($_.Name)" -ForegroundColor DarkYellow }
    }
}

if ($Build -and $prepared.Count -gt 0) {
    $buildScript = Join-Path $PSScriptRoot "build-zine.ps1"
    if (-not (Test-Path $buildScript)) { throw "Cannot -Build: $buildScript not found." }
    Write-Host "`nBuilding $($prepared.Count) zine(s) via build-zine.ps1 ..." -ForegroundColor Cyan
    foreach ($n in $prepared) {
        $a = @{ Name = $n }
        if ($Fold) { $a['Fold'] = $true }
        & $buildScript @a
    }
}