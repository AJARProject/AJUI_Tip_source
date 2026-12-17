//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE($id : Text; $tip : cs.AJUI_Tip.Tip)
// gestionnaire on("action") de l'exemple 4 : $id = id de l'action cliquée
Form.status:=Demo_tr("ex04_action"; $id)
$tip.hide()
