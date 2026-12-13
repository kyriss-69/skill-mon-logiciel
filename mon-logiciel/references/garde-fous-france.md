# Garde-fous : ce qu'on ne reconstruit pas soi-même (France)

Règles fiscales (factures, argent reçu) vérifiées le 13 décembre 2026. Les règles changent : signaler le sujet à la personne, expliquer en une phrase, et conseiller de vérifier avec son comptable ou sur le site officiel quand c'est fiscal ou juridique. Le skill n'est pas un conseil juridique et ne doit pas en donner l'air.

**Le principe général** : quand la loi impose un outil certifié, attesté ou agréé, on ne le recode pas. On construit autour (préparer les données, suivre, relancer) et on se connecte à l'outil officiel pour la partie réglementée.

## Factures : facture électronique obligatoire

- **Ce qui change** : depuis le **1er septembre 2026**, toutes les entreprises assujetties à la TVA en France, micro-entreprises comprises, doivent pouvoir **recevoir** des factures électroniques. À partir du **1er septembre 2027**, les PME, TPE et micro-entreprises devront aussi les **émettre** en format électronique pour leurs **clients professionnels** établis en France (les grandes entreprises et ETI émettent depuis 2026).
- **Et pour les clients particuliers ?** Pas de facture électronique, mais à partir du **1er septembre 2027** l'entreprise devra **transmettre ses ventes à l'administration**, sous forme de totaux par jour, sans donnée personnelle, via une plateforme agréée. Selon l'activité, des données de paiement sont aussi à transmettre. Ça concerne aussi les micro-entreprises en franchise de TVA. Ne pas dire à un artisan qui ne travaille que pour des particuliers qu'il devra leur envoyer des factures électroniques : c'est faux.
- Une facture électronique n'est pas un PDF envoyé par e-mail : c'est un format structuré qui passe par une **plateforme agréée** par l'administration fiscale.
- **Conséquence pour le projet** : ne pas coder un module « générer mes factures » ni « envoyer mes ventes aux impôts ». À la place :
  - suivre les devis, les commandes et ce qui reste à facturer dans l'outil maison ;
  - émettre les factures avec un logiciel de facturation relié à une plateforme agréée (beaucoup ont une offre gratuite ou peu chère pour les petites entreprises), et, plus tard, connecter l'outil maison à ce logiciel s'il propose une connexion ;
  - les **devis** ne sont pas concernés par cette obligation : un outil maison de devis reste possible.
