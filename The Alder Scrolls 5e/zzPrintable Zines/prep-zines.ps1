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

# ============================================================================
# CONFIG — key is the SOURCE filename (no .md); Title is what the cover shows.
# Slug for the output zine filename is derived from Title (spaces stripped).
# Fill in empty art fields as you go; blanks are fine.
# ============================================================================
$Classes = [ordered]@{
    "Barbarian" = @{
        Title = "Barbarian"; Tagline = ""
        CoverArt = "barbarian.jpg"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "giantGuy.jpg"; EndArtCaption = "The primal force of the wilds flows through its warriors."
    }
    "Bard" = @{
        Title = "Bard"; Tagline = ""
        CoverArt = "bard.jpg"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "bardSD.png"; EndArtCaption = "A bard is never alone so long as they have a song in their heart."
    }
    "Beast Master" = @{
        Title = "Beast Master"; Tagline = ""
        CoverArt = ""; SplashArt = ""; SplashArtCaption = ""
        EndArt = ""; EndArtCaption = ""
    }
    "Dragon Knight" = @{
        Title = "Dragon Knight"; Tagline = ""
        CoverArt = ""; SplashArt = ""; SplashArtCaption = ""
        EndArt = ""; EndArtCaption = ""
    }
    "Druid, Sage" = @{
        Title = "Sage Druid"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = ""; SplashArt = ""; SplashArtCaption = ""
        EndArt = ""; EndArtCaption = ""
    }
    "Druid, Shifter" = @{
        Title = "Shifter Druid"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "lizardDruid.jpg"; SplashArt = "elk.jpg"; SplashArtCaption = "Druids are shepherds of the natural world."
        EndArt = "malfurion.jpg"; EndArtCaption = "Nature shall rise against you."
    }
    "Fighter" = @{
        Title = "Fighter"; Tagline = ""
        CoverArt = "orcFighter.png"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "monsterHunter.jpg"; EndArtCaption = "A fighter stands tall against all odds."
    }
    "Illusionist" = @{
        Title = "Illusionist"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "mageThief.jpg"; SplashArt = "mirror.jpg"; SplashArtCaption = "Is a reflection the truth, or just another illusion?"
        EndArt = "shadow.jpg"; EndArtCaption = "An illusionist is a master of the shadows."
    }
    "Mystic, Life" = @{
        Title = "Life Mystic"; Tagline = ""
        CoverArt = "oldWoman.jpg"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "ogCleric.png"; EndArtCaption = "Legends say the magic of healing was the first learned by mortals."
    }
    "Mystic, Lore" = @{
        Title = "Lore Mystic"; Tagline = ""
        CoverArt = "almalexia.jpg"; SplashArt = "mysticBook.jpg"; SplashArtCaption = "There is great knowledge hidden in the deep lore of the world."
        EndArt = "vivec.jpg"; EndArtCaption = "Some powers have been lost to time, existing only in ancient lore."
    }
    "Mystic, Moon" = @{
        Title = "Moon Mystic"; Tagline = ""
        CoverArt = "moonMystic.jpg"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "azura-bw.jpg"; EndArtCaption = "Come moon and star, let us gaze upon the world."
    }
    "Mystic, Storm" = @{
        Title = "Storm Mystic"; Tagline = ""
        CoverArt = "kraken.jpg"; SplashArt = "seaMonster.jpg"; SplashArtCaption = "The fiercest storms are often at sea... with a giant monster too."
        EndArt = "lightningArrow.jpg"; EndArtCaption = "Lightning is power incarnate, straight from the heavens."
    }
    "Mystic, Sun" = @{
        Title = "Sun Mystic"; Tagline = ""
        CoverArt = "solar5e-bw.png"; SplashArt = "holyPaladin.jpg"; SplashArtCaption = "By the holy light!"
        EndArt = "risingSun.jpg"; EndArtCaption = "The sun is warmth and the giver of life itself."
    }
    "Necromancer" = @{
        Title = "Necromancer"; Tagline = ""
        CoverArt = "necromancer.png"; SplashArt = "lich.png"; SplashArtCaption = "The ultimate goal of any necromancer is to ascend to lichdom."
        EndArt = "skull.png"; EndArtCaption = "The skull is the most ancient and feared symbol of necromancy."
    }
    "Paladin" = @{
        Title = "Paladin"; Tagline = ""
        CoverArt = "crownPaladin.jpg"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "knight.jpg"; EndArtCaption = "A cornered paladin bests their foe."
    }
    "Ranger" = @{
        Title = "Ranger"; Tagline = ""
        CoverArt = "orcRanger.jpg"; SplashArt = "rangerSD.png"; SplashArtCaption = "A ranger is at home in the wilds."
        EndArt = "wanderer.png"; EndArtCaption = "A ranger is a natural companion to animals."
    }
    "Rogue" = @{
        Title = "Rogue"; Tagline = ""
        CoverArt = "femaleRogue.png"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "thiefSD.png"; EndArtCaption = "A rogue drops into action"
    }
    "Runesmith" = @{
        Title = "Runesmith"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "oseRunes.png"; SplashArt = "magicSword.jpg"; SplashArtCaption = "Nothing makes a hero more than reforging an ancient magic sword."
        EndArt = "dwarfSmith.jpg"; EndArtCaption = "A runesmith uses their craft to evoke ancient magic."
    }
    "Sorcerer" = @{
        Title = "Sorcerer"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "magicMissile.jpg"; SplashArt = "spellRune.jpg"; SplashArtCaption = "The raw elements of magic are the building blocks of sorcery."
        EndArt = "flameAtronach.png"; EndArtCaption = "Pyromancy is the oldest form of sorcery."
    }
    "Viper" = @{
        Title = "Viper"; Tagline = ""
        CoverArt = "alchemist.png"; SplashArt = "classicEdgelord.jpeg"; SplashArtCaption = "A viper is a master of death and destruction."
        EndArt = "skullPoison.jpg"; EndArtCaption = "Drink up, it looks perfectly harmless..."
    }
    "Warlock" = @{
        Title = "Warlock"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "vampireOC.png"; SplashArt = "warlockDisease.jpg"; SplashArtCaption = "With unknown power comes unknown costs"
        EndArt = "werebeast.jpg"; EndArtCaption = "What is the worth of single mortal soul?"
    }
    "Witch" = @{
        Title = "Witch"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "witchy.jpg"; SplashArt = "evilWizard.png"; SplashArtCaption = "The right curse can go a long way."
        EndArt = "badassWitch.jpg"; EndArtCaption = "Now that is a badass witch."
    }
    "Wizard" = @{
        Title = "Wizard"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "classicWizard.png"; SplashArt = "spellbook.png"; SplashArtCaption = "Every wizard needs a spellbook."
        EndArt = "magicBook.jpg"; EndArtCaption = "Does the wizard make the spellbook? Or does the spellbook make the wizard?"
    }
}

