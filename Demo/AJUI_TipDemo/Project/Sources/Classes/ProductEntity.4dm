// Entité Product : le texte de la bulle vient du modèle (ORDA), pas du formulaire.
Class extends Entity

Function get stockState() : Text
	Case of 
		: (This.stock=0)
			return "rupture"
		: (This.stock<5)
			return "faible"
	End case 
	return "ok"
	
Function tipText() : Text
	// texte riche (balises <b> <i> <br> <span style>) affiché par AJUI_Tip
	var $color : Text
	$color:="#2E9E5B"
	Case of 
		: (This.stockState="rupture")
			$color:="#D64545"
		: (This.stockState="faible")
			$color:="#F0A500"
	End case 
	return "<b>"+This.name+"</b> <i>("+This.category+")</i><br>"+This.description+"<br>Prix : <b>CHF "+String(This.price; "### ##0.00")+"</b> - stock : <span style=\"color:"+$color+"\">"+String(This.stock)+" ("+This.stockState+")</span>"
