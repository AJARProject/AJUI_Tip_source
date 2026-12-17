# AJUI Tip 2.0 analysis and rewrite (4D 21 R4)

*[Version française ci-dessous](#analyse-et-réécriture-dajui-tip-20-4d-21-r4)*

Rewrite carried out on 17.12.2026 by Codesky (Grok Bot) for Maurice Inzirillo, starting from 1.8.1 (commit 99cb4b0). The analysis of the 1.8.0 migration follows below.

## Inventory of 1.8.1

- 95 project methods (5 shared), one `Tip` class (914 lines, accessors to the `AJUI_Tip_set*` methods), one form `AJUI_Tip_container`.
- `New AJUI_Tip` returns an object whose 54 members are `Formula`s pointing to methods (`AJUI_Tip_init_formulas`).
- Drawing: `AJUI_Tip_drawTipbox` (629 lines) through the 4D SVG component (hundreds of DOM calls per tip), `FONT LIST` called twice per render.
- Animations: one worker per animation (`CALL WORKER`, `DELAY PROCESS`, `CALL FORM`), shared state in `Storage.AJUI_Tip_Storage` and `<>AJUI_Tip_Storage`.

## Weaknesses found

- `<>AJUI_Tip_Storage` keeps every instance (never released).
- `AJUI_Tip_init_methods` creates a method in the host (`CONFIRM` + `METHOD SET CODE`): intrusive, impossible in compiled mode.
- First appearance: a process waits 2 ticks and then calls `CALL FORM` (display workaround).
- Mandatory 4D SVG dependency.
- Accessors with a double role depending on `Count parameters`, no configuration by object, no themes.
- Old commands or commands to avoid: `Copy parameters` (inherited), `DELAY PROCESS` to animate, `CONFIRM`/`ALERT` in a component, `METHOD SET CODE`, interprocess variables.

## Choices made for 2.0

| Topic | 1.8.1 | 2.0 |
| --- | --- | --- |
| API | methods + object of `Formula`s | classes in `cs.AJUI_Tip` (`component_classStore_name`), configuration by object, chaining |
| Drawing | 4D SVG (DOM) | SVG text written by `TipRenderer`, a single `DOM Parse XML variable` + `SVG EXPORT TO PICTURE`, render cache |
| Animations | workers + `Storage` | subform timer (`SET TIMER`, `On Timer`); the tip is the bound value of the subform (`OBJECT SET VALUE` → `On Bound Variable Change`) |
| Clicks inside the tip | object method | `SVG Find element ID by coordinates` then `CALL FORM` to the window (host form context) |
| Errors | `ALERT` | `throw` (signature `AJTP`), `Try`/`Catch` around the XML |
| Compatibility | — | `TipLegacy` (54 functions), 1.8 functions of `cs.Tip`, 1.8 JSON templates, 1.8 default values |
| ORDA | — | used where it helps: example 6 (entity class that provides the text, custom `EntitySelection`); the component itself has no data |

## Checks

Mac mini, 4D 21 R4 (F0012140), dated copy `~/Developer/Codesky/AJUI_Tip-2026-12-17/`:
- compilation of the component and of the demo: 0 errors, 0 warnings;
- `AJUI_Tip_unitTests`: 36/36;
- `Demo_SelfTest` (real form): 13/13;
- `Demo_SmokeAll` (11 examples): 35/35, screenshots in `selftest/`.

Not tested: real mouse clicks and hovers (simulated), Windows, "host form" content (`content()`), compiled component (demo license), 4D Server / client.

---

# AJUI Tip analysis (4D 21 R4 migration)

4D component by AJAR SA. Repository `AJARProject/AJUI_Tip_source`. MIT license, `license` file. Version after migration: **1.8.0** (4D 21 R4); `AJUI_Tip_info` returns `AJUI_Tip (v21 R4) : 1.8.0`. Before the migration, the version was `1.7.2+Build47`, built with 4D 19 R7 (commit c39c02c "Build 1.7.2 with 19 R7", existing tags `1.7.0` and `1.7.2+Build47`).

Done with Cursor / Grok Bot (Codesky) for Maurice Inzirillo.

## What the component does

AJUI Tip shows a help bubble next to a form object (the "target"). The bubble is drawn in SVG (4D SVG component) and then displayed either as a picture or in a duplicated subform (`AJUI_Tip_container`, `OBJECT DUPLICATE` + `OBJECT SET SUBFORM`).

The host creates an instance with `New AJUI_Tip` (an object whose members are `Formula`s pointing to the `AJUI_Tip_set*` methods, which act both as setter and getter depending on `Count parameters`), or with the `cs.Tip` class returned by `AJUI_Tip`. Instances are referenced in the interprocess variable `<>AJUI_Tip_Storage` and in `Storage.AJUI_Tip_Storage`. Animations (blink, jump, fade, duration) run in workers (`CALL WORKER`, `KILL WORKER`) and redraw the form through `CALL FORM`.

## Structure

| Location | Role |
| --- | --- |
| `Project/AJUI_Tip.4DProject` | Component project. Before migration: only the 4D comment. Now `compatibilityVersion` 2140 and `tokenizedText` false. |
| `Project/Sources/Methods` | 95 project methods. |
| `Project/Sources/Classes/Tip.4dm` | `Tip` class (setters/getters that call the `AJUI_Tip_set*` methods). |
| `Project/Sources/Forms` | `AJUI_Tip_container` (tip subform). The five `zz_*` test forms were removed (see Cleanup). |
| `Project/Sources/dependencies.json` | **New.** Declares 4D SVG (`github: 4d/4D-SVG`). |
| `Settings/buildApp.4DSettings` | **New.** Component build (`BuildComponent` True, name `AJUI_Tip`). The `.gitignore` ignored this file; the line was removed. |
| `Documentation/Methods` | Markdown reference pages of the 5 shared methods. |

## Shared API

Methods with `"shared":true`: `New AJUI_Tip`, `AJUI_Tip` (returns `cs.Tip`), `AJUI_Tip_info`, `AJUI_Tip_clearCache`, `AJUI_Tip_loadTemplates`. Names, attributes (`shared`, `invisible`) and behavior are unchanged.

## Dependencies

- **4D SVG**: `SVG_New`, `SVG_New_path`, `SVG_PATH_LINE_TO`, `SVG_PATH_CURVE`, `SVG_PATH_ARC`, `SVG_SET_OPACITY`, `SVG_New_textArea`, `SVG_Define_filter`, `SVG_Filter_*`, `SVG_Export_to_picture`, etc. In 4D 21 R4, without a declaration in `dependencies.json`, these calls do not compile. With the declaration, compilation succeeds, and a host that only declares AJUI_Tip receives 4D SVG automatically (verified: 4D SVG 21.10 downloaded from GitHub).
- **Plug-ins**: none.
- No tables.

## 4D 21 R4 migration

With `compatibilityVersion` 2140, the first compilation attempt produced 1,539 errors and 209 warnings: undeclared local variables, `$0`/`$1` parameters outside a prototype, obsolete `C_*` directives. Before that, with the old project file, compilation succeeded with 384 warnings.

What was done:

1. **Tokens removed.** The `:C` (commands) and `:K` (constants) suffixes were removed from the code (not from strings or comments), as in AJUI_Animate.
2. **`var`.** The directives `C_TEXT`, `C_LONGINT`, `C_REAL`, `C_OBJECT`, `C_BOOLEAN`, `C_COLLECTION`, `C_PICTURE`, `C_TIME` ([Variables](https://developer.4d.com/docs/21-R4/Concepts/variables)) are replaced by `var`. Undeclared local variables are typed with **the type the compiler already gave them** (compiler symbols, `generateSymbols` option of `Compile project`): for example, an undeclared numeric local variable stays `Real`. The compiled code therefore keeps the same types.
3. **`#DECLARE`.** In methods, `$1`, `$2`… become `$param1`, `$param2`… and `$0` becomes `$result` (or `$return` when `$result` already existed), declared by `#DECLARE(...) -> $result : Type` ([Parameters](https://developer.4d.com/docs/21-R4/Concepts/parameters)). `Count parameters` still counts the parameters actually passed: the setters/getters called through `Formula` (no parameter = read, with a parameter = write) keep their behavior.
4. **`Tip` class.** Parameters declared in the prototypes (`Function tipDuration($param1 : Real) -> $result : Real`, `Class constructor($param1 : Object)`). Properties declared ([Classes](https://developer.4d.com/docs/21-R4/Concepts/classes)): `property animation; arrow; closeBox; container; debug; global; pu; subForm; target; text : Object` and `property failImport : Boolean`.
5. **Interprocess variable.** `var` does not declare interprocess variables (Variables documentation). `C_OBJECT(<>AJUI_Tip_Storage)` is kept in `AJUI_Tip_init_attributes`, surrounded by `//%W-551.2` / `//%W+551.2` ([locally disabling a warning](https://developer.4d.com/docs/21-R4/Project/compiler)).
6. **Version.** `AJUI_Tip_info`: `"1.8.0"  // 22 Nov 2026 (4D 21 R4)`, return value `AJUI_Tip (v21 R4) : 1.8.0`. The `Documentation/Methods/AJUI_Tip_info.md` page is updated.
7. **Build.** `Settings/buildApp.4DSettings` added (same template as AJUI_Animate). `AJUI_BuildComponent` looked for `+Build` and `GMT` + CR in `AJUI_Tip_info` to increment the build number; with the new format it would have rewritten the method incorrectly. The increment is now only done if the old format is present; `BUILD APPLICATION` is still called on `Settings/buildApp.4DSettings`.

## Checks (Mac mini, 4D 21 R4 build 21R4.100185)

- `Compile project` (targets `x86_64_generic` and `arm64_macOS_lib`): **success, 0 errors, 0 warnings**.
- `BUILD APPLICATION`: OK=1, `AJUI_Tip.4dbase` with `AJUI_Tip.4DZ` and `Libraries/lib4d-arm64.dylib`, `codesign -v` valid.
- Test host project (compiled component declared in `dependencies.json`): loaded components `4D SVG` and `AJUI_Tip`; `AJUI_Tip_info` = `AJUI_Tip (v21 R4) : 1.8.0`; `New AJUI_Tip` creates the instance; `TipName`, `CornerRadius`, `TipPosition`, `TextLabel`, `TargetCoordinates` work for writing and reading.

## Risks and untested points

1. **Display not tested.** The test runs without an interface (`--headless`): `Show`, `Hide`, SVG drawing, animations and workers were not executed. Compilation guarantees types and calls, not rendering.
2. `This.failImport` in the `cs.Tip` constructor: fixed (see below).
3. `menus.json` no longer references `dial_AnotherTipLab` or `unit_EXECUTE_ALL` (fixed after the cleanup). The File/Edit menus 32000 and 32004 are still present but not linked to a menu bar. Menu bar 2 now only contains the Mode menu.


## failImport fix

In the `Tip` class constructor, `This.failImport` was read but never set: the result of `AJUI_Tip_templateImport` lives on `$template_obj.failImport` (`True` if the file is missing or empty, `False` if the import succeeded). The constructor now initializes `This.failImport` to `False`, then copies the flag from `$template_obj.failImport` (when a template is requested) before deciding whether to apply the template. Same meaning as `New AJUI_Tip`. The property was already declared: `property failImport : Boolean`.

## Cleanup

Unused files removed, each one checked as not referenced in the production sources (`Project/Sources`: methods, class, remaining forms, `menus.json`, `folders.json`, settings, `Settings/buildApp.4DSettings`, README):

- `Components/AJ_Tools_4D_Doc.4dbase` (13 files): old binary documentation component, never called. The two "TODO" comments that referred to it (`AJUI_Tip_objectToShared`, `AJUI_Tip_collectionToShared`) were removed; the methods remain.
- `Components/Cache` (2), `Logs/` (3), `Resources/Cache` (4), `Resources/Preferences` (2: old `Backup.xml` / `BuildApp.xml`; the current build setting is `Settings/buildApp.4DSettings`), `Project/DerivedData` (100: 19 R7 compiled code committed at the time).
- Test forms `zz_fakeCalendar`, `zz_subformContentTest`, `zz_test_GI`, `zz_test_GI_main`, `zz_test_Tip` (84 files): absent from `menus.json` and `folders.json`, not mentioned by the methods, the class or `AJUI_Tip_container`. They only referred to each other.
- `.gitignore`: `/Components/Cache/` and `/Resources/Cache/` added. `DerivedData`, `/Logs/*`, `userPreferences.*` and `.DS_Store` were already there.

Kept: `Settings/buildApp.4DSettings`, `Project/Sources/dependencies.json`, the `AJUI_Tip_container` form.

- `menus.json`: removed the leftover lab/test items "Another Tip Lab / Launch..." (`dial_AnotherTipLab`) and "Menu 4 / Item 1" (`unit_EXECUTE_ALL`), already missing at the first commit; the now-empty menus and their links in bars 2, 3 and 4 were dropped. Menu Bar #1 (File / Edit / Mode) is unchanged.

---

# Analyse et réécriture d'AJUI Tip 2.0 (4D 21 R4)

Réécriture réalisée le 17.12.2026 par Codesky (Grok Bot) pour Maurice Inzirillo, à partir de la 1.8.1 (commit 99cb4b0). L'analyse de la migration 1.8.0 suit plus bas.

## Inventaire de la 1.8.1

- 95 méthodes projet (5 partagées), une classe `Tip` (914 lignes, accesseurs vers les méthodes `AJUI_Tip_set*`), un formulaire `AJUI_Tip_container`.
- `New AJUI_Tip` renvoie un objet dont 54 membres sont des `Formula` vers des méthodes (`AJUI_Tip_init_formulas`).
- Dessin : `AJUI_Tip_drawTipbox` (629 lignes) via le composant 4D SVG (centaines d'appels DOM par bulle), `FONT LIST` appelé 2 fois par dessin.
- Animations : un worker par animation (`CALL WORKER`, `DELAY PROCESS`, `CALL FORM`), état partagé dans `Storage.AJUI_Tip_Storage` et `<>AJUI_Tip_Storage`.

## Points faibles relevés

- `<>AJUI_Tip_Storage` garde toutes les instances (jamais libérées).
- `AJUI_Tip_init_methods` crée une méthode dans l'hôte (`CONFIRM` + `METHOD SET CODE`) : intrusif, impossible en compilé.
- Première apparition : un process attend 2 ticks puis `CALL FORM` (contournement d'affichage).
- Dépendance 4D SVG obligatoire.
- Accesseurs à double rôle selon `Count parameters`, pas de configuration par objet, pas de thèmes.
- Commandes anciennes ou à éviter : `Copy parameters` (héritée), `DELAY PROCESS` pour animer, `CONFIRM`/`ALERT` dans un composant, `METHOD SET CODE`, variables interprocess.

## Choix de la 2.0

| Sujet | 1.8.1 | 2.0 |
| --- | --- | --- |
| API | méthodes + objet de `Formula` | classes dans `cs.AJUI_Tip` (`component_classStore_name`), configuration par objet, chaînage |
| Dessin | 4D SVG (DOM) | texte SVG écrit par `TipRenderer`, un seul `DOM Parse XML variable` + `SVG EXPORT TO PICTURE`, cache de rendu |
| Animations | workers + `Storage` | minuteur du sous-formulaire (`SET TIMER`, `On Timer`) ; la bulle est la valeur liée du sous-formulaire (`OBJECT SET VALUE` → `On Bound Variable Change`) |
| Clics dans la bulle | méthode d'objet | `SVG Find element ID by coordinates` puis `CALL FORM` vers la fenêtre (contexte du formulaire hôte) |
| Erreurs | `ALERT` | `throw` (signature `AJTP`), `Try`/`Catch` autour du XML |
| Compatibilité | — | `TipLegacy` (54 fonctions), fonctions 1.8 de `cs.Tip`, modèles JSON 1.8, valeurs par défaut 1.8 |
| ORDA | — | utilisé là où il sert : exemple 6 (classe d'entité qui fournit le texte, `EntitySelection` personnalisée) ; le composant lui-même n'a pas de données |

## Vérifications

Mac mini, 4D 21 R4 (F0012140), copie datée `~/Developer/Codesky/AJUI_Tip-2026-12-17/` :
- compilation du composant et de la démo : 0 erreur, 0 avertissement ;
- `AJUI_Tip_unitTests` : 36/36 ;
- `Demo_SelfTest` (formulaire réel) : 13/13 ;
- `Demo_SmokeAll` (11 exemples) : 35/35, captures dans `selftest/`.

Non testé : clics et survols réels à la souris (simulés), Windows, contenu « formulaire hôte » (`content()`), composant compilé (licence de démonstration), 4D Server / client.

---

# Analyse d'AJUI Tip (migration 4D 21 R4)

Composant 4D d'AJAR SA. Dépôt `AJARProject/AJUI_Tip_source`. Licence MIT, fichier `license`. Version après migration : **1.8.0** (4D 21 R4) ; `AJUI_Tip_info` renvoie `AJUI_Tip (v21 R4) : 1.8.0`. Avant la migration, la version était `1.7.2+Build47`, construite avec 4D 19 R7 (commit c39c02c « Build 1.7.2 with 19 R7 », tags existants `1.7.0` et `1.7.2+Build47`).

Réalisé avec Cursor / Grok Bot (Codesky) pour Maurice Inzirillo.

## Ce que fait le composant

AJUI Tip affiche une bulle d'aide à côté d'un objet de formulaire (la « cible »). La bulle est dessinée en SVG (composant 4D SVG) puis affichée soit comme image, soit dans un sous-formulaire dupliqué (`AJUI_Tip_container`, `OBJECT DUPLICATE` + `OBJECT SET SUBFORM`).

L'hôte crée une instance avec `New AJUI_Tip` (objet dont les membres sont des `Formula` vers les méthodes `AJUI_Tip_set*`, qui servent à la fois de setter et de getter selon `Count parameters`), ou avec la classe `cs.Tip` renvoyée par `AJUI_Tip`. Les instances sont référencées dans la variable interprocess `<>AJUI_Tip_Storage` et dans `Storage.AJUI_Tip_Storage`. Les animations (clignotement, saut, fondu, durée) tournent dans des workers (`CALL WORKER`, `KILL WORKER`) et redessinent le formulaire par `CALL FORM`.

## Structure

| Emplacement | Rôle |
| --- | --- |
| `Project/AJUI_Tip.4DProject` | Projet du composant. Avant migration : seulement le commentaire 4D. Maintenant `compatibilityVersion` 2140 et `tokenizedText` false. |
| `Project/Sources/Methods` | 95 méthodes projet. |
| `Project/Sources/Classes/Tip.4dm` | Classe `Tip` (setters/getters qui appellent les méthodes `AJUI_Tip_set*`). |
| `Project/Sources/Forms` | `AJUI_Tip_container` (sous-formulaire de la bulle). Les cinq formulaires de test `zz_*` ont été retirés (voir Nettoyage / Cleanup). |
| `Project/Sources/dependencies.json` | **Nouveau.** Déclare 4D SVG (`github: 4d/4D-SVG`). |
| `Settings/buildApp.4DSettings` | **Nouveau.** Construction du composant (`BuildComponent` True, nom `AJUI_Tip`). Le `.gitignore` ignorait ce fichier ; la ligne a été retirée. |
| `Documentation/Methods` | Fiches markdown des 5 méthodes partagées. |

## API partagée

Méthodes `"shared":true` : `New AJUI_Tip`, `AJUI_Tip` (renvoie `cs.Tip`), `AJUI_Tip_info`, `AJUI_Tip_clearCache`, `AJUI_Tip_loadTemplates`. Les noms, attributs (`shared`, `invisible`) et comportements sont inchangés.

## Dépendances

- **4D SVG** : `SVG_New`, `SVG_New_path`, `SVG_PATH_LINE_TO`, `SVG_PATH_CURVE`, `SVG_PATH_ARC`, `SVG_SET_OPACITY`, `SVG_New_textArea`, `SVG_Define_filter`, `SVG_Filter_*`, `SVG_Export_to_picture`, etc. En 4D 21 R4, sans déclaration dans `dependencies.json`, ces appels ne compilent pas. Avec la déclaration, la compilation passe, et un hôte qui ne déclare qu'AJUI_Tip reçoit 4D SVG automatiquement (vérifié : 4D SVG 21.10 téléchargé depuis GitHub).
- **Plugins** : aucun.
- Pas de tables.

## Migration 4D 21 R4

Avec `compatibilityVersion` 2140, le premier essai de compilation donnait 1 539 erreurs et 209 avertissements : locales non déclarées, paramètres `$0`/`$1` hors prototype, directives `C_*` obsolètes. Avant cela, avec l'ancien fichier projet, la compilation passait avec 384 avertissements.

Ce qui a été fait :

1. **Jetons retirés.** Les suffixes `:C` (commandes), `:K` (constantes) ont été retirés du code (pas des chaînes ni des commentaires), comme dans AJUI_Animate.
2. **`var`.** Les directives `C_TEXT`, `C_LONGINT`, `C_REAL`, `C_OBJECT`, `C_BOOLEAN`, `C_COLLECTION`, `C_PICTURE`, `C_TIME` ([Variables](https://developer.4d.com/docs/21-R4/Concepts/variables)) sont remplacées par `var`. Les locales non déclarées sont typées avec **le type que le compilateur leur donnait déjà** (symboles du compilateur, option `generateSymbols` de `Compile project`) : par exemple une locale numérique non déclarée reste `Real`. Le code compilé garde donc les mêmes types.
3. **`#DECLARE`.** Dans les méthodes, `$1`, `$2`… deviennent `$param1`, `$param2`… et `$0` devient `$result` (ou `$return` quand `$result` existait déjà), déclarés par `#DECLARE(...) -> $result : Type` ([Paramètres](https://developer.4d.com/docs/21-R4/Concepts/parameters)). `Count parameters` compte toujours les paramètres réellement passés : les setters/getters appelés par `Formula` (sans paramètre = lecture, avec paramètre = écriture) gardent leur comportement.
4. **Classe `Tip`.** Paramètres déclarés dans les prototypes (`Function tipDuration($param1 : Real) -> $result : Real`, `Class constructor($param1 : Object)`). Propriétés déclarées ([Classes](https://developer.4d.com/docs/21-R4/Concepts/classes)) : `property animation; arrow; closeBox; container; debug; global; pu; subForm; target; text : Object` et `property failImport : Boolean`.
5. **Variable interprocess.** `var` ne déclare pas les variables interprocess (doc Variables). `C_OBJECT(<>AJUI_Tip_Storage)` est conservé dans `AJUI_Tip_init_attributes`, entouré de `//%W-551.2` / `//%W+551.2` ([désactivation locale d'un avertissement](https://developer.4d.com/docs/21-R4/Project/compiler)).
6. **Version.** `AJUI_Tip_info` : `"1.8.0"  // 22 Nov 2026 (4D 21 R4)`, retour `AJUI_Tip (v21 R4) : 1.8.0`. La fiche `Documentation/Methods/AJUI_Tip_info.md` est mise à jour.
7. **Construction.** `Settings/buildApp.4DSettings` ajouté (même modèle qu'AJUI_Animate). `AJUI_BuildComponent` cherchait `+Build` et `GMT` + CR dans `AJUI_Tip_info` pour incrémenter le numéro de build ; avec le nouveau format il aurait réécrit la méthode de travers. L'incrément n'est plus fait que si l'ancien format est présent ; `BUILD APPLICATION` reste appelé sur `Settings/buildApp.4DSettings`.

## Vérifications (Mac mini, 4D 21 R4 build 21R4.100185)

- `Compile project` (cibles `x86_64_generic` et `arm64_macOS_lib`) : **succès, 0 erreur, 0 avertissement**.
- `BUILD APPLICATION` : OK=1, `AJUI_Tip.4dbase` avec `AJUI_Tip.4DZ` et `Libraries/lib4d-arm64.dylib`, `codesign -v` valide.
- Projet hôte de test (composant compilé déclaré dans `dependencies.json`) : composants chargés `4D SVG` et `AJUI_Tip` ; `AJUI_Tip_info` = `AJUI_Tip (v21 R4) : 1.8.0` ; `New AJUI_Tip` crée l'instance ; `TipName`, `CornerRadius`, `TipPosition`, `TextLabel`, `TargetCoordinates` fonctionnent en écriture et en lecture.

## Risques et points non testés

1. **Affichage non testé.** Le test tourne sans interface (`--headless`) : `Show`, `Hide`, le dessin SVG, les animations et les workers n'ont pas été exécutés. La compilation garantit les types et les appels, pas le rendu.
2. `This.failImport` dans le constructeur de `cs.Tip` : corrigé (voir ci-dessous).
3. `menus.json` ne référence plus `dial_AnotherTipLab` ni `unit_EXECUTE_ALL` (corrigé après le nettoyage). Les menus Fichier/Édition 32000 et 32004 restent présents mais non liés à une barre. La barre 2 ne contient plus que le menu Mode.


## Correction de failImport / failImport fix

**FR.** Dans le constructeur de la classe `Tip`, `This.failImport` était lu mais jamais renseigné : le résultat de `AJUI_Tip_templateImport` est dans `$template_obj.failImport` (`True` si le fichier est introuvable ou vide, `False` si l'import a réussi). Le constructeur initialise `This.failImport` à `False`, puis recopie le drapeau de `$template_obj.failImport` (si un modèle est demandé) avant de décider s'il l'applique. Même sémantique que `New AJUI_Tip`. La propriété était déjà déclarée : `property failImport : Boolean`.

**EN.** In the `Tip` class constructor, `This.failImport` was read but never set: the import result lives on `$template_obj.failImport` (`True` if the file is missing or empty, `False` on success). The constructor now initializes `This.failImport` to `False`, then copies the flag from `$template_obj.failImport` (when a template is requested) before applying the template. Same meaning as `New AJUI_Tip`. The property was already declared.

## Nettoyage / Cleanup

**FR.** Fichiers inutiles retirés, chacun vérifié comme non référencé dans les sources de production (`Project/Sources` : méthodes, classe, formulaires restants, `menus.json`, `folders.json`, réglages, `Settings/buildApp.4DSettings`, README) :

- `Components/AJ_Tools_4D_Doc.4dbase` (13 fichiers) : ancien composant binaire de documentation, jamais appelé. Les deux commentaires « TODO » qui y faisaient allusion (`AJUI_Tip_objectToShared`, `AJUI_Tip_collectionToShared`) ont été retirés ; les méthodes restent.
- `Components/Cache` (2), `Logs/` (3), `Resources/Cache` (4), `Resources/Preferences` (2 : anciens `Backup.xml` / `BuildApp.xml` ; le réglage de construction actuel est `Settings/buildApp.4DSettings`), `Project/DerivedData` (100 : code compilé 19 R7 commité à l'époque).
- Formulaires de test `zz_fakeCalendar`, `zz_subformContentTest`, `zz_test_GI`, `zz_test_GI_main`, `zz_test_Tip` (84 fichiers) : absents de `menus.json` et de `folders.json`, non cités par les méthodes, la classe ou `AJUI_Tip_container`. Ils ne se référaient qu'entre eux.
- `.gitignore` : ajout de `/Components/Cache/` et `/Resources/Cache/`. `DerivedData`, `/Logs/*`, `userPreferences.*` et `.DS_Store` y figuraient déjà.

Conservés : `Settings/buildApp.4DSettings`, `Project/Sources/dependencies.json`, le formulaire `AJUI_Tip_container`.

- `menus.json` : retrait des commandes de labo/test « Another Tip Lab / Launch... » (`dial_AnotherTipLab`) et « Menu 4 / Item 1 » (`unit_EXECUTE_ALL`), déjà orphelines au premier commit ; les menus devenus vides et leurs liens dans les barres 2, 3 et 4 ont été retirés. La barre 1 (Fichier / Édition / Mode) est inchangée.

**EN.** Unused files were removed after a reference check in production sources. The binary `AJ_Tools_4D_Doc` component (and the two TODO comments that mentioned AJ_Tools), generated caches, logs, the old `Resources/Preferences` build/backup XML, committed 19 R7 `Project/DerivedData`, and the unreferenced `zz_*` test forms are gone. Cache folders were added to `.gitignore`. `Settings/buildApp.4DSettings` and `dependencies.json` are unchanged.

- `menus.json`: removed the leftover lab/test items "Another Tip Lab / Launch..." (`dial_AnotherTipLab`) and "Menu 4 / Item 1" (`unit_EXECUTE_ALL`), already missing at the first commit; the now-empty menus and their links in bars 2, 3 and 4 were dropped. Menu Bar #1 (File / Edit / Mode) is unchanged.
