//%attributes = {"invisible":true,"shared":true}
// ----------------------------------------------------
// Historique d'origine (AJAR) :
// User name (OS): Gary Criblez
// Date and time: 19.06.20, 10:46:32
// Réécriture 2.0 pour 4D 21 R4 : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// AJUI_Tip ( ) -> cs.Tip
//
// Renvoie la classe Tip du composant (compatibilité 1.8).
// En 2.0, la classe est aussi exposée directement : cs.AJUI_Tip.Tip (espace de noms du composant).
//
//   var $tip:=AJUI_Tip.new("btnOK"; "Valide la saisie")   // identique à cs.AJUI_Tip.Tip.new(...)

#DECLARE() : 4D.Class

return cs.Tip
