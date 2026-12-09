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
# Fill in empty art fields as you go; blanks are fine.
#
# CheatSheetStart / CheatSheetEnd:
#   ""          — no cheat sheet (leave blank or omit the field entirely)
#   "OnePager"  — insert CheatSheetOnePager.md (from ZineDir)
#   "TwoPager"  — insert CheatSheetTwoPager.md (from ZineDir)
#   "Other.md"  — insert that file (relative to ZineDir)
#   Start = after front cover; End = before back cover. Both can be set.
# ============================================================================
$Classes = [ordered]@{
    "Barbarian" = @{
        Title = "Barbarian"; Tagline = ""
        CoverArt = "barbarian.jpg"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "giantGuy.jpg"; EndArtCaption = "The primal force of the wilds flows through its warriors."
        CheatSheetStart = "TwoPager"; CheatSheetEnd = ""
    }
    "Bard" = @{
        Title = "Bard"; Tagline = ""
        CoverArt = "bard.jpg"; SplashArt = "oseBard.png"; SplashArtCaption = ""
        EndArt = "bardSD.png"; EndArtCaption = "A bard is never alone so long as they have a song in their heart."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Beast Master" = @{
        Title = "Beast Master"; Tagline = ""
        CoverArt = ""; SplashArt = ""; SplashArtCaption = ""
        EndArt = ""; EndArtCaption = ""
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Dragon Knight" = @{
        Title = "Dragon Knight"; Tagline = ""
        CoverArt = ""; SplashArt = ""; SplashArtCaption = ""
        EndArt = ""; EndArtCaption = ""
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Druid, Sage" = @{
        Title = "Sage Druid"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = ""; SplashArt = ""; SplashArtCaption = ""
        EndArt = ""; EndArtCaption = ""
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Druid, Shifter" = @{
        Title = "Shifter Druid"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "lizardDruid.jpg"; SplashArt = "elk.jpg"; SplashArtCaption = "Druids are shepherds of the natural world."
        EndArt = "malfurion.jpg"; EndArtCaption = "Nature shall rise against you."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Fighter" = @{
        Title = "Fighter"; Tagline = ""
        CoverArt = "orcFighter.png"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "monsterHunter.jpg"; EndArtCaption = "A fighter stands tall against all odds."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Illusionist" = @{
        Title = "Illusionist"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "mageThief.jpg"; SplashArt = "mirror.jpg"; SplashArtCaption = "Is a reflection the truth, or just another illusion?"
        EndArt = "shadow.jpg"; EndArtCaption = "An illusionist is a master of the shadows."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Mystic, Life" = @{
        Title = "Life Mystic"; Tagline = ""
        CoverArt = "oldWoman.jpg"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "ogCleric.png"; EndArtCaption = "Legends say the magic of healing was the first learned by mortals."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Mystic, Lore" = @{
        Title = "Lore Mystic"; Tagline = ""
        CoverArt = "almalexia.jpg"; SplashArt = "mysticBook.jpg"; SplashArtCaption = "There is great knowledge hidden in the deep lore of the world."
        EndArt = "vivec.jpg"; EndArtCaption = "Some powers have been lost to time, existing only in ancient lore."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Mystic, Moon" = @{
        Title = "Moon Mystic"; Tagline = ""
        CoverArt = "moonMystic.jpg"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "azura-bw.jpg"; EndArtCaption = "Come moon and star, let us gaze upon the world."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Mystic, Storm" = @{
        Title = "Storm Mystic"; Tagline = ""
        CoverArt = "kraken.jpg"; SplashArt = "seaMonster.jpg"; SplashArtCaption = "The fiercest storms are often at sea... with a giant monster too."
        EndArt = "lightningArrow.jpg"; EndArtCaption = "Lightning is power incarnate, straight from the heavens."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Mystic, Sun" = @{
        Title = "Sun Mystic"; Tagline = ""
        CoverArt = "solar5e-bw.png"; SplashArt = "holyPaladin.jpg"; SplashArtCaption = "By the holy light!"
        EndArt = "risingSun.jpg"; EndArtCaption = "The sun is warmth and the giver of life itself."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Necromancer" = @{
        Title = "Necromancer"; Tagline = ""
        CoverArt = "necromancer.png"; SplashArt = "lich.png"; SplashArtCaption = "The ultimate goal of any necromancer is to ascend to lichdom."
        EndArt = "skull.png"; EndArtCaption = "The skull is the most ancient and feared symbol of necromancy."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Paladin" = @{
        Title = "Paladin"; Tagline = ""
        CoverArt = "crownPaladin.jpg"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "knight.jpg"; EndArtCaption = "A cornered paladin bests their foe."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Ranger" = @{
        Title = "Ranger"; Tagline = ""
        CoverArt = "orcRanger.jpg"; SplashArt = "rangerSD.png"; SplashArtCaption = "A ranger is at home in the wilds."
        EndArt = "wanderer.png"; EndArtCaption = "A ranger is a natural companion to animals."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Rogue" = @{
        Title = "Rogue"; Tagline = ""
        CoverArt = "femaleRogue.png"; SplashArt = ""; SplashArtCaption = ""
        EndArt = "thiefSD.png"; EndArtCaption = "A rogue drops into action"
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Runesmith" = @{
        Title = "Runesmith"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "oseRunes.png"; SplashArt = "magicSword.jpg"; SplashArtCaption = "Nothing makes a hero more than reforging an ancient magic sword."
        EndArt = "dwarfSmith.jpg"; EndArtCaption = "A runesmith uses their craft to evoke ancient magic."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Sorcerer" = @{
        Title = "Sorcerer"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "magicMissile.jpg"; SplashArt = "spellRune.jpg"; SplashArtCaption = "The raw elements of magic are the building blocks of sorcery."
        EndArt = "flameAtronach.png"; EndArtCaption = "Pyromancy is the oldest form of sorcery."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Viper" = @{
        Title = "Viper"; Tagline = ""
        CoverArt = "alchemist.png"; SplashArt = "classicEdgelord.jpeg"; SplashArtCaption = "A viper is a master of death and destruction."
        EndArt = "skullPoison.jpg"; EndArtCaption = "Drink up, it looks perfectly harmless..."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Warlock" = @{
        Title = "Warlock"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "vampireOC.png"; SplashArt = "warlockDisease.jpg"; SplashArtCaption = "With unknown power comes unknown costs"
        EndArt = "werebeast.jpg"; EndArtCaption = "What is the worth of single mortal soul?"
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Witch" = @{
        Title = "Witch"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "witchy.jpg"; SplashArt = "evilWizard.png"; SplashArtCaption = "The right curse can go a long way."
        EndArt = "badassWitch.jpg"; EndArtCaption = "Now that is a badass witch."
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
    "Wizard" = @{
        Title = "Wizard"; Tagline = "Your trusty class handbook for fantasy gaming."
        CoverArt = "classicWizard.png"; SplashArt = "spellbook.png"; SplashArtCaption = "Every wizard needs a spellbook."
        EndArt = "magicBook.jpg"; EndArtCaption = "Does the wizard make the spellbook? Or does the spellbook make the wizard?"
        CheatSheetStart = ""; CheatSheetEnd = ""
    }
}

# ============================================================================
# LOGIC
# ============================================================================

function Get-Slug([string]$title) {
    return $ZinePrefix + ($title -replace '[^a-zA-Z0-9]', '')
}

# Converts sentinels in markdown body to raw-LaTeX fenced blocks.
#   <!-- pagebreak -->               ->  \clearpage
#   <!-- latex: \newpage -->         ->  \newpage
#   <!-- latex                       ->  multi-line block, until '-->'
#        \onecolumn
#        \includegraphics{...}
#        -->
function Convert-Sentinels([string]$body) {
    $out   = New-Object System.Collections.Generic.List[string]
    $lines = $body -split "`r?`n"
    $i     = 0
    while ($i -lt $lines.Length) {
        $trim = $lines[$i].Trim()

        # Backward-compat alias
        if ($trim -eq '<!-- pagebreak -->') {
            $out.Add('```{=latex}'); $out.Add('\clearpage'); $out.Add('```')
            $i++; continue
        }

        # Single-line:  <!-- latex: \cmd -->  /  <!-- latex: \cmd{arg} -->
        $m = [regex]::Match($trim, '^<!--\s*latex:\s*(.+?)\s*-->$')
        if ($m.Success) {
            $out.Add('```{=latex}'); $out.Add($m.Groups[1].Value); $out.Add('```')
            $i++; continue
        }

        # Multi-line:  <!-- latex   (or "<!-- latex:")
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

# Resolve a CheatSheet* config value to a full path. Returns $null on skip.
function Resolve-CheatSheet([string]$name) {
    if (-not $name) { return $null }
    $map = @{
        "OnePager" = "CheatSheetOnePager.md"
        "TwoPager" = "CheatSheetTwoPager.md"
    }
    $file = if ($map.ContainsKey($name)) { $map[$name] } else { $name }
    if ($file -notmatch '\.md$') { $file += '.md' }
    $path = Join-Path $ZineDir $file
    if (-not (Test-Path $path)) {
        Write-Warning "Cheat sheet not found: $path (skipping)"
        return $null
    }
    return $path
}

# Read a cheat-sheet file, strip its frontmatter, run sentinels, return body.
function Read-CheatSheetBody([string]$path) {
    $raw = Get-Content $path -Raw -Encoding UTF8
    if ($raw -match '(?s)^---\s*\r?\n.*?\r?\n---\s*\r?\n') {
        $raw = $raw.Substring($Matches[0].Length)
    }
    $raw = $raw.Trim("`r", "`n")
    return (Convert-Sentinels $raw)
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

    $body = Get-Content $src -Raw -Encoding UTF8

    if ($body -match '(?s)^---\s*\r?\n.*?\r?\n---\s*\r?\n') {
        $body = $body.Substring($Matches[0].Length)
    }
    $body = $body.TrimStart("`r", "`n")
    $body = Convert-Sentinels $body

    # --- Cheat sheet injection ---------------------------------------------
    # Each sheet is wrapped in \clearpage before and after, so it lands on its
    # own page(s). Prepend = right after the front cover (since the cover is
    # generated by the template from coverart). Append = right before end page.
    $wrap = '```{=latex}' + "`n" + '\clearpage' + "`n" + '```' + "`n"

    $csStartPath = Resolve-CheatSheet $meta.CheatSheetStart
    if ($csStartPath) {
        $csStartBody = Read-CheatSheetBody $csStartPath
        Write-Host "  + cheat sheet at start: $(Split-Path $csStartPath -Leaf)" -ForegroundColor Cyan
        $body = $wrap + $csStartBody + "`n" + $wrap + $body
    }

    $csEndPath = Resolve-CheatSheet $meta.CheatSheetEnd
    if ($csEndPath) {
        $csEndBody = Read-CheatSheetBody $csEndPath
        Write-Host "  + cheat sheet at end: $(Split-Path $csEndPath -Leaf)" -ForegroundColor Cyan
        $body = $body + "`n" + $wrap + $csEndBody + "`n" + $wrap
    }
    # -----------------------------------------------------------------------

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

# 1. Prep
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

# 2. Stale detection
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

# 3. Build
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