// La méthode objet est appelée aussi sur On Mouse Enter / On Mouse Leave (activés sur ce bouton) : n'agir que sur On Clicked.
If (Form event code=On Clicked)
	Form.products:=ds.Product.all().lowStock().orderBy("stock")
	Form.tip.hide()
	Form.row:=0
End if 
