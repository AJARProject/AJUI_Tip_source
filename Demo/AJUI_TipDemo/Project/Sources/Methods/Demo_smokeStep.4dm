//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// test automatique : exécute le script Form.smoke.steps du formulaire courant, une étape par tick de minuteur
// étape = {name; do: Formula; check: Formula -> Boolean; wait: ticks supplémentaires avant le contrôle}
var $s : Object
var $ok : Boolean
var $err : Text
If (Num(Form.smoke.wait)>0)
	Form.smoke.wait:=Form.smoke.wait-1
	return 
End if 
If (Form.smoke.pending#Null)
	$s:=Form.smoke.pending
	Form.smoke.pending:=Null
	If ($s.check#Null)
		$ok:=False
		$err:=""
		Try
			$ok:=Bool($s.check.call())
		Catch
			$err:=Last errors.first().message
		End try
		Form.smoke.log.push({name: $s.name; ok: ($ok & ($err="")); error: $err})
	End if 
	SelfTest_shot(Current form name+"_"+String(Form.smoke.index))
End if 
If (Form.smoke.index>=Form.smoke.steps.length)
	SET TIMER(0)
	CANCEL
	return 
End if 
$s:=Form.smoke.steps[Form.smoke.index]
Form.smoke.index:=Form.smoke.index+1
Try
	If ($s.do#Null)
		$s.do.call()
	End if 
Catch
	Form.smoke.log.push({name: $s.name+" (action)"; ok: False; error: Last errors.first().message})
End try
Form.smoke.wait:=Num($s.wait)
Form.smoke.pending:=$s
