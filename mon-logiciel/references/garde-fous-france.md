# Garde-fous : ce qu'on ne reconstruit pas soi-même (France)

À jour au 6 décembre 2026. Les règles changent : signaler le sujet à la personne, expliquer en une phrase, et conseiller de vérifier avec son comptable ou sur le site officiel quand c'est fiscal ou juridique. Le skill n'est pas un conseil juridique et ne doit pas en donner l'air.

**Le principe général** : quand la loi impose un outil certifié ou agréé, on ne le recode pas. On construit autour (préparer les données, suivre, relancer) et on se connecte à l'outil officiel pour la partie réglementée.

## Factures : facture électronique obligatoire

- **Ce qui change** : depuis le **1er septembre 2026**, toutes les entreprises assujetties à la TVA en France, micro-entreprises comprises, doivent pouvoir **recevoir** des factures électroniques. À partir du **1er septembre 2027**, les PME, TPE et micro-entreprises devront aussi les **émettre** en format électronique (les grandes entreprises et ETI émettent depuis 2026). Sources : loi de finances pour 2024 (art. 91) et loi de finances pour 2026 (art. 123) ; détails sur impots.gouv.fr et economie.gouv.fr.
- Une facture électronique n'est pas un PDF envoyé par e-mail : c'est un format structuré qui passe par une **plateforme agréée** par l'administration fiscale.
- **Conséquence pour le projet** : ne pas coder un module « générer mes factures » qui serait l'outil de facturation officiel de l'entreprise. À la place :
  - suivre les devis, les commandes et ce qui reste à facturer dans l'outil maison ;
  - émettre les factures avec un logiciel de facturation relié à une plateforme agréée (beaucoup ont une offre gratuite ou peu chère pour les petites entreprises), et, plus tard, connecter l'outil maison à ce logiciel s'il propose une connexion ;
  - les **devis** ne sont pas concernés par cette obligation : un outil maison de devis reste possible.
- À dire à la personne, en substance : « Pour les factures, la loi impose un format électronique qui passe par une plateforme agréée. On ne va pas recoder ça : ton outil prépare et suit, et la facture officielle part de ton logiciel de facturation. Vérifie avec ton comptable lequel il te conseille. »

## Encaissement en magasin : logiciel de caisse

- Une entreprise assujettie à la TVA qui enregistre les paiements de ses clients particuliers avec un logiciel ou un système de caisse doit utiliser un logiciel **certifié** (NF525 ou LNE) **ou accompagné d'une attestation de l'éditeur**. La loi de finances pour 2026 (loi n° 2026-103 du 19 février 2026, art. 125) a rétabli la possibilité de l'attestation de l'éditeur. L'oubli est sanctionné par une amende par logiciel. Source : economie.gouv.fr, BOFiP.
- **Conséquence pour le projet** : ne pas coder sa propre caisse enregistreuse. Garder une caisse conforme du commerce, et construire autour (stocks, commandes fournisseurs, fidélité, statistiques) en important ses exports si besoin.

## Données des clients : RGPD

Dès que l'outil contient des noms, téléphones, e-mails ou adresses de personnes, le RGPD s'applique, même pour un artisan seul. Pour une première version, retenir l'essentiel :
- **Ne collecter que ce qui sert** à l'activité (pas de date de naissance « au cas où »).
- **Fixer une durée de conservation** selon l'usage, et prévoir de supprimer ou d'archiver les vieux prospects et clients inactifs. La CNIL demande de fixer la durée selon la finalité ; ses référentiels (gestion commerciale) et son guide pour les TPE et PME donnent des repères. Ne pas annoncer de durée précise comme « la règle » sans vérifier sur cnil.fr.
- **Protéger l'accès** : mot de passe dès que l'outil est en ligne, données chiffrées en transit (https), sauvegardes.
- **Savoir répondre** à une personne qui demande à voir, corriger ou supprimer ses données : prévoir de pouvoir retrouver et effacer une fiche.
- Ressource à donner : le guide RGPD pour les TPE et PME de la CNIL et de Bpifrance, sur cnil.fr.

## Données de santé

Notes de séance d'un thérapeute, dossiers de patients, données médicales : c'est une catégorie à part, très encadrée. Si ces données sont stockées chez un hébergeur (serveur en ligne, cloud), l'hébergeur doit en principe être **certifié HDS** (hébergeur de données de santé). C'est le cas où il faut **conseiller clairement de se faire accompagner** et, pour une première version, préférer un outil qui tourne uniquement sur l'ordinateur du professionnel, ou un logiciel métier déjà conforme.

## Paiements en ligne

Ne jamais stocker de numéros de carte bancaire dans l'outil. Pour encaisser en ligne, passer par un prestataire de paiement (lien de paiement, module de paiement) : il gère la sécurité et les obligations à la place de l'outil. Dans une première version, un lien de paiement créé à la main suffit souvent.

## Salariés

Suivi des horaires, géolocalisation des véhicules, badgeuse, surveillance : c'est encadré (information préalable des salariés, durées de conservation, proportionnalité). Le signaler et renvoyer vers les fiches de la CNIL sur la surveillance au travail. Un planning partagé ou une liste de tâches ne pose pas ce problème.

## Mineurs, argent d'autrui, sécurité des personnes

Données d'enfants, gestion de fonds pour des tiers, outils dont une panne mettrait quelqu'un en danger : sortir du cadre « petit outil maison ». Le dire franchement et conseiller un professionnel.

## Comment l'écrire dans les fichiers

- Dans `CAHIER-DES-CHARGES.md`, section « Points d'attention » : une ligne par garde-fou concerné, en langage simple, avec « à vérifier avec : [comptable / cnil.fr / impots.gouv.fr] ».
- Dans `CLAUDE.md`, section « Garde-fous » : les interdits techniques correspondants (ex. « ne pas générer de factures officielles : l'outil suit ce qui est à facturer, la facture part du logiciel de facturation », « ne jamais stocker de numéro de carte »).
