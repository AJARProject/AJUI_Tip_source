# AJUI_Tip_loadTemplates

*[Version française ci-dessous](#ajui_tip_loadtemplates-français)*

`AJUI_Tip_loadTemplates` ({ folderPath }) → Collection

Reads every JSON template (`.json`, subfolders included) in the host's `Resources/AJUI_Tip_Templates` folder, or in the folder passed as parameter (platform path, `#` prefix = host Resources folder). Returns a collection of `New AJUI_Tip` objects (1.8 API); the 2.0 tip of each one is in `.tip`.

A template is written with `$tip.export("name")` (2.0) or `$tip.Export("name")` (1.8).

---

## AJUI_Tip_loadTemplates (Français)

`AJUI_Tip_loadTemplates` ({ cheminDossier }) → Collection

Lit tous les modèles JSON (`.json`, sous-dossiers compris) du dossier `Resources/AJUI_Tip_Templates` de l'hôte, ou du dossier passé (chemin plateforme, préfixe `#` = dossier Resources de l'hôte). Renvoie une collection d'objets `New AJUI_Tip` (API 1.8) ; la bulle 2.0 de chacun est dans `.tip`.

Un modèle s'écrit avec `$tip.export("nom")` (2.0) ou `$tip.Export("nom")` (1.8).
