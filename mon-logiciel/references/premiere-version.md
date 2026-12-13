# Découper la première version

## Les trois idées qui guident le découpage

1. **Partir du temps, pas de la liste d'envies.** La méthode *Shape Up* (Basecamp) appelle ça « l'appétit » : on fixe d'abord combien de temps on veut mettre, puis on dessine ce qui tient dans ce temps. Si ça ne tient pas, on enlève du contenu, on ne repousse pas l'échéance. Pour quelqu'un qui débute avec Claude Code, compter large : une étape du plan = une soirée environ.
2. **Un parcours entier plutôt que des morceaux de tout.** Mieux vaut un outil qui fait un seul trajet du début à la fin (la demande arrive → on la traite → c'est fini et visible), même simplement, que dix écrans à moitié faits. C'est l'idée du « squelette qui marche » (Alistair Cockburn) et de la tranche de « première version viable » des cartes de parcours (Jeff Patton, *User Story Mapping*).
3. **Un test de réussite vérifiable.** « Après deux semaines d'utilisation, qu'est-ce qui te ferait dire ça marche ? » La réponse doit pouvoir être vraie ou fausse : « je n'ai oublié aucune relance de devis », « mon planning de la semaine me prend 10 minutes au lieu d'une heure ». Un critère qui ne peut pas échouer (« c'est plus pratique ») ne sert à rien. La date du test se calcule ainsi : aujourd'hui + le temps de construction annoncé + deux semaines d'utilisation avec les vraies données. Deux week-ends de construction donnent donc un test dans un mois environ, pas dans quinze jours.

## La méthode, pas à pas

1. **Lister tout** ce qui a été évoqué pendant l'entretien, sans juger.
2. **Écrire le parcours principal** en 4 à 7 verbes (ex. : recevoir la demande → créer le devis → l'envoyer → relancer → marquer accepté).
3. **Pour chaque étape du parcours, garder la version la plus simple** qui permet de passer à l'étape suivante. Exemples de simplifications :
   - pas de comptes utilisateurs ni de mot de passe si une seule personne s'en sert, et uniquement sur son ordinateur (dès qu'un téléphone s'y connecte, voir `choix-technique.md`) ;
   - saisie à la main au lieu d'import automatique ;
   - un e-mail préparé à copier au lieu d'un envoi automatique ;
   - une liste triée au lieu d'un tableau de bord avec graphiques ;
   - un écran qui marche sur téléphone au lieu d'une appli mobile publiée sur les stores.
4. **Tout le reste va dans « Plus tard »**, avec la raison en quelques mots (« utile mais pas indispensable pour le test de réussite »). La personne doit sentir que rien n'est perdu, juste rangé.
5. **Vérifier que la v1 tient dans le budget temps.** Compter les étapes du plan. Si ça dépasse, couper encore et le dire.
6. **Faire valider** : « Avec juste ça, est-ce que le problème de [cas vécu] serait réglé ? » Si non, on a coupé la mauvaise chose.

## Ce qui ne va presque jamais dans une première version

Sauf si c'est précisément le cœur du problème :
- les statistiques et tableaux de bord ;
- la gestion fine des droits (qui voit quoi) ;
- l'appli mobile publiée sur l'App Store ou Google Play ;
- les notifications automatiques par SMS ;
- le paiement en ligne ;
- la synchronisation avec d'autres logiciels ;
- le mode hors ligne ;
- l'espace client pour que les clients se connectent eux-mêmes ;
- la facturation (et de toute façon, voir `garde-fous-france.md`) ;
- l'enregistrement des paiements reçus : même quand c'est le cœur du problème, lire d'abord « Argent reçu des clients » dans `garde-fous-france.md`.

## Exemples de premières versions par métier

Ce sont des exemples pour inspirer le découpage, pas des réponses toutes faites : toujours partir du problème réel de la personne.

| Situation | Douleur typique | Première version possible | Plus tard |
|---|---|---|---|
| Artisan du bâtiment | devis oubliés, relances qui ne se font pas | liste des devis avec statut (envoyé, relancé, accepté, refusé) et rappel des devis à relancer | planning, photos de chantier, signature en ligne |
| Artisan avec équipe | qui va où demain ? | planning de la semaine par personne, lisible sur téléphone | heures travaillées, matériel, itinéraires |
| Coach, thérapeute, formateur | suivi des clients éparpillé | fiche client avec historique des séances et notes | prise de rendez-vous en ligne, paiement |
| Commerce, restaurant | stocks et commandes fournisseurs | liste des produits avec seuil d'alerte et liste de commande prête à envoyer | lien avec la caisse, prévisions |
| Association | adhérents, cotisations, présences | liste des adhérents avec statut de cotisation et export (vérifier d'abord « Argent reçu des clients » dans `garde-fous-france.md`) | e-mails groupés, espace adhérent |
| Indépendant de service | savoir où en sont les projets clients | tableau des projets avec étape en cours et prochaine action | suivi du temps, portail client |
| Projet perso | n'importe quoi de répétitif | le plus petit outil qui supprime la tâche répétitive | partage, version mobile |

## Formuler la première version dans le cahier des charges

Format conseillé :

> **Première version (objectif : [budget temps])**
> Le parcours : [verbe] → [verbe] → [verbe] → [verbe].
> Ce qu'elle fait : [3 à 6 points].
> Ce qu'elle ne fait pas encore : [renvoi à « Plus tard »].
> Test de réussite : [phrase vérifiable], vérifié après 2 semaines d'utilisation réelle, vers le [aujourd'hui + temps de construction + 2 semaines].
