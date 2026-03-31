# trouver_l_artiste

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.


\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
    TROUVER_L_ARTICTE Version_1.0.0
\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# Membres de l'équipe
DANNON Mahugnon Nellys Keneth
MONLANDJO Géraldo
SOGNON Emile
# Thème
Jeu avec des artistes
Le joueur doit cliquer sur l’image du bon artiste pendant que l’échiquier affiche 9 artistes
dont 8 ne sont pas le bon artiste recherché.
# Façon dont on a travaillé
-On a creer un nouveau projet flutter, puis on c'est inspirer du code qu'on a écrire en classe
-Comme notre jeu est un jeu interactif, on a fait le choix de StatefulWidget pour notre conception
-Pour le menu de navigation on a opté pour un "bottomNavigationBar". La barre de navigation inférieure permet de naviguer vers: L'accueil (index 0); Le jeu (index 1); Contact (index 2); Infos (index 3)
-Pour la page Jeu, la classe Atiste permet de stocker le nom et l'image de l'artiste. Notre classe principale Jeu comporte plusieurs variables (score: variable qui stocke les points +5 pour une bonne réponse et -2 pour une erreur; message: au départ initialisé à aucune valeur " " prend les valeurs de Bravo ou Erreur,Veuillez réessayer selon le cas; artisteAtrouver: utiliser pour l'affichage du nom de l'artiste à utiliser; artistesAffichées: est une liste des artistes; positionCorrect : stocke la position de la bonne réponse)
-Le dossier assets creer permet de stocker les images des artistes
-On a creer une fonction nouveauJeu() qui aléatoirement mélange les artistes (artistes.shuffle()), sélectionne dans la liste des artistes les 9 artistes qui seront affichés sur les cartes et qui vide la variable message
-La fonction melangerCartes() mélange seulement les artistes sélectionnées pour la partie après une echec pour pouvoir augmenter la difficulté
-Les cartes sont centrées et limitées en largeur (maxWidth: 400px)
-Lors d'un clic sur une carte : Bonne réponse (Score +5 points, Affichage du message "Bravo!" en vert, Attente de 2 secondes, Lancement automatique d'une nouvelle manche avec la fonction nouveauJeu()) ; Mauvaise réponse (Score -2 points (minimum 0); Affichage du message "Erreur, veuillez réessayer" en rouge; Les cartes se réorganisent immédiatement avec melangerCartes(); L'artiste à trouver reste le même)
-Pour le son on a utiliser le package "audioplayers: ^5.0.0" qu'on a ajouté au pubspec.yaml et importé dans Jeu.dart
Les sons ont été pris sur Pixabay
Les images ont été prises sur Pinterest
# Les difficultés
-En utilisant le "bottomNavigationBar", on a vite compris qu'elle ne fonctionnait pas comme le "AppBar". Alors on a éffectuer quelque recherche qui nous a permis de comprendre comment l'utiliser dans notre code. On a quand meme rencontrer un problème pour atteindre les autres pages depuis le main.dart. On a alors eu recours à l'IA qui nous a proposer de creer un nouveau fichier centralisé pour l'export des packages (qui ne sont rien d'autres que les liens vers les autres pages )
-Erreur lors de la lecture des sons de victores et d'échecs (Erreur lors de la lecture du son de défaite: MissingPluginException(No implementation found for method create on channel xyz.luan/audioplayers))
Après nombreuses tentatives de résolution, l'erreur est devenu: Erreur lors de la lecture du son de victoire: NotSupportedError: The element has no supported sources.


# Améliorations futures auxquelles on pense
1- Difficulté
    -Ajouter une minuterie pour amener l'utilisateur à vite faire un choix
    -Ajouter une minuterie qui diminue lorsqu'il perd et augmente lorsqu'il gagne
2-Données
    -Intégration Base de données
3- Authentification utilisateur
    -Création de compte
    -Profil utilisateur avec avatar
4- Classement score en ligne
    -Affichage du joueur avec meilleur score
    -Sauvegarde de l'historique des parties
5-Formulire de contact
    -Intégration avec un service d'email réel
    -Message de confirmation après envoi
6-Système d'Audio
    -Musique de fond
    -Musique adaptée au style d'artiste
7-Gamification Avancée
    -Système de combos
    -Badges ou Achievements
    -Minuteur avec bonus de temps
8-Améliorations Visuelles
    -Animations lors des bonnes ou mauvaises réponses
    -Thème personnalisable (clair et sombre)
9-Accessibilité
    -Paramètres utilisateurs
10-Améliorations UX
    -Page d'accueil plus attractive
    -Tutoriel au premier lancement
    -Menu pause pendant le jeu
    -Option pour relancer une partie sans revenir au menu
\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
    TROUVER_L_ARTICTE Version_1.0.0
\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\









A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
