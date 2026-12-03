#!/usr/bin/env bash
# Installe ou met à jour les trois skills immobiliers d'Appraise Paris (renta, avm, expertisia)
# dans ~/.claude/skills/. Les dépôts sont clonés une fois dans ~/.claude/immo-skills-src/, puis mis à
# jour à chaque lancement. La copie n'efface rien : vos fichiers propres (mon-bareme.yaml,
# mon-modele.yaml, ma-marque.yaml, mes-sources.yaml) restent en place.
# Dépôts privés : il faut y avoir accès, et `gh auth login` puis `gh auth setup-git`.
set -euo pipefail
ORG=AppraiseParis
SRC="${IMMO_SKILLS_SRC:-$HOME/.claude/immo-skills-src}"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
mkdir -p "$SRC" "$DEST"
for n in renta avm expertisia; do
  d="$SRC/$n-skill"
  if [ -d "$d/.git" ]; then
    git -C "$d" pull --ff-only --quiet
  elif command -v gh >/dev/null 2>&1; then
    gh repo clone "$ORG/$n-skill" "$d" -- --quiet
  else
    git clone --quiet "https://github.com/$ORG/$n-skill.git" "$d"
  fi
  mkdir -p "$DEST/$n"
  cp -R "$d/$n/." "$DEST/$n/"
  echo "✓ $n → $DEST/$n"
done
echo "Skills installés. Pour la ligne de commande : pip install -r \"$DEST/<skill>/requirements.txt\"."
