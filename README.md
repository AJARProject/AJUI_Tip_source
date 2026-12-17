# AJUI Tip 2.0

*[Version française ci-dessous](#ajui-tip-20-français)*

4D component by AJAR SA that shows help bubbles ("tips") next to a form object: 12 positions, arrow, themes, rich text, icon, close box, action buttons, animations, guided tour, help mode, JSON templates.

**4D 21 R4**, project mode. Version **2.0.0** (`AJUI_Tip_info` returns `AJUI_Tip (v21 R4) : 2.0.0`). MIT license (`license`).
Version 2.0 is a class-based rewrite. Code written for 1.8 keeps working (see "Migrating from 1.8").

## Main changes in 2.0 (1.8 → 2.0, 4D 21 R4)

- **Class architecture.** The 88 internal (non-shared) 1.8 methods are replaced by 8 classes: `Tip`, `TipGroup`, `TipTour`, `TipThemes`, `TipLegacy`, and the internal classes `TipRenderer`, `TipFonts`, `TipRegistry`. From the host application, they are used through the `cs.AJUI_Tip` namespace: `cs.AJUI_Tip.Tip`, `cs.AJUI_Tip.TipGroup`, `cs.AJUI_Tip.TipTour`, `cs.AJUI_Tip.TipThemes.me`. `TipLegacy` is the object returned by `New AJUI_Tip`.
- **Fluent API.** Configuration by object with flat keys (`cs.AJUI_Tip.Tip.new({target: "email"; text: "Invalid address"; theme: "error"})`). Setting functions return the tip, so they can be chained: `cs.AJUI_Tip.Tip.new("b"; "x").theme("dark").position("right").show()`.
- **No more 4D SVG dependency.** `TipRenderer` writes the SVG directly (SVG text, then `SVG EXPORT TO PICTURE`), with a render cache. Straight and curved arrows (`arrowCurved`) are drawn by `TipRenderer.arrowSegments`. The component no longer declares any component (`Project/Sources/dependencies.json` is empty).
- **Animations with `SET TIMER`.** Animations run in the timer of the tip's subform. No more workers, `DELAY PROCESS` or `Storage`.
- **Built-in themes and JSON templates.** `cs.AJUI_Tip.TipThemes.me` provides 8 themes: `classic` (1.8 look), `light`, `dark`, `info`, `success`, `warning`, `error`, `modern`. Add a theme with `add(name; style)` and set the default theme with `setDefault(name)`. 1.8 JSON templates can still be read (`templateName`), and `$tip.export(name)` writes one.
- **1.8 backward compatibility.** `New AJUI_Tip` returns a `TipLegacy` that has the 54 1.8 functions, and the lowercase 1.8 functions of `cs.Tip` still exist. See "Migrating from 1.8" and example 11.
- **Localization in 5 languages.** The demo and the component are translated into English, French, German, Italian and Spanish (`Resources/{en,fr,de,it,es}.lproj/` of the component and of the demo). The guided tour labels (`TipTour`) come from the component's XLIFF files.
- **Project mode, interpreted.** The project is in 4D 21 R4 project mode (`compatibilityVersion` 2140). The component is used from its sources, interpreted; building a compiled component has not been tested (see "Building the component").
- **Repository.** Stronger `.gitignore` (data, caches, logs, user preferences, local settings, secrets). `Settings/directory.json`, a local file that contained a password hash, is no longer tracked by git; it remains in the history.

## Quick start in 2 minutes

1. **Declare the component** in the host application, `Project/Sources/dependencies.json`:
   ```json
   { "dependencies": { "AJUI_Tip": { "github": "AJARProject/AJUI_Tip_source" } } }
   ```
   or, for local sources (interpreted), `"AJUI_Tip": {}` plus an `environment4d.json` that gives the folder path (see `Demo/AJUI_TipDemo/environment4d.json.example`).
2. **Add a subform object named `AJUI_Tip_sf` to the form**: hidden, detail form `AJUI_Tip_container`, on page 1 and in front (last object). Tips are created at the same level and appear in front of the other objects. Copy it from a demo form.
3. **Write the code** (form method):
   ```4d
   : (FORM Event.code=On Load)
       Form.tip:=cs.AJUI_Tip.Tip.new("btnSave"; "Saves the record (Cmd+S)")
   : (FORM Event.code=On Mouse Enter)
       Form.tip.show()
   : (FORM Event.code=On Mouse Leave)
       Form.tip.hide()
   ```

## Getting started with the demo (`Demo/AJUI_TipDemo`)

**Requirement**: 4D 21 R4. The demo loads the component from the sources, at the root of the repository.

1. In `Demo/AJUI_TipDemo/`, copy `environment4d.json.example` to `environment4d.json`. This file gives the component path (`"AJUI_Tip": "../.."`); it is not versioned (ignored by `.gitignore`). The demo's `Project/Sources/dependencies.json` declares `"AJUI_Tip": {}`.
2. Open `Demo/AJUI_TipDemo/Project/AJUI_TipDemo.4DProject` with 4D 21 R4.
3. At startup, `onStartup` calls `Demo_Start`, which forces English (`SET DATABASE LOCALIZATION("en")`), fills the `Product` table of example 6 on first launch (`Demo_seed`) and opens the "AJUI_Tip 2.0 - examples" launcher (form `Demo`).

**The launcher** shows the 11 examples on the left, from the simplest to the most complex, and the "Automatic test (SelfTest)" button. On the right, under "Language", five buttons choose the language: English, Français, Deutsch, Italiano, Español. Hovering over an example button shows a tip that describes the example.

| # | Form | Button title (English at startup) | What it shows |
| --- | --- | --- | --- |
| 1 | `Ex01_Minimal` | 1. Minimal: a tip in 2 lines | a tip in 2 lines, `show` / `hide` / `toggle` |
| 2 | `Ex02_Styles` | 2. Style: themes and flat settings | the 8 built-in themes, flat `style()`, chaining |
| 3 | `Ex03_Positions` | 3. Positions, arrows and automatic fallback | 12 positions, arrow, `autoPosition` |
| 4 | `Ex04_RichContent` | 4. Rich content: title, tags, icon, width, actions | title, rich text, icon, `maxWidth`, close box, action buttons |
| 5 | `Ex05_Animations` | 5. Animations: fade, blink, jump, duration | `fade`, `blink`, `jump`, `showFor` |
| 6 | `Ex06_ListboxORDA` | 6. ORDA listbox: one tip per hovered row | one tip per hovered row, `at()`, text built by the entity (`ProductEntity.tipText()`) |
| 7 | `Ex07_Validation` | 7. Input validation: error messages next to the fields | input errors next to the fields (`TipGroup`, `find`) |
| 8 | `Ex08_Tour` | 8. Guided tour (TipTour) | guided tour `TipTour` (Previous / Next / Done) |
| 9 | `Ex09_HelpMode` | 9. Help mode: all tips at once (TipGroup) | "help mode": all tips at once |
| 10 | `Ex10_Templates` | 10. JSON templates and custom theme | custom theme (`TipThemes`), JSON templates `export` / `templateName` |
| 11 | `Ex11_Legacy` | 11. Existing 1.8 code: New AJUI_Tip | 1.8 API (`New AJUI_Tip`) next to the 2.0 API |

**Changing the language.** Clicking a language button calls `Demo_language`, which applies `SET DATABASE LOCALIZATION` to the demo and to the component for the session, then updates the labels of the launcher that is already displayed. Examples opened afterwards are shown in that language. At the next startup, the demo starts in English again.

**Explanation panel.** At the bottom of each example, a black panel in the Menlo font explains the code of the example. The text comes from `Resources/<language>.lproj/explain/<example>.txt` (`Localized document path`), falling back to `Resources/explain/<example>.txt` (English).

**Tests.**
- From the launcher: the "Automatic test (SelfTest)" button runs `Demo_SelfTest` (13 checks in a real form). Result: `SelfTest_result.json`.
- `Demo_SmokeAll` (35 checks, one script per example, screenshots in `selftest/`): result `Smoke_result.json`.
- From the command line: `--startup-method Demo_SelfTest_quit` or `Demo_SmokeAll_quit`.
- Component unit tests, without a form: run the `AJUI_Tip_unitTests` method in the `Project/AJUI_Tip.4DProject` project. Expected result: 36 checks passed, 0 failed, in `AJUI_Tip_unit_result.json` (`passed` = 36, `failed` = 0). From the command line (headless): `--startup-method AJUI_Tip_unitTests_quit`.

## API

The classes are published in the `cs.AJUI_Tip` namespace.

### `cs.AJUI_Tip.Tip`

Creation: `cs.AJUI_Tip.Tip.new("target"; "text")`, `cs.AJUI_Tip.Tip.new({...configuration...})`, or `cs.AJUI_Tip.Tip.new({templateName; templatePath})` (1.8 JSON template).

Flat configuration (`new({...})` or `configure({...})`): `target`, `text` (or `label`), `title`, `position`, `theme`, `style` (object), `arrow` (object), `closeBox`, `name`, `duration`, `maxWidth`, `autoPosition`, `fade` (boolean or ms), `placeholder`, `at` ({left; top; right; bottom}), `icon` (picture), `actions` (collection), `on` ({show; hide; close; action: Formula}). The objects of the 1.8 structure (`global`, `text`, `target`, `container`, `arrow`, `closeBox`, `animation`...) are also accepted.

| Function | Role |
| --- | --- |
| `show()` / `hide()` / `toggle()` / `showFor(ms)` / `destroy()` | show, hide |
| `configure(obj)` / `theme(name)` / `style(obj)` / `arrowStyle(obj)` | settings |
| `position(pos)` | `top-left` ... `right-bottom`, or `top` / `bottom` / `left` / `right` |
| `at(l; t; r; b)` | target a rectangle (listbox cell, picture area) |
| `withTitle(t)` / `withIcon(pict; size)` / `withActions(coll)` | content |
| `duration(ms)` / `fade(in; out; msIn; msOut)` / `blink(n; ms)` / `jump(n; offset; ms)` | animations |
| `autoPosition(bool)` / `placeholder(name)` | placement |
| `on(event; formula)` | `show`, `hide`, `close` (close box), `action` ($1 = id, $2 = tip) |
| `render()` / `svg()` / `toObject()` / `export(name; folder)` | picture, SVG, settings, JSON template |
| `isVisible`, `objectName`, `lastError` | computed properties |

All setting functions return the tip: `cs.AJUI_Tip.Tip.new("b"; "x").theme("dark").position("right").show()`.
The 55 lowercase 1.8 functions of `cs.Tip` (`name`, `padding`, `fontColor`, `tipDuration`...) still exist: without a parameter they read, with a parameter they write.

### Other classes

- `cs.AJUI_Tip.TipGroup.new(definitions; commonSettings)`: `showAll()`, `hideAll()`, `toggle()`, `theme(name)`, `add(def)`, `find(target)`.
- `cs.AJUI_Tip.TipTour.new(steps; options)`: `start()`, `next()`, `previous()`, `goTo(n)`, `stop()`, `onStep(f)`, `onEnd(f)`, `isRunning`. Step = `{target; title; text; position}`. Labels: `options.labels`.
- `cs.AJUI_Tip.TipThemes.me` (process singleton): `add(name; style)`, `get(name)`, `names()`, `setDefault(name)`. Built-in themes: `classic` (1.8 look), `light`, `dark`, `info`, `success`, `warning`, `error`, `modern`.

### Shared methods (unchanged)

`New AJUI_Tip` (1.8 API), `AJUI_Tip` (returns the `cs.Tip` class), `AJUI_Tip_info`, `AJUI_Tip_clearCache`, `AJUI_Tip_loadTemplates`. Reference pages: `Documentation/Methods`.

## Migrating from 1.8

1.8 code compiles and runs without changes: `New AJUI_Tip` returns a `TipLegacy` object that has the 54 1.8 functions (`TipName`, `TargetName`, `TextLabel`, `BackgroundColor`, `Show`, `Hide`, `Export`...). 1.8 JSON templates are read back as they are.

**Changes to be aware of**

- 4D SVG is no longer used or declared: the SVG is written directly. If the host uses 4D SVG for itself, it must declare it in its own `dependencies.json`.
- The host method `AJUI_Tip_getSubFormSize` is no longer created (no more `CONFIRM` or `METHOD SET CODE`). The "host form inside the tip" content (`content()` / `SubformName`) is **experimental and untested**: a component cannot use the host's project forms (4D documentation, "Components").
- No more workers or `Storage`: animations run in the subform timer (`SET TIMER`, 1/60 s step). `<>AJUI_Tip_Storage` and `Storage.AJUI_Tip_Storage` no longer exist.
- Rendering: same sizes as in 1.8; the close box is at the top right (bottom right in 1.8); the shadow uses a standard SVG filter.
- Missing subform object: explicit 4D error (`throw`, signature `AJTP`) instead of an `ALERT`.
- Duplicated objects are named `AJUI_Tip_sf_<name>` (1.8: `AJUI_Tip_sf_page<N>_<name>` on a page).
- `autoPosition` keeps the fallback position it found: call `position()` again before `show()` to start again from the intended position.
- `New AJUI_Tip` returns a class instance: reads such as `$tip.global.name` work, but `$tip.global:={...}` (replacing the whole object) is no longer possible; `JSON Stringify($tip)` no longer gives the settings, use `$tip.tip.toObject()`.
- The 88 internal (non-shared) methods have been replaced by the classes `Tip`, `TipRenderer`, `TipFonts`, `TipRegistry`, `TipThemes`, `TipGroup`, `TipTour`, `TipLegacy`.

## Performance (measured)

Mac mini, 4D 21 R4 (F0012140), interpreted, 200 renders of the same tip, 3 runs (17.12.2026):

| Measurement | 1.8.1 (`AJUI_Tip_drawTipbox` + 4D SVG) | 2.0 (`TipRenderer`) |
| --- | --- | --- |
| plain tip | 87 to 89 ms | 72 to 94 ms (comparable) |
| with shadow, close box, curved arrow | 147 to 155 ms | 91 to 110 ms (about -35 %) |
| same tip already rendered (cache) | no cache | 7 ms |

`FONT LIST` (called twice per render in 1.8) costs less than 1 ms for 200 calls: the font cache saves almost no time. Animations no longer start a worker; the first appearance no longer waits 2 ticks in a separate process (not timed).

## Tests

- Component: `AJUI_Tip_unitTests` (36 pure checks: rendering, positions, arrows, rich text, templates, 1.8 API, animations), run without an interface.
- Demo, in real forms: `Demo_SelfTest` (13 checks: display, fade, close box through the subform, tour, group, 1.8 API, error) and `Demo_SmokeAll` (35 checks, runs one script per example and saves screenshots in `selftest/`). Results: `SelfTest_result.json`, `Smoke_result.json`.
- Clicks and hovers are simulated (`EXECUTE METHOD IN SUBFORM`, direct calls): a real mouse test is still to be done (see the list in the PR).

## Building the component

`AJUI_Tip_buildComponent` (or Design > Build Application) with `Settings/buildApp.4DSettings`. Requires a 4D license (not the demo version).

---

# AJUI Tip 2.0 (Français)

Composant 4D d'AJAR SA qui affiche des bulles d'aide (« tips ») à côté d'un objet de formulaire : 12 positions, flèche, thèmes, texte riche, icône, case de fermeture, boutons d'action, animations, visite guidée, mode aide, modèles JSON.

**4D 21 R4**, mode projet. Version **2.0.0** (`AJUI_Tip_info` renvoie `AJUI_Tip (v21 R4) : 2.0.0`). Licence MIT (`license`).
La 2.0 est une réécriture en classes. Le code écrit pour la 1.8 continue de fonctionner (voir « Migrer depuis 1.8 »).

## Principaux changements de la 2.0 (1.8 → 2.0, 4D 21 R4)

- **Architecture en classes.** Les 88 méthodes internes (non partagées) de la 1.8 sont remplacées par 8 classes : `Tip`, `TipGroup`, `TipTour`, `TipThemes`, `TipLegacy`, et les classes internes `TipRenderer`, `TipFonts`, `TipRegistry`. Depuis l'application hôte, on les utilise dans l'espace de noms `cs.AJUI_Tip` : `cs.AJUI_Tip.Tip`, `cs.AJUI_Tip.TipGroup`, `cs.AJUI_Tip.TipTour`, `cs.AJUI_Tip.TipThemes.me`. `TipLegacy` est l'objet renvoyé par `New AJUI_Tip`.
- **API fluide.** Configuration par objet avec des clés à plat (`cs.AJUI_Tip.Tip.new({target: "email"; text: "Adresse invalide"; theme: "error"})`). Les fonctions de réglage renvoient la bulle, donc elles se chaînent : `cs.AJUI_Tip.Tip.new("b"; "x").theme("dark").position("right").show()`.
- **Plus de dépendance 4D SVG.** `TipRenderer` écrit le SVG directement (texte SVG, puis `SVG EXPORT TO PICTURE`), avec un cache de rendu. Les flèches droites et courbées (`arrowCurved`) sont dessinées par `TipRenderer.arrowSegments`. Le composant ne déclare plus aucun composant (`Project/Sources/dependencies.json` est vide).
- **Animations par `SET TIMER`.** Les animations tournent dans le minuteur du sous-formulaire de la bulle. Plus de workers, de `DELAY PROCESS` ni de `Storage`.
- **Thèmes intégrés et modèles JSON.** `cs.AJUI_Tip.TipThemes.me` fournit 8 thèmes : `classic` (aspect 1.8), `light`, `dark`, `info`, `success`, `warning`, `error`, `modern`. On ajoute un thème avec `add(nom; style)` et on fixe le thème par défaut avec `setDefault(nom)`. Les modèles JSON 1.8 restent lisibles (`templateName`), et `$tip.export(nom)` en écrit.
- **Compatibilité ascendante 1.8.** `New AJUI_Tip` renvoie un `TipLegacy` qui a les 54 fonctions 1.8, et les fonctions 1.8 en minuscules de `cs.Tip` existent toujours. Voir « Migrer depuis 1.8 » et l'exemple 11.
- **Localisation en 5 langues.** La démo et le composant sont traduits en anglais, français, allemand, italien et espagnol (`Resources/{en,fr,de,it,es}.lproj/` du composant et de la démo). Les libellés de la visite guidée (`TipTour`) viennent des fichiers XLIFF du composant.
- **Mode projet, interprété.** Le projet est en mode projet 4D 21 R4 (`compatibilityVersion` 2140). Le composant est utilisé depuis ses sources en interprété ; la construction d'un composant compilé n'a pas été testée (voir « Construire le composant »).
- **Dépôt.** `.gitignore` renforcé (données, caches, journaux, préférences utilisateur, réglages locaux, secrets). `Settings/directory.json`, un fichier local qui contenait un hash de mot de passe, n'est plus suivi par git ; il reste présent dans l'historique.

## Démarrage en 2 minutes

1. **Déclarer le composant** dans l'application hôte, `Project/Sources/dependencies.json` :
   ```json
   { "dependencies": { "AJUI_Tip": { "github": "AJARProject/AJUI_Tip_source" } } }
   ```
   ou, pour les sources locales (interprété), `"AJUI_Tip": {}` plus un `environment4d.json` qui donne le chemin du dossier (voir `Demo/AJUI_TipDemo/environment4d.json.example`).
2. **Ajouter au formulaire un objet sous-formulaire nommé `AJUI_Tip_sf`** : invisible, formulaire détaillé `AJUI_Tip_container`, sur la page 1 et au premier plan (dernier objet). Les bulles sont créées au même niveau et passent devant les autres objets. Copiez-le depuis un formulaire de la démo.
3. **Coder** (méthode formulaire) :
   ```4d
   : (FORM Event.code=On Load)
       Form.tip:=cs.AJUI_Tip.Tip.new("btnSave"; "Enregistre la fiche (Cmd+S)")
   : (FORM Event.code=On Mouse Enter)
       Form.tip.show()
   : (FORM Event.code=On Mouse Leave)
       Form.tip.hide()
   ```

## Prendre en main la démo (`Demo/AJUI_TipDemo`)

**Prérequis** : 4D 21 R4. La démo charge le composant depuis les sources, à la racine du dépôt.

1. Dans `Demo/AJUI_TipDemo/`, copiez `environment4d.json.example` en `environment4d.json`. Ce fichier donne le chemin du composant (`"AJUI_Tip": "../.."`) ; il n'est pas versionné (ignoré par `.gitignore`). `Project/Sources/dependencies.json` de la démo déclare `"AJUI_Tip": {}`.
2. Ouvrez `Demo/AJUI_TipDemo/Project/AJUI_TipDemo.4DProject` avec 4D 21 R4.
3. Au démarrage, `onStartup` appelle `Demo_Start`, qui force l'anglais (`SET DATABASE LOCALIZATION("en")`), remplit la table `Product` de l'exemple 6 au premier lancement (`Demo_seed`) et ouvre le lanceur « AJUI_Tip 2.0 - examples » (formulaire `Demo`).

**Le lanceur** affiche à gauche les 11 exemples, du plus simple au plus complexe, et le bouton « Automatic test (SelfTest) ». À droite, sous « Language », cinq boutons choisissent la langue : English, Français, Deutsch, Italiano, Español. Le survol d'un bouton d'exemple affiche une bulle qui décrit l'exemple.

| # | Formulaire | Titre du bouton (anglais au démarrage) | Ce qu'il montre |
| --- | --- | --- | --- |
| 1 | `Ex01_Minimal` | 1. Minimal: a tip in 2 lines | une bulle en 2 lignes, `show` / `hide` / `toggle` |
| 2 | `Ex02_Styles` | 2. Style: themes and flat settings | les 8 thèmes fournis, `style()` à plat, chaînage |
| 3 | `Ex03_Positions` | 3. Positions, arrows and automatic fallback | 12 positions, flèche, `autoPosition` |
| 4 | `Ex04_RichContent` | 4. Rich content: title, tags, icon, width, actions | titre, texte riche, icône, `maxWidth`, case de fermeture, boutons d'action |
| 5 | `Ex05_Animations` | 5. Animations: fade, blink, jump, duration | `fade`, `blink`, `jump`, `showFor` |
| 6 | `Ex06_ListboxORDA` | 6. ORDA listbox: one tip per hovered row | une bulle par ligne survolée, `at()`, texte construit par l'entité (`ProductEntity.tipText()`) |
| 7 | `Ex07_Validation` | 7. Input validation: error messages next to the fields | erreurs de saisie près des champs (`TipGroup`, `find`) |
| 8 | `Ex08_Tour` | 8. Guided tour (TipTour) | visite guidée `TipTour` (Précédent / Suivant / Terminer) |
| 9 | `Ex09_HelpMode` | 9. Help mode: all tips at once (TipGroup) | « mode aide » : toutes les bulles d'un coup |
| 10 | `Ex10_Templates` | 10. JSON templates and custom theme | thème maison (`TipThemes`), modèles JSON `export` / `templateName` |
| 11 | `Ex11_Legacy` | 11. Existing 1.8 code: New AJUI_Tip | API 1.8 (`New AJUI_Tip`) à côté de l'API 2.0 |

**Changer de langue.** Un clic sur un bouton de langue appelle `Demo_language`, qui applique `SET DATABASE LOCALIZATION` à la démo et au composant pour la session, puis met à jour les libellés du lanceur déjà affiché. Les exemples ouverts ensuite s'affichent dans cette langue. Au prochain démarrage, la démo repart en anglais.

**Encadré d'explication.** En bas de chaque exemple, un encadré noir en police Menlo explique le code de l'exemple. Le texte vient de `Resources/<langue>.lproj/explain/<exemple>.txt` (`Localized document path`), avec repli sur `Resources/explain/<exemple>.txt` (anglais).

**Tests.**
- Depuis le lanceur : le bouton « Automatic test (SelfTest) » lance `Demo_SelfTest` (13 contrôles dans un vrai formulaire). Résultat : `SelfTest_result.json`.
- `Demo_SmokeAll` (35 contrôles, un script par exemple, captures dans `selftest/`) : résultat `Smoke_result.json`.
- En ligne de commande : `--startup-method Demo_SelfTest_quit` ou `Demo_SmokeAll_quit`.
- Tests unitaires du composant, sans formulaire : exécutez la méthode `AJUI_Tip_unitTests` dans le projet `Project/AJUI_Tip.4DProject`. Résultat attendu : 36 contrôles réussis, 0 échec, dans `AJUI_Tip_unit_result.json` (`passed` = 36, `failed` = 0). En ligne de commande (headless) : `--startup-method AJUI_Tip_unitTests_quit`.

## API

Les classes sont publiées dans l'espace de noms `cs.AJUI_Tip`.

### `cs.AJUI_Tip.Tip`

Création : `cs.AJUI_Tip.Tip.new("cible"; "texte")`, `cs.AJUI_Tip.Tip.new({...configuration...})`, ou `cs.AJUI_Tip.Tip.new({templateName; templatePath})` (modèle JSON 1.8).

Configuration à plat (`new({...})` ou `configure({...})`) : `target`, `text` (ou `label`), `title`, `position`, `theme`, `style` (objet), `arrow` (objet), `closeBox`, `name`, `duration`, `maxWidth`, `autoPosition`, `fade` (booléen ou ms), `placeholder`, `at` ({left; top; right; bottom}), `icon` (image), `actions` (collection), `on` ({show; hide; close; action: Formula}). Les objets de la structure 1.8 (`global`, `text`, `target`, `container`, `arrow`, `closeBox`, `animation`...) sont aussi acceptés.

| Fonction | Rôle |
| --- | --- |
| `show()` / `hide()` / `toggle()` / `showFor(ms)` / `destroy()` | afficher, cacher |
| `configure(obj)` / `theme(nom)` / `style(obj)` / `arrowStyle(obj)` | réglages |
| `position(pos)` | `top-left` ... `right-bottom`, ou `top` / `bottom` / `left` / `right` |
| `at(l; t; r; b)` | viser un rectangle (cellule de listbox, zone d'image) |
| `withTitle(t)` / `withIcon(pict; taille)` / `withActions(coll)` | contenu |
| `duration(ms)` / `fade(in; out; msIn; msOut)` / `blink(n; ms)` / `jump(n; décalage; ms)` | animations |
| `autoPosition(bool)` / `placeholder(nom)` | placement |
| `on(événement; formula)` | `show`, `hide`, `close` (case), `action` ($1 = id, $2 = bulle) |
| `render()` / `svg()` / `toObject()` / `export(nom; dossier)` | image, SVG, réglages, modèle JSON |
| `isVisible`, `objectName`, `lastError` | propriétés calculées |

Toutes les fonctions de réglage renvoient la bulle : `cs.AJUI_Tip.Tip.new("b"; "x").theme("dark").position("right").show()`.
Les 55 fonctions 1.8 en minuscules de `cs.Tip` (`name`, `padding`, `fontColor`, `tipDuration`...) existent toujours : sans paramètre elles lisent, avec paramètre elles écrivent.

### Autres classes

- `cs.AJUI_Tip.TipGroup.new(définitions; réglagesCommuns)` : `showAll()`, `hideAll()`, `toggle()`, `theme(nom)`, `add(déf)`, `find(cible)`.
- `cs.AJUI_Tip.TipTour.new(étapes; options)` : `start()`, `next()`, `previous()`, `goTo(n)`, `stop()`, `onStep(f)`, `onEnd(f)`, `isRunning`. Étape = `{target; title; text; position}`. Libellés : `options.labels`.
- `cs.AJUI_Tip.TipThemes.me` (singleton de process) : `add(nom; style)`, `get(nom)`, `names()`, `setDefault(nom)`. Thèmes fournis : `classic` (aspect 1.8), `light`, `dark`, `info`, `success`, `warning`, `error`, `modern`.

### Méthodes partagées (inchangées)

`New AJUI_Tip` (API 1.8), `AJUI_Tip` (renvoie la classe `cs.Tip`), `AJUI_Tip_info`, `AJUI_Tip_clearCache`, `AJUI_Tip_loadTemplates`. Fiches : `Documentation/Methods`.

## Migrer depuis 1.8

Le code 1.8 compile et fonctionne sans changement : `New AJUI_Tip` renvoie un objet `TipLegacy` qui a les 54 fonctions 1.8 (`TipName`, `TargetName`, `TextLabel`, `BackgroundColor`, `Show`, `Hide`, `Export`...). Les modèles JSON 1.8 se relisent tels quels.

**Changements à connaître**

- 4D SVG n'est plus utilisé ni déclaré : le SVG est écrit directement. Si l'hôte utilise 4D SVG pour lui-même, il doit le déclarer dans son propre `dependencies.json`.
- La méthode hôte `AJUI_Tip_getSubFormSize` n'est plus créée (plus de `CONFIRM` ni de `METHOD SET CODE`). Le contenu « formulaire hôte dans la bulle » (`content()` / `SubformName`) est **expérimental et non testé** : un composant ne peut pas utiliser les formulaires projet de l'hôte (documentation 4D, « Components »).
- Plus de workers ni de `Storage` : les animations tournent dans le minuteur du sous-formulaire (`SET TIMER`, pas de 1/60 s). `<>AJUI_Tip_Storage` et `Storage.AJUI_Tip_Storage` n'existent plus.
- Rendu : mêmes tailles qu'en 1.8 ; la case de fermeture est en haut à droite (en bas à droite en 1.8) ; l'ombre utilise un filtre SVG standard.
- Objet sous-formulaire absent : erreur 4D explicite (`throw`, signature `AJTP`) au lieu d'une `ALERT`.
- Les objets dupliqués s'appellent `AJUI_Tip_sf_<nom>` (1.8 : `AJUI_Tip_sf_page<N>_<nom>` sur une page).
- `autoPosition` garde la position de repli trouvée : rappelez `position()` avant `show()` pour repartir de la position voulue.
- `New AJUI_Tip` renvoie une instance de classe : les lectures `$tip.global.name` fonctionnent, mais `$tip.global:={...}` (remplacer tout l'objet) n'est plus possible ; `JSON Stringify($tip)` ne donne plus les réglages, utilisez `$tip.tip.toObject()`.
- Les 88 méthodes internes (non partagées) ont été remplacées par les classes `Tip`, `TipRenderer`, `TipFonts`, `TipRegistry`, `TipThemes`, `TipGroup`, `TipTour`, `TipLegacy`.

## Performances (mesurées)

Mac mini, 4D 21 R4 (F0012140), interprété, 200 dessins de la même bulle, 3 lancements (17.12.2026) :

| Mesure | 1.8.1 (`AJUI_Tip_drawTipbox` + 4D SVG) | 2.0 (`TipRenderer`) |
| --- | --- | --- |
| bulle simple | 87 à 89 ms | 72 à 94 ms (comparable) |
| avec ombre, case de fermeture, flèche courbe | 147 à 155 ms | 91 à 110 ms (environ -35 %) |
| même bulle déjà dessinée (cache) | pas de cache | 7 ms |

`FONT LIST` (appelé 2 fois par dessin en 1.8) coûte moins d'1 ms pour 200 appels : le cache de polices n'apporte presque rien en temps. Les animations ne lancent plus de worker ; la première apparition n'attend plus 2 ticks dans un process séparé (non chronométré).

## Tests

- Composant : `AJUI_Tip_unitTests` (36 contrôles purs : rendu, positions, flèches, texte riche, modèles, API 1.8, animations), lancé sans interface.
- Démo, dans de vrais formulaires : `Demo_SelfTest` (13 contrôles : affichage, fondu, case de fermeture via le sous-formulaire, visite, groupe, API 1.8, erreur) et `Demo_SmokeAll` (35 contrôles, joue un script par exemple et enregistre des captures dans `selftest/`). Résultats : `SelfTest_result.json`, `Smoke_result.json`.
- Les clics et survols sont simulés (`EXECUTE METHOD IN SUBFORM`, appels directs) : un essai à la souris reste à faire (voir la liste dans la PR).

## Construire le composant

`AJUI_Tip_buildComponent` (ou Développement > Générer l'application) avec `Settings/buildApp.4DSettings`. Nécessite une licence 4D (pas la version de démonstration).
