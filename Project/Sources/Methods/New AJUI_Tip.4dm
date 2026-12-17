//%attributes = {"invisible":true,"shared":true}
// New AJUI_Tip ( { $description } ) -> instance
//
// $description : (objet, optionnel) modèle 1.8 {templateName; templatePath} ou configuration 2.0
// Résultat : instance de TipLegacy (hérite de cs.Tip) avec les fonctions 1.8 à majuscules
// (TargetName, TipPosition, TextLabel, Show, Hide...).
//
// Nouveau code : préférer cs.AJUI_Tip.Tip.new(...).

#DECLARE($description : Object) : cs.TipLegacy

If (Count parameters>=1)
	return cs.TipLegacy.new($description)
End if 
return cs.TipLegacy.new()
