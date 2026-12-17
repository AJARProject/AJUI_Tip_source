//%attributes = {"invisible":true}
#DECLARE($id : Text; $tip : cs.AJUI_Tip.Tip)
// gestionnaire on("action") de l'exemple 4 : $id = id de l'action cliquée
Form.status:="Action choisie : "+$id
$tip.hide()
