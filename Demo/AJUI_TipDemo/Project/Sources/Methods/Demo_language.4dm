//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE($lang : Text)
// sélecteur de langue du lanceur : fixe la langue de la démo ET du composant AJUI_Tip pour la session
// (SET DATABASE LOCALIZATION sans * s'applique à toutes les bases et composants ouverts,
// doc commands-legacy/set-database-localization.md), puis met à jour le lanceur déjà affiché
// (la commande ne modifie pas les formulaires déjà chargés : même doc).
var $cur : Text
If ($lang#"")
	SET DATABASE LOCALIZATION($lang)
End if 
$cur:=Get database localization(Current localization)
SET WINDOW TITLE(Demo_tr("demo_window"))
OBJECT SET TITLE(*; "title"; Demo_tr("demo_title"))
OBJECT SET TITLE(*; "sub"; Demo_tr("demo_sub"))
OBJECT SET TITLE(*; "lblLang"; Demo_tr("demo_language"))
OBJECT SET TITLE(*; "go_SelfTest"; Demo_tr("demo_selftest"))
var $i : Integer
var $name : Text
For ($i; 1; 11)
	$name:="ex"+String($i; "00")  // clés XLIFF en minuscules : ex01_title, demo_tip_ex01
	OBJECT SET TITLE(*; "go_Ex"+String($i; "00"); Demo_tr($name+"_title"))
	If (Form.tips#Null)
		Form.tips.find("go_Ex"+String($i; "00")).text.value:=Demo_tr("demo_tip_"+$name)
	End if 
End for 
var $code : Text
For each ($code; ["en"; "fr"; "de"; "it"; "es"])
	If ($cur=($code+"@"))
		OBJECT SET FONT STYLE(*; "lang_"+$code; Bold)
	Else 
		OBJECT SET FONT STYLE(*; "lang_"+$code; Plain)
	End if 
End for each 
