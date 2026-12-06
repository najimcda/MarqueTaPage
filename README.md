# MarqueTaPage

Application de gestion de bibliothèque personnelle.

MarqueTaPage est une application permettant aux utilisateurs de gérer leur collection de livres, de suivre leurs emprunts et de consulter leurs notifications.

## 1. Technologies utilisées

Le projet repose sur trois composants principaux :

| Composant | Technologies |
|---|---|
| Frontend | Flutter / Dart |
| Backend | Spring Boot / Java 25 |
| Base de données | MariaDB 11.4 |
| Serveur Web | Caddy 2 |
| Conteneurisation | Docker / Docker Compose |
| Gestion des dépendances backend | Maven 3.9 |

L'application communique avec le backend au moyen d'une API REST.

Le backend assure notamment l'authentification des utilisateurs et la gestion des données. Chaque collection de livres est associée à son utilisateur.

## 2. Prérequis

Pour récupérer et lancer le projet, les outils suivants sont nécessaires :

- Git
- Docker et Docker Compose
- Flutter SDK (pour le développement local du frontend)
- Java 25 (pour le développement local du backend)
- IntelliJ IDEA (recommandé)
- Un navigateur compatible ou un émulateur Android

Pour vérifier l'installation de Flutter :

```bash
flutter doctor
```

Cette commande permet de vérifier la configuration de l'environnement Flutter et de détecter les éventuels éléments manquants.

**Remarque :** pour simplement construire et démarrer les conteneurs Docker, il n'est pas nécessaire d'installer séparément Java, Maven ou Flutter. Les environnements de compilation sont intégrés aux Dockerfiles du projet.

## 3. Récupération du projet

### Étape 1 : Cloner le repository

Cloner le repository sur votre machine en utilisant l'adresse HTTPS ou SSH :

```bash
git clone <adresseRepository>
```

Se placer ensuite dans le dossier du projet :

```bash
cd <nomDuRepository>
```

Basculer sur la branche principale de développement :

```bash
git checkout develop
```

Pour récupérer les dernières modifications :

```bash
git pull
```

## 4. Configuration de l'environnement

Depuis la racine du projet, créer un fichier `.env`.

Ce fichier contient les variables nécessaires au fonctionnement des différents services Docker :

```env
DB_PASSWORD=VotreMotDePasse
JWT_SECRET=VotreSecretJWTLongEtAleatoire
JWT_EXPIRATION=00000000

```

Description des variables :

| Variable | Description |
|---|---|
| `DB_PASSWORD` | Mot de passe de l'utilisateur MariaDB |
| `JWT_SECRET` | Clé secrète utilisée pour signer les tokens JWT |
| `JWT_EXPIRATION` | Temps d'expiration d'un token JWT |

Remplacer les valeurs d'exemple par des valeurs adaptées à votre environnement.
Le JWT Token expire sous 24h en mettant la bonne durée en millisecondes.

**Important :** le fichier `.env` contient des informations sensibles. Il ne doit pas être ajouté au repository Git.

Un fichier `.env.example` peut être fourni afin de présenter les variables nécessaires à la configuration sans exposer de véritables secrets.

## 5. Lancement du projet avec Docker

Le projet utilise Docker Compose pour construire et démarrer trois services :

- `db` : base de données MariaDB.
- `back` : API REST Spring Boot.
- `web` : application Flutter Web servie par Caddy.

### Étape 1 : Construire et démarrer les services

Depuis la racine du projet, exécuter :

```bash
docker compose up --build -d
```

Cette commande construit les images Docker du frontend et du backend, puis démarre les trois services en arrière-plan (-d : détaché).

Le backend dépend de la disponibilité de MariaDB. Docker attend que le contrôle de santé de la base de données soit positif avant de démarrer le backend.

### Étape 2 : Vérifier le démarrage

Pour vérifier l'état des conteneurs :

```bash
docker compose ps
```

Pour consulter les logs du backend :

```bash
docker compose logs -f back
```

Pour consulter les logs du frontend :

```bash
docker compose logs -f web
```

Pour consulter les logs de la base de données :

```bash
docker compose logs -f db
```

### Étape 3 : Accéder à l'application

Une fois les services démarrés :

| Service | Adresse |
|---|---|
| Frontend Flutter Web | http://localhost |
| Backend Spring Boot | http://localhost:8080 |
| Base MariaDB depuis la machine hôte | localhost:3308 |

Le frontend est servi par Caddy sur les ports 80 (HTTP) et 443 (HTTPS).

Le backend est accessible localement sur le port 8080.

La base de données utilise le port 3306 à l'intérieur du réseau Docker et le port 3308 depuis la machine hôte (Pour des raisons de port déjà présents pour des bases de données sur nos machines, sinon changez le port en 3306, le port de base de MariaDB).

### Étape 4 : Arrêter les services

Pour arrêter les conteneurs :

```bash
docker compose down
```

Les données de la base de données sont conservées dans le volume Docker `mariadb_data`. Elles restent donc disponibles lors d'un prochain démarrage.

**Attention :** la commande suivante supprime également les volumes et donc les données persistantes :

```bash
docker compose down -v
```

Ne l'utiliser que si vous souhaitez réinitialiser complètement l'environnement Docker.

## 6. Architecture Docker

Le projet utilise des Dockerfiles multi-stage pour limiter la taille des images finales.

### Frontend

Le Dockerfile du frontend effectue les opérations suivantes :