- À dire à la personne, en substance : « Pour les factures, la loi impose de passer par une plateforme agréée. On ne va pas recoder ça : ton outil prépare et suit, et le reste part de ton logiciel de facturation. Vérifie avec ton comptable lequel il te conseille. »
- Sources : impots.gouv.fr (« Je passe à la facturation électronique », fiche 7 sur la transmission des données de transaction, mise à jour d'octobre 2026).

## Argent reçu des clients : la règle du logiciel de caisse

**Ça ne concerne pas que les magasins.** La règle vise tout logiciel qui **garde en mémoire les paiements reçus de clients particuliers**, quel que soit le mode de paiement (espèces, chèque, carte, virement) : une caisse, mais aussi un logiciel de gestion qui suit les encaissements. Un outil développé soi-même, ou par un prestataire, est concerné aussi. Il doit alors être **certifié** (NF525 ou LNE) **ou accompagné d'une attestation de son éditeur**, et garantir que les données ne peuvent pas être modifiées ni effacées. Un petit outil maison avec un bouton « modifier » ou « supprimer » ne remplit pas ces conditions. L'absence de justificatif est sanctionnée par une amende par logiciel.

**Ce qui doit alerter**, même si la personne ne parle jamais de « caisse » : « noter les acomptes », « cocher payé », « savoir qui me doit de l'argent », « suivre mes impayés », « les espèces reçues », « les cotisations réglées ».

**Deux questions à poser, une par message :**
1. « Tes clients sont plutôt des particuliers, des professionnels, ou les deux ? »
2. Si elle a des clients particuliers : « Sur tes factures, tu mets de la TVA, ou il y a écrit "TVA non applicable" ? »

| Situation | Est-elle concernée ? |
|---|---|
| Clients professionnels uniquement | Non : le suivi des paiements est possible dans l'outil |
| « TVA non applicable » (franchise en base), ou activité entièrement exonérée de TVA | Non, tant que ce régime dure. Le noter dans les points d'attention : si elle passe à la TVA, la règle s'applique |
| TVA sur les factures, et au moins quelques clients particuliers | **Oui** |
| Tous les paiements, sans exception, passent par une banque (carte, virement) | Il existe une tolérance, aux conditions précises. Ne pas la donner pour acquise : la faire confirmer par le comptable avant de construire |
| Elle ne sait pas, ou n'a pas le temps de répondre | Faire comme si oui |

Faire toujours confirmer la situation par le comptable : le skill repère le sujet, il ne tranche pas.

**Si elle est concernée**, l'outil maison n'enregistre **aucun paiement** : ni montant reçu, ni date, ni mode de paiement, ni case « acompte reçu » ou « payé ». À la place :
- **les paiements se notent dans un logiciel de facturation ou de caisse conforme**. Beaucoup suivent déjà les impayés et relancent : le dire franchement, ça peut suffire à régler le problème sans rien construire (voir étape 5). Un cahier papier reste permis aussi ;
- **l'outil maison s'occupe du reste** : les devis à relancer, les chantiers terminés, ce qui reste à facturer, les rappels du type « vérifier si Mme D. a réglé » avec la date de la prochaine relance. La réponse se lit dans le logiciel conforme ou le cahier, et on supprime simplement le rappel quand il ne sert plus ;
- ne pas contourner la règle en renommant la case (« dossier soldé », « OK argent ») : c'est la même chose ;
- ranger « suivi des paiements dans l'outil » dans « Plus tard », avec la raison et « à valider avec le comptable ».

À dire à la personne, en substance : « Attention, un outil qui note les paiements de clients particuliers est vu par la loi comme une caisse, et il doit être certifié ou attesté. On ne va pas fabriquer ça nous-mêmes. Les paiements restent dans un logiciel prévu pour, et ton outil te rappelle qui vérifier et qui relancer. Ton comptable pourra te confirmer. »

**En magasin ou au restaurant** : même règle. Ne pas coder sa propre caisse enregistreuse. Garder une caisse conforme du commerce, et construire autour (stocks, commandes fournisseurs, statistiques) en important ses exports si besoin.

Sources : code général des impôts, art. 286, I, 3° bis ; BOFiP, BOI-TVA-DECLA-30-10-30 (version du 25 mars 2026) ; loi n° 2026-103 du 19 février 2026, art. 125, qui a rétabli l'attestation de l'éditeur.

## Données des clients : RGPD

Dès que l'outil contient des noms, téléphones, e-mails ou adresses de personnes, le RGPD s'applique, même pour un artisan seul. Pour une première version, retenir l'essentiel :
- **Ne collecter que ce qui sert** à l'activité (pas de date de naissance « au cas où »).
- **Fixer une durée de conservation** selon l'usage, et prévoir de supprimer ou d'archiver les vieux prospects et clients inactifs. La CNIL demande de fixer la durée selon la finalité ; ses référentiels (gestion commerciale) et son guide pour les TPE et PME donnent des repères. Ne pas annoncer de durée précise comme « la règle » sans vérifier sur cnil.fr.
- **Protéger l'accès** : mot de passe dès que l'outil est en ligne ou s'ouvre depuis un autre appareil que l'ordinateur où il tourne, même en Wi-Fi, données chiffrées en transit (https), sauvegardes.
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
- Dans `CLAUDE.md`, section « Garde-fous » : les interdits techniques correspondants (ex. « ne pas générer de factures officielles : l'outil suit ce qui est à facturer, la facture part du logiciel de facturation », « ne jamais stocker de numéro de carte », « n'enregistrer aucun paiement reçu : ni montant, ni date, ni mode de paiement, ni case payé »). Pour l'argent reçu, écrire l'interdit en entier : sans lui, Claude Code ajoutera une case « payé » à la première demande.
