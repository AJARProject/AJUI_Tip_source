//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE($forceRow : Integer)
// exemple 6 : bulle sur la ligne survolée de la listbox ORDA ($forceRow : pour le test automatique)
var $col; $row; $l; $t; $r; $b : Integer
var $p : cs.ProductEntity
If (Count parameters>=1)
	$row:=$forceRow
Else 
	LISTBOX GET CELL POSITION(*; "lb"; MouseX; MouseY; $col; $row)
End if 
If ($row=Form.row)
	return   // même ligne : rien à faire
End if 
Form.row:=$row
If (($row<1) || ($row>Form.products.length))
	Form.tip.hide()
	return 
End if 
$p:=Form.products[$row-1]
LISTBOX GET CELL COORDINATES(*; "lb"; 4; $row; $l; $t; $r; $b)  // bord droit de la dernière colonne
Form.tip.at($l; $t; $r; $b).configure({text: $p.tipText()}).show()
