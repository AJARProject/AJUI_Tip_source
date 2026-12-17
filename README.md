# AJUI Tip 2.0

Composant 4D d'AJAR SA qui affiche des bulles d'aide (« tips ») à côté d'un objet de formulaire : 12 positions, flèche, thèmes, texte riche, icône, case de fermeture, boutons d'action, animations, visite guidée, mode aide, modèles JSON.

**4D 21 R4**, mode projet. Version **2.0.0** (`AJUI_Tip_info` renvoie `AJUI_Tip (v21 R4) : 2.0.0`). Licence MIT (`license`).
La 2.0 est une réécriture en classes. Le code écrit pour la 1.8 continue de fonctionner (voir « Migrer depuis 1.8 »).

[English version below](#ajui-tip-20-english)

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

---

# AJUI Tip 2.0 (English)

4D component by AJAR SA that shows help bubbles ("tips") next to a form object: 12 positions, arrow, themes, rich text, icon, close box, action buttons, animations, guided tour, help mode, JSON templates. **4D 21 R4**, project mode, version **2.0.0**, MIT license. Version 2.0 is a class-based rewrite; 1.8 code keeps working.

**Main changes in 2.0 (1.8 → 2.0, 4D 21 R4)**

- **Class architecture**: the 88 internal 1.8 methods are replaced by 8 classes. From the host: `cs.AJUI_Tip.Tip`, `cs.AJUI_Tip.TipGroup`, `cs.AJUI_Tip.TipTour`, `cs.AJUI_Tip.TipThemes.me`; `TipLegacy` is returned by `New AJUI_Tip`. Internal classes: `TipRenderer`, `TipFonts`, `TipRegistry`.
- **Fluent API**: configuration by object with flat keys; setting functions return the tip and can be chained.
- **No more 4D SVG dependency**: `TipRenderer` writes the SVG text directly, with a render cache; straight and curved arrows (`arrowCurved`) are drawn by `TipRenderer.arrowSegments`. The component declares no dependency.
- **Animations with `SET TIMER`**: animations run in the timer of the tip subform; no more workers, `DELAY PROCESS` or `Storage`.
- **Built-in themes and JSON templates**: 8 themes (`classic` = 1.8 look, `light`, `dark`, `info`, `success`, `warning`, `error`, `modern`); 1.8 JSON templates are still read.
- **1.8 backward compatibility**: `New AJUI_Tip` returns a `TipLegacy` with the 54 1.8 functions.
- **Localization in 5 languages**: English, French, German, Italian, Spanish (`Resources/{en,fr,de,it,es}.lproj/`).
- **Project mode, interpreted**: 4D 21 R4 project mode; the component is used from its sources, interpreted. A compiled component build has not been tested.
- **Repository**: stronger `.gitignore`; `Settings/directory.json` (a local file that contained a password hash) is no longer tracked, but remains in the history.

**Quick start**

1. Declare the component in the host `Project/Sources/dependencies.json`: `{"dependencies": {"AJUI_Tip": {"github": "AJARProject/AJUI_Tip_source"}}}` (or a local path through `environment4d.json`).
2. Add a subform object named `AJUI_Tip_sf` to the form: hidden, detail form `AJUI_Tip_container`, on page 1 and in front (last object).
3. `Form.tip:=cs.AJUI_Tip.Tip.new("btnSave"; "Saves the record")` in On Load, then `Form.tip.show()` / `Form.tip.hide()`.

**Getting started with the demo (`Demo/AJUI_TipDemo`)**

Requires 4D 21 R4.

1. In `Demo/AJUI_TipDemo/`, copy `environment4d.json.example` to `environment4d.json` (component path `"../.."`; not versioned).
2. Open `Demo/AJUI_TipDemo/Project/AJUI_TipDemo.4DProject` with 4D 21 R4.
3. At startup, `Demo_Start` forces English (`SET DATABASE LOCALIZATION("en")`), seeds the `Product` table of example 6 on first launch, and opens the launcher "AJUI_Tip 2.0 - examples".

The launcher lists the 11 examples (Ex01 to Ex11, same order as the French table above) and the "Automatic test (SelfTest)" button. On the right, the "Language" buttons English, Français, Deutsch, Italiano, Español switch the language of the demo and the component for the session (`Demo_language`); the next startup is English again.

At the bottom of each example, a black box in Menlo explains its code, read from `Resources/<language>.lproj/explain/<example>.txt` (fallback: `Resources/explain/`, English).

Tests: the "Automatic test (SelfTest)" button runs `Demo_SelfTest` (13 checks, result `SelfTest_result.json`); `Demo_SmokeAll` runs 35 checks across the examples (`Smoke_result.json`). Component unit tests: run `AJUI_Tip_unitTests` in `Project/AJUI_Tip.4DProject`; expected result 36 passed, 0 failed in `AJUI_Tip_unit_result.json` (headless: `--startup-method AJUI_Tip_unitTests_quit`).


**API**: `cs.AJUI_Tip.Tip` (configured by object with flat keys, chainable: `configure`, `theme`, `style`, `position`, `at`, `withTitle`, `withIcon`, `withActions`, `fade`, `blink`, `jump`, `showFor`, `on`, `show`, `hide`, `toggle`, `render`, `svg`, `export`), `cs.AJUI_Tip.TipGroup`, `cs.AJUI_Tip.TipTour`, `cs.AJUI_Tip.TipThemes.me`. Shared methods are unchanged: `New AJUI_Tip` (1.8 API, all 54 functions), `AJUI_Tip`, `AJUI_Tip_info`, `AJUI_Tip_clearCache`, `AJUI_Tip_loadTemplates`.

**Breaking changes**: 4D SVG is no longer used; the host method `AJUI_Tip_getSubFormSize` is no longer created and host-form content is experimental and untested; no more workers or `Storage` (animations use the subform timer); the close box is now top-right; a missing `AJUI_Tip_sf` object throws a 4D error instead of an alert; `New AJUI_Tip` returns a class instance (read access to `global`, `text`... still works).

**Performance** (Mac mini, interpreted, 200 renders): plain tip 87–89 ms (1.8.1) vs 72–94 ms (2.0); with shadow, close box and curved arrow 147–155 ms vs 91–110 ms; cached re-render 7 ms.

**Tests**: `AJUI_Tip_unitTests` (36 checks, headless), `Demo_SelfTest` (13 checks in a real form) and `Demo_SmokeAll` (35 checks across the 11 examples, with screenshots). Clicks and hovers are simulated; a manual mouse test is still required.
