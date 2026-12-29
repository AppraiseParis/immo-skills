"""Reporte dans le README la dernière version publiée de chaque skill.

    python3 outils/versions.py            # écrit le tableau entre les repères VERSIONS
    python3 outils/versions.py --verifier # n'écrit rien, dit seulement ce qui changerait

Les skills vivent chacun dans leur dépôt. Claude Code y lit la version directement ; la synchro
automatique de Claude (web, bureau), elle, part d'un changement de CE dépôt. Ce report crée ce
changement à chaque nouvelle version. marketplace.json n'épingle volontairement aucune version : si
cette tâche s'arrête, personne ne reste bloqué sur une ancienne.
"""
import json
import re
import sys
import urllib.request
from pathlib import Path

RACINE = Path(__file__).resolve().parent.parent
DEBUT, FIN = "<!--VERSIONS:DEBUT-->", "<!--VERSIONS:FIN-->"


def version(depot, nom):
    """(version, date) du skill sur la branche principale, celle que les plugins installent."""
    url = f"https://raw.githubusercontent.com/{depot}/main/{nom}/VERSION"
    with urllib.request.urlopen(url, timeout=20) as r:
        lignes = r.read().decode("utf-8").split()
    if len(lignes) < 2 or not re.fullmatch(r"\d+\.\d+\.\d+", lignes[0]) or not re.fullmatch(r"\d{4}-\d\d-\d\d", lignes[1]):
        raise SystemExit(f"{depot} : fichier VERSION illisible")
    return lignes[0], lignes[1]


def tableau():
    plugins = json.loads((RACINE / ".claude-plugin/marketplace.json").read_text(encoding="utf-8"))["plugins"]
    lignes = ["| Skill | Version | Date |", "|---|---|---|"]
    for p in plugins:
        depot = p["source"]["repo"]
        v, d = version(depot, p["name"])
        a, m, j = d.split("-")
        lignes.append(f"| {p['name']} | [{v}](https://github.com/{depot}/releases/tag/v{v}) | {j}/{m}/{a} |")
    return "\n".join(lignes)


def main():
    readme = RACINE / "README.md"
    avant = readme.read_text(encoding="utf-8")
    if avant.count(DEBUT) != 1 or avant.count(FIN) != 1:
        raise SystemExit("README.md : repères VERSIONS absents ou en double")
    tete, reste = avant.split(DEBUT)
    apres = f"{tete}{DEBUT}\n{tableau()}\n{FIN}{reste.split(FIN)[1]}"
    if apres == avant:
        print("versions à jour")
        return
    print("versions à reporter")
    if "--verifier" not in sys.argv:
        readme.write_text(apres, encoding="utf-8")


if __name__ == "__main__":
    main()
