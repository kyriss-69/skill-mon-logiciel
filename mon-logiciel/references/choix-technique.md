# Construire ou pas, et avec quelle technique

## Construire ou pas

Avant de découper la première version, se poser honnêtement la question. Le but est que la personne règle son problème, pas qu'elle code à tout prix.

**Un outil existant ou un tableur suffit probablement si :**
- le besoin est standard et très répandu (prise de rendez-vous en ligne, facturation, comptabilité, caisse, e-mailing, agenda partagé) ;
- un outil existant couvre au moins 80 % du besoin pour un prix mensuel raisonnable pour la personne ;
- la personne a juste besoin d'une liste bien rangée (un tableur avec des filtres, des listes déroulantes et une mise en forme conditionnelle fait déjà beaucoup).

**Le sur-mesure a du sens si :**
- la façon de travailler de la personne est particulière et les outils du marché la forcent à tordre son métier ;
- elle jongle entre plusieurs outils et recopie les mêmes infos de l'un à l'autre (le sur-mesure peut être une petite « colle » entre ses outils) ;
- les outils existants sont trop chers ou trop compliqués pour ce qu'elle en fait réellement ;
- elle veut garder ses données chez elle ;
- elle veut apprendre à construire : très bonne raison, à noter.

Si un outil existant fait l'affaire, le dire simplement, citer le type d'outil (« un logiciel de prise de rendez-vous en ligne », « un logiciel de facturation agréé ») sans faire de publicité, et proposer de construire seulement ce qui manque autour.

## Choisir la technique

Choisir la solution **la plus simple qui tient la route** pour ce projet. Pour une personne qui débute avec Claude Code, chaque pièce en plus (serveur, comptes, services externes) est une source de pannes qu'elle ne saura pas diagnostiquer. Suivre les préférences ou compétences de la personne si elle en a.

**Règle du débutant.** Si la personne construit elle-même et débute avec Claude Code, commencer **en local** (profil A) même si elle voudra plus tard s'en servir sur le terrain : une application qui tourne sur son ordinateur peut aussi s'ouvrir depuis son téléphone tant qu'il est sur le même Wi-Fi, aux conditions de la règle « Ouvrir l'outil depuis un autre appareil » plus bas. La mise en ligne devient la **dernière étape** du plan, une fois que l'outil a prouvé qu'il sert. Créer des comptes chez des services en ligne, gérer des clés secrètes et régler des droits d'accès dès le premier soir est la première cause d'abandon. Si l'usage loin du Wi-Fi est indispensable dès le départ, passer au profil B, mais avec l'option la plus « tout-en-un » possible et sans ce vocabulaire dans les messages à la personne.

Repérer ensuite le profil du projet :

### Profil A — Une seule personne, un seul ordinateur
Ex. : suivi de devis d'un artisan seul, fiche clients d'un coach, outil perso.
- **Proposition** : une petite application web qui tourne sur l'ordinateur de la personne et s'ouvre dans son navigateur. Les données sont dans un seul fichier sur son disque (base SQLite). Un seul langage, peu de dépendances (par exemple Python avec Flask, ou Node.js avec Express, et des pages HTML simples).
- **Lancement** : dès l'étape 1, un fichier à **double-cliquer**, sans commande à taper : `lancer.command` sur Mac, `lancer.bat` sur Windows (les deux si on ne sait pas). Sur Mac, le rendre exécutable (`chmod +x lancer.command`), sinon le double-clic échoue. La première fois, il installe ce qui manque dans le dossier du projet (pour Python : un environnement `.venv`, créé avec `python3` sur Mac et `py` sur Windows) ; ensuite il lance l'outil et affiche l'adresse à ouvrir. Si Python ou Node.js n'est pas installé sur l'ordinateur, il le dit en français, avec quoi faire.
- **Adresse** : choisir un port comme 5050. **Pas le port 5000**, celui de Flask par défaut : sur les Mac récents il est déjà pris par le système (réception AirPlay), et l'outil ne démarre pas ou affiche une page vide.
- **Coût** : 0 €.
- **Sauvegarde** : copier le fichier de données (prévoir un bouton ou une commande « sauvegarder » dès la première version, et conseiller une copie automatique vers un disque externe ou un dossier synchronisé).
- **Limite** : pas accessible depuis le téléphone hors de la maison. Si ça devient nécessaire, passage au profil B plus tard.

