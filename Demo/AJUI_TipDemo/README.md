# AJUI_TipDemo — exemples AJUI_Tip 2.0

Projet hôte qui charge le composant depuis le dossier parent du dépôt. Prérequis : 4D 21 R4.

1. Copier `environment4d.json.example` en `environment4d.json` (chemin `../..` = racine du dépôt AJUI_Tip ; ce fichier n'est pas versionné).
2. Ouvrir `Project/AJUI_TipDemo.4DProject` avec 4D 21 R4. Au démarrage, `Demo_Start` force l'anglais (`SET DATABASE LOCALIZATION("en")`) et la fenêtre « AJUI_Tip 2.0 - examples » liste les 11 exemples, du plus simple au plus complexe.
3. Les boutons de langue du lanceur (English, Français, Deutsch, Italiano, Español) changent la langue de la démo et du composant pour la session (`Demo_language`). Au démarrage suivant, la démo repart en anglais.
4. Chaque exemple explique son code en bas de sa fenêtre, dans un encadré noir en police Menlo. Le texte est traduit dans les 5 langues (`Resources/<langue>.lproj/explain/*.txt`, repli sur `Resources/explain/*.txt` en anglais).

| # | Formulaire | Ce qu'il montre |
| --- | --- | --- |
| 1 | `Ex01_Minimal` | une bulle en 2 lignes |
| 2 | `Ex02_Styles` | les 8 thèmes fournis et un style personnalisé |
| 3 | `Ex03_Positions` | 12 positions, flèches, repli automatique (`autoPosition`) |
| 4 | `Ex04_RichContent` | titre, texte riche, icône, largeur, case de fermeture, boutons d'action |
| 5 | `Ex05_Animations` | fondu, clignotement, saut, durée |
| 6 | `Ex06_ListboxORDA` | une bulle par ligne survolée d'une listbox ORDA |
| 7 | `Ex07_Validation` | messages d'erreur près des champs |
| 8 | `Ex08_Tour` | visite guidée (`TipTour`) |
| 9 | `Ex09_HelpMode` | mode aide : toutes les bulles d'un coup (`TipGroup`) |
| 10 | `Ex10_Templates` | modèles JSON et thème maison |
| 11 | `Ex11_Legacy` | code 1.8 existant (`New AJUI_Tip`) à côté de l'API 2.0 |

Tests automatiques : le bouton « Automatic test (SelfTest) » du lanceur lance `Demo_SelfTest` (13 contrôles, résultat `SelfTest_result.json`). `Demo_SmokeAll` fait 35 contrôles, avec des captures dans `selftest/` (résultat `Smoke_result.json`). En ligne de commande : `--startup-method Demo_SelfTest_quit` ou `Demo_SmokeAll_quit` (quittent 4D à la fin, erreurs journalisées dans `SelfTest_errors.json` au lieu d'un dialogue). Les tests unitaires du composant (`AJUI_Tip_unitTests`, 36 contrôles attendus) se lancent depuis le projet `Project/AJUI_Tip.4DProject` à la racine du dépôt.

L'exemple 6 utilise la table `Product` (créée et remplie au premier lancement par `Demo_seed`).

Voir aussi le `README.md` à la racine du dépôt, section « Prendre en main la démo ».

---

Host project for the AJUI_Tip 2.0 examples (requires 4D 21 R4). Copy `environment4d.json.example` to `environment4d.json`, then open `Project/AJUI_TipDemo.4DProject`. At startup the demo is in English; the launcher lists the 11 examples, and its language buttons (English, Français, Deutsch, Italiano, Español) switch the language for the session. Each example explains its code at the bottom of its window, in a black box, translated into the 5 languages. Automated tests: the "Automatic test (SelfTest)" button runs `Demo_SelfTest` (13 checks); `Demo_SmokeAll` runs 35 checks.
