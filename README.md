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

## Ce que fait chaque skill

| | Renta | AVM | Expertisia |
|---|---|---|---|
| Pour qui | particuliers investisseurs | agents et mandataires | experts, notaires, fiscalistes |
| Question posée | l'investissement locatif est-il rentable ? | à quel prix mettre le bien en vente ? | quelle est la valeur vénale, défendable ? |
| Biens | appartement, maison, immeuble, commerce, bureaux | appartement, maison | onze types : logement, immeuble, terrain, commerce, bureaux, hôtel, exploitation, exception, rural, viager |
| Calcul | rentabilité, crédit, fiscalité (4 régimes), revente, TRI, notation sur 100 | moteur de l'application Expertisia, réglages par questions fermées | moteur de l'application Expertisia, curseurs réglés par l'expert |
| Méthodes de valeur | prix comparé aux ventes DVF du quartier | comparaison, capitalisation si loué | toutes celles de la Charte de l'expertise, pondérées |
| Résultat | cash-flow, rendements, DSCR, scénarios, note | valeur, fourchette ± 8 %, prix de présentation, fiabilité | valeur vénale, fourchette, décotes justifiées, réserves |
| Données publiques | taxe foncière, zone tendue, encadrement, loyers, DPE, vacance, population et dynamique démographique, logements et emploi, ventes, IRL | taxe foncière, DPE, argiles, bruit, antennes, ventes, population et dynamique démographique, logements et emploi, zone tendue, encadrement | les mêmes, plus PLU, risques, IRL |
| Âge de la population | note : malus si plus de seniors que de jeunes | ligne de contexte | ligne de contexte |
| Logements, emploi, revenus (INSEE) | note : chômage réel, malus si chômage ou vacance élevés | ligne de contexte | ligne de contexte |
| Note de secteur renta.immo | dans la note sur 100 | rubrique facultative, au choix de l'agent | rubrique facultative, au choix de l'expert |
| Lecture des pièces | annonce, dossier d'investisseur | annonce, DPE, titre, plans, notes de visite | titre, diagnostics, bail, PV d'AG, plans, comptes ; extraits surlignés en annexe |
| Rapport | PDF d'étude d'investissement + Excel | PDF d'avis de valeur + Excel | PDF de rapport d'expertise ou d'avis court + Excel |
| Envoi par e-mail | oui, après accord | oui, au vendeur, après accord | oui, après accord |

L'IA ne fixe jamais la valeur ni le loyer : elle lit les pièces et rédige, le calcul est déterministe.

## Installation

**En une ligne de commande** (macOS, Linux), les trois skills copiés dans `~/.claude/skills/` :

```bash
curl -fsSL https://raw.githubusercontent.com/AppraiseParis/immo-skills/main/installer.sh | bash
```

Pour un seul skill, nommez-le : `… | bash -s -- expertisia` (ou `renta`, `avm`).

Sous Windows, dans PowerShell :

```powershell
irm https://raw.githubusercontent.com/AppraiseParis/immo-skills/main/installer.ps1 | iex
```

Aucun compte GitHub n'est nécessaire. Avec `git`, les dépôts sont clonés dans `~/.claude/immo-skills-src/` ; sans `git`, leur archive est téléchargée. Relancée, la commande met tout à jour sans effacer vos fichiers propres (barème, modèle de rapport, marque, sources).

**Claude Code, par la marketplace de plugins.** Dans une session :

```
/plugin marketplace add AppraiseParis/immo-skills
/plugin install renta@immo-skills
/plugin install avm@immo-skills
/plugin install expertisia@immo-skills
```

`/plugin marketplace update immo-skills` récupère les nouvelles versions. Choisissez une seule des deux méthodes pour éviter d'avoir chaque skill en double.

**Claude (application web ou de bureau) et ChatGPT.** Ces plateformes n'ont pas d'installation en une commande. Téléchargez le zip de chaque skill dans la dernière release de son dépôt, puis ajoutez-le dans Réglages, Capacités, Skills. ChatGPT lit le même format `SKILL.md` et importe le même `.zip`.

## Auteur

Anthony Aouate, expert immobilier, cabinet [Appraise Paris](https://www.appraiseparis.com). Pour le joindre, passez par le formulaire de contact du site.

## Licence

AGPL-3.0, comme les trois skills.
