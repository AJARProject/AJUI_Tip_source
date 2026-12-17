// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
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
	return "<b>"+This.displayName+"</b> <i>("+This.displayCategory+")</i><br>"+This.displayDescription+"<br>"+Demo_tr("ex06_price")+" : <b>CHF "+String(This.price; "### ##0.00")+"</b> - "+Demo_tr("ex06_stock")+" : <span style=\"color:"+$color+"\">"+String(This.stock)+" ("+Demo_tr(Choose(This.stockState="rupture"; "ex06_out"; Choose(This.stockState="faible"; "ex06_lowstate"; "ex06_ok")))+")</span>"
	
Function get displayName() : Text
	// données de démonstration enregistrées en français : affichage traduit (colonne et bulle de l'exemple 6)
	return This._translated("name"; This.name)
	
Function get displayCategory() : Text
	return This._translated("cat"; This.category)
	
Function get displayDescription() : Text
	return This._translated("desc"; This.description)
	
Function _translated($field : Text; $value : Text) : Text
	// données de démonstration enregistrées en français -> clé XLIFF (pas de littéral objet : les clés accentuées ne compilent pas)
	var $k : Text
	$k:=""
	Case of 
		: (($field="name") && ($value="Câble USB-C"))
			$k:="p1_name"
		: (($field="name") && ($value="Hub 7 ports"))
			$k:="p2_name"
		: (($field="name") && ($value="Écran 27 pouces"))
			$k:="p3_name"
		: (($field="name") && ($value="Clavier suisse"))
			$k:="p4_name"
		: (($field="name") && ($value="Souris sans fil"))
			$k:="p5_name"
		: (($field="name") && ($value="Disque SSD 2 To"))
			$k:="p6_name"
		: (($field="name") && ($value="Webcam HD"))
			$k:="p7_name"
		: (($field="name") && ($value="Casque audio"))
			$k:="p8_name"
		: (($field="cat") && ($value="Accessoires"))
			$k:="p1_cat"
		: (($field="cat") && ($value="Écrans"))
			$k:="p3_cat"
		: (($field="cat") && ($value="Périphériques"))
			$k:="p4_cat"
		: (($field="cat") && ($value="Stockage"))
			$k:="p6_cat"
		: (($field="cat") && ($value="Vidéo"))
			$k:="p7_cat"
		: (($field="cat") && ($value="Audio"))
			$k:="p8_cat"
		: (($field="desc") && ($value="Câble tressé 1 m, 100 W."))
			$k:="p1_desc"
		: (($field="desc") && ($value="Hub USB 3.2 alimenté."))
			$k:="p2_desc"
		: (($field="desc") && ($value="Dalle IPS 2560 x 1440."))
			$k:="p3_desc"
		: (($field="desc") && ($value="Disposition CH-FR, rétroéclairé."))
			$k:="p4_desc"
		: (($field="desc") && ($value="Bluetooth, 3 appareils."))
			$k:="p5_desc"
		: (($field="desc") && ($value="NVMe PCIe 4.0."))
			$k:="p6_desc"
		: (($field="desc") && ($value="1080p, micro stéréo."))
			$k:="p7_desc"
		: (($field="desc") && ($value="Réduction de bruit active."))
			$k:="p8_desc"
	End case 
	If ($k#"")
		return Demo_tr($k)
	End if 
	return $value  // produit ajouté par l'utilisateur : affiché tel quel
