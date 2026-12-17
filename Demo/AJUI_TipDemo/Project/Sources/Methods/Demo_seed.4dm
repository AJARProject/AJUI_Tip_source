//%attributes = {"invisible":true}
// crée quelques produits si la table est vide (exemple 6)
var $data : Collection
var $o : Object
var $e : cs.ProductEntity
If (ds.Product.all().length>0)
	return 
End if 
$data:=[{name: "Câble USB-C"; category: "Accessoires"; price: 19.9; stock: 42; description: "Câble tressé 1 m, 100 W."}; \
	{name: "Hub 7 ports"; category: "Accessoires"; price: 59; stock: 3; description: "Hub USB 3.2 alimenté."}; \
	{name: "Écran 27 pouces"; category: "Écrans"; price: 349; stock: 7; description: "Dalle IPS 2560 x 1440."}; \
	{name: "Clavier suisse"; category: "Périphériques"; price: 89; stock: 0; description: "Disposition CH-FR, rétroéclairé."}; \
	{name: "Souris sans fil"; category: "Périphériques"; price: 39.5; stock: 18; description: "Bluetooth, 3 appareils."}; \
	{name: "Disque SSD 2 To"; category: "Stockage"; price: 149; stock: 4; description: "NVMe PCIe 4.0."}; \
	{name: "Webcam HD"; category: "Vidéo"; price: 79; stock: 11; description: "1080p, micro stéréo."}; \
	{name: "Casque audio"; category: "Audio"; price: 129; stock: 1; description: "Réduction de bruit active."}]
For each ($o; $data)
	$e:=ds.Product.new()
	$e.fromObject($o)
	$e.save()
End for each 
