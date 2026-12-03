# Installe ou met à jour les trois skills immobiliers d'Appraise Paris (renta, avm, expertisia)
# dans ~\.claude\skills\. Les dépôts sont clonés une fois dans ~\.claude\immo-skills-src\, puis mis à
# jour à chaque lancement. La copie n'efface rien : vos fichiers propres (mon-bareme.yaml,
# mon-modele.yaml, ma-marque.yaml, mes-sources.yaml) restent en place.
# Dépôts privés : il faut y avoir accès, et `gh auth login` puis `gh auth setup-git`.
$ErrorActionPreference = "Stop"
$Org = "AppraiseParis"
$Src = if ($env:IMMO_SKILLS_SRC) { $env:IMMO_SKILLS_SRC } else { Join-Path $HOME ".claude/immo-skills-src" }
$Dest = if ($env:CLAUDE_SKILLS_DIR) { $env:CLAUDE_SKILLS_DIR } else { Join-Path $HOME ".claude/skills" }
New-Item -ItemType Directory -Force -Path $Src, $Dest | Out-Null
foreach ($n in "renta", "avm", "expertisia") {
    $d = Join-Path $Src "$n-skill"
    if (Test-Path (Join-Path $d ".git")) {
        git -C $d pull --ff-only --quiet
    } elseif (Get-Command gh -ErrorAction SilentlyContinue) {
        gh repo clone "$Org/$n-skill" $d -- --quiet
    } else {
        git clone --quiet "https://github.com/$Org/$n-skill.git" $d
    }
    if ($LASTEXITCODE -ne 0) { throw "Échec de la récupération de $n-skill" }
    $t = Join-Path $Dest $n
    New-Item -ItemType Directory -Force -Path $t | Out-Null
    if ($env:OS -eq "Windows_NT") {
        robocopy (Join-Path $d $n) $t /E /NFL /NDL /NJH /NJS /NP | Out-Null
        if ($LASTEXITCODE -ge 8) { throw "Échec de la copie de $n" }
        $global:LASTEXITCODE = 0
    } else {
        Copy-Item -Path (Join-Path (Join-Path $d $n) "*") -Destination $t -Recurse -Force
    }
    Write-Host "OK $n -> $t"
}
Write-Host "Skills installés. Pour la ligne de commande : pip install -r `"$Dest/<skill>/requirements.txt`"."
