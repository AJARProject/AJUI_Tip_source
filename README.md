# AJUI Tip 2.0

Composant 4D d'AJAR SA qui affiche des bulles d'aide (« tips ») à côté d'un objet de formulaire : 12 positions, flèche, thèmes, texte riche, icône, case de fermeture, boutons d'action, animations, visite guidée, mode aide, modèles JSON.

**4D 21 R4**, mode projet. Version **2.0.0** (`AJUI_Tip_info` renvoie `AJUI_Tip (v21 R4) : 2.0.0`). Licence MIT (`license`).
La 2.0 est une réécriture en classes. Le code écrit pour la 1.8 continue de fonctionner (voir « Migrer depuis 1.8 »).

[English version below](#ajui-tip-20-english)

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

## Les exemples (projet `Demo/AJUI_TipDemo`)

Ouvrez `Demo/AJUI_TipDemo/Project/AJUI_TipDemo.4DProject` (après avoir copié `environment4d.json.example` en `environment4d.json`). La fenêtre « AJUI_Tip 2.0 - exemples » s'ouvre au démarrage. Chaque exemple explique son code en bas de sa fenêtre (textes dans `Demo/AJUI_TipDemo/Resources/explain`).

| # | Formulaire | Ce qu'il montre | À utiliser pour |
| --- | --- | --- | --- |
| 1 | `Ex01_Minimal` | une bulle en 2 lignes, `show` / `hide` / `toggle` | l'aide d'un bouton |
| 2 | `Ex02_Styles` | 8 thèmes fournis, `style()` à plat, chaînage | habiller les bulles à votre charte |
| 3 | `Ex03_Positions` | 12 positions, flèche, `autoPosition` | les objets près d'un bord |
| 4 | `Ex04_RichContent` | titre, `<b> <i> <u> <br> <span style>`, icône, `maxWidth`, case de fermeture, actions + `on("action")` | confirmations, messages longs |
| 5 | `Ex05_Animations` | `fade`, `blink`, `jump`, `showFor` | attirer l'attention |
| 6 | `Ex06_ListboxORDA` | une bulle par ligne survolée, `at()`, texte construit par l'entité (`ProductEntity.tipText()`) | listes, tableaux de bord |
| 7 | `Ex07_Validation` | erreurs de saisie près des champs (`TipGroup`, `find`) | formulaires de saisie |
| 8 | `Ex08_Tour` | visite guidée `TipTour` (Précédent / Suivant / Terminer) | première utilisation d'un écran |
| 9 | `Ex09_HelpMode` | « mode aide » : toutes les bulles d'un coup | écrans complexes |
| 10 | `Ex10_Templates` | thème maison (`TipThemes`), modèles JSON `export` / `templateName` | style commun à toute l'application |
| 11 | `Ex11_Legacy` | API 1.8 (`New AJUI_Tip`) à côté de l'API 2.0 | migrer sans tout réécrire |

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

**Quick start**

1. Declare the component in the host `Project/Sources/dependencies.json`: `{"dependencies": {"AJUI_Tip": {"github": "AJARProject/AJUI_Tip_source"}}}` (or a local path through `environment4d.json`).
2. Add a subform object named `AJUI_Tip_sf` to the form: hidden, detail form `AJUI_Tip_container`, on page 1 and in front (last object).
3. `Form.tip:=cs.AJUI_Tip.Tip.new("btnSave"; "Saves the record")` in On Load, then `Form.tip.show()` / `Form.tip.hide()`.

**Examples**: open `Demo/AJUI_TipDemo` (copy `environment4d.json.example` to `environment4d.json` first). Eleven forms, from the minimal tip to an ORDA listbox, form validation, a guided tour (`TipTour`), a help mode (`TipGroup`), themes and templates, and the 1.8 API. Each form explains its code (in French) at the bottom of its window.

**API**: `cs.AJUI_Tip.Tip` (configured by object with flat keys, chainable: `configure`, `theme`, `style`, `position`, `at`, `withTitle`, `withIcon`, `withActions`, `fade`, `blink`, `jump`, `showFor`, `on`, `show`, `hide`, `toggle`, `render`, `svg`, `export`), `cs.AJUI_Tip.TipGroup`, `cs.AJUI_Tip.TipTour`, `cs.AJUI_Tip.TipThemes.me`. Shared methods are unchanged: `New AJUI_Tip` (1.8 API, all 54 functions), `AJUI_Tip`, `AJUI_Tip_info`, `AJUI_Tip_clearCache`, `AJUI_Tip_loadTemplates`.

**Breaking changes**: 4D SVG is no longer used; the host method `AJUI_Tip_getSubFormSize` is no longer created and host-form content is experimental and untested; no more workers or `Storage` (animations use the subform timer); the close box is now top-right; a missing `AJUI_Tip_sf` object throws a 4D error instead of an alert; `New AJUI_Tip` returns a class instance (read access to `global`, `text`... still works).

**Performance** (Mac mini, interpreted, 200 renders): plain tip 87–89 ms (1.8.1) vs 72–94 ms (2.0); with shadow, close box and curved arrow 147–155 ms vs 91–110 ms; cached re-render 7 ms.

**Tests**: `AJUI_Tip_unitTests` (36 checks, headless), `Demo_SelfTest` (13 checks in a real form) and `Demo_SmokeAll` (35 checks across the 11 examples, with screenshots). Clicks and hovers are simulated; a manual mouse test is still required.
