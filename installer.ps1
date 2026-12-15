# Installe ou met à jour les skills immobiliers d'Appraise Paris (renta, avm, expertisia)
# dans ~\.claude\skills\.
#
#   irm https://raw.githubusercontent.com/AppraiseParis/immo-skills/main/installer.ps1 | iex
#
# Pour n'installer que certains skills : $env:IMMO_SKILLS = "expertisia,avm" avant la commande.
# Les dépôts sont publics : ni compte GitHub ni `gh` ne sont nécessaires. Avec `git`, ils sont
# clonés une fois dans ~\.claude\immo-skills-src\ puis mis à jour ; sans `git`, l'archive de la
# branche principale est téléchargée. La copie n'efface rien : vos fichiers propres
# (mon-bareme.yaml, mon-modele.yaml, ma-marque.yaml, mes-sources.yaml) restent en place.
$ErrorActionPreference = "Stop"
$Org = "AppraiseParis"
$Src = if ($env:IMMO_SKILLS_SRC) { $env:IMMO_SKILLS_SRC } else { Join-Path $HOME ".claude/immo-skills-src" }
$Dest = if ($env:CLAUDE_SKILLS_DIR) { $env:CLAUDE_SKILLS_DIR } else { Join-Path $HOME ".claude/skills" }
$Skills = if ($env:IMMO_SKILLS) { $env:IMMO_SKILLS -split "[,\s]+" | Where-Object { $_ } } else { @("renta", "avm", "expertisia") }

$Banniere = @'
   _                                 _    _ _ _
  (_)_ __ ___  _ __ ___   ___    ___| | _(_) | |___
  | | '_ ` _ \| '_ ` _ \ / _ \  / __| |/ / | | / __|
  | | | | | | | | | | | | (_) | \__ \   <| | | \__ \
  |_|_| |_| |_|_| |_| |_|\___/  |___/_|\_\_|_|_|___/
'@
Write-Host ""
Write-Host $Banniere -ForegroundColor DarkCyan
Write-Host "  Skills immobiliers pour Claude et ChatGPT  ·  renta · avm · expertisia" -ForegroundColor Yellow
Write-Host "  Appraise Paris — appraiseparis.com — licence AGPL-3.0" -ForegroundColor DarkGray
Write-Host ""

foreach ($n in $Skills) {
    if ($n -notin @("renta", "avm", "expertisia")) { throw "Skill inconnu : « $n » (renta, avm ou expertisia)." }
}
New-Item -ItemType Directory -Force -Path $Src, $Dest | Out-Null
foreach ($n in $Skills) {
    $d = Join-Path $Src "$n-skill"
    Write-Host ("  → {0,-11} " -f $n) -NoNewline
    if (Test-Path (Join-Path $d ".git")) {
        git -C $d pull --ff-only --quiet
        if ($LASTEXITCODE -ne 0) { throw "Mise à jour de $n-skill impossible ($d)." }
    } elseif (Get-Command git -ErrorAction SilentlyContinue) {
        git clone --quiet --depth 1 "https://github.com/$Org/$n-skill.git" $d
        if ($LASTEXITCODE -ne 0) { throw "Téléchargement de $n-skill impossible." }
    } else {
        $zip = Join-Path ([System.IO.Path]::GetTempPath()) "$n-skill.zip"
        Invoke-WebRequest -UseBasicParsing "https://codeload.github.com/$Org/$n-skill/zip/refs/heads/main" -OutFile $zip
        $tmp = Join-Path ([System.IO.Path]::GetTempPath()) "$n-skill-$(Get-Random)"
        Expand-Archive -Path $zip -DestinationPath $tmp -Force
        if (Test-Path $d) { Remove-Item -Recurse -Force $d }
        Move-Item (Join-Path $tmp "$n-skill-main") $d
        Remove-Item -Recurse -Force $tmp, $zip
    }
    if (-not (Test-Path (Join-Path $d $n))) { throw "Dossier $n absent du dépôt $n-skill." }
    $t = Join-Path $Dest $n
    New-Item -ItemType Directory -Force -Path $t | Out-Null
    if ($env:OS -eq "Windows_NT") {
        robocopy (Join-Path $d $n) $t /E /NFL /NDL /NJH /NJS /NP | Out-Null
        if ($LASTEXITCODE -ge 8) { throw "Échec de la copie de $n" }
        $global:LASTEXITCODE = 0
    } else {
        Copy-Item -Path (Join-Path (Join-Path $d $n) "*") -Destination $t -Recurse -Force
    }
    Write-Host "✓ " -ForegroundColor Green -NoNewline
    Write-Host $t -ForegroundColor DarkGray
}
Write-Host ""
Write-Host "  C'est installé." -ForegroundColor Green -NoNewline
Write-Host " Ouvrez Claude Code et demandez, par exemple :"
Write-Host "  « Estime le 10 rue Oberkampf, 75011 Paris, 45 m², 3e étage »" -ForegroundColor DarkGray
Write-Host ""
Write-Host "  Pour lancer les calculs hors de l'assistant : pip install -r `"$Dest/<skill>/requirements.txt`""
Write-Host "  Mise à jour : relancez la même commande."
Write-Host ""
