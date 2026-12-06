# Projet Marque Ta Page

## Durée du projet : 3 jours

- Cahier des charges :

## 1. Contexte et définition du problème

### 1.1. Explication du cadre du projet

Marque Ta Page est un gestionnaire de bibliothèque personnelle qui permet le suivi des emprunts ou de sa collection de livres.

### 1.2. Acteurs du projet

### 1.2. 1) Cible

Toute personne ayant besoin de connaître rapidement sa liste de livre afin de savoir si ils ont le livre en question déjà dans leur bibliothèque, ou pour suivre leur emprunt à la bibliothèque.

### 1.2. 2) Équipe projet

Najim BELIL, Concepteur Développeur d'Applications, Mathieu RAMAMONJISOA, Concepteur Développeur d'Applications, Sabrina MARTIN, Concepteur Développeur d'Applications

## 2. Objectifs

Les principaux objectifs sont :

#### Centraliser les informations relatives aux livres.

-   Faciliter la consultation de la collection.

#### Permettre une recherche rapide par titre ou auteur.

-   Simplifier l'ajout, la modification et la suppression des livres.

#### Assurer le suivi des emprunts et des retours.

### 2.1. Aspect obligatoire

-   Développement d'une application Flutter comportant au minimum deux

pages fonctionnelles.

-   Backend en Java avec Spring Boot.

-   Communication entre le frontend et le backend via une API.

-   Sécurisation des communications (HTTPS, TLS,....).

-   Anticiper un mécanisme de déploiement.

-   Utilisation obligatoire de Git pour le travail collaboratif avec

dépôt public.

-   Création d'un dépôt GitHub public permettant de suivre les

contributions individuelles.

-   Prise en compte de la scalabilité, de la maintenabilité et de la

portabilité de la solution.

-   Possibilité d'exécuter et de déployer l'application sur un

environnement différent des ordinateurs utilisés pour son développement.

-   Documentation du projet, de son architecture et des instructions

d'installation et de déploiement dans un README.

### 2.2. Aspect facultatif

-   Déploiement effectif de l'application sur un environnement cloud.

-   Mise en place d'un pipeline CI/CD.

-   Tests automatisés.

-   Gestion sécurisée de l'authentification et des autorisations.

-   Gestion des logs et monitoring.

-   Architecture facilitant la montée en charge

### 2.3. Dates du projet

Le projet commence le vendredi 4 décembre 2027 pour une durée de trois jours avec une présentation du résultat lundi 7 décembre 2027.

## 3. Périmètre

### 3.1. Minimum Viable Product

Les fonctionnalités principales de l'application sont les suivantes :

### Authentification

#### Création d'un compte utilisateur.

-   Connexion avec une adresse e-mail et un mot de passe.

#### Déconnexion.

### Gestion de la collection personnelle

#### Consulter la liste des livres.

-   Consulter les détails d'un livre.

#### Rechercher un livre par titre ou auteur.

-   Ajouter un livre.

#### Modifier les informations d'un livre.

-   Supprimer un livre.

### Gestion des emprunts

#### Ajouter un emprunt indépendamment de la collection.

-   Consulter les emprunts en cours.

#### Consulter les détails d'un emprunt.

-   Enregistrer le retour d'un livre.

### Notifications

#### Identifier les emprunts dont la date de retour approche.

-   Afficher une alerte dans l'application.

#### Consulter les notifications.

### 3.3. Hors-périmètre

-   Gestion des retards.

-   Statistiques de la bibliothèque.

-   Historique complet des emprunts.

-   Export des données en CSV, PDF.

-   Pas d'emprunts à d'autres utilisateurs.

-   Pas de gestion de compte administrateur.

## 4. Contenu du site

### 4.1. Arborescence du site

L'application sera organisée autour d'un système de navigation simple permettant d'accéder aux principales fonctionnalités.

### Marque Ta Page

#### **Authentification**

-   Inscription

#### Connexion

-   **Accueil**

#### Ma collection

-   Liste des livres

#### Détail d'un livre

-   Ajouter un livre

#### Modifier un livre

-   Supprimer un livre

#### Mes emprunts

-   Liste des emprunts

#### Détail d'un emprunt

-   Ajouter un emprunt

#### Modifier un emprunt

