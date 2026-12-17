//%attributes = {}
#DECLARE($quit : Boolean)
// Test automatique d'AJUI_Tip dans un vrai formulaire. Résultat : SelfTest_result.json (dossier du projet).
// Demo_SelfTest(True) quitte 4D à la fin (utilisé en ligne de commande : --startup-method Demo_SelfTest_quit).
var $w : Integer
Use (Storage)
	Storage.selfTest:=New shared object("quit"; $quit)
End use 
If ($quit)
	ON ERR CALL("SelfTest_onError")  // mode automatique : aucune boîte de dialogue d'erreur, tout est journalisé
End if 
$w:=Open form window("SelfTest"; Plain form window; Horizontally centered; Vertically centered)
DIALOG("SelfTest"; {})
CLOSE WINDOW($w)
