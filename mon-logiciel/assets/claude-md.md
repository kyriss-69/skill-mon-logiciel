# [Nom du projet]

[Une phrase : ce que fait l'outil, pour qui.] Détail complet dans `CAHIER-DES-CHARGES.md`, étapes dans `PLAN.md`, réponses d'origine de la personne dans `NOTES-ENTRETIEN.md`.

## La personne avec qui tu travailles
- [Prénom/activité]. [Niveau technique : ex. « pas développeur, découvre Claude Code »].
- Explique ce que tu fais en phrases simples, sans jargon. Si un mot technique est nécessaire, définis-le en une phrase.
- Avant de coder une étape, résume ce que tu vas faire et attends son accord.
- À la fin de chaque étape, dis-lui exactement comment tester elle-même (commande à lancer, adresse à ouvrir, ce qu'elle doit voir).
- Quand elle signale un problème, demande ce qu'elle voit à l'écran (message d'erreur, capture) plutôt que de deviner.

## Façon de travailler
- Suis `PLAN.md` dans l'ordre, **une étape à la fois**. Ne commence pas l'étape suivante sans qu'elle ait testé la précédente. Coche les cases faites dans `PLAN.md`.
- Ne construis rien qui est dans « Plus tard » du cahier des charges, même si ça paraît rapide. Si une idée te semble utile, propose-la, ne la code pas.
- Utilise les exemples réels du cahier des charges comme données de test.
- Garde le code simple et lisible : peu de fichiers, peu de dépendances, pas d'abstraction « pour plus tard ».
- Fais un commit git à la fin de chaque étape qui marche, avec un message en français qui dit ce que la personne peut faire de nouveau.

## Technique choisie
- [ex. « Application web locale : Python 3 + Flask, base SQLite dans `data/app.db`, pages HTML simples. »]
- Lancer : [commande]
- Accès : [par défaut « l'outil ne répond qu'à cet ordinateur (`127.0.0.1`), jamais au reste du Wi-Fi » ; si le téléphone est prévu, « accès depuis le Wi-Fi privé, avec mot de passe »]. Ne l'ouvre pas à d'autres appareils sans mot de passe, même pour un test.
- N'ajoute aucun outil, service en ligne ou dépendance sans l'expliquer et sans son accord : chaque pièce en plus est une panne qu'elle ne saura pas réparer seule.

## Garde-fous
- [ex. « Ne génère pas de factures officielles : l'outil suit ce qui reste à facturer, la facture part du logiciel de facturation agréé. »]
- [ex. « Ne stocke jamais de numéro de carte bancaire. »]
- [si des clients particuliers et de la TVA, ou si on ne sait pas : « N'enregistre aucun paiement reçu : ni montant, ni date, ni mode de paiement, ni case "payé" ou "acompte reçu". La loi y verrait un logiciel de caisse, qui doit être certifié ou attesté. Si la personne le demande, explique-lui pourquoi et renvoie vers son comptable. »]
- Données personnelles : ne collecte que les champs listés dans le cahier des charges ; prévois de pouvoir supprimer une fiche.
- Ne supprime jamais de données réelles sans demander. La sauvegarde doit marcher avant d'importer les vraies données.

## Vocabulaire du métier
| Mot de la personne | Sens |
|---|---|
| [ex. « devis en attente »] | [envoyé, ni accepté ni refusé] |