### Profil B — Plusieurs personnes, ou utilisation sur téléphone sur le terrain
Ex. : planning d'une équipe d'artisans, suivi d'adhérents par plusieurs bénévoles.
- **Proposition** : une application web en ligne, pensée d'abord pour le téléphone (elle peut s'ajouter à l'écran d'accueil comme une appli, sans passer par les stores). Une base de données gérée par un service qui fournit aussi les comptes et mots de passe (ne jamais coder soi-même le stockage des mots de passe), et un hébergeur simple.
- **Coût** : souvent gratuit au début avec les offres de départ des hébergeurs, puis quelques euros à une vingtaine d'euros par mois. Le dire à la personne.
- **Données** : choisir une région d'hébergement en Europe (RGPD).
- **Sauvegarde** : vérifier que le service fait des sauvegardes, et prévoir un export (CSV) accessible à la personne.

### Profil C — Pas d'écran, juste une tâche automatique
Ex. : relancer les devis non signés chaque lundi, envoyer un récapitulatif, ranger des fichiers.
- **Proposition** : un petit script lancé automatiquement à heure fixe, ou un outil d'automatisation sans code si la personne en utilise déjà un.
- **Coût** : 0 € à quelques euros.

### Profil D — Construire autour d'un outil que la personne utilise déjà
Ex. : elle vit dans Google Sheets, Notion ou Airtable et veut juste une brique en plus.
- **Proposition** : garder son outil et ajouter un script ou une petite interface branchée dessus. C'est souvent la première version la plus rapide et la mieux adoptée, parce qu'elle ne change pas ses habitudes.

## Règles valables pour tous les profils

- **Des vraies données de test dès le début** : reprendre l'exemple réel de l'entretien (noms changés) pour remplir l'outil, c'est le meilleur test.
- **Les données des clients ne vont jamais dans git** : avant le premier commit, un fichier `.gitignore` exclut le dossier des données (`data/`), les sauvegardes, les exports et les fichiers de mots de passe ou de clés (`.env`). Git garde tout l'historique : une fiche client enregistrée une fois y reste, même effacée ensuite.
- **Sauvegarde dès la première version** si l'outil contient de vraies données : une donnée perdue tue la confiance.
- **Pas de comptes ni de mots de passe** si une seule personne s'en sert sur son ordinateur, et seulement là : l'outil est alors réglé pour ne répondre qu'à cet ordinateur (adresse `127.0.0.1`), c'est le réglage par défaut. Dès que c'est en ligne : comptes obligatoires, via le service d'authentification, jamais faits maison.
- **Ouvrir l'outil depuis un autre appareil du même Wi-Fi** (téléphone, tablette) : sans protection, toute personne connectée à ce Wi-Fi peut voir et modifier les fiches clients. Donc :
  - seulement sur un Wi-Fi privé, protégé par un mot de passe et **jamais partagé avec des clients ou des visiteurs**. En boutique, en salle d'attente, au restaurant : Wi-Fi séparé pour les clients, sinon on n'ouvre pas l'outil au téléphone ;
  - avec un **mot de passe pour entrer dans l'outil**, géré par un composant connu et non inventé pour l'occasion ;
  - en faire une étape à part du plan, après le squelette, avec dans « comment vérifier » : « depuis mon téléphone, sans le mot de passe, je ne vois rien ».
  - Si ces conditions ne sont pas réunies, rester sur l'ordinateur seul ou passer au profil B.
- **Pas d'appli mobile publiée sur les stores en première version** : une application web adaptée au téléphone fait le travail.
- **Expliquer le choix en 3-4 phrases simples** : où ça tourne, combien ça coûte par mois, où sont les données, comment on sauvegarde.
- Écrire la technique choisie dans `CLAUDE.md`, avec la consigne de ne pas ajouter d'outil, de service ou de dépendance sans l'expliquer à la personne et sans son accord.
