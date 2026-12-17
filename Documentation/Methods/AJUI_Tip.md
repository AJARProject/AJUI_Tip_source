# AJUI_Tip

`AJUI_Tip` → `4D.Class`

Renvoie la classe `cs.Tip` du composant. Depuis la 2.0, le plus simple est d'utiliser directement l'espace de noms : `cs.AJUI_Tip.Tip`.

```4d
var $tip : cs.AJUI_Tip.Tip
$tip:=AJUI_Tip.new("btnSave"; "Enregistre la fiche")   // = cs.AJUI_Tip.Tip.new(...)
$tip.theme("light").position("bottom").show()
```

Constructeur : `new("cible"; "texte")`, `new({configuration})` ou `new({templateName; templatePath})`. Fonctions : voir README, section « API ». Les fonctions 1.8 en minuscules (`name`, `position`, `padding`, `fontColor`...) existent toujours : sans paramètre elles lisent la valeur, avec paramètre elles l'écrivent et renvoient la bulle.

Returns the component's `cs.Tip` class (same as `cs.AJUI_Tip.Tip`).
