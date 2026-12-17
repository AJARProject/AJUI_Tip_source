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
	var $keys : Object
	var $k : Text
	$keys:={name: {"Câble USB-C": "p1_name"; "Hub 7 ports": "p2_name"; "Écran 27 pouces": "p3_name"; "Clavier suisse": "p4_name"; "Souris sans fil": "p5_name"; "Disque SSD 2 To": "p6_name"; "Webcam HD": "p7_name"; "Casque audio": "p8_name"}; \
		cat: {Accessoires: "p1_cat"; "Écrans": "p3_cat"; "Périphériques": "p4_cat"; "Stockage": "p6_cat"; "Vidéo": "p7_cat"; "Audio": "p8_cat"}; \
		desc: {"Câble tressé 1 m, 100 W.": "p1_desc"; "Hub USB 3.2 alimenté.": "p2_desc"; "Dalle IPS 2560 x 1440.": "p3_desc"; "Disposition CH-FR, rétroéclairé.": "p4_desc"; "Bluetooth, 3 appareils.": "p5_desc"; "NVMe PCIe 4.0.": "p6_desc"; "1080p, micro stéréo.": "p7_desc"; "Réduction de bruit active.": "p8_desc"}}
	If ($keys[$field][$value]#Null)
		$k:=$keys[$field][$value]
		return Demo_tr($k)
	End if 
	return $value  // produit ajouté par l'utilisateur : affiché tel quel
