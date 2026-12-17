# AJUI_TipDemo — exemples AJUI_Tip 2.0

Projet hôte qui charge le composant depuis le dossier parent du dépôt.

1. Copier `environment4d.json.example` en `environment4d.json` (chemin `../..` = racine du dépôt AJUI_Tip ; ce fichier n'est pas versionné).
2. Ouvrir `Project/AJUI_TipDemo.4DProject` avec 4D 21 R4. Au démarrage, la fenêtre « AJUI_Tip 2.0 - exemples » liste les 11 exemples (`Demo_Start`).
3. Chaque exemple affiche l'explication de son code en bas de sa fenêtre (`Resources/explain/*.txt`).

Tests automatiques : `Demo_SelfTest` (13 contrôles) et `Demo_SmokeAll` (35 contrôles, captures dans `selftest/`). En ligne de commande : `--startup-method Demo_SelfTest_quit` ou `Demo_SmokeAll_quit` (quittent 4D à la fin, erreurs journalisées dans `SelfTest_errors.json` au lieu d'un dialogue).

L'exemple 6 utilise la table `Product` (créée et remplie au premier lancement par `Demo_seed`).

---

Host project for the AJUI_Tip 2.0 examples. Copy `environment4d.json.example` to `environment4d.json`, open the project with 4D 21 R4: the launcher lists the 11 examples, each one explains its code (in French) at the bottom of its window. Automated tests: `Demo_SelfTest`, `Demo_SmokeAll`.
