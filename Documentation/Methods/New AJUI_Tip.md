# New AJUI_Tip

*[Version française ci-dessous](#new-ajui_tip-français)*

`New AJUI_Tip` ({ template }) → object (`cs.AJUI_Tip.TipLegacy`)

1.8 API, kept as it is. Returns an object that has the 54 1.8 functions (`TipName`, `TargetName`, `TextLabel`, `TipPosition`, `BackgroundColor`, `CloseBoxDisplay`, `TimerFadeIn`, `Show`, `Hide`, `Export`...). Each function reads the value without a parameter and writes it with a parameter.

Optional parameter: an object `{templateName; templatePath}` (1.8 JSON template), or another `New AJUI_Tip` object to copy.

```4d
$tip:=New AJUI_Tip
$tip.TipName("tipInfo")
$tip.TargetName("info")
$tip.TextLabel("Hello")
$tip.TipPosition("top")
$tip.Show()
```

The underlying 2.0 tip is in `$tip.tip` (`cs.AJUI_Tip.Tip`). For new code, prefer `cs.AJUI_Tip.Tip`.

---

## New AJUI_Tip (Français)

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
