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

### Comme plugin, pour rester à jour sans réinstaller

À faire une seule fois.

**Claude (web, bureau, Cowork)**

1. Ouvrez [la page des plugins](https://claude.ai/customize/plugins), Add, Add marketplace, et saisissez `AppraiseParis/immo-skills`.
2. Ajoutez renta, avm ou expertisia.
3. Activez « Sync automatically » si l'option vous est proposée. Sinon, « Check for updates » récupère la dernière version.

**Claude Code.** Dans une session, installez les skills voulus :

```
/plugin marketplace add AppraiseParis/immo-skills
/plugin install renta@immo-skills
/plugin install avm@immo-skills
/plugin install expertisia@immo-skills
```

Puis tapez `/plugin`, onglet Marketplaces, immo-skills, et activez la mise à jour automatique : elle est coupée par défaut. Pour une mise à jour à la main : `claude plugin update renta@immo-skills` dans un terminal.

### En une ligne de commande

Sous macOS et Linux :

```bash
curl -fsSL https://raw.githubusercontent.com/AppraiseParis/immo-skills/main/installer.sh | bash
```

Pour un seul skill, nommez-le : `… | bash -s -- expertisia` (ou `renta`, `avm`).

Si Claude Code est présent, la commande installe les plugins et active leur mise à jour automatique (réglage `autoUpdate` de la marketplace dans `~/.claude/settings.json`). Sinon, ou avec `… | bash -s -- --copie`, elle copie les skills dans `~/.claude/skills/` : dans ce cas, relancez-la pour les mettre à jour.

Sous Windows, dans PowerShell, les skills sont copiés dans `~\.claude\skills\` ; relancez la commande pour les mettre à jour :

```powershell
irm https://raw.githubusercontent.com/AppraiseParis/immo-skills/main/installer.ps1 | iex
```

Gardez une seule méthode par ordinateur, pour ne pas avoir chaque skill en double.

### Par le zip, pour ChatGPT

ChatGPT lit le même format `SKILL.md`. Téléchargez le zip dans la dernière release du skill et importez-le. Un zip ne se met pas à jour seul : quand une version plus récente existe et que l'assistant a accès à internet, le skill l'annonce avec le lien, et il faut réimporter.

### Vos fichiers personnels

Votre profil (`marque.yaml`), vos sources (`mes-sources.yaml`) et vos modèles de rapport (`mon-modele-<skill>.yaml`) sont dans `~/.config/immo-skills/`, hors du dossier des skills. Sur votre ordinateur, les mises à jour n'y touchent pas.

### Versions en cours

<!--VERSIONS:DEBUT-->
| Skill | Version | Date |
|---|---|---|
| renta | [1.6.1](https://github.com/AppraiseParis/renta-skill/releases/tag/v1.6.1) | 29/12/2026 |
| avm | [1.4.2](https://github.com/AppraiseParis/avm-skill/releases/tag/v1.4.2) | 30/12/2026 |
| expertisia | [1.5.2](https://github.com/AppraiseParis/expertisia-skill/releases/tag/v1.5.2) | 30/12/2026 |
<!--VERSIONS:FIN-->

## Auteur

Anthony Aouate, expert immobilier, cabinet [Appraise Paris](https://www.appraiseparis.com). Pour le joindre, passez par le formulaire de contact du site.

## Licence

AGPL-3.0, comme les trois skills.
