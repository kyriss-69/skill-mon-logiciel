# mon-logiciel — de l'idée au logiciel prêt à construire

Un skill gratuit pour **Claude Code** : tu as une idée d'outil pour ton activité (devis, planning, suivi clients, stocks…) ou pour ton quotidien ? Il te pose une quinzaine de questions simples, une par une, puis te prépare tout pour construire une **première version qui marche vraiment**.

Fait par **Nanoo** ([@nanoo_logiciel_sur_mesure](https://www.instagram.com/nanoo_logiciel_sur_mesure/)) : je crée des logiciels sur mesure et je les mets en place.

## Ce que tu obtiens

À la fin de l'entretien (15-20 minutes), dans un nouveau dossier :

- **`CAHIER-DES-CHARGES.md`** : ton problème, ta première version, ce qui attendra, et le test qui dira si ça marche. Lisible sans être développeur, et tu peux le donner à un prestataire.
- **`PLAN.md`** : la construction découpée en petites étapes, chacune avec « comment vérifier » toi-même.
- **`CLAUDE.md`** : les règles du projet pour que Claude Code parte dans la bonne direction et t'explique ce qu'il fait.
- **Le premier message** à donner à Claude Code pour lancer la construction.

## Ce qui le rend différent

- **Il part de ton vrai problème**, avec des questions sur ce qui s'est réellement passé (la méthode *The Mom Test*), pas sur ce que tu « aimerais bien ».
- **Il coupe la première version** pour qu'elle tienne dans le temps que tu as (inspiré de *Shape Up* et du *User Story Mapping*). C'est là que la plupart des projets ratent.
- **Il est honnête** : si un outil existant fait déjà l'affaire, il te le dit.
- **Il connaît les pièges français** : facture électronique obligatoire, règle du logiciel de caisse (qui touche aussi les outils maison où l'on note qui a payé), RGPD, données de santé. Il ne te fera pas recoder ce que la loi impose de faire avec un outil agréé.
- **Zéro jargon**, en français.

## Installation

Il te faut d'abord **Claude Code** (l'application Claude pour ordinateur, onglet Code, ou Claude Code dans le terminal) : https://code.claude.com

### Le plus simple : demande à Claude de l'installer

Ouvre Claude Code et colle ce message :

> Installe le skill https://github.com/kyriss-69/skill-mon-logiciel : copie son dossier `mon-logiciel` dans `~/.claude/skills/`.

### Sans terminal

1. En haut de cette page, clique sur **Code** puis **Download ZIP**, et décompresse le fichier.
2. Copie le dossier `mon-logiciel` (celui qui contient `SKILL.md`) dans le dossier `.claude/skills` de ton dossier personnel. Crée `skills` s'il n'existe pas.
   - Mac : dans le Finder, `Cmd + Maj + G`, puis tape `~/.claude/skills`
   - Windows : `C:\Users\<ton nom>\.claude\skills`

### Avec le terminal

```bash
git clone https://github.com/kyriss-69/skill-mon-logiciel.git
mkdir -p ~/.claude/skills
cp -R skill-mon-logiciel/mon-logiciel ~/.claude/skills/
```

## Utilisation

Crée un dossier vide pour ton projet, ouvre une **nouvelle** conversation Claude Code dans ce dossier, et écris :

> /mon-logiciel J'ai une idée de logiciel pour mon activité, aide-moi à la cadrer.

Commence bien par `/mon-logiciel` : sans ça, Claude peut se mettre à coder tout de suite, sans passer par les questions.

À un moment, il te demandera qui va construire l'outil. Tu peux le faire toi-même avec Claude Code (c'est faisable sans être développeur, mais ça reste technique), le confier à ton développeur, ou me demander de le mettre en place pour toi.

## Bon à savoir

- Le skill ne remplace pas un comptable ni un juriste : quand ton projet touche aux factures, à la caisse ou aux données sensibles, il te le signale et te dit qui consulter. Les règles fiscales citées ont été vérifiées le 13 décembre 2026.
- Tes réponses restent dans ton dossier (`NOTES-ENTRETIEN.md`) : tu peux t'arrêter et reprendre plus tard.

## Tests

Tu n'en as pas besoin pour utiliser le skill.

- `evals/` : les cas notés automatiquement (un plombier, un restaurant, une coiffeuse, un électricien qui veut suivre ses paiements, et le premier message de l'entretien). À lancer depuis la racine du dépôt avec `claude plugin eval . --allow-tools Write Edit Bash`.
- `tests/rejouer-entretien.sh` : rejoue un entretien complet, question par question, avec les réponses de `tests/electricien.txt`. Le résultat est à relire soi-même.

Les deux utilisent ton propre compte Claude.

## Licence

MIT : utilise-le, modifie-le, partage-le. Garde juste la mention de l'auteur.
