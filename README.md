# MarqueTaPage
Application de gestion de bibliothèque

## Lancement du projet :
### Étape 1 : Cloner le repository et lancer le projet avec Docker :
    
- Cloner le repository sur votre machine avec la commande ```git clone <adresseRepository>``` en passant soit par https soit par ssh.
    
Une fois fait, passer sur la branche develop grâce à la commande ```git checkout develop```. Si jamais vous n'avez pas les dernières modifications, n'hésitez pas à faire un ```git pull```.

- Depuis la racine du projet, créer un fichier .env avec une variable liée à la base de données : 
```DB_PASSWORD=changez-moi```
Remplacez le changez-moi par un mot de passe pour la base de données.

Dans un terminal toujours à la racine du projet, lancer le build du docker grâce à un ```docker compose up -- build -d``` (si vous souhaitez le détacher et qu'il tourne en tâche de fond).

Laissez le build se faire et normalement, si tout va bien, vous pourrez accéder au projet avec le frontend en Flutter et le backend en SpringBoot.

- Si jamais, votre fichier pom.xml ne charge pas comme il faut, si vous êtes sur IntelliJ, vous pouvez faire clic droit, et cliquer sur "add as Maven Project" et cela devrait recharger les dépendances.

En ce qui concerne la partie Flutter, on peut utiliser ```flutter doctor```. Il nous dira si tout est bon pour pouvoir lancer le projet. On peut installer les dépendances grâce à la commande ```flutter pub get```.


### Développement avec IntelliJ

Pour bénéficier de l'autocomplétion, de l'analyse du code et du débogage Flutter/Dart, il faut installer Flutter localement.

Installation : https://docs.flutter.dev/get-started/install

Configurer ensuite le chemin du SDK Flutter dans :

Settings > Languages & Frameworks > Flutter

Mettez votre chemin d'accès, mais le SDK est normalement ici : \flutter\bin

Configurer ensuite le chemin du SDK de Dart dans :

Settings > Languages & Frameworks > Dart

Mettez votre chemin d'accès, mais le SDK est normalement ici : flutter\flutter\bin\cache\dart-sdk

### Étape 2 : Lancer l'application (toujours en partie développement):

Vous pouvez connaître les différents navigateurs ou émulateurs compatibles avec la commande : ```flutter devices```

Pour lancer Flutter sur un navigateur tel que Chrome, il suffit d'utiliser la commande suivante : ```flutter run -d chrome```.
Si vous avez un émulateur Android vous pouvez le lancer avec ```flutter run -d <nomEmulateur>```.
