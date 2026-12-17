//%attributes = {"invisible":true,"shared":true}
// AJUI_Tip_clearCache ( )
//
// Cache toutes les bulles visibles du process et vide le cache des polices.
// En 1.8, cette méthode libérait <>AJUI_Tip_Storage ; en 2.0 aucune bulle cachée n'est retenue,
// l'appel n'est donc plus nécessaire pour éviter une fuite mémoire.

cs.TipRegistry.me.hideAll()
cs.TipFonts.me.clear()
