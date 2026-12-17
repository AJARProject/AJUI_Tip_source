# New AJUI_Tip

`New AJUI_Tip` ({ modèle }) → objet (`cs.AJUI_Tip.TipLegacy`)

API 1.8, conservée telle quelle. Renvoie un objet qui a les 54 fonctions 1.8 (`TipName`, `TargetName`, `TextLabel`, `TipPosition`, `BackgroundColor`, `CloseBoxDisplay`, `TimerFadeIn`, `Show`, `Hide`, `Export`...). Chaque fonction lit la valeur sans paramètre et l'écrit avec un paramètre.

Paramètre optionnel : un objet `{templateName; templatePath}` (modèle JSON 1.8), ou un autre objet `New AJUI_Tip` à copier.

```4d
$tip:=New AJUI_Tip
$tip.TipName("tipInfo")
$tip.TargetName("info")
$tip.TextLabel("Bonjour")
$tip.TipPosition("top")
$tip.Show()
```

La bulle 2.0 sous-jacente est dans `$tip.tip` (`cs.AJUI_Tip.Tip`). Nouveau code : préférez `cs.AJUI_Tip.Tip`.

1.8 API, unchanged: returns an object with all 54 1.8 functions. The underlying 2.0 tip is `$tip.tip`.
