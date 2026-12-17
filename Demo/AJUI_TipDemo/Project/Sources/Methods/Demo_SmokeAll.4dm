//%attributes = {}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE($quit : Boolean)
// test automatique de tous les exemples : ouvre chaque formulaire, joue son script, écrit Smoke_result.json
var $scripts; $data; $res : Object
var $f : Text
var $w : Integer
var $all : Collection
If ($quit)
	ON ERR CALL("SelfTest_onError")
End if 
Demo_seed()
$scripts:=Demo_smokeScripts()
$all:=[]
For each ($f; $scripts)
	$data:={smoke: {steps: $scripts[$f]; index: 0; log: []; wait: 0; pending: Null}}
	$w:=Open form window($f; Plain form window; Horizontally centered; Vertically centered)
	DIALOG($f; $data)
	CLOSE WINDOW($w)
	$all.push({form: $f; checks: $data.smoke.log})
End for each 
$res:={startedAt: Timestamp; version: Application version(*); forms: $all; passed: 0; failed: 0}
For each ($data; $all)
	$res.passed:=$res.passed+$data.checks.query("ok = :1"; True).length
	$res.failed:=$res.failed+$data.checks.query("ok = :1"; False).length
End for each 
Folder(fk database folder).file("Smoke_result.json").setText(JSON Stringify($res; *))
If ($quit)
	QUIT 4D
End if 
