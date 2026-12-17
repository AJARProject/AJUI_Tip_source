// clic sur la bulle : case de fermeture ("closebox") ou action du pied ("action_<id>")
// SVG Find element ID by coordinates : MouseX/MouseY sont en coordonnées de l'image.
var $tip : Object

If (Form event code=On Clicked)
	$tip:=OBJECT Get subform container value
	If (Value type($tip)=Is object)
		If (OB Instance of($tip; cs.Tip))
			$tip._onClick(SVG Find element ID by coordinates(*; "pict"; MouseX; MouseY))
		End if 
	End if 
End if 
