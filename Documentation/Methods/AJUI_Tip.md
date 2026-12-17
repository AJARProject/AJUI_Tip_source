# AJUI_Tip

*[Version française ci-dessous](#ajui_tip-français)*

`AJUI_Tip` → `4D.Class`

Returns the component's `cs.Tip` class. Since 2.0, the simplest way is to use the namespace directly: `cs.AJUI_Tip.Tip`.

```4d
var $tip : cs.AJUI_Tip.Tip
$tip:=AJUI_Tip.new("btnSave"; "Saves the record")   // = cs.AJUI_Tip.Tip.new(...)
$tip.theme("light").position("bottom").show()
```

Constructor: `new("target"; "text")`, `new({configuration})` or `new({templateName; templatePath})`. Functions: see the README, "API" section. The lowercase 1.8 functions (`name`, `position`, `padding`, `fontColor`...) still exist: without a parameter they read the value, with a parameter they write it and return the tip.

---

## AJUI_Tip (Français)

`AJUI_Tip` → `4D.Class`

Renvoie la classe `cs.Tip` du composant. Depuis la 2.0, le plus simple est d'utiliser directement l'espace de noms : `cs.AJUI_Tip.Tip`.

```4d
var $tip : cs.AJUI_Tip.Tip
$tip:=AJUI_Tip.new("btnSave"; "Enregistre la fiche")   // = cs.AJUI_Tip.Tip.new(...)
$tip.theme("light").position("bottom").show()
```

Constructeur : `new("cible"; "texte")`, `new({configuration})` ou `new({templateName; templatePath})`. Fonctions : voir README, section « API ». Les fonctions 1.8 en minuscules (`name`, `position`, `padding`, `fontColor`...) existent toujours : sans paramètre elles lisent la valeur, avec paramètre elles l'écrivent et renvoient la bulle.
