//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE($form : Text)
// ouvre un exemple dans sa propre fenêtre
var $w : Integer
$w:=Open form window($form; Plain form window; Horizontally centered; Vertically centered)
DIALOG($form; {})
CLOSE WINDOW($w)
