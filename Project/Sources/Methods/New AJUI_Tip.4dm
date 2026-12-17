//%attributes = {"invisible":true,"shared":true}
// ----------------------------------------------------
// Historique d'origine (AJAR) :
// User name (OS): gabriel inzirillo
// Date and time: 22.01.19, 13:29:32
// Réécriture 2.0 pour 4D 21 R4 : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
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
