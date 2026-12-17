//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// exemple 7 : affiche une bulle d'erreur à côté de chaque champ invalide
var $errors : Object
var $field : Text
$errors:=Ex07_check(Form)
For each ($field; ["email"; "age"; "zip"])
	If ($errors[$field]#Null)
		Form.errors.find($field).configure({text: $errors[$field]}).show()
	Else 
		Form.errors.find($field).hide()
	End if 
End for each 
If (OB Is empty($errors))
	Form.status:=Demo_tr("ex07_valid")
Else 
	Form.status:=Demo_tr("ex07_errors"; String(OB Keys($errors).length))
End if 
