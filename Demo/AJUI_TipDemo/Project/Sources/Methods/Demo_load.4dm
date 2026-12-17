//%attributes = {"invisible":true}
#DECLARE($id : Text)
// texte d'explication de l'exemple (Resources/explain/<id>.txt)
var $f : 4D.File
$f:=Folder(fk resources folder).file("explain/"+$id+".txt")
Form.explain:=""
If ($f.exists)
	Form.explain:=$f.getText()
End if 