# ============================================================================
# LOGIC
# ============================================================================

function Get-Slug([string]$title) {
    return ($title -replace '[^a-zA-Z0-9]', '')
}

# Fail fast if two Titles slug to the same output file.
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
    [void]$sb.AppendLine('---')
    [void]$sb.AppendLine()

    $body = Get-Content $src -Raw

    # Strip existing YAML frontmatter from source if present — we're replacing it.
    if ($body -match '(?s)^---\s*\r?\n.*?\r?\n---\s*\r?\n') {
        $body = $body.Substring($Matches[0].Length)
    }

    # Replace sentinel with raw LaTeX block. Obsidian/mkdocs treat <!-- --> as
    # invisible, so the source stays clean for the web version.
    foreach ($line in ($body -split "`r?`n")) {
        if ($line.Trim() -eq '<!-- pagebreak -->') {
            [void]$sb.AppendLine('```{=latex}')
            [void]$sb.AppendLine('\clearpage')
            [void]$sb.AppendLine('```')
        } else {
            [void]$sb.AppendLine($line)
        }
    }

    # Write without BOM (Set-Content -Encoding UTF8 on PS 5.1 prepends one).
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

# 1. Prep — write ${slug}Zine.md for each class we're touching.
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

# 2. Stale detection — anything in ZineDir not in the current config.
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

# 3. Build — only the zines we just prepped, via build-zine.ps1 -Name <stem>.
if ($Build -and $prepared.Count -gt 0) {
    $buildScript = Join-Path $PSScriptRoot "build-zine.ps1"
    if (-not (Test-Path $buildScript)) {
        throw "Cannot -Build: $buildScript not found."
    }
    Write-Host "`nBuilding $($prepared.Count) zine(s) via build-zine.ps1 ..." -ForegroundColor Cyan
    foreach ($n in $prepared) {
        $a = @{ Name = $n }
        if ($Fold) { $a['Fold'] = $true }
        & $buildScript @a
    }
}