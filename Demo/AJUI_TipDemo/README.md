# AJUI_TipDemo — AJUI_Tip 2.0 Examples

*[Version française ci-dessous](#ajui_tipdemo--exemples-ajui_tip-20)*

Host project that loads the **AJUI_Tip 2.0** component directly from the parent folder of this repository.

- **Requirement:** 4D 21 R4 (works in interpreted mode, no `4D SVG` dependency).

## Quick start

1. Copy `environment4d.json.example` to `environment4d.json` (its `../..` path points to the root of the `AJUI_Tip` repository; this file is ignored by Git).
2. Open `Project/AJUI_TipDemo.4DProject` with **4D 21 R4**.
3. At startup, `Demo_Start` sets the session language to English (`SET DATABASE LOCALIZATION("en")`) and opens the **"AJUI_Tip 2.0 - examples"** launcher listing the 11 examples from simplest to most advanced.
4. Use the language buttons in the launcher (**English, Français, Deutsch, Italiano, Español**) to switch both the demo and the component language for the current session (`Demo_language`). On the next launch, the demo starts in English again.
5. Each example displays an explanation and code snippet at the bottom of its window in a black Menlo-font panel, translated into all 5 languages (`Resources/<lang>.lproj/explain/*.txt`, falling back to `Resources/explain/*.txt` in English).

## Included examples

| # | Form | What it demonstrates |
| --- | --- | --- |
| 1 | `Ex01_Minimal` | A tooltip in 2 lines of code |
| 2 | `Ex02_Styles` | The 8 built-in themes and a custom style |
| 3 | `Ex03_Positions` | 12 positions, straight/curved arrows, automatic fallback (`autoPosition`) |
| 4 | `Ex04_RichContent` | Title, rich text, icon, width, close box, action buttons |
| 5 | `Ex05_Animations` | Fade, blink, bounce, duration (`SET TIMER`) |
| 6 | `Ex06_ListboxORDA` | Hover tooltip per row in an ORDA listbox |
| 7 | `Ex07_Validation` | Validation error tips next to input fields |
| 8 | `Ex08_Tour` | Guided tour (`TipTour`) |
| 9 | `Ex09_HelpMode` | Help mode: show all tips at once (`TipGroup`) |
| 10 | `Ex10_Templates` | JSON templates and custom theme |
| 11 | `Ex11_Legacy` | Existing 1.8 code (`New AJUI_Tip`) side-by-side with the 2.0 class API |

> Example 6 uses the `Product` table, automatically created and seeded on first launch by `Demo_seed`.

## Automated tests

- **Self-test (13 checks):** click **"Automatic test (SelfTest)"** in the launcher to run `Demo_SelfTest` (writes `SelfTest_result.json`).
- **Smoke test (35 checks):** run `Demo_SmokeAll` (writes `Smoke_result.json` and screenshots in `selftest/`).
- **Command-line mode:** launch 4D with `--startup-method Demo_SelfTest_quit` or `--startup-method Demo_SmokeAll_quit` to run headless/unattended and quit automatically (errors are logged to `SelfTest_errors.json` instead of showing a dialog).
- **Component unit tests (36 checks):** run `AJUI_Tip_unitTests` from the component project `Project/AJUI_Tip.4DProject` at the root of the repository.

See also the root [`README.md`](../../README.md) (*Getting started with the demo*).

---

# AJUI_TipDemo — Exemples AJUI_Tip 2.0

Projet hôte qui charge le composant **AJUI_Tip 2.0** directement depuis le dossier parent du dépôt.

- **Prérequis :** 4D 21 R4 (fonctionne en mode interprété, sans dépendance `4D SVG`).

## Démarrage rapide

1. Copier `environment4d.json.example` en `environment4d.json` (le chemin `../..` pointe vers la racine du dépôt `AJUI_Tip` ; ce fichier n'est pas versionné).
2. Ouvrir `Project/AJUI_TipDemo.4DProject` avec **4D 21 R4**.
3. Au démarrage, `Demo_Start` force l'anglais (`SET DATABASE LOCALIZATION("en")`) et ouvre le lanceur **« AJUI_Tip 2.0 - examples »** qui liste les 11 exemples, du plus simple au plus complet.
4. Les boutons de langue du lanceur (**English, Français, Deutsch, Italiano, Español**) changent la langue de la démo et du composant pour la session en cours (`Demo_language`). Au démarrage suivant, la démo repart en anglais.
5. Chaque exemple affiche son code et ses explications en bas de sa fenêtre, dans un encadré noir en police Menlo, traduit dans les 5 langues (`Resources/<lang>.lproj/explain/*.txt`, avec repli sur `Resources/explain/*.txt` en anglais).

## Les 11 exemples

| # | Formulaire | Ce qu'il montre |
| --- | --- | --- |
| 1 | `Ex01_Minimal` | Une bulle en 2 lignes de code |
| 2 | `Ex02_Styles` | Les 8 thèmes fournis et un style personnalisé |
| 3 | `Ex03_Positions` | 12 positions, flèches droites/courbées, repli automatique (`autoPosition`) |
| 4 | `Ex04_RichContent` | Titre, texte riche, icône, largeur, case de fermeture, boutons d'action |
| 5 | `Ex05_Animations` | Fondu, clignotement, saut, durée (`SET TIMER`) |
| 6 | `Ex06_ListboxORDA` | Une bulle par ligne survolée dans une listbox ORDA |
| 7 | `Ex07_Validation` | Messages de validation près des champs de saisie |
| 8 | `Ex08_Tour` | Visite guidée (`TipTour`) |
| 9 | `Ex09_HelpMode` | Mode aide : afficher toutes les bulles d'un coup (`TipGroup`) |
| 10 | `Ex10_Templates` | Modèles JSON et thème maison |
| 11 | `Ex11_Legacy` | Code 1.8 existant (`New AJUI_Tip`) à côté de l'API classes 2.0 |

> L'exemple 6 utilise la table `Product`, créée et remplie automatiquement au premier lancement par `Demo_seed`.

## Tests automatiques

- **Auto-test (13 contrôles) :** le bouton **« Automatic test (SelfTest) »** du lanceur exécute `Demo_SelfTest` (résultat dans `SelfTest_result.json`).
- **Smoke test (35 contrôles) :** exécuter `Demo_SmokeAll` (résultat dans `Smoke_result.json` et captures dans `selftest/`).
- **Ligne de commande :** lancer 4D avec `--startup-method Demo_SelfTest_quit` ou `--startup-method Demo_SmokeAll_quit` pour quitter 4D automatiquement en fin de test (les erreurs sont journalisées dans `SelfTest_errors.json` au lieu d'ouvrir un dialogue).
- **Tests unitaires du composant (36 contrôles) :** exécuter `AJUI_Tip_unitTests` depuis le projet `Project/AJUI_Tip.4DProject` à la racine du dépôt.

Voir aussi le [`README.md`](../../README.md) à la racine du dépôt (section *Prendre en main la démo*).