-   Enregistrer un retour

#### Notifications

-   Liste des alertes

#### Déconnexion

### 4.2. Plan de contenu

### Page d'inscription

Cette page permet à un nouvel utilisateur de créer son compte. Elle contient :

#### Une adresse e-mail.

-   Un mot de passe.

#### Une confirmation du mot de passe.

-   Un bouton d'inscription.

#### Un lien vers la page de connexion.

### Page de connexion

Cette page permet à un utilisateur existant d'accéder à son compte. Elle contient :

#### Une adresse e-mail.

-   Un mot de passe.

#### Un bouton de connexion.

-   Un lien vers la page d'inscription.

### Page d'accueil

Cette page constitue le point d'entrée de l'application après authentification. Elle contient :

#### Le nom et le logo de l'application.

-   Un accès à « Ma collection ».

#### Un accès à « Mes emprunts ».

-   Un accès aux notifications.

#### Un accès à la déconnexion.

### Page « Ma collection »

Cette page permet de consulter les livres possédés par l'utilisateur. Elle contient :

#### Une barre de recherche par titre ou auteur.

-   La liste des livres enregistrés.

#### Le titre et l'auteur de chaque livre.

-   Un bouton permettant d'ajouter un livre.

#### Un accès aux détails de chaque livre.

### Page de détail d'un livre

Cette page affiche les informations d'un livre :

#### Titre.

-   Auteur.

#### ISBN (facultatif).

-   Éditeur (facultatif).

#### Année de publication (facultative).

Elle propose également les actions suivantes :

#### Modifier le livre.

-   Supprimer le livre.

### Page d'ajout et de modification d'un livre

Cette page contient un formulaire permettant de renseigner ou de modifier les informations d'un livre. Les champs obligatoires sont le titre et l'auteur.

### Page « Mes emprunts »

Cette page permet de consulter les livres empruntés par l'utilisateur. Elle contient :

#### La liste des emprunts en cours.

-   Le titre du livre.

#### L'auteur.

-   La date d'emprunt.

#### La date prévue de retour.

-   Un accès aux détails de chaque emprunt.

#### Un bouton permettant d'ajouter un emprunt.

### Page d'ajout d'un emprunt

Cette page contient un formulaire indépendant de la collection personnelle. Les champs sont :

#### Titre du livre.

-   Auteur.

#### Date d'emprunt.

-   Date prévue de retour.

La date effective de retour sera renseignée automatiquement lorsque l'utilisateur enregistrera le retour du livre.

### Page de détail d'un emprunt

Cette page permet de consulter les informations d'un emprunt et de :

#### Modifier ses informations.

-   Enregistrer le retour du livre.

### Page des notifications

Cette page permet de consulter les alertes concernant les emprunts dont la date de retour approche. Chaque alerte doit identifier le livre concerné et indiquer sa date prévue de retour.

### 4.3. Flux de navigation

Les principaux parcours utilisateurs sont les suivants : 
**Parcours 1 -- Inscription et connexion** Lancement de l'application → Inscription ou Connexion → Accueil.  
**Parcours 2 -- Consulter sa collection** Accueil → Ma collection → Liste des livres → Sélection d'un livre → Détail.  
**Parcours 3 -- Ajouter un livre** Accueil → Ma collection → Ajouter un livre → Remplir le formulaire → Enregistrer → Retour à la collection.  
**Parcours 4 -- Modifier un livre** Accueil → Ma collection → Sélection d'un livre → Modifier → Enregistrer les modifications.     **Parcours 5 -- Supprimer un livre** Accueil → Ma collection → Sélection d'un livre → Supprimer → Confirmation.   
**Parcours 6 -- Ajouter un emprunt** Accueil → Mes emprunts → Ajouter un emprunt → Remplir le formulaire → Enregistrer → Retour aux emprunts.   
**Parcours 7 -- Enregistrer un retour** Accueil → Mes emprunts → Sélection d'un emprunt → Enregistrer le retour → Confirmation.  **Parcours 8 -- Consulter les notifications** Accueil → Notifications → Liste des alertes → Consultation d'une alerte.  

## 5. Description fonctionnelle

L'application repose sur quatre grands ensembles fonctionnels :

- 1. Authentification et gestion du compte.

- 2. Gestion de la collection personnelle.

