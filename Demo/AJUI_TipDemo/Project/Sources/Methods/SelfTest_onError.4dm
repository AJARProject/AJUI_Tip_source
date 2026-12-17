//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// gestionnaire d'erreurs du test automatique : journalise dans SelfTest_errors.json au lieu d'afficher un dialogue
var $f : 4D.File
var $log : Collection
$f:=Folder(fk database folder).file("SelfTest_errors.json")
$log:=[]
If ($f.exists)
	$log:=JSON Parse($f.getText())
End if 
$log.push({at: Timestamp; errors: Last errors; method: Error method; line: Error line})
$f.setText(JSON Stringify($log; *))
