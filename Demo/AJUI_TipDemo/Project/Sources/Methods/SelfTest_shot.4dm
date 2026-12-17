//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE($name : Text)
// capture du formulaire courant -> <projet>/selftest/<name>.png
var $p : Picture
var $f : 4D.Folder
$f:=Folder(fk database folder).folder("selftest")
$f.create()
FORM SCREENSHOT($p)
WRITE PICTURE FILE($f.file($name+".png").platformPath; $p; ".png")
