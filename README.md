<p align="center"><img src="docs/banniere.png" alt="Skills immobiliers Appraise Paris" width="100%"></p>

# Skills immobiliers d'Appraise Paris

Trois skills pour Claude et ChatGPT qui chiffrent un bien immobilier en France à partir des ventes DVF et de barèmes publiés : la rentabilité locative, l'avis de valeur et l'expertise en valeur vénale. Ce dépôt les réunit pour les installer d'un coup.

## La famille de skills

| Skill | Pour qui | Ce qu'il fait | Dépôt |
|---|---|---|---|
| Renta | particuliers investisseurs | rentabilité locative, impôt, revente, TRI | [AppraiseParis/renta-skill](https://github.com/AppraiseParis/renta-skill) |
| AVM | agents et mandataires | avis de valeur d'un appartement ou d'une maison | [AppraiseParis/avm-skill](https://github.com/AppraiseParis/avm-skill) |
| Expertisia | experts, notaires et fiscalistes | expertise en valeur vénale, onze types de biens | [AppraiseParis/expertisia-skill](https://github.com/AppraiseParis/expertisia-skill) |

Chaque dépôt a son README, son avertissement et ses tests.

## Installation

Les dépôts sont privés : il faut y avoir accès et que `git` sache s'identifier sur GitHub (`gh auth login` puis `gh auth setup-git`).

**Claude Code, par la marketplace de plugins.** Dans une session :

```
/plugin marketplace add AppraiseParis/immo-skills
/plugin install renta@immo-skills
/plugin install avm@immo-skills
/plugin install expertisia@immo-skills
```

Installez seulement ceux dont vous avez besoin. `/plugin marketplace update immo-skills` récupère les nouvelles versions.

**Claude Code, les trois skills en une commande**, copiés dans `~/.claude/skills/` (macOS, Linux) :

```bash
gh api repos/AppraiseParis/immo-skills/contents/installer.sh -H "Accept: application/vnd.github.raw" | bash
```

Sous Windows, dans PowerShell :

```powershell
gh api repos/AppraiseParis/immo-skills/contents/installer.ps1 -H "Accept: application/vnd.github.raw" | Out-String | Invoke-Expression
```

Le script clone les trois dépôts dans `~/.claude/immo-skills-src/`, puis copie chaque skill dans `~/.claude/skills/`. Relancé, il met tout à jour. Il n'efface rien : vos fichiers propres (barème, modèle de rapport, marque, sources) restent en place. Choisissez une seule des deux méthodes pour éviter d'avoir chaque skill en double.

**Claude (application web ou de bureau) et ChatGPT.** Ces plateformes n'ont pas d'installation en une commande. Téléchargez le zip de chaque skill dans la dernière release de son dépôt, puis ajoutez-le dans Réglages, Capacités, Skills. ChatGPT lit le même format `SKILL.md` et importe le même `.zip`.

## Auteur

Anthony Aouate, expert immobilier, cabinet [Appraise Paris](https://www.appraiseparis.com). Pour le joindre, passez par le formulaire de contact du site.

## Licence

AGPL-3.0, comme les trois skills.