- 3. Gestion des emprunts.

- 4. Gestion des notifications.

### 5.1. Description détaillée des fonctionnalités

## 1. Authentification :

-   Créer un compte

Un nouvel utilisateur peut créer un compte afin d'accéder aux fonctionnalités de l'application.

-   L'adresse e-mail est obligatoire.

-   Le mot de passe est obligatoire.

-   Une adresse e-mail ne peut être associée qu'à un seul compte.

-   Le mot de passe doit être stocké sous forme hachée.

#### Se connecter

Un utilisateur possédant déjà un compte peut se connecter à l'application.

-   L'adresse e-mail et le mot de passe sont obligatoires.

-   Les identifiants doivent être vérifiés par le backend.

-   Un message d'erreur doit être affiché en cas d'identifiants

incorrects.

-   Après authentification, l'utilisateur accède à son espace personnel.

#### Se déconnecter

L'utilisateur peut se déconnecter de son compte.

-   Le jeton d'authentification doit être supprimé côté client.

-   L'utilisateur doit être redirigé vers la page de connexion.

-   Les pages protégées ne doivent plus être accessibles sans

authentification valide.

## 2. Gestion de la collection personnelle.

-   Consulter sa collection

L'utilisateur peut consulter la liste des livres qu'il possède.

-   Seuls les livres appartenant à l'utilisateur connecté sont affichés.

-   Chaque livre possède un identifiant unique.

-   Un message est affiché si aucun livre n'est enregistré.

#### Consulter le détail d'un livre

L'utilisateur peut consulter les informations détaillées d'un livre de sa collection.

-   Les informations affichées correspondent au livre sélectionné.

-   L'utilisateur ne peut consulter que les livres de sa propre

collection.

#### Rechercher un livre

L'utilisateur peut rechercher un livre par titre ou par auteur.

-   La recherche peut porter sur une partie du titre ou du nom de

l'auteur.

-   Les résultats correspondent uniquement à sa collection.

-   Un message est affiché si aucun résultat ne correspond.

#### Ajouter un livre

L'utilisateur peut ajouter un livre à sa collection personnelle.

-   Le titre et l'auteur sont obligatoires.

-   Les autres informations sont facultatives.

-   Les champs obligatoires doivent être contrôlés.

-   Le livre est associé automatiquement à l'utilisateur connecté.

-   Le livre est enregistré dans la base de données.

#### Modifier un livre

L'utilisateur peut modifier les informations d'un livre existant.

-   Le formulaire est prérempli avec les informations existantes.

-   Le titre et l'auteur restent obligatoires.

-   Les modifications sont sauvegardées dans la base de données.

-   L'utilisateur ne peut modifier que ses propres livres.

#### Supprimer un livre

L'utilisateur peut supprimer un livre de sa collection.

-   Une confirmation est demandée avant la suppression.

-   Le livre est supprimé de la base de données.

-   Le livre ne figure plus dans la collection.

## 3. Gestion des emprunts.

#### Ajouter un emprunt

L'utilisateur peut enregistrer un emprunt indépendamment de sa collection personnelle.

-   Le titre du livre est obligatoire.

-   L'auteur est obligatoire.

-   La date d'emprunt est obligatoire.

-   La date prévue de retour est obligatoire.

-   La date prévue de retour doit être postérieure ou égale à la date

d'emprunt.

-   L'emprunt est associé automatiquement à l'utilisateur connecté.

#### Consulter ses emprunts

L'utilisateur peut consulter la liste de ses emprunts.

-   Seuls les emprunts de l'utilisateur connecté sont affichés.

-   Les emprunts en cours sont identifiables.

-   Le titre, l'auteur et la date prévue de retour sont affichés.

-   Un message est affiché si aucun emprunt n'est enregistré.

#### Consulter le détail d'un emprunt

L'utilisateur peut consulter les informations détaillées d'un emprunt.

-   Le titre, l'auteur et les différentes dates sont affichés.

-   Le statut de l'emprunt est visible.

-   L'utilisateur ne peut consulter que ses propres emprunts.

#### Modifier un emprunt

L'utilisateur peut modifier les informations d'un emprunt en cours.

-   Le formulaire est prérempli.

-   Les champs obligatoires sont contrôlés.