1. Utilisation d'une image Debian Bookworm Slim pour la compilation.
2. Installation de Flutter depuis sa branche stable.
3. Récupération des dépendances avec `flutter pub get`.
4. Compilation de l'application avec `flutter build web --release`.
5. Utilisation de Caddy 2 pour servir les fichiers compilés.

### Backend

Le Dockerfile du backend effectue les opérations suivantes :

1. Utilisation de Maven 3.9 avec Eclipse Temurin 25 pour la compilation.
2. Compilation du projet avec `mvn package -DskipTests`.
3. Copie du fichier JAR généré dans une image Eclipse Temurin 25 JRE.
4. Démarrage de l'application avec `java -jar app.jar`.

### Base de données

MariaDB 11.4 est utilisée pour stocker les données de l'application.

Un volume Docker nommé `mariadb_data` assure la persistance des données.

## 7. Configuration du serveur Web Caddy

Le fichier `Caddyfile`, situé dans le dossier du frontend, définit le fonctionnement du serveur Web.

Les requêtes commençant par `/api/` sont transmises au backend Spring Boot via le service Docker `back`, sur le port 8080.

Les autres requêtes permettent de servir les fichiers statiques de Flutter Web depuis le dossier `/srv`.

La configuration utilise la variable `SITE_ADDRESS` pour définir l'adresse du site.

Caddy peut gérer automatiquement les certificats HTTPS lorsque le projet est configuré avec un nom de domaine public et que les conditions nécessaires sont réunies.

## 8. Développement local avec IntelliJ IDEA

Il est possible de développer les différentes parties du projet directement depuis IntelliJ IDEA.

### Configuration du frontend Flutter

Pour bénéficier de l'autocomplétion, de l'analyse du code et du débogage Flutter/Dart, il faut installer Flutter localement.

Documentation officielle :

https://docs.flutter.dev/get-started/install

Dans IntelliJ IDEA, installer les plugins :

- Flutter
- Dart

Configurer ensuite le chemin du SDK Flutter dans :

`Settings > Languages & Frameworks > Flutter`

Renseigner le chemin vers le dossier racine du SDK Flutter.

Exemple :

```text
C:\src\flutter
```

Configurer le SDK Dart dans :

`Settings > Languages & Frameworks > Dart`

Le SDK Dart se trouve normalement dans :

```text
<chemin_flutter>/bin/cache/dart-sdk
```

### Installation des dépendances Flutter

Depuis le dossier `Frontend`, exécuter :

```bash
flutter pub get
```

Cette commande télécharge les dépendances nécessaires au fonctionnement du frontend.

### Lancer Flutter en local

Pour connaître les appareils et navigateurs disponibles :

```bash
flutter devices
```

Pour lancer l'application dans Google Chrome :

```bash
flutter run -d chrome
```

Pour lancer l'application sur un émulateur Android :

```bash
flutter run -d <nomEmulateur>
```

### Configuration de l'URL de l'API

L'application utilise une configuration différente selon la plateforme :

| Plateforme | URL de l'API |
|---|---|
| Flutter Web en local | `http://localhost:8080` |
| Émulateur Android | `http://10.0.2.2:8080` |

Cette distinction est nécessaire car l'émulateur Android utilise une adresse spécifique pour accéder aux services exécutés sur la machine hôte.

### Configuration du backend

Le backend se trouve dans le dossier `Backend`.

Pour travailler dessus avec IntelliJ IDEA :

1. Ouvrir le dossier `Backend`.
2. Vérifier que le fichier `pom.xml` est reconnu comme un projet Maven.
3. Si nécessaire, faire un clic droit sur `pom.xml`, puis sélectionner **Add as Maven Project**.
4. Laisser IntelliJ télécharger et synchroniser les dépendances Maven.

Java 25 doit être configuré comme SDK du projet (Ici, MicrosoftOpenSDK).

## 9. Structure générale du repository

Le repository est organisé autour de deux parties principales :

```text
MarqueTaPage/
│
├── Backend/
│   ├── src/
│   ├── pom.xml
│   └── Dockerfile
│
├── Frontend/
│   ├── lib/
│   ├── pubspec.yaml
│   ├── Dockerfile
│   └── Caddyfile
│
├── docker-compose.yml
├── .env
├── .env.example
└── README.md
```

Le dossier `Backend` contient l'API Spring Boot et sa logique métier.

Le dossier `Frontend` contient l'application Flutter et ses ressources.

Le fichier `docker-compose.yml` orchestre les différents services Docker.

Le fichier `.env` contient les variables de configuration locales.

## 10. Sécurité et bonnes pratiques

- Ne jamais versionner le fichier `.env`.
- Ne jamais publier le secret JWT.
- Utiliser des mots de passe adaptés à l'environnement.
- Ne pas supprimer les volumes Docker sans avoir vérifié les conséquences sur les données.
- Vérifier l'état des conteneurs et les logs en cas de problème de démarrage.

#### Sécurisation et stratégie de déploiement

L'application utilise une architecture composée d'un frontend Flutter, d'un backend Java Spring Boot et d'une base de données MariaDB.

Le projet est conteneurisé avec Docker afin de faciliter son installation et son exécution sur différents environnements.

Pour le déploiement en production, l'utilisation de **Caddy** est prévue en tant que reverse proxy. Il permettra notamment de gérer automatiquement les certificats TLS et de sécuriser les communications entre le frontend et l'API via HTTPS.

Cette configuration de production n'a pas encore été mise en œuvre ni testée. Les échanges HTTPS constituent donc une évolution prévue pour le déploiement final.

Des tests n'ont pas pu être mis en place, ni la CI/CD qui seraient également présente pour un déploiement.
