//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE($key : Text; $p1 : Text) : Text
// traduction XLIFF de la démo (Resources/<langue>.lproj/Demo.xlf), langue de base : anglais.
// Si la clé manque dans la langue courante, on renvoie la clé elle-même (visible, donc facile à repérer).
var $s : Text
$s:=Localized string($key)
If ($s="")
	$s:=$key
End if 
If (Count parameters>=2)
	$s:=Replace string($s; "{1}"; $p1)
End if 
return $s