-   La date prévue de retour ne peut pas être antérieure à la date

d'emprunt.

-   L'utilisateur ne peut modifier que ses propres emprunts.

#### Enregistrer un retour

L'utilisateur peut indiquer qu'un livre emprunté a été rendu.

-   Seul un emprunt en cours peut être retourné.

-   Une confirmation est demandée.

-   La date effective de retour est enregistrée.

-   L'emprunt ne figure plus dans la liste des emprunts en cours.

## 4. Gestion des notifications.

#### Gérer les notifications

L'application doit permettre d'alerter l'utilisateur lorsqu'un emprunt approche de sa date de retour.

-   Une alerte est générée avant la date prévue de retour.

-   L'alerte identifie le livre concerné.

-   La date prévue de retour est affichée.

-   Les emprunts déjà retournés ne génèrent plus de nouvelles alertes.

-   Les alertes sont consultables depuis l'application.

Les besoins fonctionnels sont exprimés sous la forme de User Stories. Chaque User Story suit la structure : >**-*  En tant que**\[**acteur*\]**, je souhaite *\[**action*\]* afin de* >*   **\[**objectif*\]*.** **### Niveaux de priorité**

-   **Critique :** tâche essentielle à la réalisation du

projet. Sans elle, l'application ne peut pas remplir son objectif principal.

-   **Haute :** tâche dont dépend la réalisation d'une ou

plusieurs autres tâches. Elle doit être traitée tôt pour débloquer le reste du développement.

-   **Moyenne :** tâche à réaliser, mais qui peut être

développée indépendamment des autres fonctionnalités principales.

-   **Bas :** tâche optionnelle, à réaliser uniquement si le

temps le permet.

### 5.2. User Stories

### EPIC 1 — Authentification et gestion du compte    
| ID \| User Story \| Priorité \|  
\|---\|---\|---\|    
| US01 \| En tant que nouvel utilisateur, je souhaite créer un compte afin d'accéder à l'application. \| Critique \|  
| US02 \| En tant qu'utilisateur, je souhaite me connecter avec mon adresse e-mail et mon mot de passe afin d'accéder à mon espace personnel. \| Critique \|  
| US03 \| En tant qu'utilisateur, je souhaite me déconnecter afin de sécuriser mon compte. \| Moyenne \|  
| US04 \| En tant qu'utilisateur, je souhaite que mes données soient accessibles uniquement depuis mon compte afin de préserver leur confidentialité. \| Critique \| 

### EPIC 2 — Gestion de ma collection   
| ID \| User Story \| Priorité \|  
\|---\|---\|---\|  
| US05 \| En tant qu'utilisateur, je souhaite consulter ma collection afin de connaître les livres que je possède. \| Critique \|  
| US06 \| En tant qu'utilisateur, je souhaite consulter le détail d'un livre afin de retrouver ses informations. \| Moyenne \|  
| US07 \| En tant qu'utilisateur, je souhaite rechercher un livre par titre ou auteur afin de le retrouver rapidement. \| Moyenne \|    
| US08 \| En tant qu'utilisateur, je souhaite ajouter un livre à ma collection afin de compléter ma bibliothèque personnelle. \| Critique \|  
| US09 \| En tant qu'utilisateur, je souhaite modifier les informations d'un livre afin de corriger ou actualiser ses données. \| Moyenne \|  
| US10 \| En tant qu'utilisateur, je souhaite supprimer un livre afin de retirer un ouvrage de ma collection. \| Moyenne \|   

### EPIC 3 — Gestion de mes emprunts  
| ID \| User Story \| Priorité \|  
\|---\|---\|---\|  
| US11 \| En tant qu'utilisateur, je souhaite enregistrer un emprunt en renseignant les informations du livre et les dates afin de suivre mes prêts. \| Critique \|  
| US12 \| En tant qu'utilisateur, je souhaite consulter mes emprunts en cours afin de savoir quels livres je dois rendre. \| Critique \|  
| US13 \| En tant qu'utilisateur, je souhaite consulter le détail d'un emprunt afin de retrouver ses informations. \| Moyenne \|     | US14 \| En tant qu'utilisateur, je souhaite modifier les informations d'un emprunt afin de corriger une erreur ou actualiser sa date de retour. \| Bas \|  
| US15 \| En tant qu'utilisateur, je souhaite enregistrer le retour d'un livre afin de mettre à jour le statut de mon emprunt. \| Critique \|  
### EPIC 4 — Notifications   
| ID \| User Story \| Priorité \|  
\|---\|---\|---\|  
| US16 \| En tant qu'utilisateur, je souhaite recevoir une alerte avant la date prévue de retour afin de ne pas oublier de rendre un livre. \| Moyenne \|  
| US17 \| En tant qu'utilisateur, je souhaite consulter mes notifications afin de connaître les retours à venir. \| Moyenne \|    
## 6. Modèle de données prévisionnel

