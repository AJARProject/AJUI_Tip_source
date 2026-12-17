//%attributes = {"invisible":true,"shared":true}
// AJUI_Tip ( ) -> cs.Tip
//
// Renvoie la classe Tip du composant (compatibilité 1.8).
// En 2.0, la classe est aussi exposée directement : cs.AJUI_Tip.Tip (espace de noms du composant).
//
//   var $tip:=AJUI_Tip.new("btnOK"; "Valide la saisie")   // identique à cs.AJUI_Tip.Tip.new(...)

#DECLARE() : 4D.Class

return cs.Tip
