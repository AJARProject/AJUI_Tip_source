//%attributes = {"invisible":true,"shared":true}
// ----------------------------------------------------
// Historique d'origine (AJAR) :
// User name (OS): gabriel inzirillo
// Date and time: 10.07.19, 14:44:28
// Réécriture 2.0 pour 4D 21 R4 : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// AJUI_Tip_clearCache ( )
//
// Cache toutes les bulles visibles du process et vide le cache des polices.
// En 1.8, cette méthode libérait <>AJUI_Tip_Storage ; en 2.0 aucune bulle cachée n'est retenue,
// l'appel n'est donc plus nécessaire pour éviter une fuite mémoire.

cs.TipRegistry.me.hideAll()
cs.TipFonts.me.clear()