### 6.1. Présentation des entités

Le système reposera sur trois entités principales : `User`, `Book` et `Borrow`.

### Entité `User` (Utilisateur)  
| Attribut \| Type \| Description \|  
\|---\|---\|---\|  
| id \| Long \| Identifiant unique \|  
| email \| String \| Adresse e-mail \|  
| firstname \| String \| Prénom \|  
| lastname \| String \| Nom \|  
| password \| String \| Mot de passe haché \|  

### Entité `Book` (Livre)  
| Attribut \| Type \| Description \|  
\|---\|---\|---\|  
| id \| Long \| Identifiant unique \|  
| title \| String \| Titre du livre \|  
| author \| String \| Auteur \| 
| cover \| String \| Couverture facultatif \|  
| isbn \| String \| ISBN facultatif \|  
| publisher \| String \| Éditeur facultatif \|  
| publicationYear \| Integer \| Année de publication \|  
| userId \| Long \| Référence vers l'utilisateur \|  

### Entité `Borrowed` (Emprunt)  
| Attribut \| Type \| Description \|  
\|---\|---\|---\|  
| id \| Long \| Identifiant unique \|  
| title \| String \| Titre du livre \|  
| author \| String \| Auteur \|  
| borrowDate \| LocalDate \| Date d'emprunt \|  
| dueDate \| LocalDate \| Date prévue de retour \|  
| returnDate \| LocalDate \| Date effective de retour, facultative \|  
| status \| Enum \| `BORROWED` ou `RETURNED` \|  
| userId \| Long \| Référence vers l'utilisateur \|  

### 6.2. Relations entre les entités

Les relations sont les suivantes :

-   Un utilisateur peut posséder plusieurs livres.

-   Un utilisateur peut enregistrer plusieurs emprunts.

-   Chaque livre appartient à un seul utilisateur.

-   Chaque emprunt appartient à un seul utilisateur.

-   Les emprunts sont indépendants des livres de la collection

personnelle.

## 7. Architecture technique

### 7.1. Architecture générale

L'application reposera sur une architecture client-serveur composée de trois couches principales.

-   Frontend --- Flutter

Le frontend sera développé avec Flutter. Il assurera :

-   L'affichage des différentes pages.

-   La navigation entre les fonctionnalités.

-   La saisie et la validation des formulaires.

-   L'affichage des livres et des emprunts.

-   La communication avec le backend.

-   Backend --- Java / Spring Boot

Le backend sera développé avec Java et Spring Boot. Il assurera :

-   La gestion des utilisateurs.

-   L'authentification.

-   La gestion des livres.

-   La gestion des emprunts.

-   L'application des règles métier.

-   La communication avec la base de données.

-   La génération des alertes.

#### Base de données

Une base de données relationnelle sera utilisée pour stocker les utilisateurs, les livres et les emprunts. MariaDB a été choisi.

### 7.2. Communication entre les composants

Les échanges entre Flutter et Spring Boot se feront par l'intermédiaire d'une API REST utilisant le format JSON. Les communications seront sécurisées avec HTTPS/TLS dans l'environnement de déploiement.

### 7.3. Authentification, sécurité et portabilité

Sécurité :

-   Spring Security pour la protection des endpoints.

-   BCrypt pour le hachage des mots de passe.

-   JWT pour la gestion de l'authentification, si cette solution est

retenue.

-   Vérification de l'identité de l'utilisateur pour chaque opération

sur les livres et les emprunts.

-   HTTPS/TLS pour sécuriser les communications en production.

Docker :

#### Le projet a été conteneurisé sur Docker afin de permettre sa portabilité.
