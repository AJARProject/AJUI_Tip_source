//%attributes = {"invisible":true}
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
	Form.status:="Formulaire valide."
Else 
	Form.status:=String(OB Keys($errors).length)+" erreur(s)."
End if 
