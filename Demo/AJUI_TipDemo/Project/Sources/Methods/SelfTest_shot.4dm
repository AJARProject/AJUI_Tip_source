//%attributes = {"invisible":true}
#DECLARE($name : Text)
// capture du formulaire courant -> <projet>/selftest/<name>.png
var $p : Picture
var $f : 4D.Folder
$f:=Folder(fk database folder).folder("selftest")
$f.create()
FORM SCREENSHOT($p)
WRITE PICTURE FILE($f.file($name+".png").platformPath; $p; ".png")
