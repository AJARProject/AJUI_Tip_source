# AJUI_Tip_loadTemplates

`AJUI_Tip_loadTemplates` ({ cheminDossier }) → Collection

Lit tous les modèles JSON (`.json`, sous-dossiers compris) du dossier `Resources/AJUI_Tip_Templates` de l'hôte, ou du dossier passé (chemin plateforme, préfixe `#` = dossier Resources de l'hôte). Renvoie une collection d'objets `New AJUI_Tip` (API 1.8) ; la bulle 2.0 de chacun est dans `.tip`.

Un modèle s'écrit avec `$tip.export("nom")` (2.0) ou `$tip.Export("nom")` (1.8).

Loads every JSON template of the host `Resources/AJUI_Tip_Templates` folder (or the given folder) and returns a collection of `New AJUI_Tip` objects.
