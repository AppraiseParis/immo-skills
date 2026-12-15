#!/usr/bin/env bash
# Installe ou met à jour les skills immobiliers d'Appraise Paris (renta, avm, expertisia)
# dans ~/.claude/skills/.
#
#   curl -fsSL https://raw.githubusercontent.com/AppraiseParis/immo-skills/main/installer.sh | bash
#   curl -fsSL https://raw.githubusercontent.com/AppraiseParis/immo-skills/main/installer.sh | bash -s -- expertisia
#
# Sans argument, les trois skills ; sinon seulement ceux nommés (renta, avm, expertisia).
# Les dépôts sont publics : ni compte GitHub ni `gh` ne sont nécessaires. Avec `git`, ils sont
# clonés une fois dans ~/.claude/immo-skills-src/ puis mis à jour ; sans `git`, l'archive de la
# branche principale est téléchargée. La copie n'efface rien : vos fichiers propres
# (mon-bareme.yaml, mon-modele.yaml, ma-marque.yaml, mes-sources.yaml) restent en place.
set -euo pipefail
ORG=AppraiseParis
SRC="${IMMO_SKILLS_SRC:-$HOME/.claude/immo-skills-src}"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

# Couleurs seulement dans un vrai terminal (et pas si NO_COLOR est posé).
if [ -t 1 ] && [ -z "${NO_COLOR:-}" ]; then
  B=$'\033[1m'; D=$'\033[2m'; R=$'\033[0m'
  BLEU=$'\033[38;5;25m'; OR=$'\033[38;5;179m'; VERT=$'\033[38;5;35m'; ROUGE=$'\033[38;5;160m'
else
  B=; D=; R=; BLEU=; OR=; VERT=; ROUGE=
fi

banniere() {
  printf '\n%s' "$BLEU$B"
  cat <<'ART'
   _                                 _    _ _ _
  (_)_ __ ___  _ __ ___   ___    ___| | _(_) | |___
  | | '_ ` _ \| '_ ` _ \ / _ \  / __| |/ / | | / __|
  | | | | | | | | | | | | (_) | \__ \   <| | | \__ \
  |_|_| |_| |_|_| |_| |_|\___/  |___/_|\_\_|_|_|___/
ART
  printf '%s' "$R"
  printf '  %sSkills immobiliers pour Claude et ChatGPT%s  %s·  renta · avm · expertisia%s\n' "$OR$B" "$R" "$D" "$R"
  printf '  %sAppraise Paris — appraiseparis.com — licence AGPL-3.0%s\n\n' "$D" "$R"
}

echec() { printf '%s✗ %s%s\n' "$ROUGE" "$1" "$R" >&2; exit 1; }

banniere

SKILLS=("$@")
[ ${#SKILLS[@]} -eq 0 ] && SKILLS=(renta avm expertisia)
for n in "${SKILLS[@]}"; do
  case "$n" in renta|avm|expertisia) ;; *) echec "Skill inconnu : « $n » (renta, avm ou expertisia)." ;; esac
done

mkdir -p "$SRC" "$DEST"
for n in "${SKILLS[@]}"; do
  d="$SRC/$n-skill"
  printf '  %s→%s %s%-11s%s ' "$OR" "$R" "$B" "$n" "$R"
  if [ -d "$d/.git" ]; then
    git -C "$d" pull --ff-only --quiet || echec "mise à jour de $n-skill impossible ($d)."
  elif command -v git >/dev/null 2>&1; then
    git clone --quiet --depth 1 "https://github.com/$ORG/$n-skill.git" "$d" || echec "téléchargement de $n-skill impossible."
  else
    command -v curl >/dev/null 2>&1 || echec "ni git ni curl : installez l'un des deux."
    rm -rf "$d" && mkdir -p "$d"
    curl -fsSL "https://codeload.github.com/$ORG/$n-skill/tar.gz/refs/heads/main" \
      | tar -xz -C "$d" --strip-components=1 || echec "téléchargement de $n-skill impossible."
  fi
  [ -d "$d/$n" ] || echec "dossier $n absent du dépôt $n-skill."
  mkdir -p "$DEST/$n"
  cp -R "$d/$n/." "$DEST/$n/"
  printf '%s✓%s %s%s%s\n' "$VERT" "$R" "$D" "$DEST/$n" "$R"
done

printf '\n  %sC'"'"'est installé.%s Ouvrez Claude Code et demandez, par exemple :\n' "$VERT$B" "$R"
printf '  %s« Estime le 10 rue Oberkampf, 75011 Paris, 45 m², 3e étage »%s\n\n' "$D" "$R"
printf '  Pour lancer les calculs hors de l'"'"'assistant : %spip install -r "%s/<skill>/requirements.txt"%s\n' "$D" "$DEST" "$R"
printf '  Mise à jour : relancez la même commande.\n\n'
