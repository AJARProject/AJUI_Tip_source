//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE($row : Integer)
// exemple 6 : bulle sur la ligne survolée de la listbox ORDA.
// $row vient de FORM Event.row, fourni par l'événement On Mouse Move de la listbox
// (doc FormObjects/listbox_overview.md, « Additional Properties » : On Mouse Move renvoie area, column, row).
// L'ancienne version lisait les variables système MouseX/MouseY dans cette méthode projet :
// erreur 7 « Il manque un argument de type numérique » (elles ne sont renseignées que dans une méthode objet
// ou une méthode installée par ON EVENT CALL : doc Concepts/variables.md, commands-legacy/on-event-call.md).
var $l; $t; $r; $b; $ll; $lt; $lr; $lb : Integer
var $p : cs.ProductEntity
If ($row=Form.row)
	return   // même ligne : rien à faire
End if 
Form.row:=$row
If (($row<1) || ($row>Form.products.length))
	Form.tip.hide()
	return 
End if 
$p:=Form.products[$row-1]
LISTBOX GET CELL COORDINATES(*; "lb"; 4; $row; $l; $t; $r; $b)
OBJECT GET COORDINATES(*; "lb"; $ll; $lt; $lr; $lb)
$r:=$lr  // bord droit de la listbox : la bulle (position "right-middle") se place à droite de la listbox, jamais sur les colonnes
Form.tip.at($l; $t; $r; $b).configure({text: $p.tipText()}).show()
