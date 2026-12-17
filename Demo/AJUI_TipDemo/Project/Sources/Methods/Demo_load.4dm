//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE($id : Text)
// texte d'explication de l'exemple (Resources/explain/<id>.txt)
var $f : 4D.File
// fichier localisé : Resources/<langue>.lproj/explain/<id>.txt (Localized document path, doc commands-legacy/localized-document-path.md)
// repli : Resources/explain/<id>.txt (anglais, langue de base)
var $path : Text
$path:=Localized document path("explain/"+$id+".txt")
If ($path#"")
	$f:=File($path; fk platform path)
Else 
	$f:=Folder(fk resources folder).file("explain/"+$id+".txt")
End if 
Form.explain:=""
If ($f.exists)
	Form.explain:=$f.getText()
End if 
