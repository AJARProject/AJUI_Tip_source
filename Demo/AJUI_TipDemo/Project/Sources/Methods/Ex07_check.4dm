//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE($data : Object) : Object
// règles de validation (pures, sans formulaire) : renvoie {champ: message}
var $errors : Object
$errors:={}
If (Not(Match regex("^[^@\\s]+@[^@\\s]+\\.[a-z]{2,}$"; String($data.email); 1)))
	$errors.email:="Adresse e-mail invalide (ex. <i>nom@domaine.ch</i>)."
End if 
If ((Num($data.age)<1) || (Num($data.age)>120) || (String($data.age)=""))
	$errors.age:="L'âge doit être compris entre 1 et 120."
End if 
If (Not(Match regex("^[1-9][0-9]{3}$"; String($data.zip); 1)))
	$errors.zip:="Un NPA suisse a <b>4 chiffres</b>, sans zéro au début."
End if 
return $errors
